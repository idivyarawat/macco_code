from __future__ import annotations

from dataclasses import dataclass
from typing import Iterable
import numpy as np

from macco.llvm.metrics import MeasureResult


@dataclass
class ArchiveEntry:
    passes: list[str]
    features: np.ndarray
    metrics: MeasureResult
    source: str
    pipeline: str


class PipelineArchive:
    def __init__(self, max_entries: int = 2000, similarity_weight: float = 0.3, seed: int | None = None) -> None:
        self.max_entries = int(max_entries)
        self.similarity_weight = float(similarity_weight)
        self.rng = np.random.default_rng(seed)
        self._entries: list[ArchiveEntry] = []
        self._by_pipeline: dict[str, ArchiveEntry] = {}

    def _objective_value(self, entry: ArchiveEntry, objective_key: str) -> float | None:
        m = entry.metrics
        if objective_key == "runtime_ms":
            return m.runtime_ms
        if objective_key == "code_size_bytes":
            return float(m.code_size_bytes)
        if objective_key == "reg_pressure":
            if m.reg_source == "proxy":
                return None
            return m.reg_pressure
        if objective_key == "vec_score":
            if m.vec_source == "proxy":
                return None
            return m.vec_score
        if objective_key == "compile_ms":
            return m.compile_ms
        return None

    def add(self, passes: list[str], features: np.ndarray, metrics: MeasureResult, source: str, pipeline: str) -> None:
        if not passes:
            return
        if pipeline in self._by_pipeline:
            # Keep the faster pipeline for tie-breaking.
            existing = self._by_pipeline[pipeline]
            if metrics.runtime_ms >= existing.metrics.runtime_ms:
                return
        entry = ArchiveEntry(passes=list(passes), features=features, metrics=metrics, source=source, pipeline=pipeline)
        self._by_pipeline[pipeline] = entry
        self._entries.append(entry)
        if len(self._entries) > self.max_entries:
            drop = self._entries.pop(0)
            if self._by_pipeline.get(drop.pipeline) is drop:
                del self._by_pipeline[drop.pipeline]

    def sample(self, features: np.ndarray, objective_key: str, top_k: int = 5) -> list[ArchiveEntry]:
        if not self._entries:
            return []
        feats = features.astype(np.float32, copy=False)
        scored = []
        feats_norm = np.linalg.norm(feats) + 1e-9
        for entry in self._entries:
            val = self._objective_value(entry, objective_key)
            if val is None:
                continue
            # Lower is better for most objectives except vec_score.
            if objective_key == "vec_score":
                obj_score = float(val)
            else:
                obj_score = -float(val)
            sim = 0.0
            if entry.features is not None and entry.features.size == feats.size:
                denom = (np.linalg.norm(entry.features) * feats_norm) + 1e-9
                sim = float(entry.features @ feats) / denom
            scored.append((obj_score + self.similarity_weight * sim, entry))
        if not scored:
            return []
        scored.sort(key=lambda item: item[0], reverse=True)
        return [entry for _, entry in scored[: max(top_k, 1)]]
