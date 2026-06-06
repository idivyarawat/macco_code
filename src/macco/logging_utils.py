from __future__ import annotations

import hashlib
import json
import re
from pathlib import Path
from datetime import datetime
from dataclasses import asdict, is_dataclass
from typing import Any

from macco.logging_schema import TrialLog


def _safe_name(text: str) -> str:
    cleaned = re.sub(r"[^A-Za-z0-9._-]+", "_", text).strip("_")
    return cleaned or "log"


class RunLogger:
    def __init__(self, cfg: dict):
        out_root = Path(cfg["logging"]["out_dir"])
        out_root.mkdir(parents=True, exist_ok=True)
        stamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        self.out_dir = out_root / f"run_{stamp}"
        self.out_dir.mkdir(parents=True, exist_ok=True)
        self.summary_path = self.out_dir / "summary.jsonl"

    def _artifact_dir(self) -> Path:
        path = self.out_dir / "artifacts"
        path.mkdir(parents=True, exist_ok=True)
        return path

    def _write_text_artifact(self, content: str, parts: list[str]) -> tuple[str, str]:
        text = str(content)
        digest = hashlib.sha256(text.encode("utf-8", errors="ignore")).hexdigest()
        filename = "_".join(_safe_name(p) for p in parts if p)
        if not filename:
            filename = "log"
        path = self._artifact_dir() / f"{filename}.txt"
        path.write_text(text, encoding="utf-8", errors="ignore")
        rel = path.relative_to(self.out_dir)
        return str(rel), digest

    def _annotate_eval_log(self, eval_log: dict[str, Any] | None, base_label: str, tag: str) -> dict[str, Any] | None:
        if not eval_log:
            return eval_log
        log_copy = dict(eval_log)
        results = log_copy.get("command_results") or []
        if not isinstance(results, list) or not results:
            return log_copy
        annotated = []
        for idx, res in enumerate(results):
            entry = dict(res)
            for stream in ("stdout", "stderr"):
                content = entry.get(stream)
                if content:
                    path, digest = self._write_text_artifact(content, [base_label, tag, f"cmd{idx}", stream])
                    entry[f"{stream}_path"] = path
                    entry[f"{stream}_sha256"] = digest
            annotated.append(entry)
        log_copy["command_results"] = annotated
        return log_copy

    def _materialize_command_outputs(self, payload: dict[str, Any]) -> dict[str, Any]:
        trial_id = payload.get("trial_id")
        bench = payload.get("benchmark") or {}
        bench_name = bench.get("name") or bench.get("benchmark_id") or bench.get("id") or "benchmark"
        base_label = _safe_name(f"{bench_name}_t{trial_id}" if trial_id is not None else str(bench_name))

        baseline_log = payload.get("baseline")
        if baseline_log is not None:
            payload["baseline"] = self._annotate_eval_log(baseline_log, base_label, "baseline")

        baselines = payload.get("baselines")
        if baselines:
            payload["baselines"] = {
                name: self._annotate_eval_log(log, base_label, f"baseline_{_safe_name(name)}")
                for name, log in baselines.items()
            }
        candidates = payload.get("candidates")
        if candidates:
            payload["candidates"] = {
                name: self._annotate_eval_log(log, base_label, f"candidate_{_safe_name(name)}")
                for name, log in candidates.items()
            }
        return payload

    @staticmethod
    def _normalize_payload(trial: TrialLog | dict | Any) -> dict:
        if isinstance(trial, TrialLog):
            return trial.model_dump(exclude_none=False, exclude_defaults=False)
        if is_dataclass(trial):
            return asdict(trial)
        if isinstance(trial, dict):
            return dict(trial)
        return dict(trial.__dict__)

    def save_trial(self, trial: TrialLog | dict):
        payload = self._normalize_payload(trial)
        payload = self._materialize_command_outputs(payload)
        with self.summary_path.open("a", encoding="utf-8") as f:
            f.write(json.dumps(payload, default=str) + "\n")

    def save_summary(self, results: list):
        # Legacy summary writer.
        with self.summary_path.open("w", encoding="utf-8") as f:
            for r in results:
                row = self._materialize_command_outputs(self._normalize_payload(r))
                f.write(json.dumps(row, default=str) + "\n")


def update_candidate_stats(stats: dict[str, int], candidates: dict | None) -> None:
    if not candidates:
        return
    stats["trials"] = stats.get("trials", 0) + 1
    if any(getattr(cand, "ok", False) for cand in candidates.values()):
        stats["trials_with_candidate_success"] = stats.get("trials_with_candidate_success", 0) + 1


def should_warn_all_candidates_failed(stats: dict[str, int]) -> bool:
    return stats.get("trials", 0) > 0 and stats.get("trials_with_candidate_success", 0) == 0
