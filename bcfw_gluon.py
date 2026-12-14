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
    angs = [ang(lam[0], lam[1]), ang(lam[1], lam[2]), ang(lam[2], lam[0])]
    sqs = [ang(lamt[0], lamt[1]), ang(lamt[1], lamt[2]), ang(lamt[2], lamt[0])]
    if all(x.iszero() for x in angs) and all(x.iszero() for x in sqs):
        raise Singular  # fully degenerate three-point kinematics: neither branch is supported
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
    if den.iszero():
        raise Singular
    num = ang(lam[a], lam[b])
    return num * num * num * num / den


DRAWS = {'rejected': 0}


def point(n, rng, cap=1000):
    for _ in range(cap):
        pt = generic_point(n, rng)
        if pt is not None:
            lam_d, lamt_d = pt
            return [lam_d[k] for k in range(1, n + 1)], [lamt_d[k] for k in range(1, n + 1)]
        DRAWS['rejected'] += 1
    inconclusive(f'sampler rejected {cap} draws in a row at n = {n}')


# The anti-MHV three-point sign, recorded once (calibrated at n = 4 on seed 4062 when the run was
# registered) and frozen here. check_sign() verifies it on a calibration stream kept separate from
# every test stream.
FROZEN_SIGN = G(1)


def check_sign():
    SIGN['anti'] = FROZEN_SIGN
    rng = random.Random('calibration')
    hel = [-1, -1, 1, 1]
    lam, lamt = point(4, rng)
    if not (amp(lam, lamt, hel) - parke_taylor(lam, hel)).iszero():
        raise SystemExit('the frozen anti-MHV sign does not reproduce the four-point MHV amplitude')


def parity(lam, lamt, hel, shift=None):
    """Amplitude of the parity image: spinors swapped, helicities flipped."""
    return amp(lamt, lam, [-h for h in hel], shift)


def inconclusive(msg):
    print('INCONCLUSIVE:', msg)
    raise SystemExit(2)


def full_point(n, rng, configs, evaluate, budget, draw=None):
    """Draw points until one is non-singular for every configuration; return its results and the
    number of points discarded as singular. `budget` is what remains of the batch's discard budget."""
    draw = draw or point
    discarded = 0
    while True:
        lam, lamt = draw(n, rng)
        try:
            return [evaluate(lam, lamt, list(h)) for h in configs], discarded
        except Singular:
            discarded += 1
            if discarded > budget:
                inconclusive(f'singular points exceeded the batch budget at n = {n}')


def self_test():
    """Deterministic check of the discard budget: a batch of npts points may discard at most npts
    in total, and exceeding it exits 2."""
    def always_singular(lam, lamt, hel):
        raise Singular
    calls = {'n': 0}

    def fake_draw(n, rng):
        calls['n'] += 1
        return None, None
    try:
        full_point(4, None, [(1,)], always_singular, 3, draw=fake_draw)
    except SystemExit as e:
        assert e.code == 2 and calls['n'] == 4, (e.code, calls)
    else:
        raise AssertionError('budget not enforced')
    seq = iter([True, False, False, True])   # singular, ok, ok, singular...

    def sometimes(lam, lamt, hel):
        if next(seq):
            raise Singular
        return True
    res, d = full_point(4, None, [(1,)], sometimes, 1, draw=fake_draw)
    assert res == [True] and d == 1
    print('self-test: discard budget enforced (exit 2 when exceeded)')


def main():
    """Fail-closed run. Every planned point is evaluated on every configuration: a point singular
    for any configuration is discarded and redrawn (counted). Each batch of npts points (one n, one
    test) may discard at most npts points in total. Exit 0 only if every verdict passes; 1 on a
    FAIL; 2 if INCONCLUSIVE."""
    ap = argparse.ArgumentParser()
    ap.add_argument('--points', type=int, default=10)
    ap.add_argument('--max-n', type=int, default=7)
    ap.add_argument('--seed', type=int, default=4062)
    ap.add_argument('--rule', choices=('corrected', 'registered'), default='corrected',
                    help="excluded shift: corrected (+,-) or the registered run's (-,+)")
    ap.add_argument('--no-parity', action='store_true')
    ap.add_argument('--self-test', action='store_true')
    args = ap.parse_args()
    if args.self_test:
        self_test()
        return
    if args.max_n < 5 or args.points < 1:
        inconclusive('need --max-n >= 5 and --points >= 1')
    RULE['bad'] = (1, -1) if args.rule == 'corrected' else (-1, 1)
    check_sign()
    rng = random.Random(args.seed)
    print(f'rule: {args.rule} (excluded shift {RULE["bad"]}); frozen anti-MHV sign: {FROZEN_SIGN}; '
          f'seed {args.seed}')

    def g1_eval(lam, lamt, hel):
        return (amp(lam, lamt, hel) - parke_taylor(lam, hel)).iszero()

    def g2_eval(lam, lamt, hel):
        n = len(hel)
        shifts = [(i, j) for i in range(n) for j in range(n) if i != j
                  and (hel[i], hel[j]) != RULE['bad'] and ((j - i) % n in (1, n - 1))]
        vals = [amp(lam, lamt, hel, sh) for sh in shifts]
        return all((v - vals[0]).iszero() for v in vals)

    def g3_eval(lam, lamt, hel):
        return (parity(lam, lamt, hel) - amp(lam, lamt, hel)).iszero()

    def run(name, title, ns, configs_of, npts, evaluate):
        print(f'\n{name}: {title}')
        ok_all = True
        for n in ns:
            configs = configs_of(n)
            ok = tot = disc = 0
            for _ in range(npts):
                res, d = full_point(n, rng, configs, evaluate, npts - disc)
                disc += d
                tot += len(res)
                ok += sum(res)
            ok_all &= ok == tot
            print(f'  n={n}: {npts} points x {len(configs)} configurations = {tot} evaluated, '
                  f'{disc} singular points discarded and redrawn, pass {ok}/{tot}')
        return ok_all

    mhv = lambda n: [h for h in itertools.product((-1, 1), repeat=n) if h.count(-1) == 2]
    nontrivial = lambda n: [h for h in itertools.product((-1, 1), repeat=n)
                            if 2 <= h.count(-1) <= n - 2]
    verdicts = [('G1', run('G1', 'MHV amplitudes against Parke-Taylor', range(4, args.max_n + 1),
                           mhv, args.points, g1_eval)),
                ('G2', run('G2', 'shift independence (sectors with fewer than two minus or two plus '
                                 'helicities are zero by convention and excluded)',
                           range(5, args.max_n + 1), nontrivial, max(1, args.points // 2), g2_eval))]
    if not args.no_parity:
        verdicts.append(('G3', run('G3', '(post hoc) parity, A(lamt, lam, -h) = A(lam, lamt, h)',
                                   range(4, args.max_n + 1), nontrivial, 1, g3_eval)))
    print(f'\nsampler draws rejected by generic_point: {DRAWS["rejected"]}')
    for name, v in verdicts:
        print(name, 'PASS' if v else 'FAIL')
    if not all(v for _, v in verdicts):
        raise SystemExit(1)


if __name__ == '__main__':
    main()
