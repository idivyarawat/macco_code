from macco.negotiation.selection import select_consensus
from macco.negotiation.objectives import ObjectiveSpec


def test_selection_tchebycheff():
    metrics = {
        "a": {"runtime_ms": 10, "code_size_bytes": 100, "reg_pressure": 50, "vec_score": 2, "compile_ms": 5},
        "b": {"runtime_ms": 12, "code_size_bytes": 90, "reg_pressure": 45, "vec_score": 1, "compile_ms": 6},
    }
    baseline = {"runtime_ms": 15, "code_size_bytes": 120, "reg_pressure": 60, "vec_score": 1, "compile_ms": 8}
    objectives = [
        ObjectiveSpec("runtime_ms", "min", 0.4),
        ObjectiveSpec("code_size_bytes", "min", 0.3),
        ObjectiveSpec("reg_pressure", "min", 0.2),
        ObjectiveSpec("vec_score", "max", 0.1),
    ]
    weights = {o.key: o.weight for o in objectives}
    res = select_consensus(metrics, baseline, objectives, weights, method="tchebycheff")
    assert res.winner in metrics
