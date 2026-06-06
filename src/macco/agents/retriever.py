from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
import json
from typing import Iterable

import numpy as np

from macco.llvm.features import extract_ir_features, FEATURE_ORDER, IRFeatures
from macco.llvm.passes import parse_pipeline_text
from macco.llvm.pass_registry import PassRegistry


@dataclass
class PipelineCandidate:
    passes: list[str]
    score: float
    source: str


class PipelineRetriever:
    def __init__(self, runs_dir: Path, registry: PassRegistry, max_entries: int = 500):
        self.registry = registry
        self.max_entries = max_entries
        self._features: list[np.ndarray] = []
        self._pipelines: list[list[str]] = []
        self._sources: list[str] = []
        self._load_runs(runs_dir)

    def _load_runs(self, runs_dir: Path) -> None:
        if not runs_dir.exists():
            return
        entries = 0
        for summary in runs_dir.glob("run_*/summary.jsonl"):
            try:
                for line in summary.read_text(encoding="utf-8", errors="ignore").splitlines():
                    if entries >= self.max_entries:
                        return
                    if not line.strip():
                        continue
                    data = json.loads(line)
                    pipeline_text = data.get("winner_pipeline") or ""
                    if not pipeline_text:
                        continue
                    passes = parse_pipeline_text(pipeline_text)
                    unknown = self.registry.validate(passes)
                    if unknown or not passes:
                        continue
                    src = data.get("source") or ""
                    feats_dict = data.get("features")
                    if feats_dict:
                        try:
                            feats = IRFeatures(values=feats_dict).vector(FEATURE_ORDER)
                        except Exception:
                            continue
                    else:
                        if not src:
                            continue
                        src_path = Path(src)
                        if not src_path.exists():
                            # Try relative to runs dir parent.
                            src_path = (runs_dir / ".." / src).resolve()
                        if not src_path.exists():
                            continue
                        ir_text = src_path.read_text(encoding="utf-8", errors="ignore")
                        feats = extract_ir_features(ir_text).vector(FEATURE_ORDER)
                    source_label = src if src else str(summary)
                    self._features.append(feats)
                    self._pipelines.append(passes)
                    self._sources.append(source_label)
                    entries += 1
            except Exception:
                continue

    def retrieve(self, features: np.ndarray, top_k: int = 3) -> list[PipelineCandidate]:
        count = min(len(self._features), len(self._pipelines), len(self._sources))
        if count == 0:
            return []
        feats = features.astype(np.float32, copy=False)
        mats = np.stack(self._features[:count], axis=0)
        denom = (np.linalg.norm(mats, axis=1) * np.linalg.norm(feats) + 1e-9)
        sims = (mats @ feats) / denom
        idx = np.argsort(-sims)[: top_k]
        out = []
        for i in idx:
            j = int(i)
            out.append(
                PipelineCandidate(
                    passes=list(self._pipelines[j]),
                    score=float(sims[j]),
                    source=self._sources[j],
                )
            )
        return out
