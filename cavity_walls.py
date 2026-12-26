#!/usr/bin/env python3
"""Passive walls on the closure walk: what they do to the signed and unsigned census.

Part of the Quantum Logical Framework (QLF), README.md. Companion to lean/QLF_CavityWalls.lean,
lean/QLF_CavityBound.lean and Discoveries_2026.md §10.

A passive wall forbids some sites of the walk on Z^4 and changes nothing else. Exact integers, on the
l1 ball of radius 6, which holds every closure up to length 12. Three tables:

1. free space, and the wall on every silent site (two or more odd spatial coordinates). The theorem
   `silent_wall` says the signed census is unchanged and equals the count of surviving ways.
2. every wall made of one site: does any raise |A_2m| at the origin? (Not decided by a theorem.)
3. a seeded hill climb over wall shapes, looking for |A_2m| above its free value. The theorem
   `cavity_average_le_free` excludes a gain on average over the cavity, not at one site.

    python3 cavity_walls.py [--seconds 30]
"""
import argparse
import itertools
import random
import time

import numpy as np

R = 6  # half the longest return length


def lattice():
    sites = [y for y in itertools.product(range(-R, R + 1), repeat=4) if sum(map(abs, y)) <= R]
    index = {s: i for i, s in enumerate(sites)}
    n = len(sites)
    nbr = np.full((n, 8), n)  # slot n is the empty outside
    sign = np.zeros((n, 8), dtype=np.int64)
    for s, i in index.items():
        for a in range(4):  # axis 0 is the gauge axis, 1..3 are X < Y < Z
            for k, e in enumerate((1, -1)):
                y = list(s)
                y[a] += e
                j = index.get(tuple(y))
                if j is not None:
                    nbr[i, 2 * a + k] = j
                    sign[i, 2 * a + k] = e * (-1 if a > 0 and sum(s[a + 1:]) % 2 else 1)
    return sites, index, nbr, sign


def returns(nbr, sign, is_open, origin, m_max):
    """Sum of squares of the half-way amplitudes: |A_2m| (signed) or W_2m (unsigned), m = 1..m_max."""
    v = np.zeros(len(nbr) + 1, dtype=np.int64)
    v[origin] = 1
    out = []
    for _ in range(m_max):
        v[:-1] = (sign * v[nbr]).sum(axis=1) * is_open
        out.append(int((v * v).sum()))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--seconds", type=float, default=30, help="hill-climb time")
    ap.add_argument("--seed", type=int, default=2)
    args = ap.parse_args()
    sites, index, nbr, sign = lattice()
    o = index[0, 0, 0, 0]
    ones = np.ones(len(sites), dtype=np.int64)
    quiet = np.array([sum(c % 2 for c in s[1:]) <= 1 for s in sites], dtype=np.int64)

    free = returns(nbr, sign, ones, o, R)
    ways = returns(nbr, abs(sign), ones, o, R)
    q_signed = returns(nbr, sign, quiet, o, R)
    q_ways = returns(nbr, abs(sign), quiet, o, R)
    print("length   |A| free      ways free   |A| silent wall   ways silent wall")
    for m in range(R):
        print(f"{2*m+2:6d} {free[m]:10d} {ways[m]:14d} {q_signed[m]:17d} {q_ways[m]:18d}")
    assert q_signed == free == q_ways

    raised = 0
    for i in range(len(sites)):
        if i != o:
            wall = ones.copy()
            wall[i] = 0
            raised += any(a > f for a, f in zip(returns(nbr, sign, wall, o, R), free))
    print(f"\none-site walls: {len(sites) - 1} tried, {raised} raise |A| at any length up to {2*R}")

    rng = random.Random(args.seed)
    best = {m: 0.0 for m in range(3, R + 1)}
    end, trials = time.time() + args.seconds, 0
    while time.time() < end:
        m = rng.choice(list(best))
        near = [i for i, s in enumerate(sites) if i != o and sum(map(abs, s)) <= m]
        density = rng.choice([.05, .2, .5, .8])
        wall = (quiet if rng.random() < .3 else ones).copy()
        for i in near:
            if rng.random() < density:
                wall[i] ^= 1
        score = returns(nbr, sign, wall, o, m)[-1]
        for _ in range(60):
            i = rng.choice(near)
            wall[i] ^= 1
            new = returns(nbr, sign, wall, o, m)[-1]
            if new >= score:
                score = new
            else:
                wall[i] ^= 1
        best[m] = max(best[m], score / free[m - 1])
        trials += 1
    print(f"hill climb: {trials} wall shapes, best |A| relative to free space:")
    for m, b in best.items():
        print(f"  length {2*m:2d}: {b:.4f}")


if __name__ == "__main__":
    main()
