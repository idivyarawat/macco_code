from __future__ import annotations

from dataclasses import dataclass


@dataclass(frozen=True)
class ObjectiveSpec:
    key: str
    direction: str  # "min" or "max"
    weight: float
