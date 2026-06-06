from __future__ import annotations

from macco.negotiation.objectives import ObjectiveSpec


def objective_specs_from_cfg(cfg: dict) -> list[ObjectiveSpec]:
    obj_cfg = cfg.get("objectives") or {}
    objectives = [
        ObjectiveSpec("runtime_ms", "min", float(obj_cfg.get("runtime_weight", 0.0))),
        ObjectiveSpec("code_size_bytes", "min", float(obj_cfg.get("size_weight", 0.0))),
        ObjectiveSpec("reg_pressure", "min", float(obj_cfg.get("reg_weight", 0.0))),
        ObjectiveSpec("vec_score", "max", float(obj_cfg.get("vec_weight", 0.0))),
    ]
    if float(obj_cfg.get("compile_weight", 0.0)) > 0.0:
        objectives.append(ObjectiveSpec("compile_ms", "min", float(obj_cfg.get("compile_weight", 0.0))))
    return [o for o in objectives if o.weight > 0.0]


def score_metrics(metrics, baseline_metrics, objectives: list[ObjectiveSpec]) -> float:
    if not objectives:
        return float(getattr(metrics, "runtime_ms", 0.0))
    score = 0.0
    for obj in objectives:
        val = float(getattr(metrics, obj.key))
        base = float(getattr(baseline_metrics, obj.key)) if baseline_metrics else None
        if base and base > 0:
            if obj.direction == "min":
                norm = val / base
            else:
                norm = base / val if val != 0 else 1e9
        else:
            norm = val if obj.direction == "min" else -val
        score += obj.weight * norm
    return score
