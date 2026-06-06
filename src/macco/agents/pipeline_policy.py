from __future__ import annotations

from dataclasses import dataclass
import random
from typing import Iterable

import numpy as np


@dataclass
class PolicyState:
    weights: np.ndarray
    bias: np.ndarray
    baseline: float = 0.0


class PassPolicy:
    """Lightweight stochastic policy over pass vocabulary, updated online."""
    def __init__(self, pass_list: Iterable[str], feature_dim: int, lr: float, seed: int | None = None):
        self.pass_list = list(pass_list)
        self.feature_dim = int(feature_dim)
        self.lr = float(lr)
        self.rng = np.random.default_rng(seed)
        self.state = PolicyState(
            weights=self.rng.normal(scale=0.01, size=(len(self.pass_list), self.feature_dim)),
            bias=np.zeros(len(self.pass_list), dtype=np.float32),
            baseline=0.0,
        )

    def refresh_passes(self, pass_list: Iterable[str]) -> None:
        # Reinitialize if pass registry changes size.
        pass_list = list(pass_list)
        if pass_list == self.pass_list:
            return
        self.pass_list = pass_list
        self.state = PolicyState(
            weights=self.rng.normal(scale=0.01, size=(len(self.pass_list), self.feature_dim)),
            bias=np.zeros(len(self.pass_list), dtype=np.float32),
            baseline=0.0,
        )

    def _softmax(self, logits: np.ndarray, temperature: float) -> np.ndarray:
        temp = max(1e-6, temperature)
        if not np.all(np.isfinite(logits)):
            return np.full_like(logits, 1.0 / max(len(logits), 1))
        scaled = logits / temp
        scaled -= np.max(scaled)
        exp = np.exp(scaled)
        denom = np.sum(exp)
        if not np.isfinite(denom) or denom <= 0:
            return np.full_like(exp, 1.0 / max(len(exp), 1))
        return exp / denom

    def sample_pipeline(
        self,
        features: np.ndarray,
        min_passes: int,
        max_passes: int,
        temperature: float = 1.0,
    ) -> list[str]:
        features = features.astype(np.float32, copy=False)
        min_passes = max(1, int(min_passes))
        max_passes = max(min_passes, int(max_passes))
        length = int(self.rng.integers(min_passes, max_passes + 1))

        logits = self.state.weights @ features + self.state.bias
        probs = self._softmax(logits, temperature)

        chosen: list[str] = []
        available = list(range(len(self.pass_list)))
        for _ in range(length):
            if not available:
                break
            sub_probs = probs[available]
            denom = np.sum(sub_probs)
            if not np.isfinite(denom) or denom <= 0:
                sub_probs = np.full_like(sub_probs, 1.0 / max(len(sub_probs), 1))
            else:
                sub_probs = sub_probs / denom
            idx = int(self.rng.choice(available, p=sub_probs))
            chosen.append(self.pass_list[idx])
            available.remove(idx)
        return chosen

    def mutate_pipeline(self, pipeline: list[str], pass_list: Iterable[str], rate: float = 0.2) -> list[str]:
        passes = list(pipeline)
        vocab = list(pass_list)
        if not passes:
            return passes
        if random.random() < rate and len(passes) > 1:
            i, j = random.sample(range(len(passes)), 2)
            passes[i], passes[j] = passes[j], passes[i]
        if random.random() < rate and vocab:
            add = random.choice(vocab)
            if add not in passes:
                insert_at = random.randint(0, len(passes))
                passes.insert(insert_at, add)
        if random.random() < rate and len(passes) > 2:
            drop_idx = random.randrange(len(passes))
            passes.pop(drop_idx)
        # de-dup while preserving order
        seen = set()
        deduped = []
        for p in passes:
            if p in seen:
                continue
            seen.add(p)
            deduped.append(p)
        return deduped

    def update(self, features: np.ndarray, pipeline: list[str], reward: float, baseline_beta: float = 0.1) -> None:
        features = features.astype(np.float32, copy=False)
        # Moving baseline for variance reduction.
        self.state.baseline = (1.0 - baseline_beta) * self.state.baseline + baseline_beta * reward
        advantage = reward - self.state.baseline
        if abs(advantage) < 1e-9:
            return
        pass_index = {p: i for i, p in enumerate(self.pass_list)}
        for p in pipeline:
            idx = pass_index.get(p)
            if idx is None:
                continue
            self.state.weights[idx] += self.lr * advantage * features
            self.state.bias[idx] += self.lr * advantage
