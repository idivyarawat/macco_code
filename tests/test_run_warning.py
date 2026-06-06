from __future__ import annotations

from types import SimpleNamespace

from macco.logging_utils import update_candidate_stats, should_warn_all_candidates_failed


def test_warns_when_all_candidates_fail() -> None:
    stats: dict[str, int] = {}
    candidates = {
        "a": SimpleNamespace(ok=False),
        "b": SimpleNamespace(ok=False),
    }
    update_candidate_stats(stats, candidates)
    assert should_warn_all_candidates_failed(stats)


def test_no_warn_when_any_candidate_ok() -> None:
    stats: dict[str, int] = {}
    candidates = {
        "a": SimpleNamespace(ok=False),
        "b": SimpleNamespace(ok=True),
    }
    update_candidate_stats(stats, candidates)
    assert not should_warn_all_candidates_failed(stats)


def test_empty_candidates_do_not_count() -> None:
    stats: dict[str, int] = {}
    update_candidate_stats(stats, {})
    assert stats.get("trials", 0) == 0
    assert not should_warn_all_candidates_failed(stats)
