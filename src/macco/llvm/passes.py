import re

# Curated LLVM opt passes for pass-ordering experiments.
# Used as fallback when pass discovery is unavailable.
DEFAULT_PASS_VOCAB = [
    "instcombine",
    "sroa",
    "globalopt",
    "ipsccp",
    "reassociate",
    "gvn",
    "early-cse",
    "sccp",
    "adce",
    "dce",
    "mem2reg",
    "licm",
    "loop-unroll",
    "loop-vectorize",
    "slp-vectorizer",
    "simplifycfg",
    "inline",
    "constmerge",
    "deadargelim",
    "globaldce",
    "lower-expect",
    "tailcallelim",
    "mergefunc",
]

PASS_KIND_HINTS = {
    # New PM fallback hints when opt pass metadata is unavailable.
    "globalopt": "module",
    "globaldce": "module",
    "constmerge": "module",
    "mergefunc": "module",
    "deadargelim": "module",
    "ipsccp": "module",
    "sccp": "function",
    "mem2reg": "function",
    "instcombine": "function",
    "simplifycfg": "function",
    "sroa": "function",
    "gvn": "function",
    "reassociate": "function",
    "licm": "loop",
    "loop-unroll": "loop",
    "loop-vectorize": "loop",
    "loop-vectorizer": "loop",
    "slp-vectorize": "function",
    "slp-vectorizer": "function",
}
# Legacy hints retained for compatibility if wrapper-based pipelines are reintroduced.

def _dedupe_passes(passes: list[str]) -> list[str]:
    seen = set()
    deduped = []
    for p in passes:
        p = str(p).strip()
        if not p or p in seen:
            continue
        seen.add(p)
        deduped.append(p)
    return deduped

def _wrap_kind(kind: str, items: list[str]) -> str:
    joined = ",".join(items)
    if kind == "module":
        return f"module({joined})"
    if kind == "function":
        return f"function({joined})"
    if kind == "loop":
        return f"function(loop({joined}))"
    if kind == "cgscc":
        return f"cgscc({joined})"
    return joined


def _pass_kind(name: str, pass_kinds: dict[str, str] | None) -> str:
    token = str(name).strip()
    if not token:
        return "module"
    if _PIPELINE_WRAPPER_RE.match(token):
        return "explicit"
    kind = None
    base = token.split("<", 1)[0] if "<" in token else token
    if pass_kinds is not None:
        kind = pass_kinds.get(token) or pass_kinds.get(base)
        if not kind:
            raise ValueError(f"pass kind metadata missing for: {token}")
    if not kind:
        kind = PASS_KIND_HINTS.get(token) or PASS_KIND_HINTS.get(base)
    if not kind:
        return "module"
    return str(kind).strip().lower()


def build_typed_pipeline(passes: list[str], pass_kinds: dict[str, str] | None = None) -> str:
    cleaned = _dedupe_passes(passes)
    if not cleaned:
        return ""
    if not pass_kinds:
        return build_npm_pipeline(cleaned)
    segments: list[str] = []
    current_kind: str | None = None
    current: list[str] = []

    def flush() -> None:
        nonlocal current_kind, current
        if not current:
            return
        segments.append(_wrap_kind(current_kind or "module", current))
        current = []
        current_kind = None

    for p in cleaned:
        kind = _pass_kind(p, pass_kinds)
        if kind == "explicit":
            flush()
            segments.append(p)
            continue
        outer_kind = "function" if kind == "loop" else kind
        pass_token = f"loop({p})" if kind == "loop" else p
        if current_kind != outer_kind:
            flush()
            current_kind = outer_kind
        current.append(pass_token)

    flush()
    return ",".join(seg for seg in segments if seg)

def build_npm_pipeline(passes: list[str]) -> str:
    # opt CLI uses: opt -passes="instcombine,gvn,..." for the new pass manager.
    # Keep explicit pipeline wrappers (function(...), loop(...), etc.) untouched.
    cleaned = _dedupe_passes(passes)
    if not cleaned:
        return ""
    return ",".join(cleaned)


