#!/usr/bin/env python3
"""RW5 of Chemical_Fusion.md §16: is the tail of the interleaving weight heavier than random?

Registered before running (commit 70e9920). Part of the
[Quantum Logical Framework (QLF)](README.md) chemical-coupling work
([Chemical_Fusion.md](Chemical_Fusion.md) §16-§17).

The weight w(u, v) is the signed count of interleavings of a nuclear word u with a chemical word v
(lean/QLF_ChemicalRepresentation.lean `weight`). Its sign depends only on each twist's axis, so the
census runs over words in the four axis classes 0, 1, 2 (spatial) and 3 (gauge); each class word
stands for 2^length twist words, which leaves every fraction unchanged.

Recursion (lean/QLF_ColourBlindCoupling.lean `weight_cons_cons`):
  w(a::u, b::v) = w(u, b::v) + crossW(b, a::u) * w(a::u, v),  w([], v) = w(u, []) = 1,
with crossW(b, s) the product of the swap signs of b past every letter of s.

Output: data/rogue_focusing_census.json.
"""
import itertools
import json
import math
import os
import statistics

import numpy as np


def anti(a: int, b: int) -> bool:
    return a != 3 and b != 3 and a != b


def weights_all_v(u, V):
    """w(u, v) for every row v of the integer array V (shape Nv x m)."""
    n, (nv, m) = len(u), V.shape
    eps = [np.where((V[:, j] != 3) & (V[:, j] != u_i) & (u_i != 3), -1, 1) if True else None
           for u_i in u for j in range(m)]
    eps = np.array(eps, dtype=np.int64).reshape(n, m, nv)
    # cross[i][j] = prod_{s in u[i:]} eps(s, v[j])
    cross = np.ones((n + 1, m, nv), dtype=np.int64)
    for i in range(n - 1, -1, -1):
        cross[i] = cross[i + 1] * eps[i]
    W = [[None] * (m + 1) for _ in range(n + 1)]
    for j in range(m + 1):
        W[n][j] = np.ones(nv, dtype=np.int64)
    for i in range(n + 1):
        W[i][m] = np.ones(nv, dtype=np.int64)
    for i in range(n - 1, -1, -1):
        for j in range(m - 1, -1, -1):
            W[i][j] = W[i + 1][j] + cross[i][j] * W[i][j + 1]
    return W[0][0]


def brute(u, v):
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


def words(L):
    return [w for w in itertools.product(range(4), repeat=L) if any(c != 3 for c in w)]


def census(n, m):
    U, V = words(n), np.array(words(m), dtype=np.int64).reshape(-1, m)
    C = math.comb(n + m, n)
    thr = 2 * math.sqrt(C)
    rogue = total = 0
    sq = 0.0
    rhos = []
    perfect = 0
    for u in U:
        w = weights_all_v(u, V)
        a = np.abs(w)
        rogue += int((a > thr).sum())
        perfect += int((a == C).sum())
        total += len(w)
        sq += float((w.astype(float) ** 2).sum())
        rhos.append(a / C)
    rho = np.concatenate(rhos)
    return {"n": n, "m": m, "C": C, "pairs": total, "rogue_fraction": rogue / total,
            "mean_w2_over_C": sq / total / C, "median_rho": float(np.median(rho)),
            "perfect_focus_fraction": perfect / total}


def main():
    # Cross-check the recursion against the brute-force signed count.
    import random
    rng = random.Random(0)
    for _ in range(300):
        n, m = rng.randint(1, 4), rng.randint(1, 4)
        u = tuple(rng.randrange(4) for _ in range(n))
        v = tuple(rng.randrange(4) for _ in range(m))
        assert weights_all_v(u, np.array([v], dtype=np.int64))[0] == brute(u, v), (u, v)
    out = {"registered": "Chemical_Fusion.md §16 RW5, commit 70e9920",
           "gaussian_reference": 0.0455, "diagonal": [], "fixed_n3": []}
    for L in range(1, 6):
        r = census(L, L)
        out["diagonal"].append(r)
        print("n=m=%d  F=%.4f  <w^2>/C=%.3f  median rho=%.3f  perfect=%.4f" % (
            L, r["rogue_fraction"], r["mean_w2_over_C"], r["median_rho"],
            r["perfect_focus_fraction"]))
    for m in range(1, 8):
        r = census(3, m)
        out["fixed_n3"].append(r)
        print("n=3 m=%d  F=%.4f  <w^2>/C=%.3f  median rho=%.3f" % (
            m, r["rogue_fraction"], r["mean_w2_over_C"], r["median_rho"]))
    out["verdict_RW5"] = ("pass" if out["diagonal"][4]["rogue_fraction"] > 0.0455 else "fail")
    os.makedirs("data", exist_ok=True)
    with open("data/rogue_focusing_census.json", "w") as f:
        json.dump(out, f, indent=2)
        f.write("\n")
    print("RW5:", out["verdict_RW5"])


if __name__ == "__main__":
    main()
