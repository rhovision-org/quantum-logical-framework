#!/usr/bin/env python3
"""Signed closure census and its midpoint cells (issue #406, package T2).

Numerical companion to lean/QLF_ZFAHedron.lean and Twistors_In_QLF.md section 8.
Part of the Quantum Logical Framework (QLF), see README.md.

For n = 1..5 it builds S_x, the summed Pauli fold of the length-n twist histories
that reach displacement x, and checks (-1)^n A_2n I = sum_x S_x S_x^dagger, where
A_2n is the signed census of closed histories of length 2n. For n <= 3 it also
enumerates the closed histories directly and counts how many fold opposite to (-1)^n.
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


def main():
    print("n  A_2n        (-1)^n A_2n  cells  cell identity  min cell trace")
    for n in range(1, 6):
        d = cells(n)
        gram = sum(m @ m.conj().T for m in d.values())
        signed = gram[0, 0].real  # (-1)^n A_2n
        a = (-1) ** n * signed
        ok = np.allclose(gram, signed * I2)
        mins = min(np.trace(m @ m.conj().T).real for m in d.values())
        print(f"{n}  {a:>10.0f}  {signed:>11.0f}  {len(d):>5}  {str(ok):>13}  {mins:.1f}")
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
        print(f"{n}  {closures:>8}  {total:>5.0f}  {flips}")


if __name__ == "__main__":
    main()
