#!/usr/bin/env python3
"""Synergy census for insight (Algorithmic_Idealism_QLF.md §7, registered in 7a2779f).

Two branches A, B: independent uniform words of length n over the eight twists.
Targets:
  T1 = [A ++ B is count-balanced]       (joint closure verdict)
  T2 = joint fold (+I or -I) given T1   (joint closure sign)
Measure: Williams-Beer partial information decomposition with I_min,
  Syn = I(T;A,B) - I(T;A) - I(T;B) + I_min.
Counts are exact integers (dynamic programming over (displacement, fold));
only the final logarithms are floating point.

Usage: python3 insight_synergy.py [--max-n 8]
Exit 0 if the controls and mass checks pass, 1 otherwise. The registered predictions
(P1-P3) are reported, not asserted: exit 0 does not mean they passed (P2, P3 failed).
T2 is conditioned on T1 = 1, so its branches are dependent (dB = -dA).
"""
import argparse
import itertools
import math
import sys
from collections import Counter, defaultdict

from twist_core import TWISTS, calculate_action, pauli_fold, _mat_mul


def key(m):
    """Exact key of a 2x2 matrix with entries in {0, +-1, +-i}."""
    return tuple((round(z.real), round(z.imag)) for z in m)


def mat(k):
    return tuple(complex(a, b) for a, b in k)


_MUL = {}


def mul(k1, k2):
    r = _MUL.get((k1, k2))
    if r is None:
        r = _MUL[(k1, k2)] = key(_mat_mul(mat(k1), mat(k2)))
    return r


STEP = {t: calculate_action(t) for t in TWISTS}
FOLD1 = {t: key(pauli_fold(t)) for t in TWISTS}
IDENT = key((1, 0, 0, 1))
NEG_IDENT = key((-1, 0, 0, -1))


def census(n):
    """Counter over (displacement, fold) of all 8^n words of length n."""
    dist = Counter({((0, 0, 0, 0), IDENT): 1})
    for _ in range(n):
        nxt = Counter()
        for (d, f), c in dist.items():
            for t in TWISTS:
                s = STEP[t]
                nxt[(tuple(d[i] + s[i] for i in range(4)), mul(f, FOLD1[t]))] += c
        dist = nxt
    return dist


def H(probs):
    return -sum(p * math.log2(p) for p in probs if p > 0)


def pid(joint):
    """joint: dict (t, x, y) -> weight (any nonnegative numbers). Returns PID dict in bits."""
    tot = sum(joint.values())
    pt, px, py = defaultdict(float), defaultdict(float), defaultdict(float)
    ptx, pty = defaultdict(float), defaultdict(float)
    for (t, x, y), w in joint.items():
        w = w / tot
        pt[t] += w; px[x] += w; py[y] += w; ptx[(t, x)] += w; pty[(t, y)] += w
    ptxy = defaultdict(float)
    pxy = defaultdict(float)
    for (t, x, y), w in joint.items():
        w = w / tot
        ptxy[(t, x, y)] += w; pxy[(x, y)] += w

    def mi(pa, pab, pb):
        return sum(w * math.log2(w / (pa[a] * pb[b])) for (a, b), w in pab.items() if w > 0)

    I_x = mi(pt, ptx, px)
    I_y = mi(pt, pty, py)
    I_xy = sum(w * math.log2(w / (pt[t] * pxy[(x, y)])) for (t, x, y), w in ptxy.items() if w > 0)

    def spec(t, ptz, pz):
        return sum((w / pt[t]) * math.log2((w / pz[z]) / pt[t])
                   for (tt, z), w in ptz.items() if tt == t and w > 0)

    I_min = sum(pt[t] * min(spec(t, ptx, px), spec(t, pty, py)) for t in pt)
    Ht = H(pt.values())
    syn = I_xy - I_x - I_y + I_min
    return dict(H=Ht, I_xy=I_xy, I_x=I_x, I_y=I_y, red=I_min,
                uniq_x=I_x - I_min, uniq_y=I_y - I_min, syn=syn)


def controls():
    ok = True
    xor = {(a ^ b, a, b): 1 for a in (0, 1) for b in (0, 1)}
    r = pid(xor)
    ok &= abs(r['syn'] - 1) < 1e-12
    print(f"control XOR: Syn = {r['syn']:.6f} (want 1)")
    dist = census(2)
    disp = Counter()
    for (d, f), c in dist.items():
        disp[d] += c
    joint = defaultdict(int)
    for a, ca in disp.items():
        for b, cb in disp.items():
            joint[(int(a == (0, 0, 0, 0)), a, b)] += ca * cb
    r = pid(joint)
    ok &= abs(r['syn']) < 1e-12 and abs(r['uniq_x'] - r['H']) < 1e-12
    print(f"control T0 (n=2): Syn = {r['syn']:.2e}, Unique_A = {r['uniq_x']:.6f}, H = {r['H']:.6f}")
    # fold machinery check against twist_core on all length-3 words
    for w in itertools.product(TWISTS, repeat=3):
        f = IDENT
        for t in w:
            f = mul(f, FOLD1[t])
        if f != key(pauli_fold(''.join(w))):
            print("fold mismatch", w); ok = False; break
    print("control fold product vs twist_core.pauli_fold (512 words):", "ok" if ok else "FAIL")
    # full-word oracle: PID with whole words as sources, n = 1, 2, against the compact form
    for n in (1, 2):
        words = [''.join(w) for w in itertools.product(TWISTS, repeat=n)]
        act = {w: calculate_action(w) for w in words}
        fold = {w: key(pauli_fold(w)) for w in words}
        jt1, jt2 = defaultdict(int), defaultdict(int)
        for a in words:
            for b in words:
                close = all(x + y == 0 for x, y in zip(act[a], act[b]))
                jt1[(int(close), a, b)] += 1
                if close:
                    g = mul(fold[a], fold[b])
                    jt2[(1 if g == IDENT else -1, a, b)] += 1
        r = run(n)
        o1 = pid(jt1)
        good = abs(o1['syn'] - r['T1']['syn']) < 1e-9 and abs(o1['H'] - r['T1']['H']) < 1e-9
        # symmetric deterministic target: Syn = H(T | A)
        good &= abs(r['T1']['syn'] - (r['T1']['H'] - r['T1']['I_x'])) < 1e-9
        if r['T2']:
            o2 = pid(jt2)
            good &= abs(o2['syn'] - r['T2']['syn']) < 1e-9
        print(f"control full-word oracle n={n}:", "ok" if good else "FAIL")
        ok &= good
    return ok


