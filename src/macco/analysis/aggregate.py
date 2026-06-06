from __future__ import annotations

import json
from pathlib import Path
from statistics import mean, pstdev
from typing import Iterable


def _mean_std(values: list[float]) -> dict[str, float | int | None]:
    if not values:
        return {"count": 0, "mean": None, "std": None}
    if len(values) == 1:
        return {"count": 1, "mean": values[0], "std": 0.0}
    return {"count": len(values), "mean": mean(values), "std": pstdev(values)}


def _safe_metrics(entry: dict | None) -> dict | None:
    if not isinstance(entry, dict):
        return None
    metrics = entry.get("metrics")
    if isinstance(metrics, dict):
        return metrics
    return None


def _speedup(candidate: dict, baseline: dict) -> float | None:
    cand_rt = float(candidate.get("runtime_ms", 0) or 0)
    base_rt = float(baseline.get("runtime_ms", 0) or 0)
    if cand_rt <= 0 or base_rt <= 0:
        return None
    return base_rt / cand_rt


def _size_ratio(candidate: dict, baseline: dict) -> float | None:
    cand_sz = float(candidate.get("code_size_bytes", 0) or 0)
    base_sz = float(baseline.get("code_size_bytes", 0) or 0)
    if cand_sz <= 0 or base_sz <= 0:
        return None
    return cand_sz / base_sz


def aggregate_runs(run_dirs: Iterable[str | Path]) -> dict[str, object]:
    run_dirs = [Path(p) for p in run_dirs]
    seeds = []
    speedups_o2: list[float] = []
    speedups_o3: list[float] = []
    size_o2: list[float] = []
    size_o3: list[float] = []
    failure_total = 0
    candidate_total = 0

    for run_dir in run_dirs:
        summary_path = Path(run_dir) / "summary.jsonl"
        if not summary_path.exists():
            continue
        seeds.append(str(run_dir))
        for line in summary_path.read_text(encoding="utf-8").splitlines():
            if not line.strip():
                continue
            try:
                trial = json.loads(line)
            except Exception:
                continue
            candidates = trial.get("candidates") or {}
            candidate_total += len(candidates)
            failure_total += sum(
                1
                for val in candidates.values()
                if not isinstance(val, dict)
                or not val.get("ok")
                or not _safe_metrics(val)
            )
            winner = trial.get("winner")
            winner_entry = candidates.get(winner) if isinstance(candidates, dict) else None
            winner_metrics = _safe_metrics(winner_entry)
            if not winner_metrics:
                continue

            baselines = trial.get("baselines") or {}
            base_o2 = _safe_metrics(baselines.get("O2"))
            base_o3 = _safe_metrics(baselines.get("O3"))

            sp_o2 = _speedup(winner_metrics, base_o2) if base_o2 else None
            sp_o3 = _speedup(winner_metrics, base_o3) if base_o3 else None
            sz_o2 = _size_ratio(winner_metrics, base_o2) if base_o2 else None
            sz_o3 = _size_ratio(winner_metrics, base_o3) if base_o3 else None

            if sp_o2 is not None:
                speedups_o2.append(sp_o2)
            if sp_o3 is not None:
                speedups_o3.append(sp_o3)
            if sz_o2 is not None:
                size_o2.append(sz_o2)
            if sz_o3 is not None:
                size_o3.append(sz_o3)

    failure_rate = None
    if candidate_total > 0:
        failure_rate = failure_total / float(candidate_total)

    return {
        "seeds": len(seeds),
        "seed_paths": seeds,
        "meets_minimum_seeds": len(seeds) >= 3,
        "failure_rate": failure_rate,
        "speedup_o2": _mean_std(speedups_o2),
        "speedup_o3": _mean_std(speedups_o3),
        "size_ratio_o2": _mean_std(size_o2),
        "size_ratio_o3": _mean_std(size_o3),
    }
