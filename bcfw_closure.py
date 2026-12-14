#!/usr/bin/env python3
"""On-shell (BCFW) recursion of the closure amplitude on Gaussian-rational spinor momenta.

Issue #406, package T4 step 1. Part of the Quantum Logical Framework (QLF), see README.md.
Write-up and registered predictions: Twistors_In_QLF.md section 9.

The closure amplitude (Hidden_Zeros_Closure.md section 1, weight W0) is the sum over complete
closure decompositions of prod 1/X, the planar Tr(phi^3) amplitude. Momenta are p_k = lam_k lamt_k^T
from hidden_zero_spinors.generic_point: every lam and all but two lamt in Z[i], the last two lamt
solved by momentum conservation and Gaussian-rational, Q(i), in general (Twistors_In_QLF.md section
9); X = det of a sum of momenta.

Direct value: Berends-Giele recursion (the sum over decompositions).
BCFW: shift lamt_i -> lamt_i + z lamt_j, lam_j -> lam_j - z lam_i for non-adjacent legs i, j, and
sum A_L(z_I) A_R(z_I) / P_I^2 over the planar channels separating i from j. Sub-amplitudes are also
computed by BCFW (down to 4 points, where 3-point is 1), with the internal momentum split into
spinors so the shift can be applied again.

Usage:
    python3 bcfw_closure.py --max-n 8 --points 20
"""
from __future__ import annotations

import argparse
import random
from functools import lru_cache

from hidden_zero_spinors import G, generic_point, outer, madd, det


class Singular(Exception):
    pass


def zero():
    return [[G(), G()], [G(), G()]]


def msum(ms):
    t = zero()
    for m in ms:
        t = madd(t, m)
    return t


def mneg(P):
    return [[-P[r][c] for c in range(2)] for r in range(2)]


def direct(moms):
    """Sum over planar cubic decompositions (Berends-Giele) of prod 1/X, legs in cyclic order."""
    m = len(moms)
    if m == 3:
        return G(1)
    legs = moms[:-1]  # the last leg closes the polygon

    @lru_cache(maxsize=None)
    def J(a, b):  # current of legs a..b-1, including its own propagator if b - a >= 2
        if b - a == 1:
            return G(1)
        tot = G()
        for c in range(a + 1, b):
            tot = tot + J(a, c) * J(c, b)
        X = det(msum(legs[a:b]))
        if X.iszero():
            raise Singular
        return tot / X

    tot = G()
    for c in range(1, m - 1):
        tot = tot + J(0, c) * J(c, m - 1)
    return tot


def split(P, rng):
    """Spinors (lam, lamt) with lam lamt^T = P for a rank-one P (null momentum)."""
    if not P[0][0].iszero() or not P[0][1].iszero():
        lam = (G(1), P[1][0] / P[0][0]) if not P[0][0].iszero() else (G(1), P[1][1] / P[0][1])
        lamt = (P[0][0], P[0][1])
    else:
        lam = (G(0), G(1))
        lamt = (P[1][0], P[1][1])
    assert all((outer(lam, lamt)[r][c] - P[r][c]).iszero() for r in range(2) for c in range(2))
    return lam, lamt


def bcfw(lam, lamt, i=0, j=None, rng=None, recurse=True):
    """BCFW value of the amplitude of legs given by spinor lists, shifting legs i and j."""
    n = len(lam)
    if n == 3:
        return G(1)
    if j is None:
        j = (i + 2) % n
    moms = [outer(lam[k], lamt[k]) for k in range(n)]
    q = outer(lam[i], lamt[j])  # shift direction: p_i += z q, p_j -= z q
    tot = G()
    # planar channels: contiguous cyclic blocks containing i but not j, sizes 2..n-2
    for start in range(n):
        for size in range(2, n - 1):
            block = [(start + t) % n for t in range(size)]
            if i not in block or j in block:
                continue
            P = msum(moms[k] for k in block)
            P2 = det(P)
            # det(P + z q) = det P + z * c (q rank one)
            c = det(madd(P, q)) - P2
            if c.iszero() or P2.iszero():
                raise Singular
            z = -(P2 / c)
            lam_s = list(lam)
            lamt_s = list(lamt)
            lamt_s[i] = (lamt[i][0] + z * lamt[j][0], lamt[i][1] + z * lamt[j][1])
            lam_s[j] = (lam[j][0] - z * lam[i][0], lam[j][1] - z * lam[i][1])
            Ph = msum(outer(lam_s[k], lamt_s[k]) for k in block)
            if not det(Ph).iszero():
                raise AssertionError('shifted channel not on shell')
            if all(Ph[r][c2].iszero() for r in range(2) for c2 in range(2)):
                raise Singular
            # internal leg: -Ph on the left, +Ph on the right
            li, lti = split(mneg(Ph), rng)
            ri, rti = split(Ph, rng)
            rest = [(start + size + t) % n for t in range(n - size)]
            L_lam = [lam_s[k] for k in block] + [li]
            L_lamt = [lamt_s[k] for k in block] + [lti]
            R_lam = [lam_s[k] for k in rest] + [ri]
            R_lamt = [lamt_s[k] for k in rest] + [rti]
            AL = sub(L_lam, L_lamt, rng, recurse)
            AR = sub(R_lam, R_lamt, rng, recurse)
            tot = tot + AL * AR / P2
    return tot


