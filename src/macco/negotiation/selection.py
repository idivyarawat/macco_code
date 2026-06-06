from __future__ import annotations

from dataclasses import dataclass
from typing import Any
import numpy as np

from macco.negotiation.objectives import ObjectiveSpec
from macco.negotiation.pareto import pareto_front, Point


@dataclass
class SelectionResult:
    winner: str
    front: list[tuple[str, Point]]
    scores: dict[str, float]
    normalized: dict[str, dict[str, float]]


def normalize_metrics(
    metrics_map: dict[str, dict[str, float]],
    baseline: dict[str, float],
    objectives: list[ObjectiveSpec],
    bounds: dict[str, tuple[float, float]] | None = None,
) -> dict[str, dict[str, float]]:
    if bounds is None:
        bounds = compute_bounds(metrics_map, baseline, objectives, method="robust")
    normed: dict[str, dict[str, float]] = {}
    for name, m in metrics_map.items():
        row = {}
        for obj in objectives:
            val = float(m.get(obj.key, 0.0))
            lo, hi = bounds.get(obj.key, (val, val))
            denom = max(hi - lo, 1e-9)
            if obj.direction == "min":
                norm = (val - lo) / denom
            else:
                norm = (hi - val) / denom
            row[obj.key] = float(min(max(norm, 0.0), 1.0))
        normed[name] = row
    return normed


def compute_bounds(
    metrics_map: dict[str, dict[str, float]],
    baseline: dict[str, float],
    objectives: list[ObjectiveSpec],
    method: str = "robust",
) -> dict[str, tuple[float, float]]:
    bounds: dict[str, tuple[float, float]] = {}
    for obj in objectives:
        values = [float(m.get(obj.key, 0.0)) for m in metrics_map.values()]
        if obj.key in baseline:
            values.append(float(baseline.get(obj.key, 0.0)))
        if not values:
            bounds[obj.key] = (0.0, 1.0)
            continue
        arr = np.array(values, dtype=np.float32)
        if method == "minmax":
            lo = float(np.min(arr))
            hi = float(np.max(arr))
        else:
            lo = float(np.percentile(arr, 25))
            hi = float(np.percentile(arr, 75))
            if hi <= lo:
                lo = float(np.min(arr))
                hi = float(np.max(arr))
        if hi <= lo:
            hi = lo + 1.0
        bounds[obj.key] = (lo, hi)
    return bounds


def approximate_hypervolume(front: list[tuple[str, Point]], ref: dict[str, float], samples: int = 2000, seed: int = 0) -> float:
    if not front:
        return 0.0
    keys = list(ref.keys())
    dim = len(keys)
    rng = np.random.default_rng(seed)
    ref_vec = np.array([ref[k] for k in keys], dtype=np.float32)
    if np.any(ref_vec <= 0):
        return 0.0
    pts = np.array([[p.values[k] for k in keys] for _, p in front], dtype=np.float32)
    # Clamp points to [0, ref] for Monte Carlo stability.
    pts = np.clip(pts, 0.0, ref_vec)
    samples_mat = rng.random((samples, dim)).astype(np.float32) * ref_vec
    dominated = 0
    for s in samples_mat:
        if np.any(s < 0):
            continue
        if np.all(pts <= s, axis=1).any():
            dominated += 1
    volume = float(np.prod(ref_vec))
    return volume * (dominated / max(samples, 1))


def _tchebycheff_score(values: dict[str, float], ideal: dict[str, float], weights: dict[str, float]) -> float:
    score = 0.0
    for k, v in values.items():
        w = weights.get(k, 0.0)
        score = max(score, w * abs(v - ideal.get(k, 0.0)))
    return score


def _crowding_distance(front: list[tuple[str, Point]], objectives: list[ObjectiveSpec]) -> dict[str, float]:
    if not front:
        return {}
    distances = {name: 0.0 for name, _ in front}
    for obj in objectives:
        sorted_front = sorted(front, key=lambda item: item[1].values[obj.key])
        distances[sorted_front[0][0]] = float("inf")
        distances[sorted_front[-1][0]] = float("inf")
        vals = [p.values[obj.key] for _, p in sorted_front]
        vmin, vmax = min(vals), max(vals)
        if vmax == vmin:
            continue
        for i in range(1, len(sorted_front) - 1):
            prev_v = sorted_front[i - 1][1].values[obj.key]
            next_v = sorted_front[i + 1][1].values[obj.key]
            distances[sorted_front[i][0]] += (next_v - prev_v) / (vmax - vmin)
    return distances


def select_consensus(
    metrics_map: dict[str, dict[str, float]],
    baseline: dict[str, float],
    objectives: list[ObjectiveSpec],
    weights: dict[str, float],
    method: str,
    bounds: dict[str, tuple[float, float]] | None = None,
) -> SelectionResult:
    normalized = normalize_metrics(metrics_map, baseline, objectives, bounds=bounds)
    if not normalized:
        return SelectionResult(winner="", front=[], scores={}, normalized={})
    points = []
    for name, vals in normalized.items():
        points.append((name, Point(values=vals)))
    norm_objectives = [ObjectiveSpec(o.key, "min", o.weight) for o in objectives]
    front = pareto_front(points, norm_objectives)

    scores = {}
    if method in {"nsga2", "nsga2_tchebycheff"}:
        # NSGA-II: pick from first front, break ties by crowding or tchebycheff.
        crowd = _crowding_distance(front, norm_objectives)
        if method == "nsga2_tchebycheff":
            ideal = {k: min(v[k] for v in normalized.values()) for k in normalized[next(iter(normalized))]}
            for name, p in front:
                scores[name] = _tchebycheff_score(p.values, ideal, weights)
            winner = min(front, key=lambda item: scores[item[0]])[0]
        else:
            # Max crowding distance (diversity)
            winner = max(front, key=lambda item: crowd.get(item[0], 0.0))[0]
    elif method == "tchebycheff":
        ideal = {k: min(v[k] for v in normalized.values()) for k in normalized[next(iter(normalized))]}
        for name, vals in normalized.items():
            scores[name] = _tchebycheff_score(vals, ideal, weights)
        winner = min(scores.items(), key=lambda kv: kv[1])[0]
    elif method == "hypervolume":
        # Approximate hypervolume contribution with a simple product to a reference point.
        ref = {k: max(v[k] for v in normalized.values()) + 1.0 for k in normalized[next(iter(normalized))]}
        for name, vals in normalized.items():
            vol = 1.0
            for k, v in vals.items():
                vol *= max(0.0, ref[k] - v)
            scores[name] = -vol
        winner = min(scores.items(), key=lambda kv: kv[1])[0]
    else:
        # Weighted sum on normalized values (fallback)
        for name, vals in normalized.items():
            scores[name] = sum(weights.get(k, 0.0) * vals[k] for k in vals)
        winner = min(scores.items(), key=lambda kv: kv[1])[0]

    return SelectionResult(winner=winner, front=front, scores=scores, normalized=normalized)


def selection_reward(normalized: dict[str, dict[str, float]], winner: str) -> float:
    # Reward higher improvements => lower normalized values.
    vals = normalized[winner]
    return float(sum(max(0.0, 1.0 - v) for v in vals.values()) / max(len(vals), 1))