def build_newpm_pipeline(passes: list[str], pass_kinds: dict[str, str] | None = None) -> str:
    # Legacy alias for the new pass manager pipeline builder.
    return build_npm_pipeline(passes)


def build_opt_pipeline(passes: list[str], scope: str = "module") -> str:
    # Preferred name for opt new-PM pipeline construction.
    pipeline = build_npm_pipeline(passes)
    if not pipeline:
        return ""
    scoped = scope.strip().lower()
    if scoped in {"module", ""}:
        return pipeline
    if "(" in pipeline or ")" in pipeline:
        # Avoid double-wrapping if callers provide explicit wrappers.
        return pipeline
    if scoped in {"function", "loop", "cgscc"}:
        return f"{scoped}({pipeline})"
    return pipeline

def pass_pipeline(passes: list[str], pass_kinds: dict[str, str] | None = None) -> str:
    if pass_kinds:
        return build_typed_pipeline(passes, pass_kinds=pass_kinds)
    return build_npm_pipeline(passes)

_PIPELINE_WRAPPER_RE = re.compile(r"^(function|loop|cgscc|module)\((.*)\)$", re.IGNORECASE)


def _split_pipeline(text: str) -> list[str]:
    tokens = []
    buf = []
    depth = 0
    for ch in text:
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth = max(depth - 1, 0)
        if depth == 0 and ch in {",", ";"}:
            tokens.append("".join(buf))
            buf = []
            continue
        buf.append(ch)
    if buf:
        tokens.append("".join(buf))
    return tokens


def _flatten_pipeline_token(token: str) -> list[str]:
    token = token.strip().strip("'\"")
    if not token:
        return []
    while True:
        match = _PIPELINE_WRAPPER_RE.match(token)
        if not match:
            break
        token = match.group(2).strip()
    parts = _split_pipeline(token)
    if len(parts) > 1:
        flat = []
        for part in parts:
            flat.extend(_flatten_pipeline_token(part))
        return flat
    return [tok for tok in token.split() if tok]


def _tokenize_pipeline_text(text: str) -> list[str]:
    tokens = []
    for chunk in _split_pipeline(text.replace("\n", " ")):
        for tok in _flatten_pipeline_token(chunk):
            tok = tok.strip()
            if tok:
                tokens.append(tok)
    return tokens


def canonicalize_passes(passes: list[str], max_passes: int | None = None, dedupe: bool = True) -> list[str]:
    cleaned = [str(p).strip() for p in passes if str(p).strip()]
    if dedupe:
        cleaned = _dedupe_passes(cleaned)
    if max_passes and max_passes > 0:
        cleaned = cleaned[:max_passes]
    return cleaned


def canonicalize_pipeline_text(text: str, max_passes: int | None = None, dedupe: bool = True) -> list[str]:
    if not text:
        return []
    tokens = _tokenize_pipeline_text(text)
    if dedupe:
        tokens = _dedupe_passes(tokens)
    if max_passes and max_passes > 0:
        tokens = tokens[:max_passes]
    return tokens


def parse_pipeline_text(text: str, dedupe: bool = True) -> list[str]:
    # Minimal parser for comma/whitespace-separated pipelines.
    if not text:
        return []
    if "[" in text and "]" in text:
        # Try to parse JSON-style list if embedded.
        import json
        start = text.find("[")
        end = text.rfind("]")
        try:
            arr = json.loads(text[start : end + 1])
            if isinstance(arr, list):
                tokens = [str(x).strip() for x in arr if str(x).strip()]
                return _dedupe_passes(tokens) if dedupe else tokens
        except Exception:
            pass
    tokens = _tokenize_pipeline_text(text)
    return _dedupe_passes(tokens) if dedupe else tokens


def validate_pipeline_structure(pipeline: str) -> bool:
    if not pipeline or any(ch.isspace() for ch in pipeline):
        return False
    depth = 0
    token_buf = []
    has_token = False
    for ch in pipeline:
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth < 0:
                return False
        elif ch == ",":
            if token_buf:
                has_token = True
                token_buf = []
            elif depth == 0:
                return False
        else:
            token_buf.append(ch)
    if depth != 0:
        return False
    if token_buf:
        has_token = True
    return has_token
