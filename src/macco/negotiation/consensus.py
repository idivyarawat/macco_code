from __future__ import annotations
from dataclasses import dataclass

from macco.negotiation.objectives import ObjectiveSpec
from macco.negotiation.selection import select_consensus, SelectionResult


@dataclass
class ConsensusResult(SelectionResult):
    pass


def choose_consensus(
    metrics_map: dict[str, dict[str, float]],
    baseline: dict[str, float],
    objectives: list[ObjectiveSpec],
    weights: dict[str, float],
    method: str,
    bounds: dict[str, tuple[float, float]] | None = None,
) -> ConsensusResult:
    return select_consensus(metrics_map, baseline, objectives, weights, method, bounds=bounds)
