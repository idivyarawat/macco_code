from __future__ import annotations

from dataclasses import dataclass
import hashlib
import json
from pathlib import Path
import shutil
from typing import Any

from macco.llvm.metrics import MeasureResult


def _hash_payload(payload: dict[str, Any]) -> str:
    blob = json.dumps(payload, sort_keys=True, separators=(",", ":"))
    return hashlib.sha256(blob.encode("utf-8")).hexdigest()


def _metrics_to_dict(m: MeasureResult) -> dict[str, Any]:
    return {
        "runtime_ms": m.runtime_ms,
        "runtime_std_ms": m.runtime_std_ms,
        "runtime_ci_low": m.runtime_ci_low,
        "runtime_ci_high": m.runtime_ci_high,
        "runtime_samples": list(m.runtime_samples),
        "code_size_bytes": m.code_size_bytes,
        "reg_pressure": m.reg_pressure,
        "reg_source": m.reg_source,
        "vec_score": m.vec_score,
        "vec_source": m.vec_source,
        "compile_ms": m.compile_ms,
    }


def _metrics_from_dict(data: dict[str, Any]) -> MeasureResult | None:
    try:
        return MeasureResult(
            runtime_ms=float(data["runtime_ms"]),
            runtime_std_ms=float(data["runtime_std_ms"]),
            runtime_ci_low=float(data.get("runtime_ci_low", data["runtime_ms"])),
            runtime_ci_high=float(data.get("runtime_ci_high", data["runtime_ms"])),
            runtime_samples=[float(x) for x in data.get("runtime_samples") or []],
            code_size_bytes=int(data["code_size_bytes"]),
            reg_pressure=float(data["reg_pressure"]),
            reg_source=str(data.get("reg_source") or ""),
            vec_score=float(data["vec_score"]),
            vec_source=str(data.get("vec_source") or ""),
            compile_ms=float(data["compile_ms"]),
        )
    except Exception:
        return None


@dataclass(frozen=True)
class CacheLookup:
    key: str
    cache_dir: Path
    metrics: MeasureResult


class EvaluationCache:
    def __init__(self, cache_dir: Path, enabled: bool = True, save_artifacts: bool = True) -> None:
        self.cache_dir = Path(cache_dir)
        self.enabled = bool(enabled)
        self.save_artifacts = bool(save_artifacts)

    def _key_dir(self, key: str) -> Path:
        return self.cache_dir / key[:2] / key

    def lookup(self, payload: dict[str, Any]) -> CacheLookup | None:
        if not self.enabled:
            return None
        key = _hash_payload(payload)
        path = self._key_dir(key)
        metrics_path = path / "metrics.json"
        if not metrics_path.exists():
            return None
        try:
            data = json.loads(metrics_path.read_text(encoding="utf-8"))
        except Exception:
            return None
        metrics = _metrics_from_dict(data.get("metrics", {}))
        if not metrics:
            return None
        return CacheLookup(key=key, cache_dir=path, metrics=metrics)

    def store(
        self,
        payload: dict[str, Any],
        metrics: MeasureResult,
        artifacts: dict[str, Path] | None = None,
    ) -> None:
        if not self.enabled:
            return
        key = _hash_payload(payload)
        path = self._key_dir(key)
        path.mkdir(parents=True, exist_ok=True)
        metrics_path = path / "metrics.json"
        payload = dict(payload)
        payload["cache_key"] = key
        blob = {"payload": payload, "metrics": _metrics_to_dict(metrics)}
        metrics_path.write_text(json.dumps(blob, indent=2), encoding="utf-8")
        if not self.save_artifacts or not artifacts:
            return
        for name, src in artifacts.items():
            if not src or not Path(src).exists():
                continue
            dst = path / name
            try:
                shutil.copy2(src, dst)
            except Exception:
                continue