def sub(lam, lamt, rng, recurse):
    if len(lam) == 3:
        return G(1)
    if recurse:
        return bcfw(lam, lamt, 0, 2, rng, recurse)
    return direct([outer(lam[k], lamt[k]) for k in range(len(lam))])


@lru_cache(maxsize=None)
def expanded_terms(n, i=0, j=2):
    """Fully distributed BCFW summands (before any cancellation) for n legs shifted on (i, j):
    one per three-point leaf product. Multiplies across each channel's two sub-amplitudes and adds
    across channels, mirroring bcfw()'s channel enumeration and its (0, 2) sub-shifts."""
    if n == 3:
        return 1
    tot = 0
    for start in range(n):
        for size in range(2, n - 1):
            block = [(start + t) % n for t in range(size)]
            if i not in block or j in block:
                continue
            tot += expanded_terms(size + 1) * expanded_terms(n - size + 1)
    return tot


def catalan(k):
    from math import comb
    return comb(2 * k, k) // (k + 1)


def main():
    """Fail-closed run: every verdict needs complete planned coverage, and the exit status is
    nonzero unless B1, B2 and B3 all pass."""
    ap = argparse.ArgumentParser()
    ap.add_argument('--max-n', type=int, default=8)
    ap.add_argument('--points', type=int, default=20)
    ap.add_argument('--seed', type=int, default=406)
    args = ap.parse_args()
    if args.max_n < 4 or args.points < 1:
        print('INCONCLUSIVE: need --max-n >= 4 and --points >= 1')
        raise SystemExit(2)
    # regression fixtures for the expanded-summand count (hand-checked at n = 4, 5)
    assert expanded_terms(4, 0, 2) == 2 and expanded_terms(5, 0, 2) == 8
    rng = random.Random(args.seed)
    print('n  requested  drawn  rejected  evaluated  singular  B1 match  shift pairs  '
          'BCFW terms (min-max)  decompositions')
    b1 = b3 = True
    complete = True
    total_eval = total_sing = 0
    for n in range(4, args.max_n + 1):
        good = sing = match = rejected = 0
        terms = []
        pairs = [(i, j) for i in range(n) for j in range(n)
                 if i < j and (j - i) % n not in (1, n - 1)]
        tried = 0
        while good + sing < args.points and tried < 50 * args.points:
            tried += 1
            pt = generic_point(n, rng)
            if pt is None:
                rejected += 1
                continue
            lam_d, lamt_d = pt
            lam = [lam_d[k] for k in range(1, n + 1)]
            lamt = [lamt_d[k] for k in range(1, n + 1)]
            moms = [outer(lam[k], lamt[k]) for k in range(n)]
            try:
                a = direct(moms)
                vals = [bcfw(lam, lamt, i, j, rng, recurse=True) for (i, j) in pairs]
                ts = [expanded_terms(n, i, j) for (i, j) in pairs]
            except Singular:
                sing += 1
                continue
            good += 1
            terms.extend(ts)
            if all((v - a).iszero() for v in vals):
                match += 1
            else:
                b1 = False
        if good + sing < args.points or good == 0:
            complete = False
        total_eval += good + sing
        total_sing += sing
        if terms and min(terms) < catalan(n - 2):
            b3 = False
        span = f'{min(terms)}-{max(terms)}' if terms else 'none'
        print(f'{n}  {args.points:>9}  {tried:>5}  {rejected:>8}  {good:>9}  {sing:>8}  '
              f'{match:>4}/{good:<4}  {len(pairs):>11}  {span:>20}  {catalan(n - 2):>14}')
    b2 = total_eval > 0 and total_sing * 100 < total_eval
    if not complete:
        print('INCONCLUSIVE: planned coverage not reached for some n')
        raise SystemExit(2)
    for name, ok in (('B1', b1), ('B2', b2), ('B3', b3)):
        print(name, 'PASS' if ok else 'FAIL')
    if not (b1 and b2 and b3):
        raise SystemExit(1)


if __name__ == '__main__':
    main()
