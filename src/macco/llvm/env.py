from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
import os
import hashlib
import shutil
import tempfile
import time

from macco.llvm.toolchain import (
    LLVMToolchain,
    build_opt_command,
    validate_pipeline_with_opt,
    combine_llvm_versions,
    format_command,
    opt_supports_newpm,
    parse_tool_version,
)
from macco.llvm.cache import EvaluationCache
from macco.llvm.pass_registry import PassRegistry, WINDOWS_HARD_DENYLIST
from macco.llvm.passes import (
    DEFAULT_PASS_VOCAB,
    build_typed_pipeline,
    canonicalize_passes,
    canonicalize_pipeline_text,
    validate_pipeline_structure,
)
from macco.llvm.ir_utils import minimal_ir_text
from macco.llvm.metrics import (
    MeasureResult,
    file_size,
    measure_binary,
    reg_pressure_metric,
    run_binary,
    RunConfig,
    vectorization_metric,
)
from macco.benchmarks.spec import BenchmarkSpec


@dataclass
class EnvOutcome:
    ok: bool
    metrics: MeasureResult | None
    stderr: str = ""
    pipeline: str = ""
    invalid_pipeline: bool = False
    unknown_passes: list[str] | None = None
    pass_remap: dict[str, str] | None = None
    ir_hash: str | None = None
    ir_size_bytes: int | None = None
    validation_ok: bool | None = None
    validation_error: str | None = None
    validation_command: str | None = None
    failure_reason: str | None = None
    failure_stage: str | None = None
    failure_command: str | None = None
    pipeline_source: str = ""
    cache_hit: bool = False
    correctness_ok: bool | None = None
    correctness_source: str = ""
    correctness_hash: str | None = None
    correctness_output_hash: str | None = None
    correctness_stderr: str | None = None
    sanitizer_ok: bool | None = None
    sanitizer_stderr: str | None = None
    runtime_pvalue: float | None = None
    commands: list[str] | None = None
    command_results: list[dict[str, object]] | None = None


def _normalize_opt_level(level: str | int | None) -> str:
    if level is None:
        return "0"
    text = str(level).strip()
    if not text:
        return "0"
    if text.upper().startswith("O"):
        return text[1:]
    return text


