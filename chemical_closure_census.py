#!/usr/bin/env python3
"""CH4 census: which chemical words, interleaved with a cancelled nuclear order channel, lift it.

Registered before running in Chemical_Fusion.md section 7 (commit 28d899d). Lean anchors:
lean/QLF_CrossCoupling.lean (`commuting_interleaving_preserves_zero`, `concat_preserves_zero`,
`interleaving_lifts_order_zero`).

A nuclear *order channel* is the set of distinct orderings of one multiset of twists; it is
cancelled when their Pauli folds sum to zero. A chemical word v completes it when the joint
history is count-balanced (act v = -act u). The dressed amplitude is the fold summed over every
interleaving of every ordering with v: the substrate's amplitude rule, no chosen weights.
Exact arithmetic: fold entries are Gaussian integers.

Part of the Quantum Logical Framework (QLF), README.md.
"""
from __future__ import annotations

import itertools
import json
import sys

ALPHABET = "^v><" + "/\\" + "+-"
AXIS = {"^": 0, "v": 0, ">": 1, "<": 1, "/": 2, "\\": 2, "+": 3, "-": 3}
SIGN = {"^": 1, "v": -1, ">": 1, "<": -1, "/": 1, "\\": -1, "+": 1, "-": -1}

I2 = ((1, 0), (0, 1))
SX = ((0, 1), (1, 0))
SY = ((0, -1j), (1j, 0))
SZ = ((1, 0), (0, -1))


def neg(m):
    return tuple(tuple(-x for x in r) for r in m)


MAT = {"^": SY, "v": neg(SY), ">": SX, "<": neg(SX), "/": SZ, "\\": neg(SZ), "+": I2, "-": neg(I2)}


def mul(a, b):
    return tuple(tuple(sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)) for i in range(2))


def add(a, b):
    return tuple(tuple(a[i][j] + b[i][j] for j in range(2)) for i in range(2))


ZERO = ((0, 0), (0, 0))


def fold(word: str):
    r = I2
    for c in word:
        r = mul(r, MAT[c])
    return r


def act(word: str):
    v = [0, 0, 0, 0]
    for c in word:
        v[AXIS[c]] += SIGN[c]
    return tuple(v)


def shuffles(u: str, v: str):
    n = len(u) + len(v)
    for pos in itertools.combinations(range(n), len(u)):
        ps, out, i, j = set(pos), [], 0, 0
        for k in range(n):
            if k in ps:
                out.append(u[i]); i += 1
            else:
                out.append(v[j]); j += 1
        yield "".join(out)


def compatible(s: str, t: str) -> bool:
    return AXIS[s] == 3 or AXIS[t] == 3 or AXIS[s] == AXIS[t]


def main(max_n: int = 3, max_m: int = 3) -> dict:
    words_by_act: dict[tuple, list[str]] = {}
    for m in range(0, max_m + 1):
        for w in itertools.product(ALPHABET, repeat=m):
            words_by_act.setdefault(act(w), []).append("".join(w))
    cancelled = lifted_channels = pairs = lifted_pairs = 0
    r1_violations = r2_violations = 0
    examples = []
    for n in range(1, max_n + 1):
        for ms in itertools.combinations_with_replacement(ALPHABET, n):
            orders = sorted(set("".join(p) for p in itertools.permutations(ms)))
            total = ZERO
            for u in orders:
                total = add(total, fold(u))
            if total != ZERO:
                continue
            cancelled += 1
            q = act(orders[0])
            target = tuple(-x for x in q)
            any_lift = False
            for v in words_by_act.get(target, []):
                pairs += 1
                inter = ZERO
                concat = ZERO
                for u in orders:
                    concat = add(concat, fold(u + v))
                    for h in shuffles(u, v):
                        inter = add(inter, fold(h))
                if concat != ZERO:
                    r2_violations += 1
                lifted = inter != ZERO
                commuting = all(compatible(s, t) for s in ms for t in v)
                if lifted and commuting:
                    r1_violations += 1
                if lifted:
                    lifted_pairs += 1
                    any_lift = True
                    if len(examples) < 8:
                        examples.append({"channel": orders, "v": v, "sum": str(inter)})
            if any_lift:
                lifted_channels += 1
    return {
        "max_n": max_n, "max_m": max_m,
        "cancelled_channels": cancelled,
        "channels_lifted_by_some_v": lifted_channels,
        "completing_pairs": pairs,
        "pairs_lifted": lifted_pairs,
        "R1_violations": r1_violations,
        "R2_violations": r2_violations,
        "examples": examples,
    }


def anti(s: str, t: str) -> bool:
    return not compatible(s, t)


def weight(u: str, v: str) -> int:
    """Signed count of interleavings (QLF_ChemicalRepresentation `weight`): +1 for an even number
    of anticommuting crossings, -1 for odd. Sum over h of fold h = weight * fold u * fold v."""
    total, n = 0, len(u) + len(v)
    for pos in itertools.combinations(range(n), len(u)):
        vpos = [k for k in range(n) if k not in pos]
        sign = 1
        for i, pi in enumerate(pos):
            for j, pj in enumerate(vpos):
                if pj < pi and anti(u[i], v[j]):
                    sign = -sign
        total += sign
    return total


# Imported representations: QLF_QuarkSignature `nucleon_charges`, QLF_ElectronClosure `electronCharged`.
NUCLEONS = {"proton": ">^/+", "neutron": ">^+/+"}
ELECTRON = "^<v>+"


def electron_weights() -> dict:
    """CH3 exploration (no prediction registered): the electron's interleaving weight over every
    ordering of each nucleon word."""
    out = {}
    for name, word in NUCLEONS.items():
        ws = {}
        for p in sorted(set(itertools.permutations(word))):
            w = weight("".join(p), ELECTRON)
            ws[w] = ws.get(w, 0) + 1
        out[name] = {"word": word, "weight_of_word": weight(word, ELECTRON),
                     "orderings": sum(ws.values()),
                     "weight_histogram": {str(k): ws[k] for k in sorted(ws)}}
    return out


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "--electron-weights":
        print(json.dumps(electron_weights(), indent=2))
        raise SystemExit(0)
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 3
    m = int(sys.argv[2]) if len(sys.argv) > 2 else 3
    print(json.dumps(main(n, m), indent=2))
