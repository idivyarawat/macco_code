import json, subprocess, tempfile, os, sys
from pathlib import Path

LLVM_OPT = r"E:\llvm\bin\opt.exe"   # <-- adjust if needed
IN_REG   = Path(r"C:\Users\ROG\Downloads\CON-108-main\CON-108-main\runs\pass_registry\passes_21.1.8.json")
OUT_REG  = Path(r"C:\Users\ROG\Downloads\CON-108-main\CON-108-main\runs\pass_registry\passes_21.1.8.clean.json")

# Passes that are known to be problematic on Windows / not meaningful for IR-only opt pipelines
DROP_NAME_CONTAINS = [
    "dfsan", "msan", "tsan", "nsan", "tysan", "rtsan",  # sanitizers / platform-specific
]
# backend / machine / regalloc style things should not be used in opt IR pipelines
DROP_PREFIX = [
    "machine-", "regalloc-", "virtreg", "post-ra", "prolog-epilog", "two-address",
    "slot-indexes", "spill-", "live-", "edge-bundles", "gisel-", "patchable-",
]

def wrap_pipeline(pass_name: str, kind: str) -> str:
    # new-PM nesting (module -> cgscc -> function -> loop)
    if kind == "module":
        return f"module({pass_name})"
    if kind == "cgscc":
        return f"cgscc({pass_name})"
    if kind == "function":
        return f"function({pass_name})"
    if kind == "loop":
        return f"function(loop({pass_name}))"
    # fallback: try module
    return f"module({pass_name})"

def should_drop(name: str) -> bool:
    n = name.lower()
    if any(x in n for x in DROP_NAME_CONTAINS):
        return True
    if any(n.startswith(p) for p in DROP_PREFIX):
        return True
    return False

def opt_accepts(pipeline: str, ll_path: str) -> (bool, str):
    pipeline = f"{pipeline},verify"
    cmd = [LLVM_OPT, "-disable-output", f"-passes={pipeline}", ll_path]
    p = subprocess.run(cmd, capture_output=True, text=True)
    out = (p.stdout or "") + "\n" + (p.stderr or "")
    if p.returncode == 0:
        return True, out
    # Treat these as "not acceptable"
    bad_signals = [
        "unknown", "unsupported operating system", "PLEASE submit a bug report",
        "The `opt -passname` syntax", "error:"
    ]
    if any(s.lower() in out.lower() for s in bad_signals):
        return False, out
    return False, out

def main():
    reg = json.loads(IN_REG.read_text(encoding="utf-8"))
    passes = reg["passes"]
    kinds  = reg["pass_kinds"]

    # tiny module
    tiny_ll = "define i32 @main(){ ret i32 0 }\n"
    with tempfile.TemporaryDirectory() as td:
        ll_path = os.path.join(td, "tiny.ll")
        open(ll_path, "w", encoding="utf-8").write(tiny_ll)

        kept = []
        kept_kinds = {}
        dropped = {}

        for name in passes:
            kind = kinds.get(name, "module")
            if should_drop(name):
                dropped[name] = "filtered_by_rule"
                continue

            pipeline = wrap_pipeline(name, kind)
            ok, out = opt_accepts(pipeline, ll_path)

            if ok:
                kept.append(name)
                kept_kinds[name] = kind
            else:
                # keep the first line as reason
                reason = out.strip().splitlines()[0] if out.strip() else "opt_rejected"
                dropped[name] = reason

    out_reg = {
        "llvm_version": reg.get("llvm_version"),
        "passes": kept,
        "pass_kinds": kept_kinds,
        "dropped_summary": {
            "kept": len(kept),
            "dropped": len(dropped),
        }
    }
    OUT_REG.write_text(json.dumps(out_reg, indent=2), encoding="utf-8")
    print(f"Wrote {OUT_REG} with {len(kept)} passes kept, {len(dropped)} dropped.")

if __name__ == "__main__":
    main()
