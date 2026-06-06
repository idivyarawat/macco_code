from __future__ import annotations

from dataclasses import dataclass
from fnmatch import fnmatch
import json
from pathlib import Path
import re
import tempfile
from typing import Iterable

from macco.llvm.ir_utils import minimal_ir_text
from macco.llvm.toolchain import LLVMToolchain, opt_requires_newpm_flag


_PASS_TOKEN_RE = re.compile(r"[A-Za-z0-9][A-Za-z0-9._\-<>]*")
_SECTION_RE = re.compile(
    r"^(?P<section>.+?)\s+(?P<category>passes|analyses)"
    r"(?:\s+with\s+(?:params|parameters))?:\s*$",
    re.IGNORECASE,
)
_ALLOWED_KINDS = {"module", "function", "loop", "cgscc"}
_DENY_PREFIXES = (
    "print",
    "view",
    "dot",
    "debug",
    "verify",
    "lint",
    "remark",
    "remarks",
    "analysis",
    "require",
    "invalidate",
    "no-op",
    "trigger-",
    "should-not-run",
    "crash-",
    "verifier",
    "check-",
)
_DENY_SUBSTRINGS = (
    "pass-remarks",
    "profile",
    "instrument",
    "coverage",
    "sancov",
    "xray",
    "sanitizer",
    "gcov",
    "pgo",
    "analysis",
    "debugify",
    "opt-remark",
    "annotation2metadata",
    "aa",
    "memoryssa",
    "memdep",
    "domtree",
    "postdomtree",
    "lazy-branch",
    "branch-prob",
    "block-freq",
)
_PASS_ALIAS_GROUPS = (
    ("instcombine", "aggressive-instcombine"),
    ("simplifycfg", "loop-simplifycfg"),
    ("slp-vectorizer", "slp-vectorize"),
    ("loop-vectorizer", "loop-vectorize"),
)
WINDOWS_HARD_DENYLIST = (
    "dfsan",
    "msan*",
    "tsan*",
    "nsan*",
    "rtsan*",
    "tysan*",
    "dxil-*",
    "ir2vec-*",
    "ir-similarity",
    "da",
    "attributor*",
    "memprof*",
    "ctx-instr-*",
    "openmp-opt*",
    "hipstdpar-*",
    "fatlto-*",
    "machine-*",
    "regalloc-*",
    "live-*",
    "virtregmap",
    "post-ra*",
    "postra-*",
    "prolog-epilog",
    "two-address*",
    "patchable-*",
    "gisel-*",
    "edge-bundles",
)


def _classify_section(name: str) -> str | None:
    lowered = name.strip().lower()
    if "analysis" in lowered:
        return "analysis"
    if "printer" in lowered or "printing" in lowered:
        return "printer"
    if "module" in lowered:
        return "module"
    if "cgscc" in lowered:
        return "cgscc"
    if "function" in lowered:
        return "function"
    if "loop" in lowered:
        return "loop"
    if "machine" in lowered:
        return "machine"
    return None


def _is_denied_pass(name: str) -> bool:
    lowered = name.lower()
    if lowered in {"module", "function", "loop", "cgscc", "machine"}:
        return True
    if lowered.startswith(_DENY_PREFIXES):
        return True
    if lowered.startswith("print<") or lowered.startswith("view<"):
        return True
    return any(token in lowered for token in _DENY_SUBSTRINGS)


