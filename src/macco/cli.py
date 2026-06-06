from __future__ import annotations

import argparse
import copy
import logging
import os
from fnmatch import fnmatch
from pathlib import Path
import random
import numpy as np
import yaml
from rich.console import Console
from tqdm import tqdm

from macco.logging_utils import RunLogger, update_candidate_stats, should_warn_all_candidates_failed
from macco.llvm.env import LLVMOptEnv
from macco.llvm.passes import build_typed_pipeline, canonicalize_pipeline_text
from macco.negotiation.controller import NegotiationController
from macco.agents.runtime_agent import RuntimeAgent
from macco.agents.size_agent import SizeAgent
from macco.agents.register_agent import RegisterAgent
from macco.agents.vector_agent import VectorAgent
from macco.agents.pipeline_policy import PassPolicy
from macco.agents.retriever import PipelineRetriever
from macco.agents.archive import PipelineArchive
from macco.llvm.features import FEATURE_ORDER
from macco.rl.bandit import ContextualWeightBandit
from macco.baselines.baseline_o import baseline_opt_levels
from macco.baselines.default_pipeline import default_pipeline_baseline
from macco.baselines.random_search import random_search_baseline
from macco.baselines.optuna_search import optuna_baseline
from macco.baselines.evolutionary_search import evolutionary_baseline
from macco.benchmarks.spec import BenchmarkSpec, load_benchmarks


console = Console()


def load_cfg(path: str):
    with open(path, "r", encoding="utf-8") as f:
        cfg = yaml.safe_load(f)
    cfg["_config_dir"] = str(Path(path).resolve().parent)
    llvm_cfg = cfg.get("llvm")
    if isinstance(llvm_cfg, dict) and "baseline_opt_level" not in llvm_cfg:
        if "opt_level_baseline" in llvm_cfg:
            llvm_cfg["baseline_opt_level"] = llvm_cfg["opt_level_baseline"]
    return cfg


def _load_suite_specs(suite_cfg: dict, base_dir: Path) -> list[BenchmarkSpec]:
    root = Path(suite_cfg["root"])
    if not root.is_absolute():
        root = (base_dir / root).resolve()
    manifest = suite_cfg.get("manifest")
    manifest_path = Path(manifest) if manifest else None
    if manifest_path and not manifest_path.is_absolute():
        manifest_path = (root / manifest_path).resolve()
    extensions = suite_cfg.get("extensions") or [".c"]
    return load_benchmarks(
        root,
        manifest=manifest_path,
        suite_name=suite_cfg.get("name") or root.name,
        min_count=suite_cfg.get("min_count"),
        extensions=extensions,
    )


def _load_benchmarks_from_cfg(
    cfg: dict, bench_dir: Path | None, manifest_override: str | None, base_dir: Path
) -> list[BenchmarkSpec]:
    bench_cfg = cfg.get("benchmarks") or {}
    min_total = bench_cfg.get("min_count")
    min_suites = bench_cfg.get("min_suites")
    manifest = manifest_override or bench_cfg.get("manifest")
    if manifest:
        manifest_path = Path(manifest)
        if not manifest_path.is_absolute():
            manifest_path = (base_dir / manifest_path).resolve()
        root = bench_dir or manifest_path.parent
        specs = load_benchmarks(root, manifest=manifest_path, min_count=min_total)
        if min_suites is not None:
            suites_seen = {s.suite for s in specs if s.suite}
            if len(suites_seen) < int(min_suites):
                raise SystemExit(f"Need at least {min_suites} benchmark suites; found {len(suites_seen)}.")
        return specs

    suites_cfg = bench_cfg.get("suites") or []
    if suites_cfg:
        specs: list[BenchmarkSpec] = []
        suites_seen = 0
        for suite in suites_cfg:
            suite_specs = _load_suite_specs(suite, base_dir)
            if suite_specs:
                suites_seen += 1
            specs.extend(suite_specs)
        if min_suites is not None and suites_seen < int(min_suites):
            raise SystemExit(f"Need at least {min_suites} benchmark suites; found {suites_seen}.")
        if min_total is not None and len(specs) < int(min_total):
            raise SystemExit(f"Benchmark count too small: {len(specs)} found, need >= {min_total}.")
        return specs

    if bench_dir is None:
        raise SystemExit("No benchmarks configured. Set benchmarks.manifest or benchmarks.suites in config.")
    extensions = bench_cfg.get("extensions") or [".c"]
    return load_benchmarks(bench_dir, suite_name=bench_cfg.get("suite_name"), min_count=min_total, extensions=extensions)


