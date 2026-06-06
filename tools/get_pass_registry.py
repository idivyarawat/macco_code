import subprocess, json, tempfile, os, re
from pathlib import Path

OPT = r"E:\llvm\bin\opt.exe"

TINY_LL = r"""
define i32 @main() {
entry:
  ret i32 0
}
"""

# Patterns that mean "drop this pass"
DROP_PATTERNS = [
    r"unknown (module|function|loop|cgscc) pass",
    r"unsupported operating system",
    r"PLEASE submit a bug report",
    r"crash backtrace",
    r"Exception Code",
]

# Hard exclude (Windows portability / non-IR / optional components)
HARD_EXCLUDE_PREFIX = (
    "dxil-",   # DXIL-only
)
HARD_EXCLUDE_EXACT = {
    "dfsan", "tsan", "msan", "asan",
    "ir2vec-vocab", "ir-similarity",
    "regalloc-priority",  # machine/backend style
}

def run_opt(pipeline: str) -> tuple[bool, str]:
    with tempfile.TemporaryDirectory() as d:
        ll_path = Path(d) / "tiny.ll"
        ll_path.write_text(TINY_LL, encoding="utf-8")
        # IMPORTANT: pass args as a LIST (no shell), so Windows quoting is correct.
        pipeline = f"{pipeline},verify"
        cmd = [OPT, "-disable-output", f"-passes={pipeline}", str(ll_path)]
        p = subprocess.run(cmd, capture_output=True, text=True)
        stderr = (p.stderr or "") + (p.stdout or "")
        ok = (p.returncode == 0)
        return ok, stderr

def should_drop(name: str) -> bool:
    if name in HARD_EXCLUDE_EXACT:
        return True
    for pref in HARD_EXCLUDE_PREFIX:
        if name.startswith(pref):
            return True
    return False

def validate_pass(name: str, kind: str) -> bool:
    # Build minimal correct nesting
    if kind == "module":
        pipeline = f"module({name})"
    elif kind == "function":
        pipeline = f"function({name})"
    elif kind == "loop":
        pipeline = f"function(loop({name}))"
    elif kind == "cgscc":
        pipeline = f"cgscc({name})"
    else:
        return False

    ok, err = run_opt(pipeline)
    if not ok:
        return False
    for pat in DROP_PATTERNS:
        if re.search(pat, err, re.IGNORECASE):
            return False
    return True

# Load your current registry JSON (edit this path if needed)
src = Path(r"C:\Users\ROG\Downloads\CON-108-main\CON-108-main\runs\pass_registry\passes_21.1.8.json")
data = json.loads(src.read_text(encoding="utf-8"))

passes = data.get("passes", [])
kinds = data.get("pass_kinds", {})

kept = []
kept_kinds = {}

for name in passes:
    kind = kinds.get(name)
    if not kind:
        continue
    if should_drop(name):
        continue
    if validate_pass(name, kind):
        kept.append(name)
        kept_kinds[name] = kind

out = {
    "llvm_version": data.get("llvm_version", "unknown"),
    "passes": kept,
    "pass_kinds": kept_kinds,
    "dropped_summary": {"kept": len(kept), "dropped": len(passes) - len(kept)},
}

Path(r"C:\Users\ROG\Downloads\CON-108-main\CON-108-main\runs\pass_registry\passes_windows_safe.json").write_text(json.dumps(out, indent=2), encoding="utf-8")
print("Wrote passes_windows_safe.json:", out["dropped_summary"])
