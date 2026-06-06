from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
from pathlib import Path

try:
    import yaml  # type: ignore
except Exception:
    yaml = None


def _as_posix(path: str | None) -> str | None:
    if not path:
        return None
    return Path(path).as_posix()


def _tool_from_env(name: str) -> str | None:
    override = os.environ.get(name.upper())
    if override:
        return override
    return None


def _resolve_tool(tool: str) -> str | None:
    from shutil import which

    if tool:
        if os.path.sep in tool or (os.path.altsep and os.path.altsep in tool):
            return tool if Path(tool).exists() else None
        return which(tool)
    return None


def _parse_llvm_block(cfg_path: Path) -> dict[str, str]:
    try:
        lines = cfg_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    except Exception:
        return {}
    in_llvm = False
    base_indent = 0
    out: dict[str, str] = {}
    for line in lines:
        stripped = line.strip()
        if not stripped or stripped.startswith("#"):
            continue
        if not in_llvm:
            if stripped == "llvm:":
                in_llvm = True
                base_indent = len(line) - len(line.lstrip())
            continue
        indent = len(line) - len(line.lstrip())
        if indent <= base_indent:
            in_llvm = False
            if stripped == "llvm:":
                in_llvm = True
                base_indent = len(line) - len(line.lstrip())
            continue
        match = re.match(r"^\s*([A-Za-z_][\w-]*)\s*:\s*(.+?)\s*$", line)
        if not match:
            continue
        key, value = match.groups()
        value = value.strip()
        if not value:
            continue
        if value.startswith(("'", '"')) and value.endswith(("'", '"')) and len(value) >= 2:
            value = value[1:-1]
        else:
            if " #" in value:
                value = value.split(" #", 1)[0].strip()
        if value.lower() in {"null", "none", "~"}:
            continue
        if os.name == "nt":
            value = value.replace("\\\\", "\\")
        out[key] = value
    return out


def _read_config_toolchain(cfg_path: Path | None) -> dict[str, str | None]:
    if not cfg_path or not cfg_path.exists():
        return {}
    if yaml is not None:
        try:
            data = yaml.safe_load(cfg_path.read_text(encoding="utf-8", errors="ignore")) or {}
            llvm_cfg = data.get("llvm") or {}
            return {k: llvm_cfg.get(k) for k in ("clang", "opt", "llc", "llvm_mca")}
        except Exception:
            return {}
    return _parse_llvm_block(cfg_path)


def _resolve_toolchain(cfg_path: Path | None = None) -> dict:
    llvm_bin = os.environ.get("LLVM_BIN")
    ext = ".exe" if os.name == "nt" else ""
    if llvm_bin:
        clang = str(Path(llvm_bin) / f"clang{ext}")
        opt = str(Path(llvm_bin) / f"opt{ext}")
        llc = str(Path(llvm_bin) / f"llc{ext}")
        llvm_mca = str(Path(llvm_bin) / f"llvm-mca{ext}")
    else:
        cfg_tools = _read_config_toolchain(cfg_path)
        clang = _tool_from_env("clang") or cfg_tools.get("clang") or "clang"
        opt = _tool_from_env("opt") or cfg_tools.get("opt") or "opt"
        llc = _tool_from_env("llc") or cfg_tools.get("llc") or "llc"
        llvm_mca = _tool_from_env("llvm_mca") or cfg_tools.get("llvm_mca") or ""

    clang = _resolve_tool(clang)
    opt = _resolve_tool(opt)
    llc = _resolve_tool(llc)
    llvm_mca = _resolve_tool(llvm_mca) if llvm_mca else ""

    return {
        "clang": _as_posix(clang),
        "opt": _as_posix(opt),
        "llc": _as_posix(llc),
        "llvm_mca": _as_posix(llvm_mca) if llvm_mca else "",
    }


