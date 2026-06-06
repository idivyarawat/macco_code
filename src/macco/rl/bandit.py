from __future__ import annotations

from dataclasses import dataclass
import numpy as np

from macco.llvm.features import FEATURE_ORDER


@dataclass
class ContextualWeightBandit:
    """Contextual bandit over objective-weight vectors (not pass selection)."""
    cfg: dict

    def __post_init__(self):
        self.alpha = float(self.cfg["rl"].get("linucb_alpha", 0.3))
        self.method = str(self.cfg["rl"].get("bandit_method", "linucb")).lower()
        seed = self.cfg["search"].get("seed")
        self.rng = np.random.default_rng(seed)
        self.feature_dim = len(FEATURE_ORDER)
        self.weight_keys = ["runtime_ms", "code_size_bytes", "reg_pressure", "vec_score", "compile_ms"]

        candidates = self.cfg["rl"].get("weight_candidates")
        if not candidates:
            candidates = [
                [0.5, 0.2, 0.2, 0.1, 0.0],
                [0.4, 0.3, 0.2, 0.1, 0.0],
                [0.3, 0.3, 0.2, 0.2, 0.0],
            ]

        self.arms = []
        for cand in candidates:
            if isinstance(cand, dict):
                weights = {k: float(cand.get(k, 0.0)) for k in self.weight_keys}
            else:
                weights = {k: float(v) for k, v in zip(self.weight_keys, cand)}
            s = sum(weights.values()) or 1.0
            weights = {k: v / s for k, v in weights.items()}
            self.arms.append(weights)

        self.A = [np.identity(self.feature_dim, dtype=np.float32) for _ in self.arms]
        self.b = [np.zeros(self.feature_dim, dtype=np.float32) for _ in self.arms]
        self.last_arm = None
        self.counts = [0 for _ in self.arms]
        self.reward_sum = [0.0 for _ in self.arms]
        self.last_score = None

    def select(self, features_vec: np.ndarray) -> dict[str, float]:
        x = features_vec.astype(np.float32, copy=False)
        best_idx = 0
        best_val = -1e9
        for i, _ in enumerate(self.arms):
            A_inv = np.linalg.inv(self.A[i])
            theta = A_inv @ self.b[i]
            if self.method == "thompson":
                cov = (self.alpha ** 2) * A_inv
                sample = self.rng.multivariate_normal(theta, cov)
                p = float(sample @ x)
            else:
                p = float(theta @ x + self.alpha * np.sqrt(x @ A_inv @ x))
            if p > best_val:
                best_val = p
                best_idx = i
        self.last_arm = best_idx
        self.last_score = best_val
        return self.arms[best_idx]

    def update(self, features_vec: np.ndarray, reward: float) -> None:
        if self.last_arm is None:
            return
        x = features_vec.astype(np.float32, copy=False)
        i = self.last_arm
        self.A[i] += np.outer(x, x)
        self.b[i] += reward * x
        self.counts[i] += 1
        self.reward_sum[i] += float(reward)

    def diagnostics(self) -> dict[str, float]:
        means = []
        for i in range(len(self.arms)):
            cnt = self.counts[i]
            means.append(self.reward_sum[i] / cnt if cnt else 0.0)
        return {
            "method": self.method,
            "last_arm": int(self.last_arm) if self.last_arm is not None else None,
            "last_score": float(self.last_score) if self.last_score is not None else None,
            "arm_counts": list(self.counts),
            "arm_reward_mean": means,
        }
