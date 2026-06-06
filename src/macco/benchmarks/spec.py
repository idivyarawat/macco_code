from __future__ import annotations

from dataclasses import dataclass
import hashlib
import json
from pathlib import Path
from typing import Iterable


@dataclass(frozen=True)
class BenchmarkSpec:
    name: str
    source: Path
    suite: str | None = None
    args: list[str] | None = None
    stdin: str | None = None
    stdin_path: Path | None = None
    expected_stdout: str | None = None
    expected_stdout_path: Path | None = None
    expected_hash: str | None = None
    timeout_s: float | None = None
    workdir: Path | None = None
    env: dict[str, str] | None = None
    tags: list[str] | None = None

    def stdin_text(self) -> str | None:
        if self.stdin is not None:
            return self.stdin
        if self.stdin_path and self.stdin_path.exists():
            return self.stdin_path.read_text(encoding="utf-8", errors="ignore")
        return None

    def expected_text(self) -> str | None:
        if self.expected_stdout is not None:
            return self.expected_stdout
        if self.expected_stdout_path and self.expected_stdout_path.exists():
            return self.expected_stdout_path.read_text(encoding="utf-8", errors="ignore")
        return None

    def expected_digest(self) -> str | None:
        if self.expected_hash:
            return self.expected_hash
        text = self.expected_text()
        if text is None:
            return None
        return hashlib.sha256(text.encode("utf-8")).hexdigest()

    def identifier(self) -> str:
        if self.suite:
            return f"{self.suite}:{self.name}"
        return self.name

    def output_hash(self, text: str) -> str:
        return hashlib.sha256(text.encode("utf-8")).hexdigest()


def _load_manifest(manifest_path: Path) -> list[BenchmarkSpec]:
    out: list[BenchmarkSpec] = []
    for line in manifest_path.read_text(encoding="utf-8", errors="ignore").splitlines():
        if not line.strip():
            continue
        row = json.loads(line)
        src = Path(row["source"])
        if not src.is_absolute():
            src = (manifest_path.parent / src).resolve()
        out.append(
            BenchmarkSpec(
                name=row.get("name") or src.stem,
                source=src,
                suite=row.get("suite"),
                args=list(row.get("args") or []),
                stdin=row.get("stdin"),
                stdin_path=Path(row["stdin_path"]).resolve() if row.get("stdin_path") else None,
                expected_stdout=row.get("expected_stdout"),
                expected_stdout_path=Path(row["expected_stdout_path"]).resolve() if row.get("expected_stdout_path") else None,
                expected_hash=row.get("expected_hash"),
                timeout_s=float(row["timeout_s"]) if row.get("timeout_s") is not None else None,
                workdir=Path(row["workdir"]).resolve() if row.get("workdir") else None,
                env=dict(row.get("env") or {}),
                tags=list(row.get("tags") or []) or None,
            )
        )
    return out


def _discover_sources(root: Path, extensions: Iterable[str]) -> list[Path]:
    sources: list[Path] = []
    for ext in extensions:
        sources.extend(root.rglob(f"*{ext}"))
    return sorted(set(sources))


def load_benchmarks(
    bench_dir: Path,
    manifest: Path | None = None,
    suite_name: str | None = None,
    min_count: int | None = None,
    extensions: Iterable[str] = (".c",),
) -> list[BenchmarkSpec]:
    bench_dir = Path(bench_dir)
    if manifest and manifest.exists():
        specs = _load_manifest(manifest)
    else:
        sources = _discover_sources(bench_dir, extensions)
        specs = [
            BenchmarkSpec(
                name=src.stem,
                source=src,
                suite=suite_name or bench_dir.name,
            )
            for src in sources
        ]
    if min_count is not None and len(specs) < min_count:
        raise SystemExit(f"Benchmark suite too small: {len(specs)} found, need >= {min_count}")
    return specs
