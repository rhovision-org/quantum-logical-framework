#!/usr/bin/env python3
"""Helicity carrier: what every 3D perspective on a 4D closure agrees on.

Issue #406, the open item of T1. Part of the Quantum Logical Framework (QLF), see README.md.
Write-up and registered predictions: Twistors_In_QLF.md section 10.

A closure is a closed walk on Z^4 (axes 0 gauge, 1 x, 2 y, 3 z). Its Levy area in plane (a, b) is
A_ab = sum over steps of x_a * dx_b - x_b * dx_a, halved; it is an integer for a closed walk.
A perspective with time axis t reads E_k = A_tk and B_k = the area of the plane of the other two
spatial axes, oriented by the 3D cross product. E.B = +-Pf(A) for every t.

Usage:
    python3 helicity_carrier.py --max-len 8
"""
from __future__ import annotations

import argparse
from collections import Counter
from fractions import Fraction
from itertools import permutations

from twist_core import pauli_fold

STEP = {'+': (0, 1), '-': (0, -1), '>': (1, 1), '<': (1, -1),
        '^': (2, 1), 'v': (2, -1), '/': (3, 1), '\\': (3, -1)}
TWISTS = list(STEP)
PLANES = [(a, b) for a in range(4) for b in range(a + 1, 4)]


def closures(n):
    """All count-balanced words of length n, by depth-first search with distance pruning."""
    out = []
    pos = [0, 0, 0, 0]
    word = []

    def go(left):
        if sum(abs(c) for c in pos) > left:
            return
        if left == 0:
            out.append(''.join(word))
            return
        for t in TWISTS:
            a, s = STEP[t]
            pos[a] += s
            word.append(t)
            go(left - 1)
            word.pop()
            pos[a] -= s

    go(n)
    return out


def areas(w):
    x = [0, 0, 0, 0]
    A = {p: Fraction(0) for p in PLANES}
    for t in w:
        a, s = STEP[t]
        for (p, q) in PLANES:
            if a == q:
                A[(p, q)] += Fraction(x[p] * s, 2)
            elif a == p:
                A[(p, q)] -= Fraction(x[q] * s, 2)
        x[a] += s
    return A


def get(A, a, b):
    if a == b:
        return Fraction(0)
    return A[(a, b)] if a < b else -A[(b, a)]


def pf(A):
    return get(A, 0, 1) * get(A, 2, 3) - get(A, 0, 2) * get(A, 1, 3) + get(A, 0, 3) * get(A, 1, 2)


def perspective(A, t):
    """E and B seen with axis t as time; spatial axes in increasing order (a right-handed frame
    up to the sign of the permutation (t, s1, s2, s3), returned as well)."""
    sp = [k for k in range(4) if k != t]
    E = [get(A, t, k) for k in sp]
    B = [get(A, sp[1], sp[2]), get(A, sp[2], sp[0]), get(A, sp[0], sp[1])]
    perm = [t] + sp
    inv = sum(1 for i in range(4) for j in range(i + 1, 4) if perm[i] > perm[j])
    return E, B, (-1) ** inv


def fold_sign(w):
    m = pauli_fold(w)
    return 1 if m[0].real > 0 else -1


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--max-len', type=int, default=8)
    args = ap.parse_args()
    h0 = h3 = True
    h1_short = False
    h1_at8 = False
    mode = None
    for n in range(2, args.max_len + 1, 2):
        ws = closures(n)
        spec = Counter()
        signed = Counter()
        for w in ws:
            A = areas(w)
            assert all(v.denominator == 1 for v in A.values())
            P = pf(A)
            for t in range(4):
                E, B, sg = perspective(A, t)
                if sum(e * b for e, b in zip(E, B)) != sg * P:
                    h0 = False
            spec[int(P)] += 1
            if P != 0:
                signed[int(P)] += fold_sign(w)
        nz = {k: v for k, v in spec.items() if k != 0}
        if any(spec[k] != spec[-k] for k in spec):
            h3 = False
        if nz and n < 8:
            h1_short = True
        if n == 8:
            h1_at8 = bool(nz)
            mags = Counter()
            for k, v in nz.items():
                mags[abs(k)] += v
            mode = max(mags, key=lambda k: mags[k]) if mags else None
        print(f'n={n}: {len(ws)} closures; Pf spectrum {dict(sorted(spec.items()))}')
        if nz:
            print(f'      signed census by Pf (sum of fold signs): {dict(sorted(signed.items()))}'
                  f'; all Pf != 0: {sum(signed.values())}')
    print('H0', 'PASS' if h0 else 'FAIL')
    print('H1', 'PASS' if (not h1_short and h1_at8) else 'FAIL')
    if args.max_len >= 8:
        print('H2', 'PASS' if mode == 1 else 'FAIL', f'(mode of |Pf| at n=8: {mode})')
    print('H3', 'PASS' if h3 else 'FAIL')


if __name__ == '__main__':
    main()