def _split_benchmarks(specs: list[BenchmarkSpec], cfg: dict) -> list[tuple[str, list[BenchmarkSpec], bool]]:
    split_cfg = (cfg.get("benchmarks") or {}).get("split") or {}
    mode = split_cfg.get("mode", "none")
    if mode == "none":
        return [("all", specs, True)]
    if mode == "by_suite":
        train_suites = set(split_cfg.get("train_suites") or [])
        test_suites = set(split_cfg.get("test_suites") or [])
        train_specs = [s for s in specs if s.suite in train_suites]
        test_specs = [s for s in specs if s.suite in test_suites]
        return [("train", train_specs, True), ("test", test_specs, False)]
    if mode == "explicit":
        train_names = set(split_cfg.get("train") or [])
        test_names = set(split_cfg.get("test") or [])
        train_specs = [s for s in specs if s.identifier() in train_names or s.name in train_names]
        test_specs = [s for s in specs if s.identifier() in test_names or s.name in test_names]
        return [("train", train_specs, True), ("test", test_specs, False)]
    if mode == "random":
        ratio = float(split_cfg.get("train_ratio", 0.8))
        seed = int(split_cfg.get("seed", 1))
        rng = random.Random(seed)
        shuffled = list(specs)
        rng.shuffle(shuffled)
        cut = int(round(len(shuffled) * ratio))
        return [("train", shuffled[:cut], True), ("test", shuffled[cut:], False)]
    raise SystemExit(f"Unknown benchmark split mode: {mode}")


def _iter_profiles(cfg: dict) -> list[tuple[str, dict]]:
    profiles = (cfg.get("llvm") or {}).get("profiles") or []
    if not profiles:
        cfg_copy = copy.deepcopy(cfg)
        cfg_copy.setdefault("llvm", {})
        cfg_copy["llvm"]["profile_name"] = "default"
        return [("default", cfg_copy)]
    out = []
    base_out = Path(cfg["logging"]["out_dir"])
    for profile in profiles:
        name = profile.get("name") or "profile"
        cfg_copy = copy.deepcopy(cfg)
        cfg_copy["llvm"]["profile_name"] = name
        for key, value in profile.items():
            if key == "name":
                continue
            cfg_copy["llvm"][key] = value
        cfg_copy["logging"]["out_dir"] = str(base_out / name)
        out.append((name, cfg_copy))
    return out


def _match_pass(name: str, patterns: list[str]) -> bool:
    for pat in patterns:
        if any(ch in pat for ch in "*?[]"):
            if fnmatch(name, pat):
                return True
        else:
            if pat == name or pat in name:
                return True
    return False


def _filter_passes(pass_list: list[str], cfg: dict) -> list[str]:
    search_cfg = cfg.get("search") or {}
    allow = [str(p).strip() for p in (search_cfg.get("pass_allowlist") or []) if str(p).strip()]
    deny = [str(p).strip() for p in (search_cfg.get("pass_denylist") or []) if str(p).strip()]
    passes = list(pass_list)
    if deny:
        passes = [p for p in passes if not _match_pass(p, deny)]
    if allow:
        filtered = [p for p in passes if _match_pass(p, allow)]
        if not filtered:
            raise SystemExit("search.pass_allowlist removed all passes; check config.")
        passes = filtered
    return passes


