from __future__ import annotations

import json
from pathlib import Path

from macco.analysis.aggregate import aggregate_runs


def _write_summary(run_dir: Path, winner_runtime: float, baseline_o2: float, baseline_o3: float) -> None:
    run_dir.mkdir(parents=True, exist_ok=True)
    summary_path = run_dir / "summary.jsonl"
    payload = {
        "winner": "cand",
        "candidates": {
            "cand": {
                "ok": True,
                "metrics": {
                    "runtime_ms": winner_runtime,
                    "code_size_bytes": 90,
                },
            },
            "fail": {
                "ok": False,
                "metrics": None,
            },
        },
        "baselines": {
            "O2": {"metrics": {"runtime_ms": baseline_o2, "code_size_bytes": 100}},
            "O3": {"metrics": {"runtime_ms": baseline_o3, "code_size_bytes": 95}},
        },
    }
    summary_path.write_text(json.dumps(payload), encoding="utf-8")


def test_aggregate_runs_computes_mean_std(tmp_path: Path) -> None:
    _write_summary(tmp_path / "run1", winner_runtime=10.0, baseline_o2=20.0, baseline_o3=25.0)
    _write_summary(tmp_path / "run2", winner_runtime=12.0, baseline_o2=24.0, baseline_o3=30.0)
    _write_summary(tmp_path / "run3", winner_runtime=15.0, baseline_o2=30.0, baseline_o3=33.0)

    stats = aggregate_runs([tmp_path / "run1", tmp_path / "run2", tmp_path / "run3"])

    assert stats["seeds"] == 3
    assert stats["meets_minimum_seeds"] is True
    assert stats["failure_rate"] == 0.5  # three failures out of six candidates

    sp_o2 = stats["speedup_o2"]
    assert sp_o2["count"] == 3
    assert round(sp_o2["mean"], 3) == 2.0

    size_o2 = stats["size_ratio_o2"]
    assert size_o2["count"] == 3
    assert size_o2["mean"] == 0.9
