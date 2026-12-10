"""Monte Carlo estimate for reaching a two-skill fusion; not a combat simulation."""
import random
import statistics

SKILL_COUNT = 19
CAP = 8
FUSION_LEVEL = 5
SAMPLES = 10000


def run(seed, guaranteed_owned):
    rng = random.Random(seed)
    levels = [0] * SKILL_COUNT
    levels[0] = 1  # A character starts with one of the desired skills.
    picks = 0
    while min(levels[:2]) < FUSION_LEVEL:
        eligible = [i for i in range(SKILL_COUNT) if levels[i] < CAP]
        owned = [i for i in eligible if levels[i] > 0]
        if guaranteed_owned and owned:
            first = rng.choice(owned)
            rest = [i for i in eligible if i != first]
            options = [first] + rng.sample(rest, min(2, len(rest)))
        else:
            options = rng.sample(eligible, min(3, len(eligible)))
        wanted = [i for i in options if i < 2 and levels[i] < FUSION_LEVEL]
        choice = min(wanted, key=lambda i: levels[i]) if wanted else rng.choice(options)
        levels[choice] += 1
        picks += 1
    return picks + 1  # One additional card selection to choose the fusion.


if __name__ == '__main__':
    for name, guaranteed in [('uniform', False), ('owned_guaranteed', True)]:
        results = [run(i, guaranteed) for i in range(SAMPLES)]
        print(f'{name} samples={SAMPLES} median_selections={statistics.median(results):.0f}')
        for limit in (20, 30, 40, 50):
            print(f'within_{limit}_cards={sum(v <= limit for v in results) / SAMPLES:.1%}')
