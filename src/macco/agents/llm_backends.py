from __future__ import annotations
import os
from dataclasses import dataclass


@dataclass
class LLMResponse:
    text: str


class LLMBackend:
    def complete(self, prompt: str, temperature: float = 0.3) -> LLMResponse:
        raise NotImplementedError


class MockBackend(LLMBackend):
    def complete(self, prompt: str, temperature: float = 0.3) -> LLMResponse:
        # Deterministic heuristic reply (no external calls).
        if "\"issues\"" in prompt and "\"edits\"" in prompt:
            return LLMResponse(
                text='{"issues":[{"issue":"missing cleanup","suspected_pass":null,"suggestion":"add instcombine/simplifycfg","confidence":0.4}],"edits":[{"action":"add","pass":"instcombine","before":null,"after":null,"reason":"cleanup","confidence":0.4},{"action":"add","pass":"simplifycfg","before":null,"after":"instcombine","reason":"cleanup","confidence":0.4}]}'
            )
        if "\"passes\"" in prompt or "Return JSON" in prompt:
            return LLMResponse(
                text='{"passes": ["instcombine", "simplifycfg"], "rationale": "Heuristic cleanup pipeline."}'
            )
        return LLMResponse(
            text="Heuristic response: tighten pass ordering for the stated objective, drop redundant passes, and ensure cleanup (instcombine/simplifycfg) follows transforms."
        )


class OpenAIBackend(LLMBackend):
    def __init__(self):
        # Keep import optional
        import openai
        self._client = openai.OpenAI(api_key=os.environ.get("OPENAI_API_KEY"))

    def complete(self, prompt: str, temperature: float = 0.3) -> LLMResponse:
        # Uses chat completions style (model name can be configured)
        model = os.environ.get("OPENAI_MODEL", "gpt-4.1-mini")
        resp = self._client.chat.completions.create(
            model=model,
            temperature=temperature,
            messages=[{"role": "user", "content": prompt}],
        )
        return LLMResponse(text=resp.choices[0].message.content or "")


class HFBackend(LLMBackend):
    def __init__(self):
        from transformers import pipeline
        model = os.environ.get("HF_MODEL", "mistralai/Mistral-7B-Instruct-v0.3")
        self._pipe = pipeline("text-generation", model=model, device_map="auto")

    def complete(self, prompt: str, temperature: float = 0.3) -> LLMResponse:
        out = self._pipe(prompt, max_new_tokens=256, do_sample=True, temperature=temperature)
        return LLMResponse(text=out[0]["generated_text"])
