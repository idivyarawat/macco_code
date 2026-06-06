from __future__ import annotations
import optuna
from macco.llvm.pass_registry import PassRegistry
from macco.benchmarks.spec import BenchmarkSpec
from macco.baselines.utils import objective_specs_from_cfg

def optuna_baseline(env, benchmarks: list[BenchmarkSpec], registry: PassRegistry, trials: int = 30):
    for bench in benchmarks:
        baseline = env.eval_baseline(benchmark=bench, opt_level=str(env.cfg["llvm"].get("baseline_opt_level", "O2")).replace("O", ""))
        if not baseline.ok:
            print(f"[optuna] {bench.name}: baseline failed, skipping.")
            continue
        objectives = objective_specs_from_cfg(env.cfg)
        if not objectives:
            objectives = objective_specs_from_cfg({"objectives": {"runtime_weight": 1.0}})
        directions = ["minimize" if o.direction == "min" else "maximize" for o in objectives]
        def objective(trial: optuna.Trial):
            k = trial.suggest_int("k", 3, 18)
            passes = []
            for i in range(k):
                p = trial.suggest_categorical(f"p{i}", registry.passes)
                if p not in passes:
                    passes.append(p)
            out = env.eval_pipeline(benchmark=bench, passes=passes)
            if not out.ok or not out.metrics:
                values = []
                for o in objectives:
                    values.append(1e12 if o.direction == "min" else -1e12)
                return values
            values = []
            for o in objectives:
                values.append(float(getattr(out.metrics, o.key)))
            return values

        study = optuna.create_study(directions=directions)
        study.optimize(objective, n_trials=trials)
        print(f"[optuna] {bench.name}: best_trials={len(study.best_trials)}")
