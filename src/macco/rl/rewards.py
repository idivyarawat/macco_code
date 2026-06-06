from __future__ import annotations

from dataclasses import dataclass
from typing import Mapping

from macco.llvm.metrics import MeasureResult
from macco.negotiation.objectives import ObjectiveSpec


_OBJECTIVE_META = {
    "runtime_ms": ("min", "runtime_weight"),
    "code_size_bytes": ("min", "size_weight"),
    "reg_pressure": ("min", "reg_weight"),
    "vec_score": ("max", "vec_weight"),
    "compile_ms": ("min", "compile_weight"),
}


@dataclass(frozen=True)
class RewardResult:
    scalar: float
    vector: dict[str, float]
    penalties: dict[str, float]


def _objective_specs_from_cfg(obj_cfg: Mapping[str, object]) -> list[ObjectiveSpec]:
    specs: list[ObjectiveSpec] = []
    for key, (direction, weight_key) in _OBJECTIVE_META.items():
        weight = float(obj_cfg.get(weight_key, 0.0))
        if weight > 0.0:
            specs.append(ObjectiveSpec(key, direction, weight))
    return specs


def _metric_value(metrics: MeasureResult, key: str) -> float:
    return float(getattr(metrics, key, 0.0))


def _relative_delta(candidate: float, baseline: float, direction: str, eps: float) -> float:
    denom = max(abs(baseline), eps)
    if direction == "min":
        return (baseline - candidate) / denom
    return (candidate - baseline) / denom


def _parse_clip_range(value) -> tuple[float, float]:
    if isinstance(value, (list, tuple)) and len(value) == 2:
        return float(value[0]), float(value[1])
    return -2.0, 2.0


def _ci_overlap(a_lo: float, a_hi: float, b_lo: float, b_hi: float) -> bool:
    return not (a_hi < b_lo or b_hi < a_lo)


def compute_reward(
    metrics: MeasureResult | None,
    baseline: MeasureResult | None,
    objective_cfg: Mapping[str, object] | None = None,
    *,
    objective_key: str | None = None,
    ok: bool = True,
    reward_cfg: Mapping[str, object] | None = None,
    pipeline_len: int | None = None,
) -> RewardResult:
    """
    Compute scalar and vector rewards.

    - Vector entries are baseline-relative improvements per objective.
    - Scalar reward is a weighted sum (optionally normalized) plus penalties.
    - Invalid or missing metrics are penalized explicitly.
    - Runtime rewards can be damped when CI overlaps baseline (noise handling).
    """
    objective_cfg = dict(objective_cfg or {})
    reward_cfg = dict(reward_cfg or {})
    invalid_penalty = float(reward_cfg.get("invalid_penalty", -1.0))
    missing_baseline_penalty = float(reward_cfg.get("missing_baseline_penalty", -0.5))
    clip_low, clip_high = _parse_clip_range(reward_cfg.get("clip_range", (-2.0, 2.0)))
    noise_eps = float(reward_cfg.get("noise_epsilon", 0.0))
    runtime_ci_penalty = float(reward_cfg.get("runtime_ci_overlap_penalty", 0.5))
    normalize_weights = bool(reward_cfg.get("normalize_weights", True))
    length_penalty = float(reward_cfg.get("length_penalty", 0.0))
    length_penalty_after = int(reward_cfg.get("length_penalty_after", 0))

    if not ok or metrics is None:
        return RewardResult(scalar=invalid_penalty, vector={}, penalties={"invalid": invalid_penalty})
    if baseline is None:
        return RewardResult(
            scalar=missing_baseline_penalty,
            vector={},
            penalties={"missing_baseline": missing_baseline_penalty},
        )

    if objective_key:
        direction = _OBJECTIVE_META.get(objective_key, ("min", ""))[0]
        specs = [ObjectiveSpec(objective_key, direction, 1.0)]
    else:
        specs = _objective_specs_from_cfg(objective_cfg)
        if not specs:
            specs = [ObjectiveSpec("runtime_ms", "min", 1.0)]

    allow_proxy = bool(objective_cfg.get("allow_proxy", True))
    vector: dict[str, float] = {}
    penalties: dict[str, float] = {}

    for obj in specs:
        val = _metric_value(metrics, obj.key)
        base = _metric_value(baseline, obj.key)
        delta = _relative_delta(val, base, obj.direction, eps=1e-9)
        if abs(delta) < noise_eps:
            delta = 0.0
        if obj.key == "runtime_ms":
            m_lo = getattr(metrics, "runtime_ci_low", None)
            m_hi = getattr(metrics, "runtime_ci_high", None)
            b_lo = getattr(baseline, "runtime_ci_low", None)
            b_hi = getattr(baseline, "runtime_ci_high", None)
            if delta > 0 and None not in (m_lo, m_hi, b_lo, b_hi):
                if _ci_overlap(float(m_lo), float(m_hi), float(b_lo), float(b_hi)):
                    delta *= runtime_ci_penalty
        if obj.key == "reg_pressure" and not allow_proxy:
            if getattr(metrics, "reg_source", "") in {"proxy", "missing"}:
                delta = 0.0
        if obj.key == "vec_score" and not allow_proxy:
            if getattr(metrics, "vec_source", "") in {"proxy", "missing"}:
                delta = 0.0
        delta = max(clip_low, min(clip_high, delta))
        vector[obj.key] = delta

    scalar = sum(obj.weight * vector.get(obj.key, 0.0) for obj in specs)
    weight_sum = sum(obj.weight for obj in specs)
    if normalize_weights and weight_sum > 0:
        scalar /= weight_sum

    if pipeline_len is not None and length_penalty > 0.0:
        over = max(0, int(pipeline_len) - length_penalty_after)
        penalty = -length_penalty * float(over)
        penalties["length"] = penalty
        scalar += penalty

    return RewardResult(scalar=scalar, vector=vector, penalties=penalties)
