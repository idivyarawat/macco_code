from __future__ import annotations

from macco.benchmarks.spec import BenchmarkSpec


def default_pipeline_baseline(env, benchmarks: list[BenchmarkSpec], levels: list[str]):
    for bench in benchmarks:
        baseline = env.eval_baseline(benchmark=bench, opt_level=str(env.cfg["llvm"].get("baseline_opt_level", "O2")).replace("O", ""))
        if not baseline.ok:
            print(f"[default] {bench.name}: baseline failed, skipping.")
            continue
        for level in levels:
            pipeline = f"default<{level}>"
            out = env.eval_pipeline_string(benchmark=bench, pipeline=pipeline, pipeline_source="default")
            print(f"[default] {bench.name} {pipeline}: ok={out.ok} metrics={out.metrics}")
