from __future__ import annotations

from pathlib import Path
import shutil
import subprocess

import pytest

from macco.llvm.features import extract_ir_features


def test_extract_ir_features_counts_basic_blocks(tmp_path: Path) -> None:
    clang = shutil.which("clang")
    if clang is None:
        pytest.skip("clang not available for feature extraction test")

    src = tmp_path / "hello.c"
    ir_path = tmp_path / "hello.ll"
    src.write_text("int main() { return 1; }\n", encoding="utf-8")

    cp = subprocess.run(
        [clang, "-S", "-emit-llvm", "-o", str(ir_path), str(src)],
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        check=False,
    )
    if cp.returncode != 0:
        pytest.skip(f"clang failed to emit IR: {cp.stderr}")

    ir_text = ir_path.read_text(encoding="utf-8")
    features = extract_ir_features(ir_text).values

    assert features["num_functions"] >= 1
    assert features["num_basic_blocks"] > 0
    assert features["num_instructions"] > 0
