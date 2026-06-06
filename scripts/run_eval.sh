#!/usr/bin/env bash
set -euo pipefail

# Example evaluation run (adjust paths as needed).
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

python -m macco.cli eval \
  --config "${ROOT_DIR}/configs/default.yaml" \
  --bench_manifest "${ROOT_DIR}/benchmarks/manifest.jsonl"
