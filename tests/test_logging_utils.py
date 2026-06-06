from __future__ import annotations

import hashlib
import json
from pathlib import Path

from macco.logging_utils import RunLogger


def _sha(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def test_run_logger_stores_full_command_outputs(tmp_path: Path) -> None:
    cfg = {"logging": {"out_dir": str(tmp_path / "logs")}}
    runlog = RunLogger(cfg)

    baseline = {
        "ok": False,
        "pipeline": "p",
        "pipeline_source": "test",
        "command_results": [
            {"command": "echo baseline", "returncode": 1, "stdout": "base out", "stderr": "base err"},
        ],
    }
    candidate = {
        "ok": True,
        "pipeline": "p",
        "pipeline_source": "candidate",
        "command_results": [{"command": "echo candidate", "returncode": 0, "stdout": "cand out", "stderr": "cand err"}],
    }
    trial = {
        "trial_id": 1,
        "source": "unit",
        "benchmark": {"name": "bench"},
        "features": {},
        "baseline": baseline,
        "baselines": {},
        "proposals": [],
        "critiques": [],
        "revised": [],
        "candidates": {"cand": candidate},
        "selection": {},
        "toolchain": {},
        "flags": {},
        "winner": "cand",
        "winner_pipeline": "p",
        "invalid_trial": False,
        "front": [],
    }

    runlog.save_trial(trial)
    summary = runlog.summary_path.read_text(encoding="utf-8").strip().splitlines()
    assert summary
    row = json.loads(summary[-1])

    baseline_res = row["baseline"]["command_results"][0]
    stderr_path = Path(runlog.out_dir) / baseline_res["stderr_path"]
    stdout_path = Path(runlog.out_dir) / baseline_res["stdout_path"]

    assert stderr_path.read_text(encoding="utf-8") == "base err"
    assert stdout_path.read_text(encoding="utf-8") == "base out"
    assert baseline_res["stderr_sha256"] == _sha("base err")
    assert baseline_res["stdout_sha256"] == _sha("base out")

    cand_res = row["candidates"]["cand"]["command_results"][0]
    cand_stderr_path = Path(runlog.out_dir) / cand_res["stderr_path"]
    assert cand_stderr_path.read_text(encoding="utf-8") == "cand err"
    assert cand_res["stderr_sha256"] == _sha("cand err")