def run(n):
    dist = census(n)
    disp = Counter()
    byfold = defaultdict(Counter)
    for (d, f), c in dist.items():
        disp[d] += c
        byfold[f][d] += c
    neg = lambda d: tuple(-x for x in d)

    # T1 with full-word sources. T1 depends on a word only through its displacement, and
    # T1 = 1 iff dB = -dA. Compact exact form of the Williams-Beer PID (A and B identically
    # distributed, so the B-side quantities equal the A-side ones).
    N = 8 ** n
    tot_close = sum(ca * disp.get(neg(a), 0) for a, ca in disp.items())
    p1 = tot_close / (N * N)
    Ht = H([p1, 1 - p1])
    I_A = Ht - sum((ca / N) * H([disp.get(neg(a), 0) / N, 1 - disp.get(neg(a), 0) / N])
                   for a, ca in disp.items())
    spec = {}
    for t, pt in ((1, p1), (0, 1 - p1)):
        acc = 0.0
        for a, ca in disp.items():
            q = disp.get(neg(a), 0) / N
            ptg = q if t == 1 else 1 - q          # p(t | a)
            if ptg > 0:
                acc += (ca / N) * ptg / pt * math.log2(ptg / pt)
        spec[t] = acc
    I_min = p1 * spec[1] + (1 - p1) * spec[0]    # min over A, B: equal by symmetry
    r1 = dict(H=Ht, I_xy=Ht, I_x=I_A, I_y=I_A, red=I_min, uniq_x=I_A - I_min,
              uniq_y=I_A - I_min, syn=Ht - 2 * I_A + I_min)

    # P2: sources abstracted to folds
    fold_close = {}
    for fa, da in byfold.items():
        for fb, db in byfold.items():
            fold_close[(fa, fb)] = sum(c * db.get(neg(a), 0) for a, c in da.items())
    fsum = {f: sum(d.values()) for f, d in byfold.items()}
    j2 = defaultdict(int)
    for (fa, fb), cc in fold_close.items():
        tot = fsum[fa] * fsum[fb]
        if cc:
            j2[(1, fa, fb)] += cc
        if tot - cc:
            j2[(0, fa, fb)] += tot - cc
    r2 = pid(j2)
    assert sum(dist.values()) == 8 ** n, "census mass"
    assert sum(j2.values()) == 8 ** (2 * n), "fold-source mass"
    assert sum(w for k, w in j2.items() if k[0] == 1) == tot_close, "fold-source closing mass"

    # T2: sign of joint fold given closure; sources (dA, fA), (dB, fB)
    j3 = defaultdict(int)
    bad = 0
    for a, fa_counts in ((a, {f: byfold[f][a] for f in byfold if byfold[f].get(a)}) for a in disp):
        b = neg(a)
        if b not in disp:
            continue
        for fa, ca in fa_counts.items():
            for fb in byfold:
                cb = byfold[fb].get(b, 0)
                if not cb:
                    continue
                g = mul(fa, fb)
                if g == IDENT:
                    s = 1
                elif g == NEG_IDENT:
                    s = -1
                else:
                    bad += ca * cb
                    continue
                j3[(s, (a, fa), (b, fb))] += ca * cb
    r3 = pid(j3) if len({k[0] for k in j3}) > 1 else None
    plus = sum(w for k, w in j3.items() if k[0] == 1)
    minus = sum(w for k, w in j3.items() if k[0] == -1)
    assert plus + minus + bad == tot_close, "sign mass"
    return dict(n=n, closing=tot_close, total=N * N, T1=r1, fold=r2, T2=r3,
                plus=plus, minus=minus, bad=bad)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--max-n', type=int, default=8)
    args = ap.parse_args()
    if args.max_n < 1:
        ap.error('--max-n must be at least 1')
    if not controls():
        print("CONTROLS FAILED"); return 1
    print()
    print(" n   closing pairs        H(T1)  Syn(T1) bits  Syn/H(T1)  I(T1;folds)/H   H(T2)  Syn(T2) bits  Syn/H(T2)  +I : -I")
    for n in range(1, args.max_n + 1):
        r = run(n)
        t1, fo, t2 = r['T1'], r['fold'], r['T2']
        s1 = t1['syn'] / t1['H']
        sf = fo['I_xy'] / t1['H']
        if t2:
            h2, s3, b3 = t2['H'], f"{t2['syn'] / t2['H']:.4f}", f"{t2['syn']:.6f}"
        else:
            h2, s3, b3 = 0.0, "  n/a", "    n/a"
        print(f"{n:2d}  {r['closing']:>16d}  {t1['H']:.6f}  {t1['syn']:.6f}    {s1:.4f}     {sf:.4f}       {h2:.5f}  {b3}    {s3}   "
              f"{r['plus']}:{r['minus']}" + (f"  NON-SIGN {r['bad']}" if r['bad'] else ""))
        sys.stdout.flush()
        if r['bad']:
            print("keystone violated"); return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