def main():
    parser = argparse.ArgumentParser(prog="macco")
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_eval = sub.add_parser("eval", help="Run cooperative optimization on a benchmark folder")
    p_eval.add_argument("--config", default="configs/default.yaml")
    p_eval.add_argument("--bench_dir")
    p_eval.add_argument("--bench_manifest")
    p_eval.add_argument("--trials", type=int, default=10)
    p_eval.add_argument("--llm", action="store_true", help="Enable real LLM backend (if configured); else mock")

    p_base = sub.add_parser("baselines", help="Run baselines on a benchmark folder")
    p_base.add_argument("--config", default="configs/default.yaml")
    p_base.add_argument("--bench_dir")
    p_base.add_argument("--bench_manifest")
    p_base.add_argument("--random_trials", type=int, default=30)
    p_base.add_argument("--optuna_trials", type=int, default=30)
    p_base.add_argument("--evo_generations", type=int, default=10)
    p_base.add_argument("--evo_population", type=int, default=20)

    p_validate = sub.add_parser("validate-passes", help="Validate a pass pipeline with opt -passes")
    p_validate.add_argument("--config", default="configs/default.yaml")
    p_validate.add_argument("--passes", required=True, help="Comma/semicolon-separated pass list")

    args = parser.parse_args()
    log_level = os.environ.get("MACCO_LOG_LEVEL")
    if log_level:
        logging.basicConfig(level=log_level.upper(), format="%(levelname)s:%(name)s:%(message)s")
    cfg = load_cfg(args.config)
    cfg_path = Path(args.config)
    base_dir = cfg_path.parent.resolve()

    if args.cmd == "validate-passes":
        env = LLVMOptEnv(cfg)
        max_passes = int(cfg.get("search", {}).get("max_passes", 0) or 0)
        passes = canonicalize_pipeline_text(args.passes, max_passes=max_passes, dedupe=True)
        if args.passes and not passes:
            console.print("[red]Invalid pipeline:[/red] no passes after canonicalization.")
            raise SystemExit(2)
        resolved, unknown, remap = env.registry.resolve_passes(passes)
        if unknown:
            console.print(f"[red]Invalid pipeline:[/red] unknown passes: {unknown}")
            if remap:
                console.print(f"[yellow]Remapped passes:[/yellow] {remap}")
            raise SystemExit(2)
        if passes and not resolved:
            console.print("[red]Invalid pipeline:[/red] no known passes after resolution.")
            raise SystemExit(2)
        pipeline = build_typed_pipeline(resolved, pass_kinds=env.registry.pass_kinds)
        if remap:
            console.print(f"[yellow]Remapped passes:[/yellow] {remap}")
        ok, err, cmd = env._validate_pipeline(resolved, verify=True)
        console.print(f"pipeline: {pipeline}")
        if cmd:
            console.print(f"command: {cmd}")
        console.print(f"valid: {'yes' if ok else 'no'}")
        if err:
            console.print(f"[red]error:[/red] {err}")
        raise SystemExit(0 if ok else 2)

    bench_dir = Path(args.bench_dir) if args.bench_dir else None
    specs = _load_benchmarks_from_cfg(cfg, bench_dir, args.bench_manifest, base_dir)
    if not specs:
        raise SystemExit("No benchmarks found after loading configuration.")

    for profile_name, profile_cfg in _iter_profiles(cfg):
        seed = profile_cfg["search"].get("seed")
        if seed is not None:
            random.seed(int(seed))
            np.random.seed(int(seed))

        runlog = RunLogger(profile_cfg)
        env = LLVMOptEnv(profile_cfg, runlog=runlog)
        pm_mode = "new" if env.use_new_pm else "legacy"
        console.print(
            f"[dim]LLVM: clang {env.tc.clang_version} opt {env.tc.opt_version} "
            f"llc {env.tc.llc_version} (PM: {pm_mode})[/dim]"
        )
        registry = env.registry
        policy_passes = _filter_passes(registry.passes, profile_cfg)
        retriever = PipelineRetriever(
            Path(profile_cfg["logging"]["out_dir"]),
            registry,
            max_entries=int(profile_cfg["search"].get("retrieval_pool", 200)),
        )
        archive = PipelineArchive(
            max_entries=int(profile_cfg["search"].get("archive_size", 2000)),
            similarity_weight=float(profile_cfg["search"].get("archive_similarity_weight", 0.3)),
            seed=seed,
        )

        if args.cmd == "baselines":
            console.print(f"[bold]Running -O baselines ({profile_name})...[/bold]")
            baseline_opt_levels(env, specs, levels=list(profile_cfg["llvm"].get("baseline_levels", ["O0", "O1", "O2", "O3", "Oz"])))

            console.print(f"[bold]Running default pipeline baselines ({profile_name})...[/bold]")
            default_pipeline_baseline(env, specs, levels=list(profile_cfg["llvm"].get("baseline_levels", ["O0", "O1", "O2", "O3", "Oz"])))

            console.print(f"[bold]Running random search baseline ({profile_name})...[/bold]")
            random_search_baseline(env, specs, registry, trials=args.random_trials)

            console.print(f"[bold]Running Optuna baseline ({profile_name})...[/bold]")
            optuna_baseline(env, specs, registry, trials=args.optuna_trials)

            console.print(f"[bold]Running evolutionary baseline ({profile_name})...[/bold]")
            evolutionary_baseline(
                env,
                specs,
                registry,
                population=args.evo_population,
                generations=args.evo_generations,
            )
            continue

        # Bandit updates objective weights from observed Pareto outcomes.
        if (profile_cfg.get("rl") or {}).get("enabled", True):
            bandit = ContextualWeightBandit(profile_cfg)
        else:
            bandit = None

        # Agents (specialized, learned proposals)
        feature_dim = len(FEATURE_ORDER)
        policy_lr = float(profile_cfg["search"].get("policy_lr", 0.05))
        agents = [
            RuntimeAgent(profile_cfg, use_llm=args.llm, registry=registry, retriever=retriever, policy=PassPolicy(policy_passes, feature_dim, policy_lr, seed=1), policy_passes=policy_passes, archive=archive),
            SizeAgent(profile_cfg, use_llm=args.llm, registry=registry, retriever=retriever, policy=PassPolicy(policy_passes, feature_dim, policy_lr, seed=2), policy_passes=policy_passes, archive=archive),
            RegisterAgent(profile_cfg, use_llm=args.llm, registry=registry, retriever=retriever, policy=PassPolicy(policy_passes, feature_dim, policy_lr, seed=3), policy_passes=policy_passes, archive=archive),
            VectorAgent(profile_cfg, use_llm=args.llm, registry=registry, retriever=retriever, policy=PassPolicy(policy_passes, feature_dim, policy_lr, seed=4), policy_passes=policy_passes, archive=archive),
        ]
        active_agents = set(profile_cfg.get("search", {}).get("active_agents") or [])
        if active_agents:
            agents = [ag for ag in agents if ag.name in active_agents]
            if not agents:
                raise SystemExit("search.active_agents did not match any configured agents.")

        controller = NegotiationController(profile_cfg, agents=agents, bandit=bandit, archive=archive)

        run_stats = {"trials": 0, "trials_with_candidate_success": 0}
        splits = _split_benchmarks(specs, profile_cfg)
        for split_name, split_specs, allow_update in splits:
            if not split_specs:
                continue
            for t in tqdm(range(args.trials), desc=f"Trials[{split_name}|{profile_name}]"):
                for bench in split_specs:
                    res = controller.optimize_one(
                        env=env, benchmark=bench, trial_id=t, update_policy=allow_update, split=split_name
                    )
                    runlog.save_trial(res.log)
                    update_candidate_stats(run_stats, res.log.candidates)
        if should_warn_all_candidates_failed(run_stats):
            console.print(
                "[yellow]Warning:[/yellow] all candidate pipelines failed for this run; check opt invocation and pass registry."
            )
        console.print(f"[green]Done ({profile_name}). Logs at:[/green] {runlog.out_dir}")


if __name__ == "__main__":
    main()