class LLVMOptEnv:
    """
    LLVM environment with explicit clang -> opt -> (llc/clang) pipeline.
    """

    def __init__(self, cfg: dict, runlog=None):
        self.cfg = cfg
        self.runlog = runlog

        self.tc = LLVMToolchain(
            clang=cfg["llvm"]["clang"],
            opt=cfg["llvm"].get("opt"),
            llc=cfg["llvm"].get("llc"),
            llvm_mca=cfg["llvm"].get("llvm_mca"),
            llvm_config=cfg["llvm"].get("llvm_config"),
            timeout_s=int(cfg["llvm"]["timeout_s"]),
        )
        self._validate_tools()
        self.use_new_pm = self._resolve_new_pm()
        llvm_cfg = cfg.get("llvm", {}) or {}
        pass_denylist = list(llvm_cfg.get("pass_denylist") or [])
        if os.name == "nt":
            pass_denylist.extend(WINDOWS_HARD_DENYLIST)
            pass_denylist.extend(list(llvm_cfg.get("pass_denylist_windows") or []))
        registry_path = llvm_cfg.get("pass_registry") or llvm_cfg.get("pass_registry_path")
        if not registry_path and os.name == "nt":
            base_dir = Path(cfg.get("_config_dir") or Path.cwd())
            candidates = [
                base_dir / "passes_windows_safe.json",
                base_dir / "configs" / "passes_windows_safe.json",
                Path.cwd() / "configs" / "passes_windows_safe.json",
            ]
            for candidate in candidates:
                if candidate.exists():
                    registry_path = candidate
                    break
        validate_registry = llvm_cfg.get("pass_registry_validate")
        if validate_registry is None:
            validate_registry = os.name == "nt"
        validate_registry = bool(validate_registry)
        if registry_path:
            registry_path = Path(registry_path)
            if not registry_path.is_absolute():
                base_dir = Path(cfg.get("_config_dir") or Path.cwd())
                candidate = (base_dir / registry_path).resolve()
                registry_path = candidate if candidate.exists() else (Path.cwd() / registry_path).resolve()
            self.registry = PassRegistry.from_path(
                registry_path,
                denylist=pass_denylist,
                toolchain=self.tc if validate_registry else None,
                validate_with_opt=validate_registry,
            )
        else:
            cache_dir = cfg["llvm"].get("pass_registry_dir")
            if cache_dir:
                cache_dir = Path(cache_dir)
            else:
                cache_dir = Path(cfg["logging"]["out_dir"]) / "pass_registry"
            self.registry = PassRegistry.from_toolchain(
                self.tc,
                DEFAULT_PASS_VOCAB,
                cache_dir=cache_dir,
                denylist=pass_denylist,
                validate_with_opt=validate_registry,
            )

        runtime_cfg = cfg.get("runtime") or {}
        self.runs = int(runtime_cfg.get("runs", cfg["llvm"].get("runs", 5)))
        self.warmup = int(runtime_cfg.get("warmup_runs", cfg["llvm"].get("warmup_runs", 1)))
        self.ci_alpha = float(runtime_cfg.get("ci_alpha", 0.05))
        self.ci_samples = int(runtime_cfg.get("ci_samples", 500))
        self.runtime_seed = int(runtime_cfg.get("seed", cfg.get("search", {}).get("seed", 0) or 0))
        affinity = runtime_cfg.get("affinity")
        self.runtime_affinity = [int(c) for c in affinity] if affinity else None
        self.runtime_timeout_s = runtime_cfg.get("timeout_s")
        self.base_cflags = list(cfg["llvm"].get("base_cflags", []))
        self.target_cpu = cfg["llvm"].get("target_cpu") or ""
        self.target_triple = cfg["llvm"].get("target_triple") or ""
        self.verify = bool(cfg["llvm"].get("verify", True))
        self.keep_artifacts = bool(cfg["llvm"].get("keep_artifacts", False))
        self.allow_proxy = bool((cfg.get("objectives") or {}).get("allow_proxy", True))
        candidate_level = cfg["llvm"].get("candidate_opt_level", cfg["llvm"].get("ir_opt_level", "0"))
        self.candidate_opt_level = _normalize_opt_level(candidate_level)
        self.codegen_opt_level = _normalize_opt_level(cfg["llvm"].get("codegen_opt_level", "0"))
        correctness_cfg = cfg.get("correctness") or {}
        self.correctness_enabled = bool(correctness_cfg.get("enabled", True))
        self.correctness_sanitizers = list(correctness_cfg.get("sanitizers") or [])
        self.correctness_timeout_s = correctness_cfg.get("timeout_s")
        self.correctness_compare_stdout = bool(correctness_cfg.get("compare_stdout", True))
        self.correctness_require_golden = bool(correctness_cfg.get("require_golden", True))
        self.correctness_strict_sanitizer = bool(correctness_cfg.get("strict_sanitizer", False))
        self.correctness_sanitizer_env = dict(correctness_cfg.get("sanitizer_env") or {})
        patterns = correctness_cfg.get("sanitizer_fail_patterns")
        if not patterns:
            patterns = [
                "error: addresssanitizer",
                "undefinedbehaviorsanitizer",
                "runtime error:",
                "leaksanitizer",
                "ubsan:",
            ]
        self.correctness_sanitizer_patterns = list(patterns)
        self._golden_cache: dict[str, str] = {}
        bench_cfg = cfg.get("benchmarks") or {}
        default_stdin = bench_cfg.get("default_stdin")
        default_stdin_path = bench_cfg.get("default_stdin_path")
        if default_stdin_path and not default_stdin:
            stdin_path = Path(default_stdin_path)
            if not stdin_path.is_absolute():
                stdin_path = stdin_path.resolve()
            if not stdin_path.exists():
                raise SystemExit(f"Default stdin path not found: {stdin_path}")
            default_stdin = stdin_path.read_text(encoding="utf-8", errors="ignore")
        self.default_stdin = default_stdin
        if default_stdin is not None:
            self.default_stdin_hash = hashlib.sha256(default_stdin.encode("utf-8")).hexdigest()
        else:
            self.default_stdin_hash = None
        cache_root = cfg["llvm"].get("cache_dir") or (Path(cfg["logging"]["out_dir"]) / "cache")
        self.cache = EvaluationCache(
            cache_root,
            enabled=bool(cfg["llvm"].get("cache_enabled", True)),
            save_artifacts=bool(cfg["llvm"].get("cache_save_artifacts", True)),
        )
        self._smoke_ok: bool | None = None
        self._smoke_error: str | None = None

    def _validate_tools(self) -> None:
        def normalize(path: str | None, required: bool, label: str) -> str | None:
            if not path:
                if required:
                    raise SystemExit(f"LLVM {label} path is not configured.")
                return None
            # If it's a path-like string, check existence. Otherwise assume PATH lookup.
            if any(sep in path for sep in ("\\", "/")):
                if not Path(path).exists():
                    if required:
                        raise SystemExit(f"LLVM {label} not found: {path}")
                    return None
            return path

        def probe_version(tool: str | None, label: str, required: bool) -> str | None:
            if not tool:
                if required:
                    raise SystemExit(f"LLVM {label} is not configured.")
                return None
            cp = self.tc.run([tool, "--version"])
            output = (cp.stdout or "") + "\n" + (cp.stderr or "")
            if cp.returncode != 0:
                if required:
                    raise SystemExit(f"LLVM {label} not runnable: {output.strip()}")
                return None
            return parse_tool_version(output)

        def infer_from_clang(tool: str) -> str | None:
            clang = self.tc.clang
            if not clang:
                return None
            if not any(sep in clang for sep in ("\\", "/")):
                return None
            clang_path = Path(clang)
            if not clang_path.exists():
                return None
            ext = ".exe" if os.name == "nt" else ""
            candidate = clang_path.parent / f"{tool}{ext}"
            if candidate.exists():
                return str(candidate)
            return None

        if not self.tc.opt:
            self.tc.opt = infer_from_clang("opt") or "opt"
        if not self.tc.llc:
            self.tc.llc = infer_from_clang("llc") or "llc"

        self.tc.clang = normalize(self.tc.clang, required=True, label="clang")
        self.tc.opt = normalize(self.tc.opt, required=True, label="opt")
        self.tc.llc = normalize(self.tc.llc, required=True, label="llc")
        self.tc.llvm_mca = normalize(self.tc.llvm_mca, required=False, label="llvm-mca")
        self.tc.llvm_config = normalize(self.tc.llvm_config, required=False, label="llvm-config")

        self.tc.clang_version = probe_version(self.tc.clang, "clang", required=True)
        self.tc.opt_version = probe_version(self.tc.opt, "opt", required=True)
        self.tc.llc_version = probe_version(self.tc.llc, "llc", required=True)
        self.tc.llvm_mca_version = probe_version(self.tc.llvm_mca, "llvm-mca", required=False)
        self.tc.llvm_version = combine_llvm_versions(self.tc.clang_version, self.tc.opt_version)
        self.tc.opt_supports_newpm = opt_supports_newpm(self.tc.opt_version)
        require_match = bool(self.cfg.get("llvm", {}).get("require_version_match", True))
        if require_match and self.tc.clang_version and self.tc.opt_version:
            if self.tc.clang_version != self.tc.opt_version:
                raise SystemExit(
                    f"LLVM version mismatch: clang={self.tc.clang_version}, opt={self.tc.opt_version}."
                )

    def _clang_flags(self, extra: list[str] | None = None) -> list[str]:
        flags = list(self.base_cflags)
        if self.target_cpu:
            flags.append(f"-mcpu={self.target_cpu}")
        if self.target_triple:
            flags.append(f"--target={self.target_triple}")
        if extra:
            flags.extend(extra)
        return flags

    def _max_passes(self) -> int:
        return int(self.cfg.get("search", {}).get("max_passes", 0) or 0)

    def _resolve_new_pm(self) -> bool:
        llvm_cfg = self.cfg.get("llvm", {}) or {}
        pass_manager = str(llvm_cfg.get("pass_manager") or "").strip().lower()
        if pass_manager:
            if pass_manager in {"new", "newpm", "modern"}:
                return True
            if pass_manager in {"legacy", "old"}:
                return False
        if "use_new_pm" in llvm_cfg:
            val = llvm_cfg.get("use_new_pm")
            if val is not None:
                return bool(val)
        if "use_legacy_pass_manager" in llvm_cfg:
            return not bool(llvm_cfg.get("use_legacy_pass_manager"))
        if self.tc.opt_supports_newpm is False:
            return False
        return True

    def _record_cmd(self, commands: list[str] | None, cmd: list[str]) -> None:
        if commands is not None:
            commands.append(format_command(cmd))

    def _record_result(self, command_results: list[dict[str, object]] | None, cmd: list[str], cp) -> None:
        if command_results is None:
            return
        command_results.append(
            {
                "command": format_command(cmd),
                "returncode": int(cp.returncode) if cp.returncode is not None else None,
                "stdout": cp.stdout or "",
                "stderr": cp.stderr or "",
            }
        )

    def _last_command(self, commands: list[str] | None) -> str | None:
        if commands:
            return commands[-1]
        return None

    def _source_hash(self, source_file: Path) -> str:
        return hashlib.sha256(source_file.read_bytes()).hexdigest()

    def _ir_fingerprint(self, path: Path | None) -> tuple[str | None, int | None]:
        if not path or not path.exists():
            return None, None
        try:
            data = path.read_bytes()
        except Exception:
            return None, None
        return hashlib.sha256(data).hexdigest(), len(data)

    def _stdin_hash(self, benchmark: BenchmarkSpec) -> str | None:
        text = benchmark.stdin_text()
        if text is None:
            return None
        return hashlib.sha256(text.encode("utf-8")).hexdigest()

    def _expected_hash(self, benchmark: BenchmarkSpec) -> str | None:
        return benchmark.expected_digest()

    def _benchmark_key(self, benchmark: BenchmarkSpec) -> str:
        return benchmark.identifier()

    def _cache_payload(self, kind: str, benchmark: BenchmarkSpec, pipeline: str, opt_level: str) -> dict:
        return {
            "kind": kind,
            "benchmark_id": self._benchmark_key(benchmark),
            "source_hash": self._source_hash(benchmark.source),
            "pipeline": pipeline,
            "opt_level": str(opt_level),
            "candidate_opt_level": self.candidate_opt_level,
            "codegen_opt_level": self.codegen_opt_level,
            "clang_flags": self._clang_flags(),
            "base_cflags": self.base_cflags,
            "target_cpu": self.target_cpu,
            "target_triple": self.target_triple,
            "verify": self.verify,
            "llvm_version": self.tc.llvm_version,
            "clang_version": self.tc.clang_version,
            "opt_version": self.tc.opt_version,
            "llc_version": self.tc.llc_version,
            "llvm_mca_version": self.tc.llvm_mca_version,
            "runs": self.runs,
            "warmup_runs": self.warmup,
            "runtime_ci_alpha": self.ci_alpha,
            "runtime_ci_samples": self.ci_samples,
            "runtime_affinity": self.runtime_affinity,
            "runtime_timeout_s": self.runtime_timeout_s,
            "benchmark_args": benchmark.args or [],
            "benchmark_stdin_hash": self._stdin_hash(benchmark),
            "default_stdin_hash": self.default_stdin_hash,
            "benchmark_expected_hash": self._expected_hash(benchmark),
            "benchmark_timeout_s": benchmark.timeout_s,
            "benchmark_workdir": str(benchmark.workdir) if benchmark.workdir else None,
            "benchmark_env": benchmark.env or {},
            "correctness_enabled": self.correctness_enabled,
            "correctness_sanitizers": self.correctness_sanitizers,
        }

    def _llc_flags(self) -> list[str]:
        flags = []
        if self.target_cpu:
            flags.append(f"-mcpu={self.target_cpu}")
        if self.target_triple:
            flags.append(f"-mtriple={self.target_triple}")
        return flags

    def _emit_ir(
        self,
        source_file: Path,
        out_ir: Path,
        opt_level: str,
        extra_cflags: list[str] | None = None,
        commands: list[str] | None = None,
        command_results: list[dict[str, object]] | None = None,
    ) -> tuple[int, str]:
        cmd = [
            self.tc.clang,
            "-S",
            "-emit-llvm",
            f"-O{opt_level}",
            str(source_file),
            "-o",
            str(out_ir),
            "-Xclang",
            "-disable-O0-optnone",
        ] + self._clang_flags(extra_cflags)
        self._record_cmd(commands, cmd)
        cp = self.tc.run(cmd)
        self._record_result(command_results, cmd, cp)
        return cp.returncode, cp.stderr

    def emit_ir_text(self, source_file: Path, opt_level: str | None = None) -> str:
        with tempfile.TemporaryDirectory(prefix="macco_ir_") as td:
            td = Path(td)
            ir_path = td / "input.ll"
            level = opt_level if opt_level is not None else self.candidate_opt_level
            rc, err = self._emit_ir(source_file, ir_path, opt_level=level)
            if rc != 0:
                raise RuntimeError(f"Failed to emit IR: {err}")
            return ir_path.read_text(encoding="utf-8", errors="ignore")

    def _codegen_obj(
        self,
        ir_path: Path,
        obj_path: Path,
        opt_level: str,
        commands: list[str] | None = None,
        command_results: list[dict[str, object]] | None = None,
    ) -> tuple[int, str]:
        cmd = [
            self.tc.llc,
            "-filetype=obj",
            str(ir_path),
            f"-O{opt_level}",
            "-o",
            str(obj_path),
        ] + self._llc_flags()
        self._record_cmd(commands, cmd)
        cp = self.tc.run(cmd)
        self._record_result(command_results, cmd, cp)
        return cp.returncode, cp.stderr

    def _emit_asm(
        self,
        ir_path: Path,
        asm_path: Path,
        opt_level: str,
        commands: list[str] | None = None,
        command_results: list[dict[str, object]] | None = None,
    ) -> tuple[int, str]:
        cmd = [
            self.tc.llc,
            "-filetype=asm",
            str(ir_path),
            f"-O{opt_level}",
            "-o",
            str(asm_path),
        ] + self._llc_flags()
        self._record_cmd(commands, cmd)
        cp = self.tc.run(cmd)
        self._record_result(command_results, cmd, cp)
        return cp.returncode, cp.stderr

    def _link_exe(
        self,
        obj_path: Path,
        exe_path: Path,
        extra_cflags: list[str] | None = None,
        commands: list[str] | None = None,
        command_results: list[dict[str, object]] | None = None,
    ) -> tuple[int, str]:
        cmd = [self.tc.clang, str(obj_path), "-o", str(exe_path)] + self._clang_flags(extra_cflags)
        self._record_cmd(commands, cmd)
        cp = self.tc.run(cmd)
        self._record_result(command_results, cmd, cp)
        return cp.returncode, cp.stderr

    def _clang_build_exe(
        self,
        source_file: Path,
        exe_path: Path,
        opt_level: str,
        extra_cflags: list[str] | None = None,
        commands: list[str] | None = None,
        command_results: list[dict[str, object]] | None = None,
    ) -> tuple[int, str]:
        cmd = [
            self.tc.clang,
            f"-O{opt_level}",
            str(source_file),
            "-o",
            str(exe_path),
        ] + self._clang_flags(extra_cflags)
        self._record_cmd(commands, cmd)
        cp = self.tc.run(cmd)
        self._record_result(command_results, cmd, cp)
        return cp.returncode, cp.stderr

    def _clang_emit_asm(
        self,
        source_file: Path,
        asm_path: Path,
        opt_level: str,
        extra_cflags: list[str] | None = None,
        commands: list[str] | None = None,
        command_results: list[dict[str, object]] | None = None,
    ) -> tuple[int, str]:
        cmd = [
            self.tc.clang,
            "-S",
            f"-O{opt_level}",
            str(source_file),
            "-o",
            str(asm_path),
        ] + self._clang_flags(extra_cflags)
        self._record_cmd(commands, cmd)
        cp = self.tc.run(cmd)
        self._record_result(command_results, cmd, cp)
        return cp.returncode, cp.stderr

    def _runtime_run_cfg(self, benchmark: BenchmarkSpec) -> RunConfig:
        timeout = benchmark.timeout_s if benchmark.timeout_s is not None else self.runtime_timeout_s
        stdin = benchmark.stdin_text()
        if stdin is None:
            stdin = self.default_stdin
        return RunConfig(
            args=list(benchmark.args or []),
            stdin=stdin,
            timeout_s=float(timeout) if timeout is not None else None,
            workdir=benchmark.workdir,
            env=dict(benchmark.env or {}),
            affinity=self.runtime_affinity,
        )

    def _correctness_run_cfg(self, benchmark: BenchmarkSpec, sanitizer: bool = False) -> RunConfig:
        timeout = benchmark.timeout_s if benchmark.timeout_s is not None else self.correctness_timeout_s
        env = dict(benchmark.env or {})
        if sanitizer and self.correctness_sanitizer_env:
            env.update(self.correctness_sanitizer_env)
        stdin = benchmark.stdin_text()
        if stdin is None:
            stdin = self.default_stdin
        return RunConfig(
            args=list(benchmark.args or []),
            stdin=stdin,
            timeout_s=float(timeout) if timeout is not None else None,
            workdir=benchmark.workdir,
            env=env,
            affinity=self.runtime_affinity,
        )

    def _sanitize_flags(self) -> list[str]:
        if not self.correctness_sanitizers:
            return []
        joined = ",".join(self.correctness_sanitizers)
        return [f"-fsanitize={joined}", "-fno-omit-frame-pointer"]

    def _vectorization_passes(self) -> list[str]:
        passes = []
        loop_pass = None
        if "loop-vectorize" in self.registry.passes:
            loop_pass = "loop-vectorize"
        elif "loop-vectorizer" in self.registry.passes:
            loop_pass = "loop-vectorizer"
        if loop_pass:
            passes.append(loop_pass)
        slp_pass = None
        if "slp-vectorizer" in self.registry.passes:
            slp_pass = "slp-vectorizer"
        elif "slp-vectorize" in self.registry.passes:
            slp_pass = "slp-vectorize"
        if slp_pass:
            passes.append(slp_pass)
        return passes

    def _opt_cmd(
        self,
        ir_in: Path,
        ir_out: Path | None,
        passes: list[str],
        disable_output: bool = False,
        verify: bool | None = None,
    ) -> list[str]:
        use_newpm = self.use_new_pm
        verify = self.verify if verify is None else bool(verify)
        return build_opt_command(
            opt=str(self.tc.opt),
            ir_in=ir_in,
            ir_out=ir_out,
            passes=passes,
            extra_opt_flags=None,
            verify=verify,
            disable_output=disable_output,
            pass_kinds=self.registry.pass_kinds,
            use_newpm=use_newpm,
            opt_version=self.tc.opt_version,
        )

    def _validate_pipeline(
        self,
        passes: list[str],
        verify: bool | None = None,
        commands: list[str] | None = None,
        command_results: list[dict[str, object]] | None = None,
    ) -> tuple[bool, str, str | None]:
        if not passes:
            return True, "", None
        if not self.tc.opt:
            return False, "LLVM opt is not configured.", None
        missing_kinds = [p for p in passes if p not in self.registry.pass_kinds]
        if missing_kinds:
            return False, f"missing pass kind metadata: {missing_kinds}", None
        verify = self.verify if verify is None else bool(verify)
        with tempfile.TemporaryDirectory(prefix="macco_validate_") as td:
            td = Path(td)
            ir_path = td / "tiny.ll"
            ir_path.write_text(minimal_ir_text(), encoding="utf-8")
            pipeline = build_typed_pipeline(passes, pass_kinds=self.registry.pass_kinds)
            if passes and not pipeline:
                return False, "empty pipeline after typing passes", None
            if passes and not validate_pipeline_structure(pipeline):
                return False, "invalid pipeline structure", None
            cp, cmd = validate_pipeline_with_opt(
                self.tc,
                pipeline,
                ir_path,
                verify=verify,
                use_newpm=self.use_new_pm,
            )
            self._record_cmd(commands, cmd)
            self._record_result(command_results, cmd, cp)
            if cp.returncode != 0:
                err = ((cp.stderr or "") + "\n" + (cp.stdout or "")).strip()
                return False, err or "Invalid pass pipeline.", format_command(cmd)
        return True, "", format_command(cmd)

    def smoke_test(self) -> tuple[bool, str]:
        if self._smoke_ok is not None:
            return bool(self._smoke_ok), self._smoke_error or ""
        with tempfile.TemporaryDirectory(prefix="macco_smoke_") as td:
            td = Path(td)
            ir_in = td / "input.ll"
            ir_in.write_text(minimal_ir_text(), encoding="utf-8")
            ir_out = td / "out.ll"
            cmd = self._opt_cmd(ir_in, ir_out, passes=[], disable_output=True)
            cp = self.tc.run(cmd)
            ok = cp.returncode == 0
            err = cp.stderr or ""
            self._smoke_ok = ok
            self._smoke_error = err.strip()
            return ok, self._smoke_error or ""

    def validate_pipeline(self, pipeline: str) -> tuple[bool, str, list[str]]:
        # Unknown passes are rejected for validation, but reported to the caller.
        passes = canonicalize_pipeline_text(pipeline, max_passes=self._max_passes(), dedupe=True)
        if pipeline and not passes:
            return False, "pipeline canonicalization produced no passes", []
        resolved, unknown, _ = self.registry.resolve_passes(passes)
        if unknown:
            return False, f"unknown passes: {unknown}", unknown
        if passes and not resolved:
            return False, "no known passes after resolution", unknown
        ok, err, _ = self._validate_pipeline(resolved)
        return ok, err, unknown

    def _golden_for_benchmark(self, benchmark: BenchmarkSpec) -> tuple[str | None, str]:
        expected = self._expected_hash(benchmark)
        if expected:
            return expected, "expected"
        key = self._benchmark_key(benchmark)
        if key in self._golden_cache:
            return self._golden_cache[key], "baseline"
        return None, "missing"

    def _store_golden(self, benchmark: BenchmarkSpec, digest: str) -> None:
        key = self._benchmark_key(benchmark)
        self._golden_cache[key] = digest

    def _has_sanitizer_report(self, text: str | None) -> bool:
        if not text:
            return False
        lowered = text.lower()
        return any(pat in lowered for pat in self.correctness_sanitizer_patterns)

    def _check_correctness(
        self,
        benchmark: BenchmarkSpec,
        exe: Path,
        expected_hash: str | None,
        allow_missing_expected: bool = False,
    ) -> tuple[bool, str | None, str | None, str | None]:
        if not self.correctness_enabled:
            return True, expected_hash, None, None
        run_cfg = self._correctness_run_cfg(benchmark, sanitizer=False)
        rc, stdout, stderr = run_binary(self.tc, exe, run_cfg, capture_output=True)
        if rc != 0:
            return False, expected_hash, None, stderr
        output_hash = benchmark.output_hash(stdout)
        if expected_hash is None:
            if allow_missing_expected:
                return True, None, output_hash, None
            if self.correctness_require_golden:
                return False, None, output_hash, "missing golden output"
            return True, None, output_hash, None
        if self.correctness_compare_stdout and output_hash != expected_hash:
            return False, expected_hash, output_hash, None
        return True, expected_hash, output_hash, None

    def _sanitizer_check(
        self,
        benchmark: BenchmarkSpec,
        passes: list[str],
        ir_opt_level: str,
        codegen_opt_level: str,
        use_clang_pipeline: bool = False,
        commands: list[str] | None = None,
        command_results: list[dict[str, object]] | None = None,
    ) -> tuple[bool | None, str | None]:
        if not self.correctness_enabled or not self.correctness_sanitizers:
            return None, None
        if use_clang_pipeline:
            if passes:
                return None, "clang sanitizer pipeline does not support custom passes"
            with tempfile.TemporaryDirectory(prefix="macco_san_") as td:
                td = Path(td)
                exe = td / "a.exe"
                rc, err = self._clang_build_exe(
                    benchmark.source,
                    exe,
                    opt_level=codegen_opt_level,
                    extra_cflags=self._sanitize_flags(),
                    commands=commands,
                    command_results=command_results,
                )
                if rc != 0:
                    return None, err
                run_cfg = self._correctness_run_cfg(benchmark, sanitizer=True)
                rc, _, stderr = run_binary(self.tc, exe, run_cfg, capture_output=True)
                if rc != 0:
                    if self._has_sanitizer_report(stderr):
                        return False, stderr
                    return None, stderr
                if self.correctness_strict_sanitizer and stderr.strip():
                    return False, stderr
                if self._has_sanitizer_report(stderr):
                    return False, stderr
                return True, stderr
        with tempfile.TemporaryDirectory(prefix="macco_san_") as td:
            td = Path(td)
            ir_in = td / "input.ll"
            ir_out = td / "opt.ll"
            obj_path = td / "opt.o"
            exe = td / "a.exe"
            rc, err = self._emit_ir(
                benchmark.source,
                ir_in,
                opt_level=ir_opt_level,
                extra_cflags=self._sanitize_flags(),
                commands=commands,
                command_results=command_results,
            )
            if rc != 0:
                return None, err
            if passes:
                cmd = self._opt_cmd(ir_in, ir_out, passes, disable_output=False)
                self._record_cmd(commands, cmd)
                cp = self.tc.run(cmd)
                self._record_result(command_results, cmd, cp)
                if cp.returncode != 0:
                    return None, cp.stderr
            else:
                shutil.copyfile(ir_in, ir_out)
            rc, err = self._codegen_obj(
                ir_out,
                obj_path,
                opt_level=codegen_opt_level,
                commands=commands,
                command_results=command_results,
            )
            if rc != 0:
                return None, err
            rc, err = self._link_exe(
                obj_path,
                exe,
                extra_cflags=self._sanitize_flags(),
                commands=commands,
                command_results=command_results,
            )
            if rc != 0:
                return None, err
            run_cfg = self._correctness_run_cfg(benchmark, sanitizer=True)
            rc, _, stderr = run_binary(self.tc, exe, run_cfg, capture_output=True)
            if rc != 0:
                if self._has_sanitizer_report(stderr):
                    return False, stderr
                return None, stderr
            if self.correctness_strict_sanitizer and stderr.strip():
                return False, stderr
            if self._has_sanitizer_report(stderr):
                return False, stderr
            return True, stderr

    def eval_baseline(self, benchmark: BenchmarkSpec, opt_level: str) -> EnvOutcome:
        with tempfile.TemporaryDirectory(prefix="macco_base_") as td:
            td = Path(td)
            ir_path = td / "base.ll"
            obj_path = td / "base.o"
            exe = td / "base.exe"
            commands: list[str] = []
            command_results: list[dict[str, object]] = []

            payload = self._cache_payload("baseline", benchmark, f"-O{opt_level}", opt_level)
            expected_hash = self._expected_hash(benchmark)
            cached = self.cache.lookup(payload)
            if cached:
                cached_ok = True
                if self.correctness_enabled and expected_hash is None and self._benchmark_key(benchmark) not in self._golden_cache:
                    cached_ok = False
                if cached_ok:
                    known_hash, _ = self._golden_for_benchmark(benchmark)
                    ir_hash, ir_size = self._ir_fingerprint(cached.cache_dir / "base.ll")
                    return EnvOutcome(
                        ok=True,
                        metrics=cached.metrics,
                        pipeline=f"-O{opt_level}",
                        pipeline_source="cache",
                        cache_hit=True,
                        ir_hash=ir_hash,
                        ir_size_bytes=ir_size,
                        correctness_ok=True,
                        correctness_source="cache",
                        correctness_hash=known_hash or expected_hash,
                        commands=commands,
                        command_results=command_results,
                    )

            rc, err = self._emit_ir(
                benchmark.source,
                ir_path,
                opt_level=opt_level,
                commands=commands,
                command_results=command_results,
            )
            if rc != 0:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=err,
                    pipeline=f"-O{opt_level}",
                    failure_stage="ir_build",
                    commands=commands,
                    command_results=command_results,
                )

            use_clang_baseline = str(opt_level).lower() == "z"
            t0 = time.perf_counter()
            if use_clang_baseline:
                rc, err = self._clang_build_exe(
                    benchmark.source,
                    exe,
                    opt_level=opt_level,
                    commands=commands,
                    command_results=command_results,
                )
            else:
                rc, err = self._codegen_obj(
                    ir_path,
                    obj_path,
                    opt_level=opt_level,
                    commands=commands,
                    command_results=command_results,
                )
                if rc != 0:
                    return EnvOutcome(
                        ok=False,
                        metrics=None,
                        stderr=err,
                        pipeline=f"-O{opt_level}",
                        failure_stage="codegen",
                        commands=commands,
                        command_results=command_results,
                    )
                rc, err = self._link_exe(obj_path, exe, commands=commands, command_results=command_results)
            compile_ms = (time.perf_counter() - t0) * 1000.0
            if rc != 0:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=err,
                    pipeline=f"-O{opt_level}",
                    failure_stage="codegen",
                    commands=commands,
                    command_results=command_results,
                )

            ir_text = ir_path.read_text(encoding="utf-8", errors="ignore")
            corr_ok, corr_expected, corr_output, corr_err = self._check_correctness(
                benchmark, exe, expected_hash, allow_missing_expected=expected_hash is None
            )
            if not corr_ok:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=corr_err or "",
                    pipeline=f"-O{opt_level}",
                    correctness_ok=False,
                    correctness_source="expected" if expected_hash else "baseline",
                    correctness_hash=corr_expected,
                    correctness_output_hash=corr_output,
                    correctness_stderr=corr_err,
                    failure_stage="run",
                    commands=commands,
                    command_results=command_results,
                )
            if expected_hash is None and corr_output:
                self._store_golden(benchmark, corr_output)
                corr_source = "baseline"
                corr_hash = corr_output
            else:
                corr_source = "expected"
                corr_hash = expected_hash

            san_ok, san_err = self._sanitizer_check(
                benchmark,
                passes=[],
                ir_opt_level=opt_level,
                codegen_opt_level=opt_level,
                use_clang_pipeline=use_clang_baseline,
                commands=commands,
                command_results=command_results,
            )
            if san_ok is False:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=san_err or "",
                    pipeline=f"-O{opt_level}",
                    correctness_ok=True,
                    correctness_source=corr_source,
                    correctness_hash=corr_hash,
                    correctness_output_hash=corr_output,
                    sanitizer_ok=False,
                    sanitizer_stderr=san_err,
                    failure_stage="run",
                    commands=commands,
                    command_results=command_results,
                )

            run_cfg = self._runtime_run_cfg(benchmark)
            runtime = measure_binary(
                self.tc,
                exe,
                runs=self.runs,
                warmup=self.warmup,
                run_cfg=run_cfg,
                ci_alpha=self.ci_alpha,
                ci_samples=self.ci_samples,
                seed=self.runtime_seed,
            )
            if not runtime.ok:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=runtime.stderr,
                    pipeline=f"-O{opt_level}",
                    correctness_ok=True,
                    correctness_source=corr_source,
                    correctness_hash=corr_hash,
                    correctness_output_hash=corr_output,
                    sanitizer_ok=san_ok,
                    sanitizer_stderr=san_err,
                    failure_stage="run",
                    commands=commands,
                    command_results=command_results,
                )
            size = file_size(exe)
            asm_path = None
            if self.tc.llvm_mca:
                asm_path = td / "base.s"
                if use_clang_baseline:
                    self._clang_emit_asm(
                        benchmark.source,
                        asm_path,
                        opt_level=opt_level,
                        commands=commands,
                        command_results=command_results,
                    )
                else:
                    self._emit_asm(
                        ir_path,
                        asm_path,
                        opt_level=opt_level,
                        commands=commands,
                        command_results=command_results,
                    )
            reg, reg_src = reg_pressure_metric(self.tc, ir_text, asm_path=asm_path, allow_proxy=self.allow_proxy)
            vec, vec_src = vectorization_metric(
                self.tc,
                ir_text,
                ir_path,
                self._vectorization_passes(),
                pass_kinds=self.registry.pass_kinds,
                allow_proxy=self.allow_proxy,
            )

            metrics = MeasureResult(
                runtime_ms=runtime.median_ms,
                runtime_std_ms=runtime.std_ms,
                runtime_ci_low=runtime.ci_low,
                runtime_ci_high=runtime.ci_high,
                runtime_samples=runtime.samples_ms,
                code_size_bytes=size,
                reg_pressure=reg,
                reg_source=reg_src,
                vec_score=vec,
                vec_source=vec_src,
                compile_ms=compile_ms,
            )
            ir_hash, ir_size = self._ir_fingerprint(ir_path)
            artifacts = {ir_path.name: ir_path, obj_path.name: obj_path, exe.name: exe}
            if asm_path:
                artifacts[asm_path.name] = asm_path
            self.cache.store(payload, metrics, artifacts=artifacts)
            return EnvOutcome(
                ok=True,
                metrics=metrics,
                pipeline=f"-O{opt_level}",
                pipeline_source="clang",
                ir_hash=ir_hash,
                ir_size_bytes=ir_size,
                correctness_ok=True,
                correctness_source=corr_source,
                correctness_hash=corr_hash,
                correctness_output_hash=corr_output,
                sanitizer_ok=san_ok,
                sanitizer_stderr=san_err,
                commands=commands,
                command_results=command_results,
            )

    def eval_pipeline(self, benchmark: BenchmarkSpec, passes: list[str]) -> EnvOutcome:
        commands: list[str] = []
        command_results: list[dict[str, object]] = []
        passes = canonicalize_passes(passes, max_passes=self._max_passes(), dedupe=True)
        resolved, unknown, remap = self.registry.resolve_passes(passes)
        unknown_passes = unknown or None
        pass_remap = remap or None
        if unknown:
            err = f"unknown passes: {unknown}"
            return EnvOutcome(
                ok=False,
                metrics=None,
                stderr=err,
                pipeline="",
                invalid_pipeline=True,
                unknown_passes=unknown_passes,
                pass_remap=pass_remap,
                validation_ok=False,
                validation_error=err,
                validation_command=None,
                failure_reason="validation",
                failure_stage="opt",
                failure_command=None,
                pipeline_source="validation",
                commands=commands,
                command_results=command_results,
            )
        if passes and not resolved:
            err = f"unknown passes: {unknown}"
            return EnvOutcome(
                ok=False,
                metrics=None,
                stderr=err,
                pipeline="",
                invalid_pipeline=True,
                unknown_passes=unknown_passes,
                pass_remap=pass_remap,
                validation_ok=False,
                validation_error=err,
                validation_command=None,
                failure_reason="validation",
                failure_stage="opt",
                failure_command=None,
                pipeline_source="validation",
                commands=commands,
                command_results=command_results,
            )
        passes = resolved

        pipe = build_typed_pipeline(passes, pass_kinds=self.registry.pass_kinds)
        valid, err, validation_cmd = self._validate_pipeline(passes, commands=commands, command_results=command_results)
        if not valid:
            return EnvOutcome(
                ok=False,
                metrics=None,
                stderr=err,
                pipeline=pipe,
                invalid_pipeline=True,
                unknown_passes=unknown_passes,
                pass_remap=pass_remap,
                validation_ok=False,
                validation_error=err,
                validation_command=validation_cmd,
                failure_reason="validation",
                failure_stage="opt",
                failure_command=validation_cmd,
                pipeline_source="validation",
                commands=commands,
                command_results=command_results,
            )

        with tempfile.TemporaryDirectory(prefix="macco_") as td:
            td = Path(td)
            if self.keep_artifacts and self.runlog is not None:
                td = self.runlog.out_dir / f"artifacts_{benchmark.source.stem}"
                td.mkdir(parents=True, exist_ok=True)

            ir_in = td / "input.ll"
            ir_out = td / "opt.ll"
            obj_path = td / "opt.o"
            exe = td / "a.exe"

            payload = self._cache_payload("pipeline", benchmark, pipe, self.candidate_opt_level)
            cached = self.cache.lookup(payload)
            if cached:
                expected_hash, source = self._golden_for_benchmark(benchmark)
                ir_hash, ir_size = self._ir_fingerprint(cached.cache_dir / "opt.ll")
                return EnvOutcome(
                    ok=True,
                    metrics=cached.metrics,
                    pipeline=pipe,
                    pipeline_source="cache",
                    cache_hit=True,
                    ir_hash=ir_hash,
                    ir_size_bytes=ir_size,
                    correctness_ok=True,
                    correctness_source="cache",
                    correctness_hash=expected_hash,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    commands=commands,
                    command_results=command_results,
                )

            rc, err = self._emit_ir(
                benchmark.source,
                ir_in,
                opt_level=self.candidate_opt_level,
                commands=commands,
                command_results=command_results,
            )
            if rc != 0:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=err,
                    pipeline=pipe,
                    pipeline_source="clang",
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="clang",
                    failure_stage="ir_build",
                    failure_command=self._last_command(commands),
                    commands=commands,
                    command_results=command_results,
                )

            pipeline_source = "opt"
            t0 = time.perf_counter()
            if passes:
                cmd = self._opt_cmd(ir_in, ir_out, passes, disable_output=False)
                self._record_cmd(commands, cmd)
                cp = self.tc.run(cmd)
                self._record_result(command_results, cmd, cp)
                if cp.returncode != 0:
                    return EnvOutcome(
                        ok=False,
                        metrics=None,
                        stderr=cp.stderr,
                        pipeline=pipe,
                        invalid_pipeline=True,
                        pipeline_source="opt",
                        unknown_passes=unknown_passes,
                        pass_remap=pass_remap,
                        validation_ok=True,
                        validation_error="",
                        validation_command=validation_cmd,
                        failure_reason="opt",
                        failure_stage="opt",
                        failure_command=self._last_command(commands),
                        commands=commands,
                        command_results=command_results,
                    )
            else:
                # No passes: copy input IR.
                shutil.copyfile(ir_in, ir_out)
            ir_hash, ir_size = self._ir_fingerprint(ir_out)
            rc, err = self._codegen_obj(
                ir_out,
                obj_path,
                opt_level=self.codegen_opt_level,
                commands=commands,
                command_results=command_results,
            )
            if rc != 0:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=err,
                    pipeline=pipe,
                    pipeline_source=pipeline_source,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="llc",
                    failure_stage="codegen",
                    failure_command=self._last_command(commands),
                    commands=commands,
                    command_results=command_results,
                )
            rc, err = self._link_exe(obj_path, exe, commands=commands, command_results=command_results)
            compile_ms = (time.perf_counter() - t0) * 1000.0
            if rc != 0:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=err,
                    pipeline=pipe,
                    pipeline_source=pipeline_source,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="link",
                    failure_stage="codegen",
                    failure_command=self._last_command(commands),
                    commands=commands,
                    command_results=command_results,
                )

            ir_text = ir_out.read_text(encoding="utf-8", errors="ignore")
            expected_hash, corr_source = self._golden_for_benchmark(benchmark)
            allow_missing = expected_hash is None and not self.correctness_require_golden
            corr_ok, corr_expected, corr_output, corr_err = self._check_correctness(
                benchmark, exe, expected_hash, allow_missing_expected=allow_missing
            )
            if not corr_ok:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=corr_err or "",
                    pipeline=pipe,
                    pipeline_source=pipeline_source,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    correctness_ok=False,
                    correctness_source=corr_source,
                    correctness_hash=corr_expected,
                    correctness_output_hash=corr_output,
                    correctness_stderr=corr_err,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="correctness",
                    failure_stage="run",
                    failure_command=None,
                    commands=commands,
                    command_results=command_results,
                )

            san_ok, san_err = self._sanitizer_check(
                benchmark,
                passes=passes,
                ir_opt_level=self.candidate_opt_level,
                codegen_opt_level=self.codegen_opt_level,
                commands=commands,
                command_results=command_results,
            )
            if san_ok is False:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=san_err or "",
                    pipeline=pipe,
                    pipeline_source=pipeline_source,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    correctness_ok=True,
                    correctness_source=corr_source,
                    correctness_hash=corr_expected,
                    correctness_output_hash=corr_output,
                    sanitizer_ok=False,
                    sanitizer_stderr=san_err,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="sanitizer",
                    failure_stage="run",
                    failure_command=None,
                    commands=commands,
                    command_results=command_results,
                )

            run_cfg = self._runtime_run_cfg(benchmark)
            runtime = measure_binary(
                self.tc,
                exe,
                runs=self.runs,
                warmup=self.warmup,
                run_cfg=run_cfg,
                ci_alpha=self.ci_alpha,
                ci_samples=self.ci_samples,
                seed=self.runtime_seed,
            )
            if not runtime.ok:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=runtime.stderr,
                    pipeline=pipe,
                    pipeline_source=pipeline_source,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    correctness_ok=True,
                    correctness_source=corr_source,
                    correctness_hash=corr_expected,
                    correctness_output_hash=corr_output,
                    sanitizer_ok=san_ok,
                    sanitizer_stderr=san_err,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="runtime",
                    failure_stage="run",
                    failure_command=None,
                    commands=commands,
                    command_results=command_results,
                )
            size = file_size(exe)
            asm_path = None
            if self.tc.llvm_mca:
                asm_path = td / "opt.s"
                self._emit_asm(
                    ir_out,
                    asm_path,
                    opt_level=self.codegen_opt_level,
                    commands=commands,
                    command_results=command_results,
                )
            reg, reg_src = reg_pressure_metric(self.tc, ir_text, asm_path=asm_path, allow_proxy=self.allow_proxy)
            vec, vec_src = vectorization_metric(
                self.tc,
                ir_text,
                ir_out,
                self._vectorization_passes(),
                pass_kinds=self.registry.pass_kinds,
                allow_proxy=self.allow_proxy,
            )

            metrics = MeasureResult(
                runtime_ms=runtime.median_ms,
                runtime_std_ms=runtime.std_ms,
                runtime_ci_low=runtime.ci_low,
                runtime_ci_high=runtime.ci_high,
                runtime_samples=runtime.samples_ms,
                code_size_bytes=size,
                reg_pressure=reg,
                reg_source=reg_src,
                vec_score=vec,
                vec_source=vec_src,
                compile_ms=compile_ms,
            )
            artifacts = {ir_in.name: ir_in, ir_out.name: ir_out, obj_path.name: obj_path, exe.name: exe}
            if asm_path:
                artifacts[asm_path.name] = asm_path
            self.cache.store(payload, metrics, artifacts=artifacts)
            return EnvOutcome(
                ok=True,
                metrics=metrics,
                pipeline=pipe,
                stderr="",
                pipeline_source=pipeline_source,
                unknown_passes=unknown_passes,
                pass_remap=pass_remap,
                ir_hash=ir_hash,
                ir_size_bytes=ir_size,
                correctness_ok=True,
                correctness_source=corr_source,
                correctness_hash=corr_expected,
                correctness_output_hash=corr_output,
                sanitizer_ok=san_ok,
                sanitizer_stderr=san_err,
                validation_ok=True,
                validation_error="",
                validation_command=validation_cmd,
                commands=commands,
                command_results=command_results,
            )

    def eval_pipeline_string(
        self,
        benchmark: BenchmarkSpec,
        pipeline: str,
        pipeline_source: str = "custom",
        ir_opt_level: str | None = None,
    ) -> EnvOutcome:
        commands: list[str] = []
        command_results: list[dict[str, object]] = []
        raw = pipeline.strip()
        passes = canonicalize_pipeline_text(raw, max_passes=self._max_passes(), dedupe=True)
        if raw and not passes:
            return EnvOutcome(
                ok=False,
                metrics=None,
                stderr="pipeline canonicalization produced no passes",
                pipeline="",
                invalid_pipeline=True,
                validation_ok=False,
                validation_error="pipeline canonicalization produced no passes",
                validation_command=None,
                failure_reason="validation",
                failure_stage="opt",
                failure_command=None,
                pipeline_source="validation",
                commands=commands,
                command_results=command_results,
            )
        resolved, unknown, remap = self.registry.resolve_passes(passes)
        unknown_passes = unknown or None
        pass_remap = remap or None
        if passes and not resolved:
            err = f"unknown passes: {unknown}"
            return EnvOutcome(
                ok=False,
                metrics=None,
                stderr=err,
                pipeline="",
                invalid_pipeline=True,
                unknown_passes=unknown_passes,
                pass_remap=pass_remap,
                validation_ok=False,
                validation_error=err,
                validation_command=None,
                failure_reason="validation",
                failure_stage="opt",
                failure_command=None,
                pipeline_source="validation",
                commands=commands,
                command_results=command_results,
            )
        passes = resolved
        pipe = build_typed_pipeline(passes, pass_kinds=self.registry.pass_kinds)
        ir_level = _normalize_opt_level(ir_opt_level) if ir_opt_level is not None else self.candidate_opt_level
        valid, err, validation_cmd = self._validate_pipeline(passes, commands=commands, command_results=command_results)
        if not valid:
            return EnvOutcome(
                ok=False,
                metrics=None,
                stderr=err,
                pipeline=pipe,
                invalid_pipeline=True,
                unknown_passes=unknown_passes,
                pass_remap=pass_remap,
                validation_ok=False,
                validation_error=err,
                validation_command=validation_cmd,
                failure_reason="validation",
                failure_stage="opt",
                failure_command=validation_cmd,
                pipeline_source="validation",
                commands=commands,
                command_results=command_results,
            )

        with tempfile.TemporaryDirectory(prefix="macco_pipe_") as td:
            td = Path(td)
            if self.keep_artifacts and self.runlog is not None:
                td = self.runlog.out_dir / f"artifacts_{benchmark.source.stem}"
                td.mkdir(parents=True, exist_ok=True)

            ir_in = td / "input.ll"
            ir_out = td / "opt.ll"
            obj_path = td / "opt.o"
            exe = td / "a.exe"

            payload = self._cache_payload("pipeline", benchmark, pipe, ir_level)
            cached = self.cache.lookup(payload)
            if cached:
                expected_hash, _ = self._golden_for_benchmark(benchmark)
                ir_hash, ir_size = self._ir_fingerprint(cached.cache_dir / "opt.ll")
                return EnvOutcome(
                    ok=True,
                    metrics=cached.metrics,
                    pipeline=pipe,
                    pipeline_source="cache",
                    cache_hit=True,
                    ir_hash=ir_hash,
                    ir_size_bytes=ir_size,
                    correctness_ok=True,
                    correctness_source="cache",
                    correctness_hash=expected_hash,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    commands=commands,
                    command_results=command_results,
                )

            rc, err = self._emit_ir(
                benchmark.source,
                ir_in,
                opt_level=ir_level,
                commands=commands,
                command_results=command_results,
            )
            if rc != 0:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=err,
                    pipeline=pipe,
                    pipeline_source="clang",
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="clang",
                    failure_stage="ir_build",
                    failure_command=self._last_command(commands),
                    commands=commands,
                    command_results=command_results,
                )

            t0 = time.perf_counter()
            if passes:
                cmd = self._opt_cmd(ir_in, ir_out, passes, disable_output=False)
                self._record_cmd(commands, cmd)
                cp = self.tc.run(cmd)
                self._record_result(command_results, cmd, cp)
                if cp.returncode != 0:
                    return EnvOutcome(
                        ok=False,
                        metrics=None,
                        stderr=cp.stderr,
                        pipeline=pipe,
                        invalid_pipeline=True,
                        pipeline_source="opt",
                        unknown_passes=unknown_passes,
                        pass_remap=pass_remap,
                        validation_ok=True,
                        validation_error="",
                        validation_command=validation_cmd,
                        failure_reason="opt",
                        failure_stage="opt",
                        failure_command=self._last_command(commands),
                        commands=commands,
                        command_results=command_results,
                    )
            else:
                shutil.copyfile(ir_in, ir_out)

            ir_hash, ir_size = self._ir_fingerprint(ir_out)
            rc, err = self._codegen_obj(
                ir_out,
                obj_path,
                opt_level=self.codegen_opt_level,
                commands=commands,
                command_results=command_results,
            )
            if rc != 0:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=err,
                    pipeline=pipe,
                    pipeline_source=pipeline_source,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="llc",
                    failure_stage="codegen",
                    failure_command=self._last_command(commands),
                    commands=commands,
                    command_results=command_results,
                )
            rc, err = self._link_exe(obj_path, exe, commands=commands, command_results=command_results)
            compile_ms = (time.perf_counter() - t0) * 1000.0
            if rc != 0:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=err,
                    pipeline=pipe,
                    pipeline_source=pipeline_source,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="link",
                    failure_stage="codegen",
                    failure_command=self._last_command(commands),
                    commands=commands,
                    command_results=command_results,
                )

            ir_text = ir_out.read_text(encoding="utf-8", errors="ignore")
            expected_hash, corr_source = self._golden_for_benchmark(benchmark)
            allow_missing = expected_hash is None and not self.correctness_require_golden
            corr_ok, corr_expected, corr_output, corr_err = self._check_correctness(
                benchmark, exe, expected_hash, allow_missing_expected=allow_missing
            )
            if not corr_ok:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=corr_err or "",
                    pipeline=pipe,
                    pipeline_source=pipeline_source,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    correctness_ok=False,
                    correctness_source=corr_source,
                    correctness_hash=corr_expected,
                    correctness_output_hash=corr_output,
                    correctness_stderr=corr_err,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="correctness",
                    failure_stage="run",
                    failure_command=None,
                    commands=commands,
                    command_results=command_results,
                )

            san_ok, san_err = self._sanitizer_check(
                benchmark,
                passes=passes,
                ir_opt_level=ir_level,
                codegen_opt_level=self.codegen_opt_level,
                commands=commands,
                command_results=command_results,
            )
            if san_ok is False:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=san_err or "",
                    pipeline=pipe,
                    pipeline_source=pipeline_source,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    correctness_ok=True,
                    correctness_source=corr_source,
                    correctness_hash=corr_expected,
                    correctness_output_hash=corr_output,
                    sanitizer_ok=False,
                    sanitizer_stderr=san_err,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="sanitizer",
                    failure_stage="run",
                    failure_command=None,
                    commands=commands,
                    command_results=command_results,
                )

            run_cfg = self._runtime_run_cfg(benchmark)
            runtime = measure_binary(
                self.tc,
                exe,
                runs=self.runs,
                warmup=self.warmup,
                run_cfg=run_cfg,
                ci_alpha=self.ci_alpha,
                ci_samples=self.ci_samples,
                seed=self.runtime_seed,
            )
            if not runtime.ok:
                return EnvOutcome(
                    ok=False,
                    metrics=None,
                    stderr=runtime.stderr,
                    pipeline=pipe,
                    pipeline_source=pipeline_source,
                    unknown_passes=unknown_passes,
                    pass_remap=pass_remap,
                    correctness_ok=True,
                    correctness_source=corr_source,
                    correctness_hash=corr_expected,
                    correctness_output_hash=corr_output,
                    sanitizer_ok=san_ok,
                    sanitizer_stderr=san_err,
                    validation_ok=True,
                    validation_error="",
                    validation_command=validation_cmd,
                    failure_reason="runtime",
                    failure_stage="run",
                    failure_command=None,
                    commands=commands,
                    command_results=command_results,
                )

            size = file_size(exe)
            asm_path = None
            if self.tc.llvm_mca:
                asm_path = td / "opt.s"
                self._emit_asm(
                    ir_out,
                    asm_path,
                    opt_level=self.codegen_opt_level,
                    commands=commands,
                    command_results=command_results,
                )
            reg, reg_src = reg_pressure_metric(self.tc, ir_text, asm_path=asm_path, allow_proxy=self.allow_proxy)
            vec, vec_src = vectorization_metric(
                self.tc,
                ir_text,
                ir_out,
                self._vectorization_passes(),
                pass_kinds=self.registry.pass_kinds,
                allow_proxy=self.allow_proxy,
            )

            metrics = MeasureResult(
                runtime_ms=runtime.median_ms,
                runtime_std_ms=runtime.std_ms,
                runtime_ci_low=runtime.ci_low,
                runtime_ci_high=runtime.ci_high,
                runtime_samples=runtime.samples_ms,
                code_size_bytes=size,
                reg_pressure=reg,
                reg_source=reg_src,
                vec_score=vec,
                vec_source=vec_src,
                compile_ms=compile_ms,
            )
            artifacts = {ir_in.name: ir_in, ir_out.name: ir_out, obj_path.name: obj_path, exe.name: exe}
            if asm_path:
                artifacts[asm_path.name] = asm_path
            self.cache.store(payload, metrics, artifacts=artifacts)
            return EnvOutcome(
                ok=True,
                metrics=metrics,
                pipeline=pipe,
                stderr="",
                pipeline_source=pipeline_source,
                unknown_passes=unknown_passes,
                pass_remap=pass_remap,
                ir_hash=ir_hash,
                ir_size_bytes=ir_size,
                correctness_ok=True,
                correctness_source=corr_source,
                correctness_hash=corr_expected,
                correctness_output_hash=corr_output,
                sanitizer_ok=san_ok,
                sanitizer_stderr=san_err,
                validation_ok=True,
                validation_error="",
                validation_command=validation_cmd,
                commands=commands,
                command_results=command_results,
            )
