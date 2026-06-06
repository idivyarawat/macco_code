from macco.negotiation.pareto import Point, dominates, pareto_front
from macco.negotiation.objectives import ObjectiveSpec

def test_pareto():
    objectives = [
        ObjectiveSpec("runtime_ms", "min", 0.5),
        ObjectiveSpec("code_size_bytes", "min", 0.3),
        ObjectiveSpec("reg_pressure", "min", 0.1),
        ObjectiveSpec("vec_score", "max", 0.1),
    ]
    pts = [
        ("a", Point(values={"runtime_ms": 10, "code_size_bytes": 100, "reg_pressure": 50, "vec_score": 2})),
        ("b", Point(values={"runtime_ms": 9, "code_size_bytes": 110, "reg_pressure": 50, "vec_score": 2})),
        ("c", Point(values={"runtime_ms": 10, "code_size_bytes": 100, "reg_pressure": 60, "vec_score": 2})),
    ]
    fr = pareto_front(pts, objectives)
    assert len(fr) >= 1
