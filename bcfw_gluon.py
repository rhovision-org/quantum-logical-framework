#!/usr/bin/env python3
"""Gluon BCFW recursion from three-point amplitudes on Gaussian-integer spinors.

Issue #406, package T4 step 2. Part of the Quantum Logical Framework (QLF), see README.md.
Write-up and registered predictions: Twistors_In_QLF.md section 9c.

This is standard Yang-Mills on-shell recursion run on QLF's lattice spinors (entries in Z[i]).
It is a consistency check of the lattice kinematics, not a QLF derivation: the three-point
amplitudes are put in, fixed by Lorentz symmetry and little-group scaling.

Conventions: p = lam lamt^T, <ij> = det[lam_i lam_j], [ij] = det[lamt_i lamt_j],
P^2 = det(sum p) (so s_ij = <ij>[ij]). Three-point:
  two minus legs a, b:  <ab>^4 / (<12><23><31>)   (zero when every <> vanishes)
  two plus  legs a, b:  SIGN [ab]^4 / ([12][23][31])
Internal leg: +P on the right with spinors (lam, lamt), -P on the left with (lam, -lamt).
SIGN is calibrated once at n = 4 against Parke-Taylor, then frozen.
Shift: lamt_i -> lamt_i + z lamt_j, lam_j -> lam_j - z lam_i. The shift with (h_i, h_j) = (+, -)
does not vanish at large z and is excluded. The registered run excluded (-, +) instead and failed
(Twistors_In_QLF.md section 9d); `--rule registered` reproduces it, and the default rule is the
post hoc correction. External spinors come from hidden_zero_spinors.generic_point: lam and all but
two lamt are Gaussian integers, the last two lamt are solved by momentum conservation and are
Gaussian rationals, Q(i), in general.

Usage:
    python3 bcfw_gluon.py --points 10
    python3 bcfw_gluon.py --rule registered     # the registered (failing) rule
"""
from __future__ import annotations

import argparse
import itertools
import random

from hidden_zero_spinors import G, generic_point, outer, madd, det
from bcfw_closure import msum, split, Singular


def ang(a, b):
    return a[0] * b[1] - a[1] * b[0]


SIGN = {'anti': G(1)}
# Excluded shift (h_i, h_j). 'corrected' is (+, -); 'registered' reproduces the registered run.
RULE = {'bad': (1, -1)}


def amp3(lam, lamt, hel):
    minus = [k for k in range(3) if hel[k] < 0]
    plus = [k for k in range(3) if hel[k] > 0]
    if len(minus) == 2:
        brs = [ang(lam[0], lam[1]), ang(lam[1], lam[2]), ang(lam[2], lam[0])]
        den = brs[0] * brs[1] * brs[2]
        if den.iszero():
            if all(x.iszero() for x in brs):
                return G()  # this three-point kinematics supports only the other branch
            raise Singular
        a, b = minus
        num = ang(lam[a], lam[b])
        return num * num * num * num / den
    if len(plus) == 2:
        brs = [ang(lamt[0], lamt[1]), ang(lamt[1], lamt[2]), ang(lamt[2], lamt[0])]
        den = brs[0] * brs[1] * brs[2]
        if den.iszero():
            if all(x.iszero() for x in brs):
                return G()
            raise Singular
        a, b = plus
        num = ang(lamt[a], lamt[b])
        return SIGN['anti'] * num * num * num * num / den
    return G()


def choose_shift(hel):
    n = len(hel)
    for k in range(n):
        for (i, j) in ((k, (k + 1) % n), ((k + 1) % n, k)):
            if (hel[i], hel[j]) != RULE['bad']:
                return i, j
    raise ValueError


def amp(lam, lamt, hel, shift=None):
    n = len(hel)
    if n == 3:
        return amp3(lam, lamt, hel)
    if sum(1 for h in hel if h < 0) < 2 or sum(1 for h in hel if h > 0) < 2:
        return G()
    i, j = shift if shift else choose_shift(hel)
    moms = [outer(lam[k], lamt[k]) for k in range(n)]
    q = outer(lam[i], lamt[j])
    tot = G()
    for start in range(n):
        for size in range(2, n - 1):
            block = [(start + t) % n for t in range(size)]
            if i not in block or j in block:
                continue
            P = msum(moms[k] for k in block)
            P2 = det(P)
            c = det(madd(P, q)) - P2
            if c.iszero() or P2.iszero():
                raise Singular
            z = -(P2 / c)
            lam_s, lamt_s = list(lam), list(lamt)
            lamt_s[i] = (lamt[i][0] + z * lamt[j][0], lamt[i][1] + z * lamt[j][1])
            lam_s[j] = (lam[j][0] - z * lam[i][0], lam[j][1] - z * lam[i][1])
            Ph = msum(outer(lam_s[k], lamt_s[k]) for k in block)
            if all(Ph[r][c2].iszero() for r in range(2) for c2 in range(2)):
                raise Singular
            # +P flows out of the left block into the right block
            pl, plt = split(Ph, None)
            rest = [(start + size + t) % n for t in range(n - size)]
            for h in (1, -1):
                L = amp([lam_s[k] for k in block] + [pl],
                        [lamt_s[k] for k in block] + [(-plt[0], -plt[1])],
                        [hel[k] for k in block] + [h])
                if L.iszero():
                    continue
                R = amp([lam_s[k] for k in rest] + [pl],
                        [lamt_s[k] for k in rest] + [plt],
                        [hel[k] for k in rest] + [-h])
                tot = tot + L * R / P2
    return tot


