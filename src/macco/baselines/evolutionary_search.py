from __future__ import annotations

import random
from macco.llvm.pass_registry import PassRegistry
from macco.benchmarks.spec import BenchmarkSpec
from macco.baselines.utils import objective_specs_from_cfg, score_metrics


def _dedup(passes: list[str]) -> list[str]:
    seen = set()
    out = []
    for p in passes:
        if p in seen:
            continue
        seen.add(p)
        out.append(p)
    return out


def _mutate(passes: list[str], vocab: list[str], rate: float, min_len: int, max_len: int) -> list[str]:
    out = list(passes)
    if random.random() < rate and len(out) > 1:
        i, j = random.sample(range(len(out)), 2)
        out[i], out[j] = out[j], out[i]
    if random.random() < rate and vocab:
        p = random.choice(vocab)
        if p not in out:
            idx = random.randint(0, len(out))
            out.insert(idx, p)
    if random.random() < rate and len(out) > min_len:
        out.pop(random.randrange(len(out)))
    out = _dedup(out)
    if len(out) < min_len and vocab:
        while len(out) < min_len:
            p = random.choice(vocab)
            if p not in out:
                out.append(p)
    if len(out) > max_len:
        out = out[:max_len]
    return out


def _crossover(a: list[str], b: list[str], min_len: int, max_len: int) -> list[str]:
    if not a:
        return list(b)
    if not b:
        return list(a)
    cut_a = random.randint(1, len(a))
    cut_b = random.randint(0, len(b) - 1)
    child = a[:cut_a] + b[cut_b:]
    child = _dedup(child)
    if len(child) < min_len:
        child = child + a[: max(0, min_len - len(child))]
    if len(child) > max_len:
        child = child[:max_len]
    return child


def evolutionary_baseline(
    env,
    benchmarks: list[BenchmarkSpec],
    registry: PassRegistry,
    population: int = 20,
    generations: int = 10,
    elite_frac: float = 0.25,
    mutation_rate: float = 0.3,
):
    vocab = list(registry.passes)
    search_cfg = env.cfg.get("search") or {}
    min_len = int(search_cfg.get("min_passes", 3))
    max_len = int(search_cfg.get("max_passes", 24))
    if vocab:
        min_len = min(min_len, len(vocab))
        max_len = min(max_len, len(vocab))
    objectives = objective_specs_from_cfg(env.cfg)

    for bench in benchmarks:
        baseline = env.eval_baseline(benchmark=bench, opt_level=str(env.cfg["llvm"].get("baseline_opt_level", "O2")).replace("O", ""))
        if not baseline.ok:
            print(f"[evo] {bench.name}: baseline failed, skipping.")
            continue

        if not vocab:
            print(f"[evo] {bench.name}: empty pass registry, skipping.")
            continue
        pop = [random.sample(vocab, k=random.randint(min_len, max_len)) for _ in range(population)]
        best = None

        for _ in range(generations):
            scored = []
            for passes in pop:
                out = env.eval_pipeline(benchmark=bench, passes=passes)
                if not out.ok or not out.metrics:
                    continue
                score = score_metrics(out.metrics, baseline.metrics, objectives)
                scored.append((score, passes, out.metrics))
            if not scored:
                break
            scored.sort(key=lambda item: item[0])
            if best is None or scored[0][0] < best[0]:
                best = scored[0]

            elite_count = max(1, int(round(len(scored) * elite_frac)))
            elites = [p for _, p, _ in scored[:elite_count]]
            next_pop = list(elites)
            while len(next_pop) < population:
                if random.random() < 0.5 and len(elites) >= 2:
                    a, b = random.sample(elites, 2)
                    child = _crossover(a, b, min_len, max_len)
                else:
                    child = random.choice(elites)
                child = _mutate(child, vocab, mutation_rate, min_len, max_len)
                next_pop.append(child)
            pop = next_pop

        print(f"[evo] {bench.name}: best_score={best[0] if best else None}")