def _parse_print_passes(output: str) -> tuple[list[str], dict[str, str]]:
    lines = output.splitlines()
    has_sections = any(_SECTION_RE.match(line.strip()) for line in lines)
    passes: list[str] = []
    pass_kinds: dict[str, str] = {}
    seen = set()
    section_kind = "module" if not has_sections else None
    for line in lines:
        line = line.strip()
        if not line:
            continue
        if has_sections:
            section_match = _SECTION_RE.match(line)
            if section_match:
                section_kind = _classify_section(section_match.group("section"))
                if section_match.group("category").lower().startswith("analysis"):
                    section_kind = "analysis"
                continue
        tok = line.split()[0]
        if not _PASS_TOKEN_RE.fullmatch(tok):
            continue
        kind = section_kind if has_sections else "module"
        if kind not in _ALLOWED_KINDS:
            continue
        if _is_denied_pass(tok):
            continue
        if tok in seen:
            continue
        seen.add(tok)
        passes.append(tok)
        pass_kinds[tok] = kind
        if "<" in tok:
            base = tok.split("<", 1)[0]
            if base and base not in seen and not _is_denied_pass(base):
                seen.add(base)
                passes.append(base)
                pass_kinds[base] = kind
    return passes, pass_kinds


def _resolve_alias(name: str, known: set[str], param_bases: set[str] | None = None) -> str | None:
    bases = param_bases or set()
    for a, b in _PASS_ALIAS_GROUPS:
        if name == a and (b in known or b in bases):
            return b
        if name == b and (a in known or a in bases):
            return a
    return None


def _apply_denylist(
    passes: list[str],
    pass_kinds: dict[str, str],
    denylist: Iterable[str] | None,
) -> tuple[list[str], dict[str, str]]:
    if not denylist:
        return passes, pass_kinds
    exact: set[str] = set()
    patterns: list[str] = []
    for item in denylist:
        token = str(item).strip().lower()
        if not token:
            continue
        if any(ch in token for ch in "*?[]"):
            patterns.append(token)
        else:
            exact.add(token)
    if not exact and not patterns:
        return passes, pass_kinds
    def is_denied(name: str) -> bool:
        lowered = name.lower()
        base = lowered.split("<", 1)[0] if "<" in lowered else lowered
        if lowered in exact or base in exact:
            return True
        for pat in patterns:
            if fnmatch(lowered, pat) or fnmatch(base, pat):
                return True
        return False
    filtered_passes: list[str] = []
    filtered_kinds: dict[str, str] = {}
    for name in passes:
        if is_denied(name):
            continue
        filtered_passes.append(name)
        kind = pass_kinds.get(name)
        if kind:
            filtered_kinds[name] = kind
    return filtered_passes, filtered_kinds


def _wrap_validation_pass(name: str, kind: str) -> str:
    kind = kind.strip().lower()
    if kind == "module":
        return f"module({name})"
    if kind == "function":
        return f"function({name})"
    if kind == "loop":
        return f"function(loop({name}))"
    if kind == "cgscc":
        return f"cgscc({name})"
    return name


def _validate_passes_with_opt(
    toolchain: LLVMToolchain,
    passes: list[str],
    pass_kinds: dict[str, str],
) -> tuple[list[str], dict[str, str]]:
    if not toolchain.opt or not passes:
        return passes, pass_kinds
    newpm_flags: list[str] = []
    if opt_requires_newpm_flag(toolchain.opt_version):
        newpm_flags.append("-enable-new-pm=1")
    with tempfile.TemporaryDirectory(prefix="macco_pass_registry_") as td:
        ir_path = Path(td) / "tiny.ll"
        ir_path.write_text(minimal_ir_text(), encoding="utf-8")
        validated: list[str] = []
        validated_kinds: dict[str, str] = {}
        for name in passes:
            kind = pass_kinds.get(name)
            if not kind:
                continue
            pipeline = _wrap_validation_pass(name, kind)
            if not pipeline:
                continue
            pipeline = f"{pipeline},verify"
            cmd = [toolchain.opt, *newpm_flags, "-disable-output", f"-passes={pipeline}", str(ir_path)]
            cp = toolchain.run(cmd)
            if cp.returncode == 0:
                validated.append(name)
                validated_kinds[name] = kind
        if validated:
            return validated, validated_kinds
    return passes, pass_kinds


def _cache_key(version: str) -> str:
    safe = re.sub(r"[^A-Za-z0-9._-]+", "_", version).strip("_")
    return safe or "unknown"


