from __future__ import annotations
from macco.agents.base import Agent


class RegisterAgent(Agent):
    name = "AgentC_Register"
    objective = "reduce register pressure & memory traffic; focus on mem2reg, sccp, instcombine, reassociate"
    preferred_passes = [
        "mem2reg",
        "sroa",
        "early-cse",
        "gvn",
        "instcombine",
        "simplifycfg",
        "reassociate",
    ]
