"""Active inference on closures: an exact small model (write-up: Active_Inference_Neuroscience.md).

Checks the theorems of lean/QLF_ActiveInference.lean by enumeration that does not use them, and works
out what an experiment would need. No data from people or animals is used.

  A  the share of completions through each next twist is the minimizer of free energy, and following it
     visits every closure equally often
  B  given the ledger, the two parts of a closure are independent; without it they are not
  C  the preference odds at which asking stops, against exp(2 * information gain)
  D  how many trials recover a policy precision of one
  E  joint against separate ways to close
"""
import itertools
import json
import math
import random
import sys
from collections import Counter

from twist_core import TWISTS, calculate_action, is_zfa

STEP = {t: calculate_action(t) for t in TWISTS}


def add(u, v):
    return tuple(a + b for a, b in zip(u, v))


_walk = {0: Counter({(0, 0, 0, 0): 1})}


def walk(n):
    """Number of n-twist words with each ledger."""
    if n not in _walk:
        out = Counter()
        for led, k in walk(n - 1).items():
            for t in TWISTS:
                out[add(led, STEP[t])] += k
        _walk[n] = out
    return _walk[n]


def ways(h, n):
    return walk(n)[tuple(-a for a in calculate_action(h))]


def brute(h, n):
    """Completions by enumeration with the runtime's own closure test."""
    return ["".join(c) for c in itertools.product(TWISTS, repeat=n) if is_zfa(h + "".join(c))]


def share(h, n, gamma=1.0):
    """Distribution over the next twist, n twists remaining after it, at policy precision gamma."""
    w = {t: ways(h + t, n) for t in TWISTS}
    w = {t: k ** gamma for t, k in w.items() if k}
    z = sum(w.values())
    return {t: k / z for t, k in w.items()}


def free_energy(q, h, n):
    return sum(p * math.log(p / (ways(h + t, n) / 8 ** (n + 1))) for t, p in q.items() if p > 0)


def part_a():
    rows = []
    rng = random.Random(1)
    for h, n in (("^", 3), ("^>", 4), ("^^", 4), ("^>/", 3), ("+", 5)):
        found = brute(h, n)
        assert len(found) == ways(h, n)
        first = Counter(c[0] for c in found)
        q = share(h, n - 1)
        assert all(abs(q.get(t, 0) - first[t] / len(found)) < 1e-12 for t in TWISTS)
        floor = -math.log(len(found) / 8 ** n)
        assert abs(free_energy(q, h, n - 1) - floor) < 1e-12
        for _ in range(50):
            x = {t: rng.random() for t in q}
            z = sum(x.values())
            assert free_energy({t: v / z for t, v in x.items()}, h, n - 1) >= floor - 1e-12
        for c in found:
            p, cur = 1.0, h
            for i, t in enumerate(c):
                p *= share(cur, n - 1 - i)[t]
                cur += t
            assert abs(p * len(found) - 1) < 1e-9
        rows.append({"open": h, "left": n, "ways": len(found), "surprise": round(floor, 4),
                     "next": {t: round(p, 4) for t, p in q.items()}})
    return rows


def mutual_information(joint):
    z = sum(joint.values())
    a, b = Counter(), Counter()
    for (x, y), k in joint.items():
        a[x] += k
        b[y] += k
    return sum(k / z * math.log(k * z / (a[x] * b[y])) for (x, y), k in joint.items())


def part_b(inside=2, outside=2):
    joint = Counter()
    for c in itertools.product(TWISTS, repeat=inside + outside):
        w = "".join(c)
        if is_zfa(w):
            joint[w[:inside], w[inside:]] += 1
    whole = mutual_information(joint)
    z = sum(joint.values())

    def given(stat):
        groups = {}
        for (x, y), k in joint.items():
            groups.setdefault(stat(x), Counter())[x, y] += k
        return sum(sum(g.values()) / z * mutual_information(g) for g in groups.values())

    out = {"closures": z, "shared": whole, "given_ledger": given(calculate_action),
           "given_first_axis_only": given(lambda x: calculate_action(x)[0])}
    assert abs(out["given_ledger"]) < 1e-12 < out["given_first_axis_only"] < whole
    return {k: round(v, 4) for k, v in out.items()}


