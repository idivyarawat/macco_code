from __future__ import annotations

import math
from typing import Iterable


def _normal_cdf(z: float) -> float:
    return 0.5 * (1.0 + math.erf(z / math.sqrt(2.0)))


def wilcoxon_signed_rank(samples_a: Iterable[float], samples_b: Iterable[float]) -> float | None:
    a = list(samples_a)
    b = list(samples_b)
    if not a or not b:
        return None
    n = min(len(a), len(b))
    diffs = []
    for i in range(n):
        d = a[i] - b[i]
        if d != 0:
            diffs.append(d)
    if not diffs:
        return 1.0

    abs_diffs = [(abs(d), idx) for idx, d in enumerate(diffs)]
    abs_diffs.sort(key=lambda item: item[0])

    ranks = [0.0] * len(diffs)
    tie_counts = {}
    i = 0
    rank = 1
    while i < len(abs_diffs):
        j = i
        while j < len(abs_diffs) and abs_diffs[j][0] == abs_diffs[i][0]:
            j += 1
        avg_rank = (rank + (rank + (j - i) - 1)) / 2.0
        for k in range(i, j):
            ranks[abs_diffs[k][1]] = avg_rank
        tie_counts[j - i] = tie_counts.get(j - i, 0) + 1
        rank += j - i
        i = j

    w_pos = 0.0
    w_neg = 0.0
    for d, r in zip(diffs, ranks):
        if d > 0:
            w_pos += r
        else:
            w_neg += r
    w = min(w_pos, w_neg)
    n = len(diffs)
    mean = n * (n + 1) / 4.0
    var = n * (n + 1) * (2 * n + 1) / 24.0
    if tie_counts:
        tie_sum = 0.0
        for t, count in tie_counts.items():
            tie_sum += count * (t * (t + 1) * (2 * t + 1))
        var -= tie_sum / 48.0
    if var <= 0:
        return 1.0
    z = (w - mean) / math.sqrt(var)
    p = 2.0 * min(_normal_cdf(z), 1.0 - _normal_cdf(z))
    return max(0.0, min(1.0, p))
