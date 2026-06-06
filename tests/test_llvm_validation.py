from __future__ import annotations

from pathlib import Path
import os
import subprocess
import shutil

import pytest

from macco.benchmarks.spec import BenchmarkSpec
from macco.llvm.env import LLVMOptEnv


def _toolchain_or_skip() -> tuple[str, str, str]:
    clang = shutil.which("clang")
    opt = shutil.which("opt")
    llc = shutil.which("llc")
    if not (clang and opt and llc):
        pytest.skip("LLVM toolchain (clang/opt/llc) not found in PATH.")
    return clang, opt, llc


def _base_cfg(tmp_path: Path) -> dict:
    clang, opt, llc = _toolchain_or_skip()
    return {
        "llvm": {
            "clang": clang,
            "opt": opt,
            "llc": llc,
            "llvm_mca": None,
            "llvm_config": None,
            "timeout_s": 15,
            "runs": 1,
            "warmup_runs": 0,
            "baseline_opt_level": "O0",
            "baseline_levels": ["O0"],
            "candidate_opt_level": "O0",
            "codegen_opt_level": "O0",
            "pass_registry_dir": str(tmp_path / "pass_registry"),
            "cache_enabled": False,
            "cache_dir": str(tmp_path / "cache"),
            "cache_save_artifacts": False,
            "base_cflags": [],
            "target_cpu": "",
            "target_triple": "",
            "verify": True,
            "keep_artifacts": False,
            "require_version_match": False,
        },
        "logging": {"out_dir": str(tmp_path / "runs"), "schema_version": "v3"},
        "runtime": {
            "runs": 1,
            "warmup_runs": 0,
            "ci_alpha": 0.05,
            "ci_samples": 10,
            "seed": 1,
            "affinity": [],
            "timeout_s": 2,
        },
        "correctness": {
            "enabled": True,
            "compare_stdout": True,
            "require_golden": True,
            "timeout_s": 2,
            "sanitizers": [],
            "strict_sanitizer": False,
            "sanitizer_env": {},
            "sanitizer_fail_patterns": [],
        },
        "search": {"max_passes": 24, "seed": 1},
        "objectives": {"allow_proxy": True},
    }


def test_validate_pipeline_accepts_simple_pipeline(tmp_path: Path) -> None:
    env = LLVMOptEnv(_base_cfg(tmp_path))
    required = {"instcombine", "sroa", "simplifycfg"}
    if not required.issubset(set(env.registry.passes)):
        pytest.skip("Required passes not available in opt --print-passes.")
    ok, err, unknown = env.validate_pipeline("instcombine,sroa,simplifycfg")
    assert ok, err
    assert unknown == []


def test_validate_pipeline_rejects_unknown_pass(tmp_path: Path) -> None:
    env = LLVMOptEnv(_base_cfg(tmp_path))
    if "instcombine" not in env.registry.passes:
        pytest.skip("Required passes not available in opt --print-passes.")
    ok, err, unknown = env.validate_pipeline("instcombine,definitely-not-a-pass")
    assert not ok
    assert "definitely-not-a-pass" in unknown
    assert err


def test_validate_pipeline_rejects_bad_syntax(tmp_path: Path) -> None:
    env = LLVMOptEnv(_base_cfg(tmp_path))
    ok, err, unknown = env.validate_pipeline("function()")
    assert not ok
    assert unknown == []
    assert err


def test_opt_cmd_uses_passes_flag(tmp_path: Path) -> None:
    env = LLVMOptEnv(_base_cfg(tmp_path))
    cmd = env._opt_cmd(Path("in.ll"), Path("out.ll"), ["instcombine"])
    passes_arg = next(arg for arg in cmd if arg.startswith("-passes="))
    assert passes_arg.split("=", 1)[1]
    assert not any(arg.startswith("-instcombine") for arg in cmd)


def test_opt_pipeline_runs_on_tiny_ir(tmp_path: Path) -> None:
    if os.getenv("RUN_LLVM_TESTS") != "1":
        pytest.skip("Set RUN_LLVM_TESTS=1 to enable LLVM integration tests.")
    clang, opt, _ = _toolchain_or_skip()
    cp = subprocess.run([opt, "--print-passes"], capture_output=True, text=True)
    output = (cp.stdout or "") + (cp.stderr or "")
    if cp.returncode != 0 or "instcombine" not in output:
        pytest.skip("instcombine not available in opt --print-passes.")

    src = tmp_path / "tiny.c"
    src.write_text("int add(int a, int b) { return a + b; }\n", encoding="utf-8")
    ir_path = tmp_path / "tiny.ll"
    out_path = tmp_path / "tiny.opt.ll"

    cp = subprocess.run(
        [clang, "-S", "-emit-llvm", "-O0", str(src), "-o", str(ir_path)],
        capture_output=True,
        text=True,
    )
    assert cp.returncode == 0, cp.stderr

    cp = subprocess.run([opt, "-S", "-passes=instcombine", str(ir_path), "-o", str(out_path)], capture_output=True, text=True)
    assert cp.returncode == 0, cp.stderr
    assert out_path.exists()


def test_smoke_eval_pipeline(tmp_path: Path) -> None:
    env = LLVMOptEnv(_base_cfg(tmp_path))
    if "instcombine" not in env.registry.passes or "simplifycfg" not in env.registry.passes:
        pytest.skip("Required passes not available in opt --print-passes.")

    src = tmp_path / "hello.c"
    src.write_text(
        "#include <stdio.h>\nint main(void) { printf(\"42\\n\"); return 0; }\n",
        encoding="utf-8",
    )
    bench = BenchmarkSpec(
        name="hello",
        source=src,
        suite="smoke",
        expected_stdout="42\n",
        timeout_s=2.0,
    )

    baseline = env.eval_baseline(bench, opt_level="0")
    assert baseline.ok
    assert baseline.metrics is not None

    candidate = env.eval_pipeline(bench, passes=["instcombine", "simplifycfg"])
    assert candidate.ok
    assert candidate.metrics is not None
    assert candidate.validation_ok is True
    assert candidate.invalid_pipeline is False
