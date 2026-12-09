"""Cross-length census (CH6b), registered in Chemical_Fusion.md §19 before computing.

Part of the Quantum Logical Framework (QLF), see README.md.

For a boundary b in Z^4 and a length n, S_n(b) = sum of fold(h) over every twist history h of
length n with act(h) = b. fold multiplies Twist.toMatrix left to right (lean/QLF_TwistAlphabet.lean).
Every fold is a Pauli monomial, so S_n(b) is tracked exactly as integer coefficients on the 16
elements {1, i, -1, -i} x {I, X, Y, Z}.
"""
import itertools, json, sys
from math import comb

# Twist -> (axis index for act, sign) and Pauli matrix (phase k: i^k, label 0=I,1=X,2=Y,3=Z, sign)
# act axes as in QLF_CrossCoupling.axisOf: up/down 0, right/left 1, slash/backslash 2, plus/minus 3
TW = {'^': (0, +1, 2, +1), 'v': (0, -1, 2, -1), '>': (1, +1, 1, +1), '<': (1, -1, 1, -1),
      '/': (2, +1, 3, +1), '\\': (2, -1, 3, -1), '+': (3, +1, 0, +1), '-': (3, -1, 0, -1)}
# Lean: right => σx, left => -σx, up => σy, down => -σy, slash => σz, backslash => -σz, plus => 1, minus => -1
# The act sign for left/right follows QLF_CrossCoupling.axisVal; check it against Lean below.

def pmul(a, b):
    """Product of Pauli labels a*b -> (phase exponent of i, label)."""
    if a == 0: return 0, b
    if b == 0: return 0, a
    if a == b: return 0, 0
    c = 6 - a - b
    return (1, c) if (a, b) in ((1, 2), (2, 3), (3, 1)) else (3, c)

def step_table():
    tab = {}
    for k in range(4):
        for lab in range(4):
            for t, (_, _, ml, sg) in TW.items():
                dk, nl = pmul(lab, ml)
                nk = (k + dk + (2 if sg < 0 else 0)) % 4
                tab[(k, lab, t)] = (nk, nl)
    return tab

TAB = step_table()

def act_vec(word):
    v = [0, 0, 0, 0]
    for t in word:
        ax, s, _, _ = TW[t]
        v[ax] += s
    return tuple(v)

def stratum_sums(b, lengths):
    """Exact DP. Returns {n: {(k, label): count}} for n in lengths."""
    L = max(lengths)
    b = tuple(b)
    cur = {((0, 0, 0, 0), 0, 0): 1}
    out = {}
    for n in range(1, L + 1):
        nxt = {}
        rem = L - n
        for (pos, k, lab), c in cur.items():
            for t, (ax, s, _, _) in TW.items():
                p = list(pos); p[ax] += s; p = tuple(p)
                if sum(abs(b[i] - p[i]) for i in range(4)) > rem:
                    continue
                nk, nl = TAB[(k, lab, t)]
                key = (p, nk, nl)
                nxt[key] = nxt.get(key, 0) + c
        cur = nxt
        if n in lengths:
            out[n] = {}
            for (pos, k, lab), c in cur.items():
                if pos == b:
                    out[n][(k, lab)] = out[n].get((k, lab), 0) + c
    return out

def as_matrix_coeffs(d):
    """Collapse phases: {label: complex-int (re, im)}; i^k with k=0..3."""
    m = {}
    for (k, lab), c in d.items():
        re, im = [(c, 0), (0, c), (-c, 0), (0, -c)][k]
        r0, i0 = m.get(lab, (0, 0))
        m[lab] = (r0 + re, i0 + im)
    return {lab: v for lab, v in m.items() if v != (0, 0)}

def brute(b, n):
    tot = {}
    for w in itertools.product(TW.keys(), repeat=n):
        if act_vec(w) != tuple(b):
            continue
        k, lab = 0, 0
        for t in w:
            k, lab = TAB[(k, lab, t)]
        tot[(k, lab)] = tot.get((k, lab), 0) + 1
    return as_matrix_coeffs(tot)

def neg(m): return {l: (-a, -b) for l, (a, b) in m.items()}
def add(m1, m2):
    r = dict(m1)
    for l, (a, b) in m2.items():
        x = r.get(l, (0, 0)); r[l] = (x[0] + a, x[1] + b)
    return {l: v for l, v in r.items() if v != (0, 0)}

def main():
    # self-check against brute force on small boundaries
    for b, ns in (((1, 0, 0, 0), (1, 3, 5)), ((1, 1, 0, 1), (3, 5)), ((0, 0, 0, 0), (2, 4, 6))):
        dp = stratum_sums(b, set(ns))
        for n in ns:
            assert as_matrix_coeffs(dp[n]) == brute(b, n), (b, n)
    P, N = '>^/+', '>^+/+'
    aP, aN = act_vec(P), act_vec(N)
    bD = tuple(x + y for x, y in zip(aP, aN))
    bT = tuple(x + 2 * y for x, y in zip(aP, aN))
    boundaries = {'D-D': tuple(2 * x for x in bD), 'D-T': tuple(x + y for x, y in zip(bD, bT))}
    result = {'registration': 'Chemical_Fusion.md §19 (commit 6159083)',
              'act_P': aP, 'act_N': aN, 'b_D': bD, 'b_T': bT, 'boundaries': {}}
    for name, b in boundaries.items():
        n0 = sum(abs(x) for x in b)
        ns = [n0 + 2 * j for j in range(5)]
        dp = stratum_sums(b, set(ns))
        S = {n: as_matrix_coeffs(dp[n]) for n in ns}
        q1 = [(n, m) for n, m in itertools.combinations(ns, 2) if S[n] and S[n] == neg(S[m])]
        q2 = []
        for r in range(2, len(ns) + 1):
            for sub in itertools.combinations(ns, r):
                tot = {}
                for n in sub: tot = add(tot, S[n])
                if not tot and any(S[n] for n in sub):
                    q2.append(sub)
        q3 = [n for n in ns if not S[n]]
        lab = {0: 'I', 1: 'X', 2: 'Y', 3: 'Z'}
        result['boundaries'][name] = {
            'b': b, 'lengths': ns,
            'S': {str(n): {lab[l]: list(v) for l, v in S[n].items()} for n in ns},
            'Q1_pairs': q1, 'Q2_subsets': [list(s) for s in q2], 'Q3_zero_strata': q3}
        print(name, b, 'Q1', q1, 'Q2', q2, 'Q3', q3)
        for n in ns: print('  n=%d' % n, S[n])
    with open('data/cross_length_census.json', 'w') as f:
        json.dump(result, f, indent=2)

if __name__ == '__main__':
    main()
