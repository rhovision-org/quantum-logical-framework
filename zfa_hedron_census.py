#!/usr/bin/env python3
"""Signed closure census and its midpoint cells (issue #406, package T2).

Numerical companion to lean/QLF_ZFAHedron.lean and Twistors_In_QLF.md section 8.
Part of the Quantum Logical Framework (QLF), see README.md.

For n = 1..5 it builds S_x, the summed Pauli fold of the length-n twist histories
that reach displacement x. Independently, it runs the same recurrence to full length
2n and reads A_2n I from the return to the origin. It asserts the midpoint identity
(-1)^n A_2n I = sum_x S_x S_x^dagger against that independent value, and asserts the
registered values of A_2n. For n <= 3 it also enumerates the closed histories directly,
asserts that their fold sum equals A_2n, and counts how many fold opposite to (-1)^n.
"""
import itertools

import numpy as np

I2 = np.eye(2, dtype=complex)
SX = np.array([[0, 1], [1, 0]], complex)
SY = np.array([[0, -1j], [1j, 0]])
SZ = np.array([[1, 0], [0, -1]], complex)
# twist -> (Pauli matrix, displacement (t, x, y, z)), as in twist_core.py and QLF_RelativityScale
TWISTS = {
    "^": (SY, (0, 0, 1, 0)), "v": (-SY, (0, 0, -1, 0)),
    "<": (-SX, (0, -1, 0, 0)), ">": (SX, (0, 1, 0, 0)),
    "/": (SZ, (0, 0, 0, 1)), "\\": (-SZ, (0, 0, 0, -1)),
    "+": (I2, (1, 0, 0, 0)), "-": (-I2, (-1, 0, 0, 0)),
}


def cells(n):
    """Map each displacement x reached in n steps to S_x."""
    d = {(0, 0, 0, 0): I2.copy()}
    for _ in range(n):
        e = {}
        for x, m in d.items():
            for mat, step in TWISTS.values():
                y = tuple(a + b for a, b in zip(x, step))
                e[y] = e.get(y, 0) + m @ mat
        d = e
    return d


EXPECTED = {1: -8, 2: 120, 3: -2144, 4: 41896, 5: -868608}
ZERO_CELLS = {2: 12, 3: 32, 4: 100}


def main():
    print("n  A_2n        (-1)^n A_2n  cells  zero cells  min cell trace")
    for n in range(1, 6):
        d = cells(n)
        full = cells(2 * n)[(0, 0, 0, 0)]  # independent: return to the origin at length 2n
        assert np.allclose(full, full[0, 0] * I2), "closed fold sum is not scalar"
        a = full[0, 0].real
        assert abs(a - EXPECTED[n]) < 1e-6, (n, a)
        gram = sum(m @ m.conj().T for m in d.values())
        assert np.allclose(gram, (-1) ** n * a * I2), "midpoint identity fails"
        zeros = sum(np.allclose(m, 0) for m in d.values())
        if n in ZERO_CELLS:
            assert zeros == ZERO_CELLS[n], (n, zeros)
        mins = min(np.trace(m @ m.conj().T).real for m in d.values())
        print(f"{n}  {a:>10.0f}  {(-1) ** n * a:>11.0f}  {len(d):>5}  {zeros:>10}  {mins:.1f}")
    print("\nn  closures  A_2n   histories folding opposite to (-1)^n")
    for n in range(1, 4):
        total, closures, flips = 0, 0, 0
        for w in itertools.product(TWISTS, repeat=2 * n):
            if any(sum(TWISTS[t][1][i] for t in w) for i in range(4)):
                continue
            m = I2
            for t in w:
                m = m @ TWISTS[t][0]
            c = m[0, 0].real
            total += c
            closures += 1
            flips += ((-1) ** n * c) < 0
        assert abs(total - EXPECTED[n]) < 1e-6, (n, total)
        print(f"{n}  {closures:>8}  {total:>5.0f}  {flips}")


if __name__ == "__main__":
    main()
