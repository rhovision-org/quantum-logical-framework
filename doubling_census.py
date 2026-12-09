"""D3 of data/doubling_registration.md: least merger depth of two one-axis closures.

Part of the Quantum Logical Framework (QLF), see README.md. For every pair of nonempty one-axis
gauge-free closures u, v (+1/-1 words with level 0) of length <= MAXLEN, compute the least depth
max|level| over all order-preserving interleavings (a bottleneck path on the (i, j) grid, since the
merged level after i steps of u and j of v is Lu[i] + Lv[j]) and compare it with the registered
bound max(1, P_u - N_v, P_v - N_u, N_u - P_v, N_v - P_u). Writes data/doubling_census.json.
"""
import itertools, json

MAXLEN = 10


def closures(maxlen):
    out = []
    for n in range(2, maxlen + 1, 2):
        for w in itertools.product((1, -1), repeat=n):
            if sum(w) == 0:
                out.append(w)
    return out


def levels(w):
    L = [0]
    for s in w:
        L.append(L[-1] + s)
    return L


def least_merge_depth(Lu, Lv):
    INF = 10 ** 9
    n, m = len(Lu), len(Lv)
    best = [[INF] * m for _ in range(n)]
    for i in range(n):
        for j in range(m):
            here = abs(Lu[i] + Lv[j])
            if i == 0 and j == 0:
                best[i][j] = here
                continue
            prev = INF
            if i > 0:
                prev = min(prev, best[i - 1][j])
            if j > 0:
                prev = min(prev, best[i][j - 1])
            best[i][j] = max(here, prev)
    return best[n - 1][m - 1]


def main():
    ws = closures(MAXLEN)
    prof = []
    for w in ws:
        L = levels(w)
        prof.append((w, L, max(L), -min(L)))
    pairs = 0
    attained = 0
    failures = []
    halving = 0
    equal_even = 0
    same_phase = 0
    same_phase_violations = 0
    for (u, Lu, Pu, Nu), (v, Lv, Pv, Nv) in itertools.product(prof, repeat=2):
        pairs += 1
        least = least_merge_depth(Lu, Lv)
        bound = max(1, Pu - Nv, Pv - Nu, Nu - Pv, Nv - Pu)
        assert least >= bound, (u, v)
        if least == bound:
            attained += 1
        elif len(failures) < 20:
            failures.append({"u": "".join("+" if s > 0 else "-" for s in u),
                             "v": "".join("+" if s > 0 else "-" for s in v),
                             "least": least, "bound": bound})
        du, dv = max(Pu, Nu), max(Pv, Nv)
        if du == dv and du % 2 == 0:
            equal_even += 1
            if least <= du // 2:
                halving += 1
        if Nu == 0 and Nv == 0:
            same_phase += 1
            if least < max(du, dv):
                same_phase_violations += 1
    res = {"registration": "data/doubling_registration.md", "maxlen": MAXLEN,
           "closures": len(ws), "pairs": pairs, "bound_attained": attained,
           "bound_not_attained": pairs - attained, "examples_not_attained": failures,
           "equal_even_depth_pairs": equal_even,
           "equal_even_depth_pairs_reaching_half": halving,
           "same_phase_pairs": same_phase, "same_phase_pairs_below_max_depth": same_phase_violations}
    json.dump(res, open("data/doubling_census.json", "w"), indent=1)
    print(json.dumps({k: v for k, v in res.items() if k != "examples_not_attained"}))
    for f in failures[:8]:
        print(f)


if __name__ == "__main__":
    main()
