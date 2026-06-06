from __future__ import annotations

from dataclasses import dataclass
import numpy as np

from macco.llvm.features import extract_ir_features, FEATURE_ORDER
from macco.agents.base import Proposal
from macco.negotiation.consensus import choose_consensus
from macco.negotiation.objectives import ObjectiveSpec
from macco.negotiation.selection import selection_reward, compute_bounds, approximate_hypervolume
from macco.negotiation.selfplay import run_selfplay_critiques, DialogueRound
from macco.agents.archive import PipelineArchive
from macco.logging_schema import (
    TrialLog,
    ProposalLog,
    CritiqueLog,
    EvaluationLog,
    MetricsLog,
)
from macco.benchmarks.spec import BenchmarkSpec
from macco.stats import wilcoxon_signed_rank


def _normalize_opt_level(level: str | int | None) -> str:
    if level is None:
        return "0"
    text = str(level).strip()
    if not text:
        return "0"
    if text.upper().startswith("O"):
        return text[1:]
    return text


def _format_opt_level(level: str | int | None) -> str:
    return f"O{_normalize_opt_level(level)}"


def _failure_eval_log(stage: str, reason: str, stderr: str | None = None) -> EvaluationLog:
    return EvaluationLog(
        ok=False,
        pipeline="",
        pipeline_source=stage,
        invalid_pipeline=False,
        stderr=stderr,
        failure_stage=stage,
        failure_reason=reason,
    )


@dataclass
class TrialResult:
    source: str
    trial_id: int
    winner: str
    winner_pipeline: str
    metrics: object | None
    baseline_metrics: object | None
    baseline_pipeline: str
    dialogue_rounds: list
    front: list
    log: TrialLog


