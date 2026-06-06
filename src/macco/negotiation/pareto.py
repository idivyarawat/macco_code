from __future__ import annotations
from dataclasses import dataclass

from macco.negotiation.objectives import ObjectiveSpec


@dataclass(frozen=True)
class Point:
    values: dict[str, float]


def dominates(a: Point, b: Point, objectives: list[ObjectiveSpec]) -> bool:
    def cmp(val, direction):
        return val if direction == "min" else -val

    A = [cmp(a.values[o.key], o.direction) for o in objectives]
    B = [cmp(b.values[o.key], o.direction) for o in objectives]
    return all(x <= y for x, y in zip(A, B)) and any(x < y for x, y in zip(A, B))


def pareto_front(points: list[tuple[str, Point]], objectives: list[ObjectiveSpec]):
    front = []
    for name, p in points:
        if any(dominates(p2, p, objectives) for _, p2 in points if p2 != p):
            continue
        front.append((name, p))
    return front