def _write_smoke_benchmark(smoke_dir: Path) -> Path:
    smoke_dir.mkdir(parents=True, exist_ok=True)
    src = smoke_dir / "hello.c"
    src.write_text(
        "#include <stdio.h>\nint main(void) { printf(\"42\\n\"); return 0; }\n",
        encoding="utf-8",
    )
    manifest = smoke_dir / "manifest.jsonl"
    manifest.write_text(
        "{\"name\": \"hello\", \"suite\": \"smoke\", \"source\": \"hello.c\", \"expected_stdout\": \"42\\n\"}\n",
        encoding="utf-8",
    )
    return manifest


def _write_config(cfg_path: Path, toolchain: dict, manifest: Path) -> None:
    clang = toolchain.get("clang") or "clang"
    opt = toolchain.get("opt") or "opt"
    llc = toolchain.get("llc") or "llc"
    llvm_mca = toolchain.get("llvm_mca") or ""
    registry_rel = Path("pass_registry") / "passes_windows_safe.json"
    registry_path = cfg_path.parent / registry_rel
    registry_line = f"  pass_registry: '{registry_rel.as_posix()}'\n" if registry_path.exists() else ""
    cfg_text = f"""\
llvm:
  clang: '{clang}'
  opt: '{opt}'
  llc: '{llc}'
  llvm_mca: '{llvm_mca}'
  llvm_config: ''
  pass_manager: "new"
  require_version_match: true
  timeout_s: 30
  runs: 3
  warmup_runs: 1
  baseline_opt_level: "O0"
  baseline_levels: ["O0"]
  candidate_opt_level: "O0"
  codegen_opt_level: "O0"
{registry_line}  pass_registry_dir: "runs/pass_registry"
  pass_denylist: []
  pass_denylist_windows:
    - "dfsan"
    - "msan*"
    - "tsan*"
    - "nsan*"
    - "rtsan*"
    - "tysan*"
    - "dxil-*"
    - "ir2vec-*"
    - "ir-similarity"
    - "da"
    - "attributor*"
    - "memprof*"
    - "ctx-instr-*"
    - "openmp-opt*"
    - "hipstdpar-*"
    - "fatlto-*"
    - "machine-*"
    - "regalloc-*"
    - "live-*"
    - "virtregmap"
    - "post-ra*"
    - "postra-*"
    - "prolog-epilog"
    - "two-address*"
    - "patchable-*"
    - "gisel-*"
    - "edge-bundles"
  cache_enabled: false
  cache_dir: "runs/cache"
  cache_save_artifacts: false
  base_cflags: []
  target_cpu: ""
  target_triple: ""
  verify: true
  keep_artifacts: false
benchmarks:
  manifest: '{manifest.as_posix()}'
  min_count: 1
  min_suites: 1
  split:
    mode: "none"
runtime:
  runs: 3
  warmup_runs: 1
  ci_alpha: 0.05
  ci_samples: 200
  affinity: []
  timeout_s: 2
  seed: 1
correctness:
  enabled: true
  compare_stdout: true
  require_golden: true
  timeout_s: 2
  sanitizers: []
  strict_sanitizer: false
  sanitizer_env: {{}}
  sanitizer_fail_patterns:
    - "error: addresssanitizer"
search:
  min_passes: 2
  max_passes: 8
  pass_allowlist:
    - "aggressive-instcombine"
    - "instsimplify"
    - "mem2reg"
    - "sccp"
    - "adce"
    - "dce"
    - "reassociate"
    - "early-cse"
    - "gvn-hoist"
    - "gvn-sink"
  pass_denylist:
    - "tsan"
    - "rtsan"
    - "sanmd"
    - "dfsan"
    - "nsan"
    - "tysan"
  candidate_pool: 1
  dialogue_rounds: 1
  fail_fast: true
  temperature: 0.0
  seed: 1
  proposal_sources: ["policy"]
  active_agents: ["AgentA_Runtime"]
  retrieval_pool: 50
  retrieval_mutate: false
  mutation_rate: 0.1
  archive_size: 100
  archive_similarity_weight: 0.3
  enable_critiques: false
  critique_edits: false
  max_edits: 0
  track_edit_success: false
  eval_original: false
  iterative_refine: false
  refine_rounds: 0
  selection_method: "nsga2_tchebycheff"
  normalize_method: "robust"
  normalize_scope: "benchmark"
  normalize_history: 50
  hypervolume_samples: 200
  policy_lr: 0.05
  constraints: {{}}
objectives:
  runtime_weight: 1.0
  size_weight: 0.0
  reg_weight: 0.0
  vec_weight: 0.0
  compile_weight: 0.0
  allow_proxy: true
rl:
  enabled: false
logging:
  out_dir: "runs"
  save_artifacts: false
  schema_version: v3
"""
    cfg_path.write_text(cfg_text, encoding="utf-8")