def _load_cached_passes(cache_dir: Path, llvm_version: str | None) -> tuple[list[str], dict[str, str]] | None:
    if not llvm_version:
        return None
    path = cache_dir / f"passes_{_cache_key(llvm_version)}.json"
    if not path.exists():
        return None
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except Exception:
        return None
    passes = data.get("passes")
    if not (isinstance(passes, list) and all(isinstance(p, str) for p in passes)):
        return None
    pass_kinds = data.get("pass_kinds") or {}
    if not isinstance(pass_kinds, dict):
        pass_kinds = {}
    normalized = {str(k): str(v) for k, v in pass_kinds.items() if isinstance(k, str)}
    cleaned_passes: list[str] = []
    cleaned_kinds: dict[str, str] = {}
    for name in passes:
        if not _PASS_TOKEN_RE.fullmatch(name):
            continue
        if _is_denied_pass(name):
            continue
        kind = (normalized.get(name) or "module").lower()
        if kind not in _ALLOWED_KINDS:
            continue
        cleaned_passes.append(name)
        cleaned_kinds[name] = kind
        if "<" in name:
            base = name.split("<", 1)[0]
            if base and base not in cleaned_kinds and not _is_denied_pass(base):
                cleaned_passes.append(base)
                cleaned_kinds[base] = kind
    if not cleaned_passes:
        return None
    return cleaned_passes, cleaned_kinds


def _save_cached_passes(cache_dir: Path, llvm_version: str, passes: list[str], pass_kinds: dict[str, str]) -> None:
    if not llvm_version:
        return
    cache_dir.mkdir(parents=True, exist_ok=True)
    path = cache_dir / f"passes_{_cache_key(llvm_version)}.json"
    payload = {"llvm_version": llvm_version, "passes": passes, "pass_kinds": pass_kinds}
    path.write_text(json.dumps(payload, indent=2), encoding="utf-8")