class NegotiationController:
    """Hybrid optimization controller.

    Agents propose pass pipelines from mixed sources (LLM, retrieval, policy, evolution),
    candidates are evaluated by the LLVM environment, and a multi-objective selector
    chooses a winner. Agent policies are updated online with scalar rewards, while
    a contextual bandit adapts objective weights for the consensus stage.
    """
    def __init__(self, cfg: dict, agents: list, bandit, archive: PipelineArchive | None = None):
        self.cfg = cfg
        self.agents = agents
        self.bandit = bandit
        self.archive = archive
        self.dialogue_rounds = int(cfg["search"]["dialogue_rounds"])
        self.selection_method = cfg["search"].get("selection_method", "nsga2_tchebycheff")
        self.normalize_method = cfg["search"].get("normalize_method", "robust")
        self.normalize_scope = cfg["search"].get("normalize_scope", "benchmark")
        self.normalize_history = int(cfg["search"].get("normalize_history", 200))
        self.hypervolume_samples = int(cfg["search"].get("hypervolume_samples", 1500))
        self.track_edit_success = bool(cfg["search"].get("track_edit_success", True))
        self._norm_history: dict[str, dict[str, list[float]]] = {}
        self._hv_history: dict[str, float] = {}

        obj_cfg = cfg["objectives"]
        self.objectives = [
            ObjectiveSpec("runtime_ms", "min", float(obj_cfg["runtime_weight"])),
            ObjectiveSpec("code_size_bytes", "min", float(obj_cfg["size_weight"])),
            ObjectiveSpec("reg_pressure", "min", float(obj_cfg["reg_weight"])),
            ObjectiveSpec("vec_score", "max", float(obj_cfg["vec_weight"])),
        ]
        if float(obj_cfg.get("compile_weight", 0.0)) > 0.0:
            self.objectives.append(ObjectiveSpec("compile_ms", "min", float(obj_cfg["compile_weight"])))

    def optimize_one(
        self,
        env,
        benchmark: BenchmarkSpec,
        trial_id: int,
        update_policy: bool = True,
        split: str | None = None,
    ) -> TrialResult:
        source_file = benchmark.source
        bench_id = benchmark.identifier()
        smoke_ok, smoke_err = env.smoke_test()
        if not smoke_ok:
            trial_log = TrialLog(
                schema_version=str(self.cfg["logging"].get("schema_version", "v2")),
                source=str(source_file),
                benchmark={
                    "id": bench_id,
                    "name": benchmark.name,
                    "suite": benchmark.suite,
                    "path": str(source_file),
                    "split": split,
                },
                trial_id=trial_id,
                features={},
                baseline=_failure_eval_log("smoke_test", "smoke_test_failed", smoke_err),
                baselines=None,
                proposals=[],
                critiques=[],
                revised=[],
                candidates={},
                selection={
                    "valid": False,
                    "reason": "smoke_test_failed",
                    "error": smoke_err,
                    "method": self.selection_method,
                    "weights": {},
                    "objectives": [],
                    "disabled_objectives": [],
                    "invalid_candidates": [],
                    "constraint_failures": {},
                    "normalize_method": self.normalize_method,
                    "normalize_scope": self.normalize_scope,
                    "bounds": {},
                    "bandit": None,
                    "scores": {},
                    "normalized": {},
                },
                toolchain=None,
                flags=None,
                winner="none",
                winner_pipeline="",
                invalid_trial=True,
                edit_success=None,
                hypervolume=None,
                hypervolume_delta=None,
                front=[],
            )
            return TrialResult(
                source=str(source_file),
                trial_id=trial_id,
                winner="none",
                winner_pipeline="",
                metrics=None,
                baseline_metrics=None,
                baseline_pipeline="",
                dialogue_rounds=[],
                front=[],
                log=trial_log,
            )
        # Build IR once using env for features.
        try:
            llvm_ir = env.emit_ir_text(source_file)
        except Exception:
            llvm_ir = source_file.read_text(encoding="utf-8", errors="ignore")
        try:
            features = extract_ir_features(llvm_ir)
            features_vec = features.vector(FEATURE_ORDER)
        except Exception as exc:
            trial_log = TrialLog(
                schema_version=str(self.cfg["logging"].get("schema_version", "v2")),
                source=str(source_file),
                benchmark={
                    "id": bench_id,
                    "name": benchmark.name,
                    "suite": benchmark.suite,
                    "path": str(source_file),
                    "split": split,
                },
                trial_id=trial_id,
                features={},
                baseline=_failure_eval_log("feature_extraction", "feature_extraction_failed", str(exc)),
                baselines=None,
                proposals=[],
                critiques=[],
                revised=[],
                candidates={},
                selection={
                    "valid": False,
                    "reason": "feature_extraction_failed",
                    "error": str(exc),
                    "method": self.selection_method,
                    "weights": {},
                    "objectives": [],
                    "disabled_objectives": [],
                    "invalid_candidates": [],
                    "constraint_failures": {},
                    "normalize_method": self.normalize_method,
                    "normalize_scope": self.normalize_scope,
                    "bounds": {},
                    "bandit": None,
                    "scores": {},
                    "normalized": {},
                },
                toolchain=None,
                flags=None,
                winner="none",
                winner_pipeline="",
                invalid_trial=True,
                edit_success=None,
                hypervolume=None,
                hypervolume_delta=None,
                front=[],
            )
            return TrialResult(
                source=str(source_file),
                trial_id=trial_id,
                winner="none",
                winner_pipeline="",
                metrics=None,
                baseline_metrics=None,
                baseline_pipeline="",
                dialogue_rounds=[],
                front=[],
                log=trial_log,
            )

        def metrics_log(m):
            if m is None:
                return None
            return MetricsLog(
                runtime_ms=m.runtime_ms,
                runtime_std_ms=m.runtime_std_ms,
                runtime_ci_low=m.runtime_ci_low,
                runtime_ci_high=m.runtime_ci_high,
                runtime_samples=list(m.runtime_samples or []),
                code_size_bytes=m.code_size_bytes,
                reg_pressure=m.reg_pressure,
                reg_source=m.reg_source,
                vec_score=m.vec_score,
                vec_source=m.vec_source,
                compile_ms=m.compile_ms,
            )

        def eval_log(outcome):
            return EvaluationLog(
                ok=outcome.ok,
                pipeline=outcome.pipeline,
                pipeline_source=outcome.pipeline_source,
                invalid_pipeline=outcome.invalid_pipeline,
                unknown_passes=outcome.unknown_passes,
                pass_remap=outcome.pass_remap,
                ir_hash=outcome.ir_hash,
                ir_size_bytes=outcome.ir_size_bytes,
                validation_ok=outcome.validation_ok,
                validation_error=outcome.validation_error,
                validation_command=outcome.validation_command,
                metrics=metrics_log(outcome.metrics),
                stderr=outcome.stderr,
                cache_hit=outcome.cache_hit,
                correctness_ok=outcome.correctness_ok,
                correctness_source=outcome.correctness_source,
                correctness_hash=outcome.correctness_hash,
                correctness_output_hash=outcome.correctness_output_hash,
                correctness_stderr=outcome.correctness_stderr,
                sanitizer_ok=outcome.sanitizer_ok,
                sanitizer_stderr=outcome.sanitizer_stderr,
                failure_stage=outcome.failure_stage,
                failure_reason=outcome.failure_reason,
                failure_command=outcome.failure_command,
                runtime_pvalue=outcome.runtime_pvalue,
                commands=outcome.commands,
                command_results=outcome.command_results,
            )

        # Baseline for normalization/logging.
        baseline_level_raw = self.cfg["llvm"].get("baseline_opt_level", "O2")
        baseline_level = _normalize_opt_level(baseline_level_raw)
        baseline = env.eval_baseline(benchmark=benchmark, opt_level=baseline_level)
        baseline_ok = baseline.ok
        baseline_metrics = baseline.metrics
        baseline_pipeline = baseline.pipeline
        fail_fast = bool(self.cfg.get("search", {}).get("fail_fast", True))
        if not baseline_ok and fail_fast:
            err = baseline.stderr or "baseline failed"
            raise RuntimeError(f"Baseline failed for {bench_id}: {err}")

        baseline_levels_cfg = list(self.cfg["llvm"].get("baseline_levels") or [])
        if baseline_level_raw and baseline_level_raw not in baseline_levels_cfg:
            baseline_levels_cfg.append(baseline_level_raw)
        baseline_runs: dict[str, object] = {}
        seen_levels = set()
        for level in baseline_levels_cfg:
            norm_level = _normalize_opt_level(level)
            level_key = _format_opt_level(level)
            if level_key in seen_levels:
                continue
            seen_levels.add(level_key)
            if norm_level == baseline_level:
                baseline_runs[level_key] = baseline
            else:
                baseline_runs[level_key] = env.eval_baseline(benchmark=benchmark, opt_level=norm_level)

        toolchain_info = {
            "clang": env.tc.clang,
            "opt": env.tc.opt,
            "llc": env.tc.llc,
            "llvm_mca": env.tc.llvm_mca,
            "clang_version": env.tc.clang_version,
            "opt_version": env.tc.opt_version,
            "llc_version": env.tc.llc_version,
            "llvm_mca_version": env.tc.llvm_mca_version,
            "llvm_version": env.tc.llvm_version or env.registry.llvm_version,
            "pass_registry_source": env.registry.source,
        }
        flags_info = {
            "base_cflags": env.base_cflags,
            "target_cpu": env.target_cpu,
            "target_triple": env.target_triple,
            "candidate_opt_level": _format_opt_level(env.candidate_opt_level),
            "codegen_opt_level": _format_opt_level(env.codegen_opt_level),
            "baseline_opt_level": _format_opt_level(baseline_level_raw),
            "seed": self.cfg["search"].get("seed"),
            "split": split,
            "profile": env.cfg.get("llvm", {}).get("profile_name"),
        }

        if not baseline_ok:
            reason = baseline.stderr or "baseline failed"
            trial_log = TrialLog(
                schema_version=str(self.cfg["logging"].get("schema_version", "v2")),
                source=str(source_file),
                benchmark={
                    "id": bench_id,
                    "name": benchmark.name,
                    "suite": benchmark.suite,
                    "path": str(source_file),
                    "split": split,
                },
                trial_id=trial_id,
                features=features.values,
                baseline=eval_log(baseline),
                baselines={k: eval_log(v) for k, v in baseline_runs.items()} if baseline_runs else None,
                proposals=[],
                critiques=[],
                revised=[],
                candidates={},
                selection={
                    "valid": False,
                    "reason": "baseline_failed",
                    "error": reason,
                    "method": self.selection_method,
                    "weights": {},
                    "objectives": [],
                    "disabled_objectives": [],
                    "invalid_candidates": [],
                    "constraint_failures": {},
                    "normalize_method": self.normalize_method,
                    "normalize_scope": self.normalize_scope,
                    "bounds": {},
                    "bandit": None,
                    "scores": {},
                    "normalized": {},
                },
                toolchain=toolchain_info,
                flags=flags_info,
                winner="none",
                winner_pipeline="",
                invalid_trial=True,
                edit_success=None,
                hypervolume=None,
                hypervolume_delta=None,
                front=[],
            )
            return TrialResult(
                source=str(source_file),
                trial_id=trial_id,
                winner="none",
                winner_pipeline="",
                metrics=None,
                baseline_metrics=None,
                baseline_pipeline=baseline_pipeline,
                dialogue_rounds=[],
                front=[],
                log=trial_log,
            )

        # Step 1: each agent proposes
        proposals = {}
        context = {"pass_vocab": env.registry.passes, "features": features.values}
        for ag in self.agents:
            proposals[ag.name] = ag.propose(llvm_ir=llvm_ir, features=features_vec, context=context)

        # Step 2: self-play critiques
        dialogue_logs = []
        if self.cfg["search"].get("enable_critiques", True):
            for _ in range(self.dialogue_rounds):
                rounds = run_selfplay_critiques(
                    self.agents,
                    proposals,
                    max_edits=int(self.cfg["search"].get("max_edits", 6)),
                )
                dialogue_logs.extend(rounds)
            if dialogue_logs:
                seen = set()
                deduped: list[DialogueRound] = []
                for rd in dialogue_logs:
                    notes = []
                    for note in rd.notes:
                        issue_sig = tuple((i.issue, i.suspected_pass, i.suggestion) for i in note.issues)
                        edit_sig = tuple((e.action, e.pass_name, e.before, e.after) for e in note.edits)
                        key = (note.critic, note.target, issue_sig, edit_sig)
                        if key in seen:
                            continue
                        seen.add(key)
                        notes.append(note)
                    if notes:
                        deduped.append(DialogueRound(notes=notes))
                dialogue_logs = deduped

        # Step 3: critique-to-edit revisions
        revised = {}
        if self.cfg["search"].get("critique_edits", True) and dialogue_logs:
            for ag in self.agents:
                notes = []
                for rd in dialogue_logs:
                    for note in rd.notes:
                        if note.target == ag.name:
                            notes.append(note)
                revised[ag.name] = ag.revise(proposals[ag.name], notes)
        else:
            revised = proposals

        candidates = dict(revised)
        track_edits = self.track_edit_success and revised is not proposals
        if (self.cfg["search"].get("eval_original", False) or track_edits) and revised is not proposals:
            for name, prop in proposals.items():
                candidates[f"{name}__orig"] = prop

        # Step 4: evaluate each candidate pipeline
        metrics_map = {}
        metrics_objs = {}
        pipeline_map = {}
        eval_map = {}
        invalid_candidates = []
        constraint_failures: dict[str, list[str]] = {}
        constraints = self.cfg["search"].get("constraints") or {}
        max_runtime = constraints.get("max_runtime_ms")
        max_compile = constraints.get("max_compile_ms")
        max_size = constraints.get("max_code_size_bytes")
        for name, prop in candidates.items():
            outcome = env.eval_pipeline(benchmark=benchmark, passes=prop.passes)
            eval_map[name] = outcome
            pipeline_map[name] = outcome.pipeline
            if outcome.ok and outcome.metrics is not None:
                m = outcome.metrics
                failures = []
                if max_runtime is not None and m.runtime_ms > float(max_runtime):
                    failures.append("runtime_ms")
                if max_compile is not None and m.compile_ms > float(max_compile):
                    failures.append("compile_ms")
                if max_size is not None and m.code_size_bytes > float(max_size):
                    failures.append("code_size_bytes")
                if failures:
                    invalid_candidates.append(name)
                    constraint_failures[name] = failures
                    continue
                metrics_objs[name] = m
                metrics_map[name] = {
                    "runtime_ms": m.runtime_ms,
                    "code_size_bytes": m.code_size_bytes,
                    "reg_pressure": m.reg_pressure,
                    "vec_score": m.vec_score,
                    "compile_ms": m.compile_ms,
                }
            else:
                invalid_candidates.append(name)

        # Optional iterative refinement based on observed metrics.
        if self.cfg["search"].get("iterative_refine", False) and baseline_metrics:
            rounds = int(self.cfg["search"].get("refine_rounds", 1))
            mutate_rate = float(self.cfg["search"].get("mutation_rate", 0.2))
            for _ in range(rounds):
                for ag in self.agents:
                    name = ag.name
                    if name not in revised or name not in metrics_objs:
                        continue
                    current_metrics = metrics_objs[name]
                    current_reward = ag.reward_for_metrics(
                        current_metrics,
                        baseline_metrics,
                        ok=True,
                        pipeline_len=len(revised[name].passes),
                    )
                    if current_reward >= 0:
                        continue
                    mutated = ag.policy.mutate_pipeline(revised[name].passes, env.registry.passes, rate=mutate_rate)
                    if not mutated:
                        continue
                    new_out = env.eval_pipeline(benchmark=benchmark, passes=mutated)
                    if not new_out.ok or new_out.metrics is None:
                        continue
                    new_reward = ag.reward_for_metrics(
                        new_out.metrics,
                        baseline_metrics,
                        ok=True,
                        pipeline_len=len(mutated),
                    )
                    if new_reward > current_reward:
                        revised[name] = Proposal(
                            passes=mutated,
                            rationale="Iterative refinement after metrics feedback.",
                            source="iter_refine",
                            valid=True,
                        )
                        candidates[name] = revised[name]
                        eval_map[name] = new_out
                        pipeline_map[name] = new_out.pipeline
                        metrics_objs[name] = new_out.metrics
                        metrics_map[name] = {
                            "runtime_ms": new_out.metrics.runtime_ms,
                            "code_size_bytes": new_out.metrics.code_size_bytes,
                            "reg_pressure": new_out.metrics.reg_pressure,
                            "vec_score": new_out.metrics.vec_score,
                            "compile_ms": new_out.metrics.compile_ms,
                        }

        # Update archive with evaluated pipelines.
        if self.archive:
            for name, prop in candidates.items():
                if name not in metrics_objs:
                    continue
                self.archive.add(
                    passes=prop.passes,
                    features=features_vec,
                    metrics=metrics_objs[name],
                    source=bench_id,
                    pipeline=pipeline_map.get(name, ""),
                )

        # Runtime significance against baseline.
        if baseline_metrics and baseline_metrics.runtime_samples:
            baseline_samples = baseline_metrics.runtime_samples
            for name, outcome in eval_map.items():
                if not outcome.ok or not outcome.metrics:
                    continue
                pval = wilcoxon_signed_rank(outcome.metrics.runtime_samples, baseline_samples)
                outcome.runtime_pvalue = pval

        if not metrics_map:
            trial_log = TrialLog(
                schema_version=str(self.cfg["logging"].get("schema_version", "v2")),
                source=str(source_file),
                benchmark={
                    "id": bench_id,
                    "name": benchmark.name,
                    "suite": benchmark.suite,
                    "path": str(source_file),
                    "split": split,
                },
                trial_id=trial_id,
                features=features.values,
                baseline=eval_log(baseline),
                baselines={k: eval_log(v) for k, v in baseline_runs.items()} if baseline_runs else None,
                proposals=[
                    ProposalLog(
                        agent=name,
                        passes=prop.passes,
                        rationale=prop.rationale,
                        source=prop.source,
                        valid=prop.valid,
                        edits=prop.edits,
                    )
                    for name, prop in proposals.items()
                ],
                critiques=[
                    CritiqueLog(
                        critic=note.critic,
                        target=note.target,
                        issues=[i.__dict__ for i in note.issues],
                        edits=[e.__dict__ for e in note.edits],
                        text=note.text,
                    )
                    for rd in dialogue_logs
                    for note in rd.notes
                ],
                revised=[
                    ProposalLog(
                        agent=name,
                        passes=prop.passes,
                        rationale=prop.rationale,
                        source=prop.source,
                        valid=prop.valid,
                        edits=prop.edits,
                    )
                    for name, prop in revised.items()
                ],
                candidates={k: eval_log(v) for k, v in eval_map.items()},
                selection={
                    "valid": False,
                    "reason": "no_valid_candidates",
                    "no_valid_candidates": True,
                    "method": self.selection_method,
                    "weights": {},
                    "objectives": [],
                    "disabled_objectives": [],
                    "invalid_candidates": invalid_candidates,
                    "constraint_failures": constraint_failures,
                    "normalize_method": self.normalize_method,
                    "normalize_scope": self.normalize_scope,
                    "bounds": {},
                    "bandit": None,
                    "scores": {},
                    "normalized": {},
                },
                toolchain=toolchain_info,
                flags=flags_info,
                winner="baseline",
                winner_pipeline=baseline_pipeline,
                invalid_trial=True,
                edit_success=None,
                hypervolume=None,
                hypervolume_delta=None,
                front=[],
            )
            return TrialResult(
                source=str(source_file),
                trial_id=trial_id,
                winner="baseline",
                winner_pipeline=baseline_pipeline,
                metrics=None,
                baseline_metrics=baseline_metrics,
                baseline_pipeline=baseline_pipeline,
                dialogue_rounds=dialogue_logs,
                front=[],
                log=trial_log,
            )

        # Step 5: bandit-guided weights + consensus
        if self.bandit:
            weights = self.bandit.select(features_vec)
        else:
            weights = {o.key: o.weight for o in self.objectives}
        obj_keys = {o.key for o in self.objectives}
        weights = {k: v for k, v in weights.items() if k in obj_keys}

        disabled_objectives = []
        allow_proxy = bool(self.cfg.get("objectives", {}).get("allow_proxy", False))
        reg_sources = {m.reg_source for m in metrics_objs.values()}
        vec_sources = {m.vec_source for m in metrics_objs.values()}
        if baseline_metrics:
            reg_sources.add(baseline_metrics.reg_source)
            vec_sources.add(baseline_metrics.vec_source)
        if not allow_proxy:
            if "proxy" in reg_sources or "missing" in reg_sources:
                disabled_objectives.append("reg_pressure")
            if "proxy" in vec_sources or "missing" in vec_sources:
                disabled_objectives.append("vec_score")

        selection_objectives = [o for o in self.objectives if o.key not in disabled_objectives]
        selection_keys = {o.key for o in selection_objectives}
        weights = {k: v for k, v in weights.items() if k in selection_keys}
        s = sum(weights.values()) or 1.0
        weights = {k: v / s for k, v in weights.items()}

        baseline_dict = (
            {
                "runtime_ms": baseline_metrics.runtime_ms,
                "code_size_bytes": baseline_metrics.code_size_bytes,
                "reg_pressure": baseline_metrics.reg_pressure,
                "vec_score": baseline_metrics.vec_score,
                "compile_ms": baseline_metrics.compile_ms,
            }
            if baseline_metrics
            else {}
        )

        # Update normalization history and compute bounds.
        hist_key = bench_id
        if hist_key not in self._norm_history:
            self._norm_history[hist_key] = {o.key: [] for o in self.objectives}
        for obj in self.objectives:
            values = [metrics_map[k][obj.key] for k in metrics_map if obj.key in metrics_map[k]]
            if obj.key in baseline_dict:
                values.append(baseline_dict[obj.key])
            if values:
                hist = self._norm_history[hist_key].setdefault(obj.key, [])
                hist.extend([float(v) for v in values])
                if len(hist) > self.normalize_history:
                    self._norm_history[hist_key][obj.key] = hist[-self.normalize_history :]

        bounds = None
        if selection_objectives:
            if self.normalize_scope == "benchmark":
                bounds = {}
                for obj in selection_objectives:
                    vals = self._norm_history.get(hist_key, {}).get(obj.key, [])
                    if not vals:
                        continue
                    arr = np.array(vals, dtype=np.float32)
                    if self.normalize_method == "minmax":
                        lo = float(np.min(arr))
                        hi = float(np.max(arr))
                    else:
                        lo = float(np.percentile(arr, 25))
                        hi = float(np.percentile(arr, 75))
                        if hi <= lo:
                            lo = float(np.min(arr))
                            hi = float(np.max(arr))
                    if hi <= lo:
                        hi = lo + 1.0
                    bounds[obj.key] = (lo, hi)
            else:
                bounds = compute_bounds(metrics_map, baseline_dict, selection_objectives, method=self.normalize_method)
        if bounds is not None:
            missing = [o for o in selection_objectives if o.key not in bounds]
            if missing:
                extra = compute_bounds(metrics_map, baseline_dict, missing, method=self.normalize_method)
                bounds.update(extra)

        consensus = choose_consensus(
            metrics_map=metrics_map,
            baseline=baseline_dict,
            objectives=selection_objectives,
            weights=weights,
            method=self.selection_method,
            bounds=bounds,
        )
        invalid_trial = False
        if not consensus.winner:
            consensus.winner = next(iter(metrics_map.keys()))

        bandit_reward = None
        if update_policy and self.bandit and consensus.winner in metrics_map and consensus.normalized:
            bandit_reward = selection_reward(consensus.normalized, consensus.winner)
            self.bandit.update(features_vec, bandit_reward)
        bandit_info = None
        if self.bandit and hasattr(self.bandit, "diagnostics"):
            bandit_info = self.bandit.diagnostics()
            if bandit_reward is not None:
                bandit_info["last_reward"] = float(bandit_reward)

        # Step 6: policy updates
        if update_policy:
            reward_cfg = self.cfg.get("reward") or {}
            update_on_invalid = bool(reward_cfg.get("update_on_invalid", False))
            for ag in self.agents:
                if ag.name not in revised:
                    continue
                outcome = eval_map.get(ag.name)
                if not outcome:
                    continue
                if not outcome.ok and not update_on_invalid:
                    continue
                rwd = ag.reward_for_metrics(
                    outcome.metrics,
                    baseline_metrics,
                    ok=bool(outcome.ok),
                    pipeline_len=len(revised[ag.name].passes),
                )
                ag.policy.update(features_vec, revised[ag.name].passes, rwd)

        # Logging
        edit_success = None
        if track_edits and selection_objectives:
            edit_success = {}
            for name in revised:
                orig_name = f"{name}__orig"
                if name not in metrics_map or orig_name not in metrics_map:
                    edit_success[name] = {"improved": False, "improved_objectives": []}
                    continue
                improved = []
                for obj in selection_objectives:
                    new_val = metrics_map[name].get(obj.key)
                    old_val = metrics_map[orig_name].get(obj.key)
                    if new_val is None or old_val is None:
                        continue
                    if obj.direction == "min" and new_val < old_val:
                        improved.append(obj.key)
                    if obj.direction == "max" and new_val > old_val:
                        improved.append(obj.key)
                edit_success[name] = {"improved": bool(improved), "improved_objectives": improved}

        hv = None
        hv_delta = None
        if consensus.front and selection_objectives:
            ref = {o.key: 1.0 for o in selection_objectives}
            hv = approximate_hypervolume(consensus.front, ref, samples=self.hypervolume_samples, seed=trial_id)
            prev = self._hv_history.get(hist_key, 0.0)
            hv_delta = hv - prev
            self._hv_history[hist_key] = hv

        trial_log = TrialLog(
            schema_version=str(self.cfg["logging"].get("schema_version", "v2")),
            source=str(source_file),
            benchmark={
                "id": bench_id,
                "name": benchmark.name,
                "suite": benchmark.suite,
                "path": str(source_file),
                "split": split,
            },
            trial_id=trial_id,
            features=features.values,
            baseline=eval_log(baseline),
            baselines={k: eval_log(v) for k, v in baseline_runs.items()} if baseline_runs else None,
            proposals=[
                ProposalLog(
                    agent=name,
                    passes=prop.passes,
                    rationale=prop.rationale,
                    source=prop.source,
                    valid=prop.valid,
                    edits=prop.edits,
                )
                for name, prop in proposals.items()
            ],
            critiques=[
                CritiqueLog(
                    critic=note.critic,
                    target=note.target,
                    issues=[i.__dict__ for i in note.issues],
                    edits=[e.__dict__ for e in note.edits],
                    text=note.text,
                )
                for rd in dialogue_logs
                for note in rd.notes
            ],
            revised=[
                ProposalLog(
                    agent=name,
                    passes=prop.passes,
                    rationale=prop.rationale,
                    source=prop.source,
                    valid=prop.valid,
                    edits=prop.edits,
                )
                for name, prop in revised.items()
            ],
            candidates={k: eval_log(v) for k, v in eval_map.items()},
            selection={
                "valid": True,
                "method": self.selection_method,
                "weights": weights,
                "objectives": [o.key for o in selection_objectives],
                "disabled_objectives": disabled_objectives,
                "invalid_candidates": invalid_candidates,
                "constraint_failures": constraint_failures,
                "normalize_method": self.normalize_method,
                "normalize_scope": self.normalize_scope,
                "bounds": bounds,
                "bandit": bandit_info,
                "scores": consensus.scores,
                "normalized": consensus.normalized,
            },
            toolchain=toolchain_info,
            flags=flags_info,
            winner=consensus.winner,
            winner_pipeline=pipeline_map.get(consensus.winner, ""),
            invalid_trial=invalid_trial,
            edit_success=edit_success,
            hypervolume=hv,
            hypervolume_delta=hv_delta,
            front=[(n, p.values) for n, p in consensus.front],
        )

        winner = consensus.winner
        win_metrics = metrics_objs.get(winner)
        winner_pipeline = pipeline_map.get(winner, "")
        return TrialResult(
            source=str(source_file),
            trial_id=trial_id,
            winner=winner,
            winner_pipeline=winner_pipeline,
            metrics=win_metrics,
            baseline_metrics=baseline_metrics,
            baseline_pipeline=baseline_pipeline,
            dialogue_rounds=dialogue_logs,
            front=[(n, p.values) for n, p in consensus.front],
            log=trial_log,
        )