def _latest_run_dir(runs_dir: Path) -> Path | None:
    candidates = [p for p in runs_dir.glob("run_*") if p.is_dir()]
    if not candidates:
        return None
    candidates.sort(key=lambda p: p.stat().st_mtime, reverse=True)
    return candidates[0]


def _parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Run a minimal smoke evaluation.")
    parser.add_argument(
        "--config",
        default="",
        help="Optional config path for LLVM tool discovery.",
    )
    return parser.parse_args()


def main() -> int:
    root = Path(__file__).resolve().parents[1]
    args = _parse_args()
    cfg_path = Path(args.config) if args.config else (root / "configs" / "default.yaml")
    if not cfg_path.exists():
        cfg_path = None
    toolchain = _resolve_toolchain(cfg_path)
    missing = [k for k in ("clang", "opt", "llc") if not toolchain.get(k)]
    if missing:
        hint = f" or configure llvm.* in {cfg_path}" if cfg_path else ""
        print(
            f"Missing LLVM tools: {missing}. Set LLVM_BIN or CLANG/OPT/LLC env vars{hint}.",
            file=sys.stderr,
        )
        return 2

    smoke_dir = root / "benchmarks" / "smoke"
    manifest = _write_smoke_benchmark(smoke_dir)

    cfg_path = root / "runs" / "smoke_config.yaml"
    cfg_path.parent.mkdir(parents=True, exist_ok=True)
    _write_config(cfg_path, toolchain, manifest)

    env = dict(os.environ)
    pythonpath = env.get("PYTHONPATH", "")
    src_path = str(root / "src")
    if src_path not in pythonpath.split(os.pathsep):
        env["PYTHONPATH"] = src_path + (os.pathsep + pythonpath if pythonpath else "")

    cmd = [
        sys.executable,
        "-m",
        "macco.cli",
        "eval",
        "--config",
        str(cfg_path),
        "--trials",
        "1",
        "--bench_manifest",
        str(manifest),
    ]
    print("Running smoke eval:", " ".join(cmd))
    cp = subprocess.run(cmd, cwd=str(root), env=env, check=False)
    if cp.returncode != 0:
        return cp.returncode

    runs_dir = root / "runs"
    latest = _latest_run_dir(runs_dir)
    if not latest:
        print("No run_* directories found after smoke eval.", file=sys.stderr)
        return 3
    summary = latest / "summary.jsonl"
    if not summary.exists():
        print(f"Missing summary.jsonl in {latest}", file=sys.stderr)
        return 4

    baseline_ok = False
    candidate_ok = False
    for line in summary.read_text(encoding="utf-8").splitlines():
        row = json.loads(line)
        baseline = row.get("baseline") or {}
        baseline_ok = baseline_ok or bool(baseline.get("ok"))
        candidates = row.get("candidates") or {}
        if any(bool(v.get("ok")) for v in candidates.values() if isinstance(v, dict)):
            candidate_ok = True

    if not baseline_ok or not candidate_ok:
        print("Smoke eval failed: baseline or candidate not ok.", file=sys.stderr)
        return 5

    print(f"Smoke eval OK. Summary: {summary}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