def part_c():
    rows = []
    for accuracy in (1.0, 0.9, 0.75, 0.6):
        noise = -sum(p * math.log(p) for p in (accuracy, 1 - accuracy) if p > 0)
        gain = math.log(2) - noise

        def looking_costs_more(odds):
            c = odds / (1 + odds)
            risk = sum(0.5 * math.log(0.5 / k) for k in (c, 1 - c))
            return risk + noise > -math.log(c)

        lo, hi = 1.0, 100.0
        for _ in range(60):
            mid = (lo + hi) / 2
            lo, hi = (lo, mid) if looking_costs_more(mid) else (mid, hi)
        assert abs(hi - math.exp(2 * gain)) < 1e-6
        rows.append({"cue_accuracy": accuracy, "gain_nats": round(gain, 4), "stops_at_odds": round(hi, 3)})
    return rows


CONTEXTS = [("^", 2), ("^", 4), ("^^", 3), ("^>", 3), ("^^>", 4), ("^^^", 4)]


def information_per_trial(h, n, gamma=1.0):
    q = share(h, n, gamma)
    logs = {t: math.log(ways(h + t, n)) for t in q}
    m = sum(q[t] * logs[t] for t in q)
    return sum(q[t] * (logs[t] - m) ** 2 for t in q)


def fit(counts):
    """Maximum-likelihood precision from counts[context][twist]; the log likelihood is concave."""
    logs = {c: {t: math.log(ways(c[0] + t, c[1])) for t in share(*c)} for c in counts}
    seen = sum(k * logs[c][t] for c, row in counts.items() for t, k in row.items())
    lo, hi = -5.0, 10.0
    for _ in range(40):
        g = (lo + hi) / 2
        slope = seen
        for c, row in counts.items():
            w = {t: math.exp(g * x) for t, x in logs[c].items()}
            slope -= sum(row.values()) * sum(w[t] * logs[c][t] for t in w) / sum(w.values())
        lo, hi = (g, hi) if slope > 0 else (lo, g)
    return (lo + hi) / 2


def part_d():
    info = sum(information_per_trial(h, n) for h, n in CONTEXTS) / len(CONTEXTS)
    rng = random.Random(2)
    odds = {c: share(*c) for c in CONTEXTS}
    rows = []
    for trials in (60, 240):
        est = []
        for _ in range(300):
            data = {c: Counter() for c in CONTEXTS}
            for i in range(trials):
                c = CONTEXTS[i % len(CONTEXTS)]
                data[c][rng.choices(list(odds[c]), list(odds[c].values()))[0]] += 1
            est.append(fit(data))
        m = sum(est) / len(est)
        sd = math.sqrt(sum((e - m) ** 2 for e in est) / (len(est) - 1))
        rows.append({"trials": trials, "expected_se": round(1 / math.sqrt(info * trials), 3),
                     "recovered_mean": round(m, 3), "recovered_sd": round(sd, 3)})
    return rows


def part_e():
    rows = []
    for a, b, n, m in (("^", "v", 1, 1), ("^", "^", 1, 1), ("^>", "v<", 2, 2), ("^", ">", 3, 3)):
        apart, joint = ways(a, n) * ways(b, m), ways(a + b, n + m)
        assert joint >= apart > 0
        rows.append({"parts": [a, b], "left": [n, m], "apart": apart, "joint": joint,
                     "surprise_saved": round(math.log(joint / apart), 3)})
    return rows


def main():
    out = {"A_step": part_a(), "B_blanket": part_b(), "C_question": part_c(), "D_precision": part_d(),
           "E_together": part_e()}
    json.dump(out, sys.stdout, indent=1, ensure_ascii=False)
    print()
    return out


if __name__ == "__main__":
    main()
