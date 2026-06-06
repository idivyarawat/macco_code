from __future__ import annotations

import argparse
import json
from collections import Counter, defaultdict
from pathlib import Path


def main() -> None:
    parser = argparse.ArgumentParser(description="Summarize run logs for failure rates and toolchain splits.")
    parser.add_argument("--run_dir", required=True, help="Run directory (contains summary.jsonl).")
    args = parser.parse_args()

    run_dir = Path(args.run_dir)
    summary_path = run_dir / "summary.jsonl"
    if not summary_path.exists():
        raise SystemExit(f"Missing summary.jsonl in {run_dir}")

    totals = Counter()
    by_toolchain = defaultdict(Counter)
    failure_stages = {"validation", "ir_build", "opt", "codegen", "run"}

    with summary_path.open("r", encoding="utf-8") as f:
        for line in f:
            if not line.strip():
                continue
            row = json.loads(line)
            toolchain = (row.get("toolchain") or {}).get("llvm_version") or "unknown"
            totals["trials"] += 1
            by_toolchain[toolchain]["trials"] += 1

            candidates = row.get("candidates") or {}
            for _, cand in candidates.items():
                totals["candidates"] += 1
                by_toolchain[toolchain]["candidates"] += 1
                if cand.get("ok"):
                    totals["ok"] += 1
                    by_toolchain[toolchain]["ok"] += 1
                else:
                    totals["fail"] += 1
                    by_toolchain[toolchain]["fail"] += 1
                    if cand.get("invalid_pipeline"):
                        totals["invalid_pipeline"] += 1
                        by_toolchain[toolchain]["invalid_pipeline"] += 1
                    stage = cand.get("failure_stage")
                    if stage in failure_stages:
                        totals[f"{stage}_fail"] += 1
                        by_toolchain[toolchain][f"{stage}_fail"] += 1
                if cand.get("correctness_ok") is False:
                    totals["correctness_fail"] += 1
                    by_toolchain[toolchain]["correctness_fail"] += 1

            if row.get("invalid_trial"):
                totals["invalid_trial"] += 1
                by_toolchain[toolchain]["invalid_trial"] += 1

    print("Overall:")
    for key in [
        "trials",
        "candidates",
        "ok",
        "fail",
        "invalid_pipeline",
        "validation_fail",
        "ir_build_fail",
        "opt_fail",
        "codegen_fail",
        "run_fail",
        "correctness_fail",
        "invalid_trial",
    ]:
        print(f"  {key}: {totals[key]}")
    print("")
    for tc, counts in by_toolchain.items():
        print(f"Toolchain {tc}:")
        for key in [
            "trials",
            "candidates",
            "ok",
            "fail",
            "invalid_pipeline",
            "validation_fail",
            "ir_build_fail",
            "opt_fail",
            "codegen_fail",
            "run_fail",
            "correctness_fail",
            "invalid_trial",
        ]:
            print(f"  {key}: {counts[key]}")


if __name__ == "__main__":
    main()
