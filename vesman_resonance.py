"""Near-resonance of two spectra: the dtmu binding release against the host molecule's vibrational
ladder (Vesman 1967). Muon_Economy.md §6.

Part of the Quantum Logical Framework (QLF), see README.md.

Inputs (all measured or high-precision theory, sources in Muon_Economy.md §6):
  D2 vibrational constants (Huber-Herzberg), the dtmu (J=1,v=1) binding (Frolov), masses.
Approximation, stated: the complex [(dtmu)d ee] is a D2-like molecule whose heavy pseudo-nucleus
(dtmu)+ has mass m_d + m_t + m_mu; same electronic potential (Born-Oppenheimer), so omega_e scales as
mu^-1/2 and omega_e x_e as mu^-1. Rotation and hyperfine structure are neglected. No free parameter.
"""
import json
CM = 1.239841984e-4               # eV per cm^-1
WE, WEXE = 3115.50, 61.82          # D2 omega_e, omega_e x_e (cm^-1)
m_d, m_t, m_mu, m_e = 2.013553, 3.015501, 0.1134289, 0.000548580   # amu (nuclei, muon, electron)
EPS11 = 0.66033                    # |binding| of dtmu (J=1,v=1), eV (Frolov)
MEAS = {'F=1': (0.423, 0.037), 'F=0': (0.508, 0.047)}   # Fujiwara et al. 2000, tmu lab energy, eV

def G(nu, mu, mu0):
    we = WE * (mu0 / mu) ** 0.5; wx = WEXE * (mu0 / mu)
    return CM * (we * (nu + .5) - wx * (nu + .5) ** 2)

def main():
    mu_D2 = m_d * m_d / (2 * m_d)
    M_x = m_d + m_t + m_mu
    mu_cx = M_x * m_d / (M_x + m_d)
    g0 = G(0, mu_D2, mu_D2)
    m_tmu, m_D2 = m_t + m_mu, 2 * m_d + 2 * m_e
    lab = (m_tmu + m_D2) / m_D2
    rows = []
    for nu in range(0, 6):
        ecm = G(nu, mu_cx, mu_D2) - g0 - EPS11
        rows.append({'nu': nu, 'E_cm_eV': round(ecm, 4), 'E_lab_tmu_eV': round(ecm * lab, 4),
                     'accessible': ecm > 0})
    out = {'mu_D2': mu_D2, 'mu_complex': mu_cx, 'lab_factor': lab, 'levels': rows,
           'measured_main_resonance_nu3': MEAS}
    json.dump(out, open('data/vesman_resonance.json', 'w'), indent=1)
    print(json.dumps(out, indent=1))

if __name__ == '__main__':
    main()
