#!/usr/bin/env python3
"""Relative helicity: does a closure couple differently to a same-handed partner?

Issue #406, Twistors_In_QLF.md section 10c. Part of the Quantum Logical Framework (QLF), see README.md.

Helicity alone changes no count that a single mirror leaves unchanged (section 10b). The product of
two closures' helicities survives every mirror, so a joint count may depend on it. Joint count used:
for two helicity-carrying closures w1, w2 of length 8, S(w1, w2) = sum over all C(16, 8) = 12870
interleavings of w1 with w2 of the interleaving's fold sign (every interleaving is count-balanced,
so its fold is +I or -I). S is the signed census of the ways the two closures share one history.

Folds are tracked exactly in the 16-element Pauli group (i^k sigma_a), by dynamic programming over
interleavings; checked against twist_core.pauli_fold on sampled interleavings.

Usage:
    python3 helicity_coupling.py --pairs 3000
"""
from __future__ import annotations

import argparse
import random
import statistics

from helicity_carrier import closures, areas, pf
from twist_core import pauli_fold

# sigma_a sigma_b = i^K[a][b] sigma_P[a][b], a, b in 0=I, 1=x, 2=y, 3=z
P = [[0, 1, 2, 3], [1, 0, 3, 2], [2, 3, 0, 1], [3, 2, 1, 0]]
K = [[0, 0, 0, 0], [0, 0, 1, 3], [0, 3, 0, 1], [0, 1, 3, 0]]
TW = {'+': (0, 0), '-': (2, 0), '>': (0, 1), '<': (2, 1),
      '^': (0, 2), 'v': (2, 2), '/': (0, 3), '\\': (2, 3)}


def mul(g, h):
    return ((g[0] + h[0] + K[g[1]][h[1]]) % 4, P[g[1]][h[1]])


def joint(w1, w2):
    """Signed count of interleavings of w1 and w2 by fold sign."""
    n1, n2 = len(w1), len(w2)
    dp = [[dict() for _ in range(n2 + 1)] for _ in range(n1 + 1)]
    dp[0][0][(0, 0)] = 1
    for i in range(n1 + 1):
        for j in range(n2 + 1):
            cur = dp[i][j]
            for g, c in cur.items():
                if i < n1:
                    h = mul(g, TW[w1[i]])
                    d = dp[i + 1][j]
                    d[h] = d.get(h, 0) + c
                if j < n2:
                    h = mul(g, TW[w2[j]])
                    d = dp[i][j + 1]
                    d[h] = d.get(h, 0) + c
    end = dp[n1][n2]
    assert all(g[1] == 0 and g[0] in (0, 2) for g in end), end
    return end.get((0, 0), 0) - end.get((2, 0), 0)


def check_fold(rng, ws):
    for _ in range(200):
        w1, w2 = rng.choice(ws), rng.choice(ws)
        picks = sorted(rng.sample(range(16), 8))
        out, a, b = [], iter(w1), iter(w2)
        for k in range(16):
            out.append(next(a) if k in picks else next(b))
        m = pauli_fold(''.join(out))
        g = (0, 0)
        for t in out:
            g = mul(g, TW[t])
        want = {(0, 0): 1, (2, 0): -1}[g]
        assert abs(m[0] - want) < 1e-9 and abs(m[3] - want) < 1e-9 and abs(m[1]) < 1e-9


MIRROR0 = str.maketrans('+-', '-+')


def main():
    """Registered J1 run, plus the regression that shows why its null is forced
    (QLF_VacuumHelicity.joint_fold_blind). Exit 1 if the mirror pairing ever fails."""
    ap = argparse.ArgumentParser()
    ap.add_argument('--pairs', type=int, default=3000)
    ap.add_argument('--seed', type=int, default=4064)
    args = ap.parse_args()
    rng = random.Random(args.seed)
    hel = [(w, int(pf(areas(w)))) for w in closures(8)]
    hel = [(w, h) for w, h in hel if h != 0]
    check_fold(rng, [w for w, _ in hel])
    plus = [w for w, h in hel if h > 0]
    minus = [w for w, h in hel if h < 0]
    print(f'{len(plus)} helicity +1 and {len(minus)} helicity -1 closures of length 8; fold check passed')
    same, opp, mism = [], [], 0
    for _ in range(args.pairs):
        a = rng.choice(plus)
        b = rng.choice(plus)
        sab = joint(a, b)
        same.append(sab)
        opp.append(joint(a, rng.choice(minus)))
        mb = b.translate(MIRROR0)
        assert pf(areas(mb)) == -pf(areas(b))
        mism += joint(a, mb) != sab
    ms, mo = statistics.mean(same), statistics.mean(opp)
    diffs = [x - y for x, y in zip(same, opp)]
    sd = statistics.stdev(diffs)
    z = (ms - mo) / (sd / len(diffs) ** 0.5) if sd > 0 else (0.0 if ms == mo else float('inf'))
    print(f'same helicity:     mean S = {ms:.2f}  (sd {statistics.stdev(same):.1f})')
    print(f'opposite helicity: mean S = {mo:.2f}  (sd {statistics.stdev(opp):.1f})')
    print(f'difference = {ms - mo:.2f}, paired z = {z:.2f}')
    verdict = 'COUPLES' if abs(z) > 5 else ('NO COUPLING SEEN' if abs(z) < 2 else 'UNDETERMINED')
    print('J1', verdict, '(registered rule; the null is forced, see below)')
    print(f'mirror-paired regression: S(a, b) = S(a, mirror0 b) in {args.pairs - mism}/{args.pairs} pairs, '
          f'while Pf(mirror0 b) = -Pf(b) in all')
    if mism:
        raise SystemExit(1)


if __name__ == '__main__':
    main()
