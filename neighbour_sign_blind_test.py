"""Blind test of the neighbour-sign rule R1 against measured magnetic order.

Part of the Quantum Logical Framework (QLF), see README.md, Magnetism.md (section 2.8b) and
Neighbour_Sign_Blind_Test.md, which holds the pre-registration. Everything below the line
"FROZEN" was committed before any row of the dataset was read; the commit that adds this file is
the freezing point.

Rule under test (R1 of neighbour_sign_census.py, fixed in PR #401): two neighbouring atoms with
d count N pair OPPOSITE (antiferromagnetic) when N = 5 and LIKE (ferromagnetic) for N in 1-4 and
6-9; N = 0 and N = 10 give no prediction.

Data: Court & Cole, "Auto-generated materials database of Curie and Neel temperatures via
semi-supervised relationship extraction", Sci. Data 5, 180111 (2018), figshare 5702740,
file phase_transitions.csv. A Curie record is read as "like", a Neel record as "opposite".

Usage:  python3 neighbour_sign_blind_test.py PATH/phase_transitions.csv [--json OUT]
Needs pymatgen (oxidation-state guesses).
"""
# ---------------------------------------------------------------- FROZEN
import csv, json, sys, math
from collections import defaultdict

THREE_D = {"Ti": 4, "V": 5, "Cr": 6, "Mn": 7, "Fe": 8, "Co": 9, "Ni": 10, "Cu": 11}  # group number
# Other elements whose ions may carry their own moment: compounds containing any are excluded.
EXCLUDED = set("Nb Mo Tc Ru Rh Pd Ta W Re Os Ir Pt "
               "Ce Pr Nd Pm Sm Eu Gd Tb Dy Ho Er Tm Yb "
               "Ac Th Pa U Np Pu Am Cm Bk Cf Es Fm Md No Lr".split())


def r1(n):
    """R1's sign for d count n: 'opposite', 'like', or None (no prediction)."""
    if n == 5:
        return "opposite"
    if 1 <= n <= 9:
        return "like"
    return None


def d_count(formula):
    """(element, d count) for a compound with exactly one 3d magnetic element, else a reason."""
    from pymatgen.core import Composition
    try:
        comp = Composition(formula)
    except Exception:
        return None, "unparseable"
    els = [e.symbol for e in comp.elements]
    if len(els) < 2:
        return None, "element"
    if any(e in EXCLUDED for e in els):
        return None, "other magnetic ion"
    mags = [e for e in els if e in THREE_D]
    if len(mags) != 1:
        return None, "not exactly one 3d element"
    try:
        guesses = comp.oxi_state_guesses()
    except Exception:
        return None, "no oxidation guess"
    if not guesses:
        return None, "no oxidation guess"
    ox = guesses[0][mags[0]]           # the most probable guess only
    if abs(ox - round(ox)) > 1e-9:
        return None, "non-integer oxidation state"
    n = THREE_D[mags[0]] - int(round(ox))
    if r1(n) is None:
        return None, "d count gives no prediction"
    return (mags[0], n), None


def fisher_one_sided(a, b, c, d):
    """P(X >= a) for the 2x2 table [[a, b], [c, d]] with fixed margins (hypergeometric)."""
    r1_, c1, n = a + b, a + c, a + b + c + d
    def h(x):
        return math.comb(c1, x) * math.comb(n - c1, r1_ - x) / math.comb(n, r1_)
    return sum(h(x) for x in range(a, min(r1_, c1) + 1))


def main(path):
    curie, neel = defaultdict(int), defaultdict(int)
    excluded = defaultdict(int)
    from pymatgen.core import Composition
    for row in csv.DictReader(open(path, encoding="utf-8")):
        # DEVIATION (after the freezing point, before any label was read): the Names column is a
        # list literal of aliases, not one name. A record is kept only if its parseable aliases
        # give exactly one reduced formula.
        import ast
        keys = set()
        for name in ast.literal_eval(row["Names"]):
            try:
                keys.add(Composition(name.strip()).reduced_formula)
            except Exception:
                pass
        if len(keys) != 1:
            excluded["unparseable" if not keys else "aliases disagree"] += 1
            continue
        key = keys.pop()
        if row["Type"] == "Curie":
            curie[key] += 1
        elif row["Type"].startswith("N"):
            neel[key] += 1
    rows = []
    for key in sorted(set(curie) | set(neel)):
        if curie[key] and neel[key]:
            excluded["both Curie and Neel records"] += 1
            continue
        label = "like" if curie[key] else "opposite"
        dn, why = d_count(key)
        if why:
            excluded[why] += 1
            continue
        el, n = dn
        rows.append({"formula": key, "element": el, "d": n, "label": label,
                     "prediction": r1(n), "records": curie[key] + neel[key]})
    # P1: opposite fraction at d5 exceeds opposite fraction elsewhere (one-sided Fisher, p < 0.01)
    a = sum(1 for r in rows if r["d"] == 5 and r["label"] == "opposite")
    b = sum(1 for r in rows if r["d"] == 5 and r["label"] == "like")
    c = sum(1 for r in rows if r["d"] != 5 and r["label"] == "opposite")
    d = sum(1 for r in rows if r["d"] != 5 and r["label"] == "like")
    p1 = fisher_one_sided(a, b, c, d)
    # P2: R1 accuracy beats the majority-class baseline on the same set
    n = len(rows)
    acc_r1 = sum(r["prediction"] == r["label"] for r in rows) / n
    n_opp = a + c
    acc_major = max(n_opp, n - n_opp) / n
    acc_r0 = n_opp / n                      # R0: always opposite
    per_d = {k: {"like": sum(1 for r in rows if r["d"] == k and r["label"] == "like"),
                 "opposite": sum(1 for r in rows if r["d"] == k and r["label"] == "opposite")}
             for k in range(1, 10)}
    out = {"scored": n, "excluded": dict(excluded), "table_d5_vs_rest": [[a, b], [c, d]],
           "P1_fisher_p": p1, "P1_pass": p1 < 0.01,
           "accuracy_R1": acc_r1, "accuracy_majority": acc_major, "accuracy_R0": acc_r0,
           "P2_pass": acc_r1 > acc_major, "per_d": per_d, "rows": rows}
    return out
# ---------------------------------------------------------------- end FROZEN


if __name__ == "__main__":
    res = main(sys.argv[1])
    print(json.dumps({k: v for k, v in res.items() if k != "rows"}, indent=1))
    if "--json" in sys.argv:
        json.dump(res, open(sys.argv[sys.argv.index("--json") + 1], "w"), indent=1)
