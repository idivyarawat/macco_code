from __future__ import annotations
import math
import os
import random
import re
import statistics
import time
from dataclasses import dataclass
from pathlib import Path
import shutil

from macco.llvm.toolchain import LLVMToolchain, opt_requires_newpm_flag
from macco.llvm.passes import pass_pipeline


@dataclass
class MeasureResult:
    runtime_ms: float
    runtime_std_ms: float
    runtime_ci_low: float
    runtime_ci_high: float
    runtime_samples: list[float]
    code_size_bytes: int
    reg_pressure: float
    reg_source: str
    vec_score: float
    vec_source: str
    compile_ms: float


@dataclass(frozen=True)
class RunConfig:
    args: list[str] | None = None
    stdin: str | None = None
    timeout_s: float | None = None
    workdir: Path | None = None
    env: dict[str, str] | None = None
    affinity: list[int] | None = None


@dataclass
class RuntimeResult:
    ok: bool
    median_ms: float
    std_ms: float
    samples_ms: list[float]
    ci_low: float
    ci_high: float
    stderr: str = ""


def file_size(p: Path) -> int:
    return os.stat(p).st_size


def _bootstrap_ci(samples: list[float], alpha: float, iters: int, seed: int) -> tuple[float, float]:
    if not samples:
        return 0.0, 0.0
    rng = random.Random(seed)
    n = len(samples)
    stats = []
    for _ in range(max(1, iters)):
        resample = [samples[rng.randrange(n)] for _ in range(n)]
        stats.append(statistics.median(resample))
    stats.sort()
    lo_idx = int(max(0, math.floor((alpha / 2) * len(stats))))
    hi_idx = int(min(len(stats) - 1, math.ceil((1 - alpha / 2) * len(stats)) - 1))
    return float(stats[lo_idx]), float(stats[hi_idx])


def _wrap_affinity(cmd: list[str], affinity: list[int] | None) -> list[str]:
    if not affinity:
        return cmd
    if os.name != "posix":
        return cmd
    taskset = shutil.which("taskset")
    if not taskset:
        return cmd
    cores = ",".join(str(int(c)) for c in affinity)
    return [taskset, "-c", cores] + cmd


def run_binary(
    toolchain: LLVMToolchain, exe: Path, run_cfg: RunConfig | None, capture_output: bool = True
) -> tuple[int, str, str]:
    args = run_cfg.args if run_cfg and run_cfg.args else []
    cmd = [str(exe)] + [str(a) for a in args]
    cmd = _wrap_affinity(cmd, run_cfg.affinity if run_cfg else None)
    stdin = run_cfg.stdin if run_cfg else None
    cp = toolchain.run(
        cmd,
        cwd=run_cfg.workdir if run_cfg else None,
        stdin=stdin,
        env=run_cfg.env if run_cfg else None,
        capture_output=capture_output,
        timeout_s=run_cfg.timeout_s if run_cfg else None,
    )
    return cp.returncode, cp.stdout or "", cp.stderr or ""


def measure_binary(
    toolchain: LLVMToolchain,
    exe: Path,
    runs: int,
    warmup: int,
    run_cfg: RunConfig | None = None,
    ci_alpha: float = 0.05,
    ci_samples: int = 500,
    seed: int = 0,
) -> RuntimeResult:
    # Minimal timing: execute binary and time wall-clock.
    # Replace with perf/rdtsc instrumentation if desired.
    def failure_result(rc: int, err: str) -> RuntimeResult:
        detail = err
        if not detail:
            rc2, _, err2 = run_binary(toolchain, exe, run_cfg, capture_output=True)
            if err2:
                detail = err2
            else:
                detail = f"non-zero exit code {rc2}"
        return RuntimeResult(ok=False, median_ms=0.0, std_ms=0.0, samples_ms=[], ci_low=0.0, ci_high=0.0, stderr=detail)

    for _ in range(warmup):
        rc, _, err = run_binary(toolchain, exe, run_cfg, capture_output=False)
        if rc != 0:
            return failure_result(rc, err)

    times = []
    for _ in range(runs):
        t0 = time.perf_counter()
        rc, _, err = run_binary(toolchain, exe, run_cfg, capture_output=False)
        if rc != 0:
            return failure_result(rc, err)
        t1 = time.perf_counter()
        times.append((t1 - t0) * 1000.0)
    median = float(statistics.median(times)) if times else 0.0
    std = float(statistics.pstdev(times)) if len(times) > 1 else 0.0
    ci_low, ci_high = _bootstrap_ci(times, alpha=ci_alpha, iters=ci_samples, seed=seed)
    return RuntimeResult(
        ok=True,
        median_ms=median,
        std_ms=std,
        samples_ms=times,
        ci_low=ci_low,
        ci_high=ci_high,
        stderr="",
    )


