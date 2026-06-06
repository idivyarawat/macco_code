from __future__ import annotations

from pathlib import Path
import subprocess

from macco.llvm.env import LLVMOptEnv
from macco.llvm.passes import build_npm_pipeline, build_opt_pipeline, validate_pipeline_structure
from macco.llvm.toolchain import LLVMToolchain, build_opt_command


def test_build_opt_command_formats_pipeline() -> None:
    passes = ["instcombine", "gvn", "instcombine"]
    pass_kinds = {"instcombine": "function", "gvn": "function"}
    cmd = build_opt_command(
        opt="opt",
        ir_in=Path("in.ll"),
        ir_out=Path("out.ll"),
        passes=passes,
        extra_opt_flags=None,
        verify=False,
        disable_output=False,
        pass_kinds=pass_kinds,
        use_newpm=True,
    )
    expected = "function(instcombine,gvn)"
    passes_arg = next(arg for arg in cmd if arg.startswith("-passes="))
    assert passes_arg.split("=", 1)[1] == expected


def test_build_npm_pipeline_simple() -> None:
    passes = ["instcombine", "simplifycfg", "sroa"]
    assert build_npm_pipeline(passes) == "instcombine,simplifycfg,sroa"


def test_build_opt_pipeline_simple() -> None:
    passes = ["instcombine", "simplifycfg"]
    assert build_opt_pipeline(passes) == "instcombine,simplifycfg"


def test_build_opt_pipeline_function_scope() -> None:
    passes = ["instcombine", "simplifycfg"]
    assert build_opt_pipeline(passes, scope="function") == "function(instcombine,simplifycfg)"


def test_build_opt_pipeline_has_no_whitespace() -> None:
    passes = ["instcombine", "simplifycfg", "sroa"]
    pipeline = build_opt_pipeline(passes)
    assert pipeline == pipeline.strip()
    assert " " not in pipeline


def test_validate_pipeline_uses_opt_argv_windows(monkeypatch, tmp_path: Path) -> None:
    calls: list[list[str]] = []

    def fake_run(self, cmd, **kwargs):
        calls.append([str(x) for x in cmd])
        if "--version" in cmd:
            return subprocess.CompletedProcess(cmd, 0, stdout="LLVM version 21.1.0", stderr="")
        if "--print-passes" in cmd:
            output = "Function passes:\n  instcombine\n  simplifycfg\n"
            return subprocess.CompletedProcess(cmd, 0, stdout=output, stderr="")
        return subprocess.CompletedProcess(cmd, 0, stdout="", stderr="")

    monkeypatch.setattr(LLVMToolchain, "run", fake_run)

    cfg = {
        "llvm": {
            "clang": "LLVM Clang.exe",
            "opt": "LLVM Opt.exe",
            "llc": "LLVM Llc.exe",
            "llvm_mca": None,
            "llvm_config": None,
            "timeout_s": 5,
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
        "runtime": {"runs": 1, "warmup_runs": 0, "ci_alpha": 0.05, "ci_samples": 10, "seed": 1},
        "correctness": {"enabled": False, "compare_stdout": True, "require_golden": True, "timeout_s": 1},
        "search": {"max_passes": 24, "seed": 1},
        "objectives": {"allow_proxy": True},
    }

    env = LLVMOptEnv(cfg)
    ok, err, _ = env._validate_pipeline(["instcombine", "simplifycfg"])
    assert ok, err

    opt_calls = [cmd for cmd in calls if cmd and cmd[0] == "LLVM Opt.exe" and any(a.startswith("-passes=") for a in cmd)]
    assert opt_calls
    argv = opt_calls[-1]
    passes_arg = next(arg for arg in argv if arg.startswith("-passes="))
    pipeline = passes_arg.split("=", 1)[1]
    assert "instcombine" in pipeline
    assert "simplifycfg" in pipeline
    assert "verify" in pipeline
    assert not any(arg.startswith("-instcombine") for arg in argv)


def test_build_opt_command_does_not_use_legacy_flags() -> None:
    cmd = build_opt_command(
        opt="opt",
        ir_in=Path("in.ll"),
        ir_out=Path("out.ll"),
        passes=["dse", "instcombine"],
        disable_output=True,
        extra_opt_flags=None,
        verify=True,
        pass_kinds=None,
        use_newpm=False,
    )
    assert any(arg.startswith("-passes=") for arg in cmd)
    assert not any(arg.startswith("-dse") or arg.startswith("-instcombine") for arg in cmd)
    passes_arg = next(arg for arg in cmd if arg.startswith("-passes="))
    assert "verify" in passes_arg.split("=", 1)[1]
    assert "-verify" not in cmd
