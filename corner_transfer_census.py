#!/usr/bin/env python3
"""Corner transfer matrices from the two-axis closure census.

Part of the Unruh programme in Spacetime_Geometry_Of_Ways.md §5c
(Quantum Logical Framework (QLF), README.md).

The two-axis census: walks on Z^2 with the four twists ±e_x, ±e_y, weight z per step.
Signed: each step carries the QLF_EdgeSign amplitude, an x-step s·(-1)^y and a y-step s
(π flux through every plaquette). Unsigned: every step carries +1.

The horizon is the origin. Boundary states are the sites of the four axis rays.

* C  (quadrant): sum of amplitudes of the walks that enter the first quadrant from +x-ray
  site i, stay strictly inside it, and leave to +y-ray site j.
* P = C4 C3 C2 C1: the four quadrants glued ray to ray, in order.
* R  (full turn): every walk in the plane slit along the +x ray (origin removed) from the
  upper lip at site i to the lower lip at site j: all ways once around the horizon,
  recrossings of the other rays included.

Results, all computed with exact arithmetic (mpmath, 60-100 digits) and asserted here:
  1. unsigned R: geometric spectrum, every gap exactly 4πK(k')/K(k) with k = 4z
     (the first gap differs at the 1e-5 level);
  2. unsigned C: deep gaps exactly πK(k')/K(k), a quarter of the full turn;
  3. P ≠ R (four glued corners miss the recrossing ways), same deep spacing;
  4. signed R: two interleaved ladders, period exactly 8πK(k')/K(k) with k' = 1/(1+8z²).

Usage: python3 corner_transfer_census.py [--quick]
"""
import sys
import mpmath as mp


def sign(x, y, dx, dy):
    s = dx + dy
    return s * (-1) ** y if dx else s


def solve(sites, z, signed, sources):
    """Columns of (I - zT)^(-1) at the source sites; banded LU in mpmath."""
    ix = {p: k for k, p in enumerate(sites)}
    n = len(sites)
    A = [dict() for _ in range(n)]
    for (x, y), k in ix.items():
        A[k][k] = mp.mpf(1)
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            q = (x + dx, y + dy)
            if q in ix:
                A[ix[q]][k] = A[ix[q]].get(k, 0) - z * (sign(x, y, dx, dy) if signed else 1)
    m = len(sources)
    B = [[mp.mpf(1) if ix[s] == r else mp.mpf(0) for s in sources] for r in range(n)]
    for p in range(n):
        piv = A[p][p]
        for r in range(p + 1, n):
            if p in A[r]:
                f = A[r][p] / piv
                for c, v in A[p].items():
                    if c >= p:
                        A[r][c] = A[r].get(c, 0) - f * v
                del A[r][p]
                for t in range(m):
                    B[r][t] -= f * B[p][t]
    X = [None] * n
    for p in range(n - 1, -1, -1):
        s = list(B[p])
        for c, v in A[p].items():
            if c > p:
                for t in range(m):
                    s[t] -= v * X[c][t]
        X[p] = [s[t] / A[p][p] for t in range(m)]
    return ix, X


def amp(z, signed, site, step):
    return z * (sign(*site, *step) if signed else 1)


QUAD = {1: (1, 1), 2: (-1, 1), 3: (-1, -1), 4: (1, -1)}
RAYS = {1: ((1, 0), (0, 1)), 2: ((0, 1), (-1, 0)), 3: ((-1, 0), (0, -1)), 4: ((0, -1), (1, 0))}


def corner(L, z, signed, quad=1):
    sx, sy = QUAD[quad]
    (ax, ay), (bx, by) = RAYS[quad]
    sites = [(sx * a, sy * b) for a in range(1, L + 1) for b in range(1, L + 1)]
    d_in = (0, sy) if ay == 0 else (sx, 0)
    d_out = (sx, 0) if bx == 0 else (0, sy)
    srcs = [(ax * i + d_in[0], ay * i + d_in[1]) for i in range(1, L + 1)]
    ix, X = solve(sites, z, signed, srcs)
    C = mp.matrix(L, L)
    for i in range(1, L + 1):
        a_in = amp(z, signed, (ax * i, ay * i), d_in)
        for j in range(1, L + 1):
            r = (bx * j, by * j)
            s_in = (r[0] + d_out[0], r[1] + d_out[1])
            a_out = amp(z, signed, s_in, (-d_out[0], -d_out[1]))
            C[j - 1, i - 1] = a_out * X[ix[s_in]][i - 1] * a_in
    return C


