"""Muon-catalysed fusion economy from measured inputs (Muon_Economy.md).

Part of the Quantum Logical Framework (QLF), see README.md.

Every input below is MEASURED (or an engineering figure) and labelled with its source in
Muon_Economy.md. Nothing here is a QLF derivation: it is arithmetic on the universe's own answers.
Exact rationals throughout.
"""
from fractions import Fraction as F
import json

# --- measured inputs (sources in Muon_Economy.md §2) ---
TAU_MU_US = F(21969811, 10**7)          # muon lifetime, microseconds (PDG)
LAMBDA0 = 1 / (TAU_MU_US * F(1, 10**6))  # decay rate, 1/s
Q_DT_MEV = F(176, 10)                   # D+T -> He4 + n, MeV
BLANKET_MEV = F(48, 10)                 # Li-6 breeding, extra MeV per neutron (cited in Wikipedia/Jackson)
XC_RECORD = 150                         # Jones et al. 1986, LAMPF (150 +- 20)
OMEGA_S = F(5, 1000)                    # effective sticking, PSI (0.50 +- 0.06)% / recommended 0.5 +- 0.1 %
OMEGA_S0_THEORY = F(88, 10000)          # initial sticking, theory 0.88 % (Jones 1988 survey)
E_MU_BEAM_GEV = [F(47, 10), F(5), F(6)] # beam energy per muon: Kelly et al. 2021 (4.70); 5-6 GeV literature

def cycles(omega_s, phi_lambda_c):
    """X_c = 1 / (lambda_0/(phi*lambda_c) + omega_s): standard cycle-count formula."""
    return 1 / (LAMBDA0 / phi_lambda_c + omega_s)

def main():
    out = {}
    # 1. The measured record implies an effective cycling rate
    implied = LAMBDA0 / (F(1, XC_RECORD) - OMEGA_S)
    out['implied_phi_lambda_c_per_s'] = float(implied)
    out['sticking_ceiling_X'] = float(1 / OMEGA_S)
    out['lifetime_share_of_loss_at_record'] = float((LAMBDA0 / implied) / (F(1, XC_RECORD)))
    # 2. Scientific break-even (fusion energy out = beam energy in), per muon cost
    out['X_scientific'] = {str(e): float(e * 1000 / Q_DT_MEV) for e in E_MU_BEAM_GEV}
    # 3. Electrical break-even: X * E_f * eta_th >= E_mu / eta_acc
    cases = {}
    for eta_acc in (F(18, 100), F(40, 100)):
        for eta_th in (F(40, 100), F(60, 100)):
            for ef, tag in ((Q_DT_MEV, 'dt'), (Q_DT_MEV + BLANKET_MEV, 'dt+Li6')):
                e = F(47, 10)
                X = e * 1000 / (ef * eta_th * eta_acc)
                cases[f'acc{float(eta_acc)}_th{float(eta_th)}_{tag}'] = {
                    'X_needed': float(X), 'omega_s_max_if_lifetime_free': float(1 / X),
                    'R_needed_from_initial_0.88pct': float(1 - (1 / X) / OMEGA_S0_THEORY)}
    out['electrical_breakeven'] = cases
    # 4. What the record and the sticking ceiling give in Q
    out['Q_sci_at_record_4.7GeV'] = float(XC_RECORD * Q_DT_MEV / 4700)
    out['Q_sci_at_sticking_ceiling_4.7GeV'] = float(Q_DT_MEV / OMEGA_S / 4700)
    json.dump(out, open('data/muon_economy.json', 'w'), indent=1)
    print(json.dumps(out, indent=1))

if __name__ == '__main__':
    main()
