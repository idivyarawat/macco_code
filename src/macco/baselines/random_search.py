from __future__ import annotations
import random
from macco.llvm.pass_registry import PassRegistry
from macco.benchmarks.spec import BenchmarkSpec
from macco.baselines.utils import objective_specs_from_cfg, score_metrics

def random_search_baseline(
    env,
    benchmarks: list[BenchmarkSpec],
    registry: PassRegistry,
    trials: int = 30,
    budgets: list[int] | None = None,
):
    for bench in benchmarks:
        baseline = env.eval_baseline(
            benchmark=bench, opt_level=str(env.cfg["llvm"].get("baseline_opt_level", "O2")).replace("O", "")
        )
        if not baseline.ok:
            print(f"[random] {bench.name}: baseline failed, skipping.")
            continue
        objectives = objective_specs_from_cfg(env.cfg)
        budgets = budgets or list((env.cfg.get("baselines") or {}).get("random_budgets") or [8, 16, 24])
        trials_per_budget = int((env.cfg.get("baselines") or {}).get("random_trials_per_budget", trials))

        best = None
        for budget in budgets:
            for _ in range(trials_per_budget):
                k = max(1, min(int(budget), len(registry.passes)))
                passes = random.sample(registry.passes, k=k)
                out = env.eval_pipeline(benchmark=bench, passes=passes)
                if not out.ok or not out.metrics:
                    continue
                score = score_metrics(out.metrics, baseline.metrics, objectives)
                if best is None or score < best[0]:
                    best = (score, passes, out.metrics)
        print(f"[random] {bench.name}: best_score={best[0] if best else None}")