@dataclass(frozen=True)
class PassRegistry:
    passes: list[str]
    pass_kinds: dict[str, str]
    source: str
    llvm_version: str | None

    @classmethod
    def from_path(
        cls,
        path: Path,
        denylist: Iterable[str] | None = None,
        toolchain: LLVMToolchain | None = None,
        validate_with_opt: bool = False,
    ) -> "PassRegistry":
        registry_path = Path(path)
        if not registry_path.exists():
            raise SystemExit(f"Pass registry file not found: {registry_path}")
        try:
            data = json.loads(registry_path.read_text(encoding="utf-8"))
        except Exception as exc:
            raise SystemExit(f"Failed to read pass registry: {registry_path}") from exc
        passes = data.get("passes")
        if not (isinstance(passes, list) and all(isinstance(p, str) for p in passes)):
            raise SystemExit(f"Pass registry missing valid passes list: {registry_path}")
        pass_kinds = data.get("pass_kinds") or {}
        if not isinstance(pass_kinds, dict):
            pass_kinds = {}
        normalized = {str(k): str(v) for k, v in pass_kinds.items() if isinstance(k, str)}
        cleaned_passes: list[str] = []
        cleaned_kinds: dict[str, str] = {}
        for name in passes:
            if not _PASS_TOKEN_RE.fullmatch(name):
                continue
            if _is_denied_pass(name):
                continue
            kind = (normalized.get(name) or "module").lower()
            if kind not in _ALLOWED_KINDS:
                continue
            cleaned_passes.append(name)
            cleaned_kinds[name] = kind
            if "<" in name:
                base = name.split("<", 1)[0]
                if base and base not in cleaned_kinds and not _is_denied_pass(base):
                    cleaned_passes.append(base)
                    cleaned_kinds[base] = kind
        cleaned_passes, cleaned_kinds = _apply_denylist(cleaned_passes, cleaned_kinds, denylist)
        if validate_with_opt and toolchain:
            cleaned_passes, cleaned_kinds = _validate_passes_with_opt(toolchain, cleaned_passes, cleaned_kinds)
        if not cleaned_passes:
            raise SystemExit(f"Pass registry contains no usable passes: {registry_path}")
        llvm_version = data.get("llvm_version")
        return cls(
            passes=cleaned_passes,
            pass_kinds=cleaned_kinds,
            source=f"file:{registry_path}",
            llvm_version=llvm_version,
        )

    @classmethod
    def from_toolchain(
        cls,
        toolchain: LLVMToolchain,
        fallback: Iterable[str],
        cache_dir: Path | None = None,
        denylist: Iterable[str] | None = None,
        validate_with_opt: bool = False,
    ) -> "PassRegistry":
        fallback_list = list(fallback)
        llvm_version = toolchain.llvm_version
        if not llvm_version and toolchain.llvm_config:
            try:
                cp = toolchain.run([toolchain.llvm_config, "--version"])
                if cp.returncode == 0:
                    llvm_version = cp.stdout.strip()
            except Exception:
                llvm_version = None

        cached = None
        if cache_dir:
            cache_dir = Path(cache_dir)
            cached = _load_cached_passes(cache_dir, llvm_version)

        if toolchain.opt:
            for flag in ("--print-passes", "-print-passes"):
                try:
                    cp = toolchain.run([toolchain.opt, flag])
                    output = (cp.stdout or "") + "\n" + (cp.stderr or "")
                    if cp.returncode == 0 and output.strip():
                        passes, pass_kinds = _parse_print_passes(output)
                        if passes and len(passes) < max(5, min(len(fallback_list), 10)):
                            passes = []
                            pass_kinds = {}
                        if passes:
                            passes, pass_kinds = _apply_denylist(passes, pass_kinds, denylist)
                            if passes and validate_with_opt:
                                passes, pass_kinds = _validate_passes_with_opt(toolchain, passes, pass_kinds)
                            if passes:
                                if cache_dir and llvm_version:
                                    _save_cached_passes(cache_dir, llvm_version, passes, pass_kinds)
                                return cls(passes=passes, pass_kinds=pass_kinds, source="opt", llvm_version=llvm_version)
                except Exception:
                    pass
        if cached:
            passes, pass_kinds = _apply_denylist(cached[0], cached[1], denylist)
            if passes and validate_with_opt:
                passes, pass_kinds = _validate_passes_with_opt(toolchain, passes, pass_kinds)
            if passes:
                return cls(passes=passes, pass_kinds=pass_kinds, source="cache", llvm_version=llvm_version)
        fallback_kinds = {p: "module" for p in fallback_list}
        passes, pass_kinds = _apply_denylist(fallback_list, fallback_kinds, denylist)
        if passes and validate_with_opt:
            passes, pass_kinds = _validate_passes_with_opt(toolchain, passes, pass_kinds)
        return cls(passes=passes, pass_kinds=pass_kinds, source="static", llvm_version=llvm_version)

    def validate(self, pipeline: Iterable[str]) -> list[str]:
        known = set(self.passes)
        param_bases = {name.split("<", 1)[0] for name in known if "<" in name}
        unknown = []
        for name in pipeline:
            if name in known:
                continue
            if _resolve_alias(name, known, param_bases):
                continue
            if name in param_bases:
                continue
            unknown.append(name)
        return unknown

    def resolve_passes(self, pipeline: Iterable[str]) -> tuple[list[str], list[str], dict[str, str]]:
        known = set(self.passes)
        param_bases = {name.split("<", 1)[0] for name in known if "<" in name}
        resolved: list[str] = []
        unknown: list[str] = []
        remap: dict[str, str] = {}
        for name in pipeline:
            if name in known:
                resolved.append(name)
                continue
            alias = _resolve_alias(name, known, param_bases)
            if alias:
                remap[name] = alias
                resolved.append(alias)
            elif name in param_bases:
                resolved.append(name)
            else:
                unknown.append(name)
        deduped: list[str] = []
        seen = set()
        for name in resolved:
            if name in seen:
                continue
            seen.add(name)
            deduped.append(name)
        return deduped, unknown, remap
