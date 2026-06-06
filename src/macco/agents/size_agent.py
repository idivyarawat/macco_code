from __future__ import annotations
from macco.agents.base import Agent


class SizeAgent(Agent):
    name = "AgentB_Size"
    objective = "minimize code size; focus on DCE/ADCE, simplifycfg, deadargelim, globaldce, constmerge"
    preferred_passes = [
        "dce",
        "adce",
        "simplifycfg",
        "deadargelim",
        "globaldce",
        "constmerge",
        "mergefunc",
        "ipsccp",
        "globalopt",
    ]