def parke_taylor(lam, hel):
    n = len(hel)
    a, b = [k for k in range(n) if hel[k] < 0]
    den = G(1)
    for k in range(n):
        den = den * ang(lam[k], lam[(k + 1) % n])
    num = ang(lam[a], lam[b])
    return num * num * num * num / den


def point(n, rng):
    while True:
        pt = generic_point(n, rng)
        if pt is not None:
            lam_d, lamt_d = pt
            return [lam_d[k] for k in range(1, n + 1)], [lamt_d[k] for k in range(1, n + 1)]


def calibrate(rng):
    """Fix SIGN at n = 4 on one point: the only freedom left by the conventions."""
    hel = [-1, -1, 1, 1]
    lam, lamt = point(4, rng)
    for s in (G(1), G(-1)):
        SIGN['anti'] = s
        if (amp(lam, lamt, hel) - parke_taylor(lam, hel)).iszero():
            return s
    raise SystemExit('no sign convention reproduces the four-point MHV amplitude')


def parity(lam, lamt, hel, shift=None):
    """Amplitude of the parity image: spinors swapped, helicities flipped."""
    return amp(lamt, lam, [-h for h in hel], shift)


def main():
    """Fail-closed run. Exit 0 only if every verdict passes with complete coverage; 1 on a FAIL;
    2 if coverage is incomplete (INCONCLUSIVE)."""
    ap = argparse.ArgumentParser()
    ap.add_argument('--points', type=int, default=10)
    ap.add_argument('--max-n', type=int, default=7)
    ap.add_argument('--seed', type=int, default=4062)
    ap.add_argument('--rule', choices=('corrected', 'registered'), default='corrected',
                    help="excluded shift: corrected (+,-) or the registered run's (-,+)")
    ap.add_argument('--no-parity', action='store_true')
    args = ap.parse_args()
    RULE['bad'] = (1, -1) if args.rule == 'corrected' else (-1, 1)
    rng = random.Random(args.seed)
    s = calibrate(rng)
    print(f'rule: {args.rule} (excluded shift {RULE["bad"]}); calibrated anti-MHV sign: {s}')
    complete = True
    print('\nG1: MHV amplitudes against Parke-Taylor')
    g1 = True
    for n in range(4, args.max_n + 1):
        configs = [h for h in itertools.product((-1, 1), repeat=n) if h.count(-1) == 2]
        ok = tot = sing = 0
        for _ in range(args.points):
            lam, lamt = point(n, rng)
            for hel in configs:
                try:
                    v = amp(lam, lamt, list(hel))
                except Singular:
                    sing += 1
                    continue
                tot += 1
                ok += (v - parke_taylor(lam, list(hel))).iszero()
        planned = args.points * len(configs)
        complete &= tot > 0 and tot + sing == planned
        g1 &= ok == tot
        print(f'  n={n}: planned {planned}, evaluated {tot}, singular {sing}, match {ok}/{tot}')
    print('\nG2: shift independence (all configurations; sectors with fewer than two minus or two plus')
    print('    helicities are set to zero by convention before recursion, so they test nothing)')
    g2 = True
    for n in range(5, args.max_n + 1):
        configs = [h for h in itertools.product((-1, 1), repeat=n)
                   if 2 <= h.count(-1) <= n - 2]
        ok = tot = sing = 0
        npts = max(1, args.points // 2)
        for _ in range(npts):
            lam, lamt = point(n, rng)
            for hel in configs:
                hel = list(hel)
                shifts = [(i, j) for i in range(n) for j in range(n) if i != j
                          and (hel[i], hel[j]) != RULE['bad']
                          and ((j - i) % n in (1, n - 1))]
                try:
                    vals = [amp(lam, lamt, hel, sh) for sh in shifts]
                except Singular:
                    sing += 1
                    continue
                tot += 1
                ok += all((v - vals[0]).iszero() for v in vals)
        planned = npts * len(configs)
        complete &= tot > 0 and tot + sing == planned
        g2 &= ok == tot
        print(f'  n={n}: planned {planned}, evaluated {tot}, singular {sing}, shift-independent {ok}/{tot}')
    verdicts = [('G1', g1), ('G2', g2)]
    if not args.no_parity:
        print('\nG3 (post hoc): parity, A(lamt, lam, -h) = A(lam, lamt, h)')
        g3 = True
        for n in range(4, args.max_n + 1):
            configs = [h for h in itertools.product((-1, 1), repeat=n)
                       if 2 <= h.count(-1) <= n - 2]
            ok = tot = sing = 0
            lam, lamt = point(n, rng)
            for hel in configs:
                try:
                    a = amp(lam, lamt, list(hel))
                    b = parity(lam, lamt, list(hel))
                except Singular:
                    sing += 1
                    continue
                tot += 1
                ok += (b - a).iszero()
            complete &= tot > 0 and tot + sing == len(configs)
            g3 &= ok == tot
            print(f'  n={n}: planned {len(configs)}, evaluated {tot}, singular {sing}, parity {ok}/{tot}')
        verdicts.append(('G3', g3))
    if not complete:
        print('INCONCLUSIVE: planned coverage not reached')
        raise SystemExit(2)
    for name, v in verdicts:
        print(name, 'PASS' if v else 'FAIL')
    if not all(v for _, v in verdicts):
        raise SystemExit(1)


if __name__ == '__main__':
    main()
