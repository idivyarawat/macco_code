from __future__ import annotations

from typing import Any
from pydantic import BaseModel, Field


class MetricsLog(BaseModel):
    runtime_ms: float
    runtime_std_ms: float
    runtime_ci_low: float
    runtime_ci_high: float
    runtime_samples: list[float]
    code_size_bytes: int
    reg_pressure: float
    reg_source: str
    vec_score: float
    vec_source: str
    compile_ms: float


class ProposalLog(BaseModel):
    agent: str
    passes: list[str]
    rationale: str
    source: str
    valid: bool
    edits: list[dict] | None = None


class CritiqueLog(BaseModel):
    critic: str
    target: str
    issues: list[dict]
    edits: list[dict]
    text: str


class EvaluationLog(BaseModel):
    ok: bool
    pipeline: str
    pipeline_source: str
    invalid_pipeline: bool = False
    unknown_passes: list[str] | None = None
    pass_remap: dict[str, str] | None = None
    ir_hash: str | None = None
    ir_size_bytes: int | None = None
    validation_ok: bool | None = None
    validation_error: str | None = None
    validation_command: str | None = None
    metrics: MetricsLog | None = None
    stderr: str | None = None
    cache_hit: bool = False
    correctness_ok: bool | None = None
    correctness_source: str | None = None
    correctness_hash: str | None = None
    correctness_output_hash: str | None = None
    correctness_stderr: str | None = None
    sanitizer_ok: bool | None = None
    sanitizer_stderr: str | None = None
    failure_stage: str | None = None
    failure_reason: str | None = None
    failure_command: str | None = None
    runtime_pvalue: float | None = None
    commands: list[str] | None = None
    command_results: list[dict[str, Any]] | None = None


class TrialLog(BaseModel):
    schema_version: str = Field(default="v2")
    source: str
    trial_id: int
    benchmark: dict[str, Any] | None = None
    features: dict[str, float]
    baseline: EvaluationLog
    baselines: dict[str, EvaluationLog] | None = None
    proposals: list[ProposalLog]
    critiques: list[CritiqueLog]
    revised: list[ProposalLog]
    candidates: dict[str, EvaluationLog]
    selection: dict[str, Any]
    toolchain: dict[str, Any] | None = None
    flags: dict[str, Any] | None = None
    winner: str
    winner_pipeline: str
    invalid_trial: bool = False
    edit_success: dict[str, Any] | None = None
    hypervolume: float | None = None
    hypervolume_delta: float | None = None
    front: list[Any]
