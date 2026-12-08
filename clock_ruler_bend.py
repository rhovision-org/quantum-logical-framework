#!/usr/bin/env python3
"""Clock and ruler: does counting the ruler's delay double the bending?

Companion to Spacetime_Geometry_Of_Ways.md §5b and lean/QLF_FrequencyGradient.lean
(`weight_pow`, `weight_exp_double`, `clock_and_ruler_bend`).

Every way across an a x (n-a) box is weighted by the product over its visited sites of
d(x)^p, with delay d(x) = 1 + eps*x. p = 1 is the clock-only (timed ways) weight, the
Newtonian half; p = 2 adds the ruler (d local steps per site), GR's isotropic-gauge
weak field. The script prints the bend of the weighted mean position at the box's middle
step, in exact rationals, and the ratio bend(p=2)/bend(p=1), which tends to 2 as eps -> 0.

Usage: python3 clock_ruler_bend.py

It also prints the deflection at the solar limb, (1 + gamma) * 2GM/(R c^2), for gamma = 0
(clock only) and gamma = 1 (clock and ruler; forced by the lattice field equations,
lean/QLF_RulerClock.lean `gamma_one`). Constants: GM_sun = 1.32712440018e20 m^3/s^2
(IAU 2015 nominal), c = 299792458 m/s, R_sun = 6.957e8 m (IAU 2015 nominal).
"""
import math
from fractions import Fraction as F
from itertools import combinations


def bend(n, a, k, eps, p):
    num = den = F(0)
    for rights in combinations(range(n), a):
        rights = set(rights)
        x, xs, w = 0, [0], F(1)
        for m in range(n):
            x += m in rights
            xs.append(x)
        for j in range(n + 1):
            w *= (1 + eps * xs[j]) ** p
        num += w * xs[k]
        den += w
    return num / den - F(k * a, n)


def main():
    print(f"{'box':>8} {'eps':>7} {'bend p=1':>12} {'bend p=2':>12} {'ratio':>10}")
    for n, a in [(4, 2), (8, 4), (10, 5), (12, 4)]:
        for eps in [F(1, 10), F(1, 100), F(1, 1000)]:
            b1, b2 = bend(n, a, n // 2, eps, 1), bend(n, a, n // 2, eps, 2)
            print(f"{n:>3}x{a:<4} {str(eps):>7} {float(b1):12.6g} {float(b2):12.6g} {float(b2 / b1):10.6f}")

    gm, c, r = 1.32712440018e20, 299792458.0, 6.957e8
    arcsec = 180 / math.pi * 3600
    for gamma in (0, 1):
        print(f"solar limb deflection, gamma = {gamma}: {(1 + gamma) * 2 * gm / (r * c * c) * arcsec:.4f} arcsec")


if __name__ == "__main__":
    main()
