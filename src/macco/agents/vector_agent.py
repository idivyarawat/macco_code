from __future__ import annotations
from macco.agents.base import Agent


class VectorAgent(Agent):
    name = "AgentD_Vector"
    objective = "maximize vectorization/SIMD; focus on loop-vectorize, slp-vectorizer, LICM, simplifycfg"
    preferred_passes = [
        "loop-vectorize",
        "slp-vectorize",
        "slp-vectorizer",
        "licm",
        "gvn",
        "instcombine",
        "simplifycfg",
        "inline",
    ]
