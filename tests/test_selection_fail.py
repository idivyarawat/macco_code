from __future__ import annotations

from pathlib import Path
from types import SimpleNamespace

from macco.agents.base import Proposal
from macco.benchmarks.spec import BenchmarkSpec
from macco.llvm.env import EnvOutcome
from macco.llvm.metrics import MeasureResult
from macco.negotiation.controller import NegotiationController


class DummyPolicy:
    def update(self, *args, **kwargs) -> None:
        return None


class DummyAgent:
    name = "dummy"

    def __init__(self) -> None:
        self.policy = DummyPolicy()

    def propose(self, **kwargs):
        return Proposal(passes=["instcombine"], rationale="test", source="dummy", valid=True)

    def revise(self, proposal, notes):
        return proposal

    def reward_for_metrics(self, metrics, baseline, ok: bool = True, pipeline_len: int | None = None) -> float:
        return 0.0


class FakeEnv:
    def __init__(self) -> None:
        self.registry = SimpleNamespace(passes=["instcombine"], pass_kinds={}, source="test", llvm_version="21.1.0")
        self.tc = SimpleNamespace(
            clang="clang",
            opt="opt",
            llc="llc",
            llvm_mca=None,
            clang_version="21.1.0",
            opt_version="21.1.0",
            llc_version="21.1.0",
            llvm_mca_version=None,
            llvm_version="21.1.0",
        )
        self.base_cflags = []
        self.target_cpu = ""
        self.target_triple = ""
        self.candidate_opt_level = "0"
        self.codegen_opt_level = "0"
        self.cfg = {"llvm": {"profile_name": "test"}}

    def emit_ir_text(self, source_file: Path) -> str:
        return "define i32 @main() { ret i32 0 }"

    def eval_baseline(self, benchmark: BenchmarkSpec, opt_level: str):
        metrics = MeasureResult(
            runtime_ms=1.0,
            runtime_std_ms=0.0,
            runtime_ci_low=1.0,
            runtime_ci_high=1.0,
            runtime_samples=[1.0],
            code_size_bytes=1,
            reg_pressure=1.0,
            reg_source="proxy",
            vec_score=1.0,
            vec_source="proxy",
            compile_ms=1.0,
        )
        return EnvOutcome(
            ok=True,
            metrics=metrics,
            stderr="",
            pipeline="-O0",
            pipeline_source="clang",
            commands=[],
            command_results=[],
        )

    def eval_pipeline(self, benchmark: BenchmarkSpec, passes: list[str]):
        return EnvOutcome(
            ok=False,
            metrics=None,
            stderr="invalid pipeline",
            pipeline="function(instcombine)",
            invalid_pipeline=True,
            validation_ok=False,
            validation_error="invalid pipeline",
            pipeline_source="validation",
            commands=[],
            command_results=[],
        )


def test_no_winner_when_all_candidates_fail(tmp_path: Path) -> None:
    cfg = {
        "search": {
            "dialogue_rounds": 0,
            "enable_critiques": False,
            "critique_edits": False,
            "fail_fast": False,
            "selection_method": "nsga2_tchebycheff",
            "normalize_method": "robust",
            "normalize_scope": "benchmark",
            "normalize_history": 50,
        },
        "llvm": {"baseline_opt_level": "O0", "baseline_levels": ["O0"], "profile_name": "test"},
        "objectives": {
            "runtime_weight": 1.0,
            "size_weight": 1.0,
            "reg_weight": 1.0,
            "vec_weight": 1.0,
            "compile_weight": 0.0,
            "allow_proxy": True,
        },
    }

    env = FakeEnv()
    agent = DummyAgent()
    controller = NegotiationController(cfg, agents=[agent], bandit=None, archive=None)

    src = tmp_path / "hello.c"
    src.write_text("int main(void) { return 0; }\n", encoding="utf-8")
    bench = BenchmarkSpec(name="hello", source=src, suite="smoke", expected_stdout="")

    result = controller.optimize_one(env=env, benchmark=bench, trial_id=0, update_policy=False)
    assert result.log.selection["valid"] is False
    assert result.log.selection["reason"] == "no_valid_candidates"
    assert result.log.selection["no_valid_candidates"] is True
    assert result.log.winner == "baseline"
    assert result.log.front == []