def proxy_reg_pressure(ll_ir_text: str) -> float:
    # Simple proxy: count of virtual registers-like patterns (%\d+)
    # This is imperfect but provides a stable training signal.
    import re
    regs = re.findall(r"%\d+", ll_ir_text)
    return float(len(regs))


def proxy_vectorization(ll_ir_text: str) -> float:
    # Simple proxy: count vector types / <N x T> and vector ops
    import re
    vec = re.findall(r"<\d+\s+x\s+\w+>", ll_ir_text)
    return float(len(vec))


def _parse_pass_remarks(text: str, pass_names: list[str]) -> tuple[int, int]:
    if not text:
        return 0, 0
    names = set(pass_names)
    passed = 0
    missed = 0
    for block in text.split("--- !"):
        if not block.strip():
            continue
        lines = block.splitlines()
        if not lines:
            continue
        kind = lines[0].strip()
        body = "\n".join(lines[1:])
        if not any(f"Pass: {name}" in body for name in names):
            continue
        if kind.startswith("Passed"):
            passed += 1
        elif kind.startswith("Missed"):
            missed += 1
    return passed, missed


def reg_pressure_metric(
    toolchain: LLVMToolchain,
    ll_ir_text: str,
    asm_path: Path | None,
    allow_proxy: bool = True,
) -> tuple[float, str]:
    # Best-effort: use llvm-mca if available; fallback to IR proxy.
    if toolchain.llvm_mca and asm_path and asm_path.exists():
        try:
            cp = toolchain.run([toolchain.llvm_mca, str(asm_path), "-summary"])
            if cp.returncode == 0:
                # Heuristic parse: look for "Max" and "register" tokens.
                text = (cp.stdout or "") + "\n" + (cp.stderr or "")
                for line in text.splitlines():
                    if "register" in line.lower() and "max" in line.lower():
                        nums = re.findall(r"\d+\.?\d*", line)
                        if nums:
                            return float(nums[-1]), "llvm-mca"
        except Exception:
            pass
    if not allow_proxy:
        return 0.0, "missing"
    return proxy_reg_pressure(ll_ir_text), "proxy"


def vectorization_metric(
    toolchain: LLVMToolchain,
    ll_ir_text: str,
    ir_path: Path | None,
    vector_passes: list[str] | None,
    pass_kinds: dict[str, str] | None = None,
    allow_proxy: bool = True,
) -> tuple[float, str]:
    # Prefer LLVM pass remarks for actual vectorization events.
    if toolchain.opt and ir_path and ir_path.exists() and vector_passes:
        try:
            pass_list = pass_pipeline(vector_passes, pass_kinds=pass_kinds)
            if not pass_list:
                raise RuntimeError("empty vectorization pass pipeline")
            remark_filter = "|".join(re.escape(p) for p in vector_passes)
            remark_path = ir_path.with_suffix(".remarks.yaml")

            def run_with_output(cmd: list[str], output_path: Path | None) -> tuple[str, bool]:
                cp = toolchain.run(cmd)
                if cp.returncode != 0:
                    return "", False
                if output_path and output_path.exists():
                    return output_path.read_text(encoding="utf-8", errors="ignore"), True
                return (cp.stdout or "") + "\n" + (cp.stderr or ""), True

            newpm_flags: list[str] = []
            if opt_requires_newpm_flag(toolchain.opt_version):
                newpm_flags.append("-enable-new-pm=1")
            cmd = [
                toolchain.opt,
                *newpm_flags,
                f"-passes={pass_list}",
                "-disable-output",
                f"-pass-remarks={remark_filter}",
                f"-pass-remarks-missed={remark_filter}",
                "-pass-remarks-format=yaml",
                f"-pass-remarks-output={remark_path}",
                str(ir_path),
            ]
            text, ok = run_with_output(cmd, remark_path)
            if not text.strip():
                fallback_cmd = [
                    toolchain.opt,
                    *newpm_flags,
                    f"-passes={pass_list}",
                    "-disable-output",
                    f"-pass-remarks={remark_filter}",
                    f"-pass-remarks-missed={remark_filter}",
                    str(ir_path),
                ]
                fallback_text, fallback_ok = run_with_output(fallback_cmd, None)
                if fallback_ok:
                    text, ok = fallback_text, True
            if ok:
                passed, missed = _parse_pass_remarks(text, vector_passes)
                if passed or missed:
                    return float(passed), "pass-remarks"
                return 0.0, "pass-remarks"
        except Exception:
            pass
    if not allow_proxy:
        return 0.0, "missing"
    return proxy_vectorization(ll_ir_text), "proxy"
