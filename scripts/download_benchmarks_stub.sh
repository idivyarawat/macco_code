#!/usr/bin/env bash
set -euo pipefail

# Benchmark download scaffold (requires network).
# PolyBenchC (MIT): https://github.com/cavazos-lab/PolyBenchC
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BENCH_DIR="${ROOT_DIR}/benchmarks/polybenchc"

if [ -d "${BENCH_DIR}" ]; then
  echo "PolyBench already present at ${BENCH_DIR}"
  exit 0
fi

echo "Cloning PolyBenchC into ${BENCH_DIR}..."
git clone --depth 1 https://github.com/cavazos-lab/PolyBenchC.git "${BENCH_DIR}"
python "${ROOT_DIR}/scripts/build_manifest.py" --root "${BENCH_DIR}" --suite polybenchc --out "${BENCH_DIR}/manifest.jsonl"
echo "Done."
