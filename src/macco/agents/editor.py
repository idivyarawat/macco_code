from __future__ import annotations

from dataclasses import dataclass
from typing import Iterable

from macco.llvm.pass_registry import PassRegistry


@dataclass(frozen=True)
class PipelineEdit:
    action: str  # "add" | "remove" | "move"
    pass_name: str
    before: str | None = None
    after: str | None = None
    reason: str | None = None
    confidence: float | None = None


CLEANUP_PASSES = ["instcombine", "simplifycfg"]


def sanitize_edits(
    pipeline: list[str],
    edits: Iterable[PipelineEdit],
    registry: PassRegistry,
    max_edits: int,
) -> list[PipelineEdit]:
    passes = list(pipeline)
    known = set(registry.passes)
    cleaned: list[PipelineEdit] = []
    seen = set()
    ordered = sorted(
        edits,
        key=lambda e: float(e.confidence or 0.0),
        reverse=True,
    )
    for edit in ordered:
        if len(cleaned) >= max_edits:
            break
        action = (edit.action or "").strip().lower()
        if action not in {"add", "remove", "move"}:
            continue
        if edit.pass_name not in known:
            continue
        if action == "add" and edit.pass_name in passes:
            continue
        if action in {"remove", "move"} and edit.pass_name not in passes:
            continue
        before = edit.before if edit.before in passes else None
        after = edit.after if edit.after in passes else None
        if before and after:
            after = None
        key = (action, edit.pass_name, before, after)
        if key in seen:
            continue
        if action == "add" and edit.pass_name in CLEANUP_PASSES and edit.pass_name in passes:
            continue
        seen.add(key)
        cleaned.append(
            PipelineEdit(
                action=action,
                pass_name=edit.pass_name,
                before=before,
                after=after,
                reason=edit.reason,
                confidence=edit.confidence,
            )
        )
    return cleaned


def apply_edits(
    pipeline: list[str],
    edits: Iterable[PipelineEdit],
    registry: PassRegistry,
    max_passes: int,
) -> list[str]:
    passes = [p for p in pipeline if p in registry.passes]
    for edit in edits:
        if edit.pass_name not in registry.passes:
            continue
        if edit.action == "remove":
            passes = [p for p in passes if p != edit.pass_name]
        elif edit.action == "add":
            if edit.pass_name in passes:
                continue
            if edit.before and edit.before in passes:
                idx = passes.index(edit.before)
                passes.insert(idx, edit.pass_name)
            elif edit.after and edit.after in passes:
                idx = passes.index(edit.after)
                passes.insert(idx + 1, edit.pass_name)
            else:
                passes.append(edit.pass_name)
        elif edit.action == "move":
            if edit.pass_name in passes:
                passes.remove(edit.pass_name)
            if edit.before and edit.before in passes:
                idx = passes.index(edit.before)
                passes.insert(idx, edit.pass_name)
            elif edit.after and edit.after in passes:
                idx = passes.index(edit.after)
                passes.insert(idx + 1, edit.pass_name)
            else:
                passes.append(edit.pass_name)

    # De-dup and enforce cleanup passes at end.
    seen = set()
    deduped = []
    for p in passes:
        if p in seen:
            continue
        seen.add(p)
        deduped.append(p)
    # Move cleanup passes to end if present.
    cleanup = [p for p in deduped if p in CLEANUP_PASSES]
    deduped = [p for p in deduped if p not in CLEANUP_PASSES] + cleanup

    if max_passes > 0:
        deduped = deduped[:max_passes]
    return deduped
