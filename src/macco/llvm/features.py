from __future__ import annotations

from dataclasses import dataclass
import re
from typing import Iterable

import numpy as np


# Ordered feature list for stable vectorization.
FEATURE_ORDER = [
    "ir_bytes",
    "num_functions",
    "num_basic_blocks",
    "num_instructions",
    "num_calls",
    "num_branches",
    "num_cond_branches",
    "num_loads",
    "num_stores",
    "num_phi",
    "num_alloca",
    "num_vector_types",
    "num_loops",
]


@dataclass(frozen=True)
class IRFeatures:
    values: dict[str, float]

    def vector(self, order: Iterable[str] = FEATURE_ORDER) -> np.ndarray:
        return np.array([float(self.values.get(k, 0.0)) for k in order], dtype=np.float32)


def _count_pattern(pattern: str, text: str) -> int:
    return len(re.findall(pattern, text, flags=re.MULTILINE))


_BASIC_BLOCK_LABEL_RE = re.compile(r"^[ \t]*(?!;)([-A-Za-z$._][\w$._-]*|\d+):")
_FUNCTION_START_RE = re.compile(r"^\s*define\s", re.MULTILINE)


def _count_basic_blocks(ir_text: str) -> int:
    count = 0
    in_function = False
    for line in ir_text.splitlines():
        stripped = line.strip()
        if not stripped:
            continue
        if stripped.startswith(";"):
            continue
        if _FUNCTION_START_RE.match(line):
            in_function = True
            continue
        if in_function and stripped.startswith("}"):
            in_function = False
            continue
        if in_function and _BASIC_BLOCK_LABEL_RE.match(line):
            count += 1
    return count


def extract_ir_features(ir_text: str) -> IRFeatures:
    # Rough, stable text-based features to avoid LLVM bindings.
    num_functions = _count_pattern(r"^define\s", ir_text)
    num_basic_blocks = _count_basic_blocks(ir_text)
    num_instructions = _count_pattern(r"^\s+[%@]?.+=\s+\w+|\s+call\s", ir_text)
    num_calls = _count_pattern(r"\bcall\s", ir_text)
    num_branches = _count_pattern(r"\bbr\s", ir_text)
    num_cond_branches = _count_pattern(r"\bbr\s+i1\s", ir_text)
    num_loads = _count_pattern(r"\bload\s", ir_text)
    num_stores = _count_pattern(r"\bstore\s", ir_text)
    num_phi = _count_pattern(r"\bphi\s", ir_text)
    num_alloca = _count_pattern(r"\balloca\s", ir_text)
    num_vector_types = _count_pattern(r"<\d+\s+x\s+\w+>", ir_text)
    num_loops = _count_pattern(r"llvm\.loop", ir_text)

    values = {
        "ir_bytes": float(len(ir_text.encode("utf-8", errors="ignore"))),
        "num_functions": float(num_functions),
        "num_basic_blocks": float(num_basic_blocks),
        "num_instructions": float(num_instructions),
        "num_calls": float(num_calls),
        "num_branches": float(num_branches),
        "num_cond_branches": float(num_cond_branches),
        "num_loads": float(num_loads),
        "num_stores": float(num_stores),
        "num_phi": float(num_phi),
        "num_alloca": float(num_alloca),
        "num_vector_types": float(num_vector_types),
        "num_loops": float(num_loops),
    }
    return IRFeatures(values=values)
