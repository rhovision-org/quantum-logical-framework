#!/usr/bin/env python3
"""Dirac's large numbers, sorted into closure invariants and capacity counts.

Companion to Large_Numbers_QLF.md (Quantum Logical Framework, README.md). Inputs are
CODATA 2022 constants and Planck 2018 cosmology (H0 = 67.4 km/s/Mpc, Omega_b = 0.0493,
t0 = 13.797 Gyr); every number in the doc is printed here.
"""
import math

# CODATA 2022
G = 6.67430e-11
hbar = 1.054571817e-34
c = 299792458.0
m_e = 9.1093837139e-31
m_p = 1.67262192595e-27
alpha = 1 / 137.035999177
# Planck 2018
H0 = 67.4e3 / 3.0857e22
Omega_b = 0.0493
year = 365.25 * 86400
t0 = 13.797e9 * year

m_P = math.sqrt(hbar * c / G)
L_P = math.sqrt(hbar * G / c**3)
t_P = L_P / c
R_H = c / H0
r_e = alpha * hbar / (m_e * c)

N1 = alpha * hbar * c / (G * m_p * m_e)
N2 = t0 / (r_e / c)
rho_c = 3 * H0**2 / (8 * math.pi * G)
N3 = Omega_b * rho_c * (4 / 3) * math.pi * R_H**3 / m_p
n = t0 / t_P

# the factorizations are identities, not fits
assert math.isclose(N1, alpha * (m_P / m_p) ** 2 * (m_p / m_e), rel_tol=1e-12)
assert math.isclose(N2, n * (m_e / m_P) / alpha, rel_tol=1e-12)

n_equal = alpha**2 * (m_P / m_p) ** 3 * (m_p / m_e) ** 2

rows = [
    ("N1  e^2/(4 pi eps0 G m_p m_e)", N1),
    ("N2  t0/(r_e/c)", N2),
    ("N3  baryons in Hubble volume", N3),
    ("n   t0/t_P (census depth)", n),
    ("    R_H/L_P", R_H / L_P),
    ("    4 pi (R_H/L_P)^2 (horizon count)", 4 * math.pi * (R_H / L_P) ** 2),
    ("    m_P/m_p", m_P / m_p),
    ("    ln(m_P/m_p)  vs 14 pi = %.4f" % (14 * math.pi), math.log(m_P / m_p)),
    ("    m_p/m_e      vs 6 pi^5 = %.4f" % (6 * math.pi**5), m_p / m_e),
    ("    n needed for N1 = N2", n_equal),
    ("    N2/N1 today", N2 / N1),
    ("    (m_P/m_p)^3 (Weinberg)", (m_P / m_p) ** 3),
    ("    LNH drift |Gdot/G| = 1/t0 per year", 1 / (t0 / year)),
    ("    LLR bound |Gdot/G| per year (Hofmann+ 2010, 1 sigma)", 3.8e-13),
]
for name, v in rows:
    print(f"{name:58s} {v:.4g}")
