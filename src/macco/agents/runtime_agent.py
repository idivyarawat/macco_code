from __future__ import annotations
from macco.agents.base import Agent


class RuntimeAgent(Agent):
    name = "AgentA_Runtime"
    objective = "minimize runtime; focus on latency, instruction scheduling, LICM/GVN, inlining, loop opts"
    preferred_passes = [
        "licm",
        "loop-unroll",
        "gvn",
        "instcombine",
        "simplifycfg",
        "inline",
        "reassociate",
        "sroa",
    ]