def full_turn(L, z, signed):
    sites = [(x, y) for x in range(-L, L + 1) for y in range(-L, L + 1)
             if not (y == 0 and x >= 0)]
    ix, X = solve(sites, z, signed, [(i, 1) for i in range(1, L + 1)])
    R = mp.matrix(L, L)
    for i in range(1, L + 1):
        for j in range(1, L + 1):
            R[j - 1, i - 1] = amp(z, signed, (j, -1), (0, 1)) * X[ix[(j, -1)]][i - 1] \
                * amp(z, signed, (i, 0), (0, 1))
    return R


def gaps(M, count):
    ev = sorted(mp.eig(M, left=False, right=False), key=lambda v: -abs(v))
    assert all(abs(mp.im(v)) < mp.mpf(10) ** (-mp.mp.dps // 2) * abs(v) + mp.mpf(10) ** (-mp.mp.dps + 5)
               for v in ev[:count + 1]), "complex eigenvalue"
    return [-mp.log(abs(ev[n + 1] / ev[n])) for n in range(count)]


def nome(k):
    """π K(k') / K(k)."""
    return mp.pi * mp.ellipk(1 - k ** 2) / mp.ellipk(k ** 2)


def close(a, b, tol):
    return abs(a - b) < tol


def main():
    quick = "--quick" in sys.argv
    mp.mp.dps = 80
    L = 22 if quick else 28
    tol = mp.mpf("1e-8")
    print("== unsigned census, full turn R and quadrant C ==")
    for zs in ("0.1", "0.2"):
        z = mp.mpf(zs)
        eps = nome(4 * z)
        R = full_turn(L, z, False)
        g = gaps(R, 6)
        print(f" z={zs}: R gaps", [mp.nstr(x, 11) for x in g], " 4πK'/K =", mp.nstr(4 * eps, 11))
        for x in g[1:4]:
            assert close(x, 4 * eps, tol), "full-turn gap is not 4πK'/K"
        C = corner(L, z, False)
        gc = gaps(C, 6)
        print(f"        C gaps", [mp.nstr(x, 11) for x in gc], "  πK'/K =", mp.nstr(eps, 11))
        for x in gc[3:5]:
            assert close(x, eps, mp.mpf("1e-6")), "quadrant gap is not πK'/K"
        Cs = [corner(L, z, False, q) for q in (1, 2, 3, 4)]
        P = Cs[3] * Cs[2] * Cs[1] * Cs[0]
        diff = mp.mnorm(R - P, 'f') / mp.mnorm(R, 'f')
        print(f"        |R - C4C3C2C1| / |R| = {mp.nstr(diff, 4)}")
        assert diff > mp.mpf("0.1"), "four glued corners should miss the recrossing ways"
    print("== signed census (QLF_EdgeSign, π flux), full turn R ==")
    for zs in ("0.1", "0.25"):
        z = mp.mpf(zs)
        kp = 1 / (1 + 8 * z ** 2)
        k = mp.sqrt(1 - kp ** 2)
        R = full_turn(L, z, True)
        g = gaps(R, 6)
        period = 2 * 4 * nome(k)
        print(f" z={zs}: R gaps", [mp.nstr(x, 11) for x in g], " period 8πK'/K =",
              mp.nstr(period, 11), " (k' = 1/(1+8z²))")
        for n in (1, 3):
            assert close(g[n] + g[n + 1], period, tol), "signed period mismatch"
    print("== scaling limit (analytic, unsigned): 4πK'/K · ln(4√2 ξ) → 2π² ==")
    for e in (2, 4, 8, 16):
        d = mp.mpf(10) ** (-e)           # 1 - 4z
        z = (1 - d) / 4
        xi = 1 / mp.acosh((1 - 2 * z) / (2 * z))
        print(f" 1-4z=1e-{e}: ξ={mp.nstr(xi, 6)}  ratio to 2π² =",
              mp.nstr(4 * nome(4 * z) * mp.log(4 * mp.sqrt(2) * xi) / (2 * mp.pi ** 2), 8))
    print("all assertions passed")


if __name__ == "__main__":
    main()
