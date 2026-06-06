from __future__ import annotations
from dataclasses import dataclass
import json
from typing import Any

from macco.agents.editor import PipelineEdit


@dataclass
class CritiqueIssue:
    issue: str
    suspected_pass: str | None
    suggestion: str | None
    confidence: float


@dataclass
class CritiqueNote:
    critic: str
    target: str
    text: str
    issues: list[CritiqueIssue]
    edits: list[PipelineEdit]


def critique_prompt(
    critic_name: str,
    critic_objective: str,
    target_name: str,
    target_passes: list[str],
    target_rationale: str,
) -> str:
    return f"""
You are {critic_name}, an expert LLVM optimization agent specializing in: {critic_objective}.
Critique the proposed pass sequence from {target_name}.

Return JSON only with the following schema:
{{
  "issues": [
    {{
      "issue": "short problem statement",
      "suspected_pass": "pass name or null",
      "suggestion": "short improvement hint",
      "confidence": 0.0
    }}
  ],
  "edits": [
    {{
      "action": "add|remove|move",
      "pass": "pass name",
      "before": "pass name or null",
      "after": "pass name or null",
      "reason": "short rationale",
      "confidence": 0.0
    }}
  ]
}}

Rules:
- Keep 2-3 issues, 1-2 edits.
- Use only passes that appear in the target or LLVM pass vocabulary.
- Do not repeat cleanup additions; edits must be unique.

Target passes: {target_passes}
Target rationale: {target_rationale}
"""


def _parse_json(text: str) -> dict[str, Any] | None:
    if not text:
        return None
    start = text.find("{")
    end = text.rfind("}")
    if start == -1 or end == -1 or end <= start:
        return None
    try:
        return json.loads(text[start : end + 1])
    except Exception:
        return None


def parse_critique(text: str, critic: str, target: str) -> CritiqueNote:
    data = _parse_json(text) or {}
    issues = []
    edits = []
    for item in data.get("issues", []) or []:
        issues.append(
            CritiqueIssue(
                issue=str(item.get("issue", "")).strip(),
                suspected_pass=(item.get("suspected_pass") or None),
                suggestion=(item.get("suggestion") or None),
                confidence=float(item.get("confidence") or 0.0),
            )
        )
    for item in data.get("edits", []) or []:
        edits.append(
            PipelineEdit(
                action=str(item.get("action", "")).strip() or "add",
                pass_name=str(item.get("pass", "")).strip(),
                before=(item.get("before") or None),
                after=(item.get("after") or None),
                reason=(item.get("reason") or None),
                confidence=float(item.get("confidence") or 0.0),
            )
        )
    return CritiqueNote(critic=critic, target=target, text=text[:1200], issues=issues, edits=edits)
