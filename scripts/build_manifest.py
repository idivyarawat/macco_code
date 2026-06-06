from __future__ import annotations

import argparse
import json
from pathlib import Path


def main() -> None:
    parser = argparse.ArgumentParser(description="Build a JSONL benchmark manifest from a source tree.")
    parser.add_argument("--root", required=True, help="Root directory to scan.")
    parser.add_argument("--suite", required=True, help="Suite name to tag in the manifest.")
    parser.add_argument("--out", required=True, help="Output JSONL path.")
    parser.add_argument("--ext", action="append", default=[".c"], help="Source extensions (repeatable).")
    args = parser.parse_args()

    root = Path(args.root).resolve()
    out_path = Path(args.out).resolve()
    exts = set(args.ext)

    sources = []
    for ext in exts:
        sources.extend(root.rglob(f"*{ext}"))
    sources = sorted(set(sources))
    if not sources:
        raise SystemExit(f"No sources found under {root} with extensions {sorted(exts)}.")

    out_path.parent.mkdir(parents=True, exist_ok=True)
    with out_path.open("w", encoding="utf-8") as f:
        for src in sources:
            rel = src.relative_to(root)
            row = {
                "name": src.stem,
                "suite": args.suite,
                "source": str(rel).replace("\\", "/"),
            }
            f.write(json.dumps(row) + "\n")


if __name__ == "__main__":
    main()
