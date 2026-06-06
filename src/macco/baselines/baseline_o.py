from __future__ import annotations
from rich.console import Console
from macco.benchmarks.spec import BenchmarkSpec

console = Console()


def baseline_opt_levels(env, benchmarks: list[BenchmarkSpec], levels: list[str]):
    for bench in benchmarks:
        console.print(f"[bold]Baselines for[/bold] {bench.name}")
        for level in levels:
            out = env.eval_baseline(benchmark=bench, opt_level=level.replace("O", ""))
            console.print(f"  -{level}: ok={out.ok} pipeline='{out.pipeline}' metrics={out.metrics}")
