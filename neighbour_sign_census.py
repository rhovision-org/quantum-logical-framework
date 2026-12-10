"""Neighbour-sign census: do two neighbouring atoms align (like) or pair opposite?

Part of the Quantum Logical Framework (QLF), see README.md and Magnetism.md (section 10).

Each atom has a shell of 5 positions x 2 orientations (up, down), holding N units, in its own
maximal-alignment ground state (Hund: as many like units as exclusion allows). A neighbour event
moves one unit to an empty slot of the SAME orientation on the other atom (orientation is kept;
exclusion forbids an occupied slot). Two rules count those events for the like-aligned pair
(both majorities up) and the opposite pair (majorities opposite):

  R0  every allowed move counts (pure exclusion).
  R1  a move counts only if both atoms are still maximally aligned afterwards: neither atom's own
      like-alignment is broken (exclusion plus the atom's internal like-preference).

Equal filling only, starting from maximally aligned states (not the full state space). The pairing
with more moves is READ as the preferred one; that count-to-energy step is an assumption (no
Hamiltonian, hopping amplitudes or intermediate-state costs), and a pair preference is not the onset
of bulk order. Exact integers, every ground state of each atom enumerated.
"""
from itertools import combinations
import json, sys

POS = 5

def ground_states(n, majority_up=True):
    """All maximally aligned fillings of n units: list of (ups, downs) frozensets of positions."""
    m = min(n, POS); k = n - m
    out = []
    for maj in combinations(range(POS), m):
        for mino in combinations(range(POS), k):
            a, b = frozenset(maj), frozenset(mino)
            out.append((a, b) if majority_up else (b, a))
    return out

def maximal(ups, downs):
    n = len(ups) + len(downs)
    return max(len(ups), len(downs)) == min(n, POS)

def moves(A, B, rule):
    """Moves of one unit from A to B, keeping orientation."""
    c = 0
    for o in (0, 1):
        src, dst = A[o], B[o]
        for i in src:
            for j in range(POS):
                if j in dst:
                    continue
                if rule == "R1":
                    A2 = list(A); B2 = list(B)
                    A2[o] = src - {i}; B2[o] = dst | {j}
                    if not (maximal(*A2) and maximal(*B2)):
                        continue
                c += 1
    return c

def census(n, rule):
    like = opp = 0
    GA = ground_states(n, True)
    for A in GA:
        for B in ground_states(n, True):
            like += moves(A, B, rule) + moves(B, A, rule)
        for B in ground_states(n, False):
            opp += moves(A, B, rule) + moves(B, A, rule)
    return like, opp

def verdict(like, opp):
    return "like" if like > opp else "opposite" if opp > like else "undetermined"

if __name__ == "__main__":
    rows = []
    for rule in ("R0", "R1"):
        for n in range(0, 11):
            like, opp = census(n, rule)
            rows.append({"rule": rule, "N": n, "like": like, "opposite": opp, "sign": verdict(like, opp)})
            print(rule, n, like, opp, verdict(like, opp))
    if "--json" in sys.argv:
        json.dump(rows, open(sys.argv[sys.argv.index("--json") + 1], "w"), indent=1)
