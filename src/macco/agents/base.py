"""Agent abstraction.

State: IR feature vector + pass vocabulary (+ optional retrieval history).
Action: ordered pass pipeline from registry with length constraints.
Reward: baseline-relative improvement from macco.rl.rewards.compute_reward.
Learning: online policy update; proposals may be LLM/retrieval/evolutionary or policy-sampled.
"""

from __future__ import annotations
import os
from dataclasses import dataclass
from typing import Any
import numpy as np

from macco.agents.editor import apply_edits, sanitize_edits
from macco.agents.archive import PipelineArchive
from macco.agents.llm_backends import LLMBackend, MockBackend, OpenAIBackend, HFBackend
from macco.agents.pipeline_policy import PassPolicy
from macco.agents.retriever import PipelineRetriever
from macco.llvm.pass_registry import PassRegistry
from macco.llvm.passes import parse_pipeline_text
from macco.rl.rewards import compute_reward


@dataclass
class Proposal:
    passes: list[str]
    rationale: str
    source: str
    valid: bool
    edits: list[dict] | None = None


class Agent:
    """Specialized pipeline proposer.

    State: IR feature vector (+ optional retrieval history).
    Action: ordered pass list drawn from registry.
    Reward: scalar computed from baseline-relative metrics.
    """
    name: str = "agent"
    objective: str = "generic"
    preferred_passes: list[str] = []

    def __init__(
        self,
        cfg: dict,
        use_llm: bool,
        registry: PassRegistry,
        retriever: PipelineRetriever | None,
        policy: PassPolicy,
        policy_passes: list[str] | None = None,
        archive: PipelineArchive | None = None,
    ):
        self.cfg = cfg
        self.use_llm = use_llm
        self.temperature = float(cfg["search"]["temperature"])
        self.registry = registry
        self.retriever = retriever
        self.policy = policy
        self.policy_passes = list(policy_passes) if policy_passes is not None else list(registry.passes)
        self.archive = archive
        self.backend = self._init_backend()

    def _init_backend(self) -> LLMBackend:
        if not self.use_llm:
            return MockBackend()
        b = (os.getenv("MACCO_LLM_BACKEND") or "mock").lower()
        if b == "openai":
            return OpenAIBackend()
        if b == "hf":
            return HFBackend()
        return MockBackend()

    def propose(self, llvm_ir: str, features, context: dict[str, Any]) -> Proposal:
        max_passes = int(self.cfg["search"]["max_passes"])
        candidates: list[Proposal] = []
        allowed_sources = set(self.cfg["search"].get("proposal_sources") or ["llm", "evolution", "retrieval", "policy"])

        if self.use_llm and "llm" in allowed_sources:
            llm_prop = self._proposal_from_llm(llvm_ir=llvm_ir, max_passes=max_passes, features=features, context=context)
            if llm_prop:
                candidates.append(llm_prop)

        if "evolution" in allowed_sources:
            evo_prop = self._proposal_from_evolution(features=features, max_passes=max_passes)
            if evo_prop:
                candidates.append(evo_prop)

        if "retrieval" in allowed_sources:
            retr_prop = self._proposal_from_retrieval(features=features, max_passes=max_passes)
            if retr_prop:
                if self.cfg["search"].get("retrieval_mutate", True):
                    mutated = self.policy.mutate_pipeline(
                        retr_prop.passes, self.registry.passes, rate=float(self.cfg["search"].get("mutation_rate", 0.2))
                    )
                    mutated = mutated[:max_passes]
                    retr_prop = Proposal(
                        passes=mutated,
                        rationale=f"{retr_prop.rationale} + mutated.",
                        source="retrieval+mutate",
                        valid=bool(mutated),
                    )
                candidates.append(retr_prop)

        if "policy" in allowed_sources:
            candidates.append(self._proposal_from_policy(features=features, max_passes=max_passes))

        if candidates:
            best = max(candidates, key=self._score_candidate)
        else:
            best = Proposal(passes=[], rationale="No proposal sources enabled.", source="disabled", valid=False)
        if not best.valid:
            best = Proposal(
                passes=["instcombine", "simplifycfg"],
                rationale="Fallback cleanup pipeline.",
                source="fallback",
                valid=True,
            )
        return best

    def _primary_objective_key(self) -> str:
        obj = self.objective.lower()
        if "runtime" in obj:
            return "runtime_ms"
        if "size" in obj:
            return "code_size_bytes"
        if "register" in obj or "reg" in obj:
            return "reg_pressure"
        if "vector" in obj:
            return "vec_score"
        return "runtime_ms"

    def _history_summary(self, features) -> str:
        if not self.archive:
            return ""
        objective_key = self._primary_objective_key()
        entries = self.archive.sample(features, objective_key, top_k=3)
        lines = []
        for entry in entries:
            m = entry.metrics
            lines.append(
                f"{entry.pipeline} | runtime_ms={m.runtime_ms:.3f} size={m.code_size_bytes} reg={m.reg_pressure:.3f} vec={m.vec_score:.3f}"
            )
        return "\n".join(lines)

    def _score_candidate(self, proposal: Proposal) -> float:
        score = 0.0
        pref = set(self.preferred_passes)
        if pref:
            score += sum(1.0 for p in proposal.passes if p in pref)
        score += 0.05 * len(proposal.passes)
        if proposal.source.startswith("retrieval"):
            score += 0.2
        if proposal.source == "llm":
            score += 0.1
        if proposal.source == "evolution":
            score += 0.25
        return score

    def reward_for_metrics(
        self,
        metrics,
        baseline_metrics,
        ok: bool = True,
        pipeline_len: int | None = None,
    ) -> float:
        key = self._primary_objective_key()
        reward = compute_reward(
            metrics=metrics,
            baseline=baseline_metrics,
            objective_cfg=self.cfg.get("objectives") or {},
            objective_key=key,
            ok=ok,
            reward_cfg=self.cfg.get("reward") or {},
            pipeline_len=pipeline_len,
        )
        return reward.scalar

    def revise(self, proposal: Proposal, critiques) -> Proposal:
        max_passes = int(self.cfg["search"]["max_passes"])
        max_edits = int(self.cfg["search"].get("max_edits", 6))
        edits = []
        for note in critiques:
            for edit in note.edits:
                edits.append(edit)
        cleaned_edits = sanitize_edits(proposal.passes, edits, self.registry, max_edits=max_edits)
        revised = apply_edits(proposal.passes, cleaned_edits, self.registry, max_passes=max_passes)
        return Proposal(
            passes=revised,
            rationale=f"Revised via critiques ({len(cleaned_edits)} edits).",
            source="critique_edit",
            valid=len(revised) > 0,
            edits=[e.__dict__ for e in cleaned_edits],
        )

    def _proposal_from_llm(self, llvm_ir: str, max_passes: int, features, context: dict[str, Any]) -> Proposal | None:
        snippet = llvm_ir[:2000]
        feature_dict = context.get("features") or {}
        feat_items = sorted(feature_dict.items(), key=lambda kv: kv[1], reverse=True)[:6]
        feat_summary = ", ".join(f"{k}={float(v):.1f}" for k, v in feat_items) if feat_items else "n/a"
        history = self._history_summary(features)
        prompt = (
            "Propose an LLVM pass pipeline. Return JSON only:\n"
            "{ \"passes\": [\"pass1\", \"pass2\"], \"rationale\": \"...\" }\n"
            f"Pass vocabulary: {self.registry.passes}\n"
            f"Max passes: {max_passes}\n"
            f"IR feature highlights: {feat_summary}\n"
            f"Recent high-performing pipelines (objective-specific):\n{history}\n"
            "LLVM IR (truncated):\n"
            f"{snippet}\n"
        )
        try:
            text = self.backend.complete(prompt, temperature=self.temperature).text
        except Exception:
            return None
        passes = parse_pipeline_text(text)
        unknown = self.registry.validate(passes)
        valid = bool(passes) and not unknown
        if not valid:
            return None
        rationale = "LLM-proposed pipeline."
        return Proposal(passes=passes[:max_passes], rationale=rationale, source="llm", valid=True)

    def _proposal_from_evolution(self, features, max_passes: int) -> Proposal | None:
        if not self.archive:
            return None
        min_passes = int(self.cfg["search"].get("min_passes", 3))
        objective_key = self._primary_objective_key()
        parents = self.archive.sample(features, objective_key, top_k=4)
        if not parents:
            return None
        rng = self.policy.rng
        parent_a = parents[0].passes
        parent_b = parents[int(rng.integers(0, len(parents)))].passes
        if parent_a and parent_b and parent_a is not parent_b:
            cut_a = int(rng.integers(1, max(2, len(parent_a))))
            cut_b = int(rng.integers(0, max(1, len(parent_b))))
            child = list(parent_a[:cut_a]) + list(parent_b[cut_b:])
        else:
            child = list(parent_a)
        mutate_vocab = self.policy_passes or self.registry.passes
        child = self.policy.mutate_pipeline(
            child, mutate_vocab, rate=float(self.cfg["search"].get("mutation_rate", 0.2))
        )
        # De-dup and enforce length bounds.
        seen = set()
        deduped = []
        for p in child:
            if p in seen:
                continue
            seen.add(p)
            deduped.append(p)
        if len(deduped) < min_passes:
            for p in self.registry.passes:
                if p in seen:
                    continue
                deduped.append(p)
                if len(deduped) >= min_passes:
                    break
        deduped = deduped[:max_passes]
        valid = bool(deduped) and not self.registry.validate(deduped)
        return Proposal(
            passes=deduped,
            rationale="Evolutionary proposal (archive + crossover + mutate).",
            source="evolution",
            valid=valid,
        )

    def _proposal_from_policy(self, features, max_passes: int) -> Proposal:
        self.policy.refresh_passes(self.policy_passes or self.registry.passes)
        min_passes = int(self.cfg["search"].get("min_passes", 3))
        passes = self.policy.sample_pipeline(
            features=features,
            min_passes=min_passes,
            max_passes=max_passes,
            temperature=self.temperature,
        )
        unknown = self.registry.validate(passes)
        valid = bool(passes) and not unknown
        return Proposal(
            passes=passes,
            rationale="Policy-sampled pipeline.",
            source="policy",
            valid=valid,
        )

    def _proposal_from_retrieval(self, features, max_passes: int) -> Proposal | None:
        if not self.retriever:
            return None
        hits = self.retriever.retrieve(features, top_k=2)
        if not hits:
            return None
        candidate = hits[0]
        passes = candidate.passes[:max_passes]
        return Proposal(
            passes=passes,
            rationale=f"Retrieved pipeline (sim={candidate.score:.3f}) from {candidate.source}.",
            source="retrieval",
            valid=True,
        )
