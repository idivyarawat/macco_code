from __future__ import annotations
from dataclasses import dataclass
from macco.agents.critique import critique_prompt, CritiqueNote, parse_critique


@dataclass
class DialogueRound:
    notes: list[CritiqueNote]


def run_selfplay_critiques(agents, proposals, max_edits: int | None = None) -> list[DialogueRound]:
    rounds = []
    for _ in range(1):  # one critique pass per controller round (controller loops rounds)
        notes = []
        edits_budget = max_edits if max_edits is not None else None
        for critic in agents:
            for target_name, prop in proposals.items():
                if target_name == critic.name:
                    continue
                prompt = critique_prompt(critic.name, critic.objective, target_name, prop.passes, prop.rationale)
                text = critic.backend.complete(prompt, temperature=0.2).text
                note = parse_critique(text, critic=critic.name, target=target_name)
                if edits_budget is not None and note.edits:
                    if edits_budget <= 0:
                        note.edits = []
                    else:
                        note.edits = note.edits[:edits_budget]
                        edits_budget -= len(note.edits)
                notes.append(note)
        rounds.append(DialogueRound(notes=notes))
    return rounds
