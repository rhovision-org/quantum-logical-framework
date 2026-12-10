"""Cheaper muons: the energy floor per muon, the break-even cost at measured sticking, and how far
each production route lands from it (Muon_Economy.md §7).

Part of the Quantum Logical Framework (QLF), see README.md. Inputs labelled in Muon_Economy.md §7.
"""
import json
M_PI, M_MU, M_N = 139.57039, 105.6583755, 938.92    # MeV (PDG; M_N = nucleon average)
E_F, E_LI = 17.6, 4.8                                # MeV per D-T fusion; Li-6 blanket per neutron

def main():
    o = {}
    # pion decay at rest: pi- -> mu- nubar
    e_nu_pi = (M_PI**2 - M_MU**2) / (2 * M_PI)
    t_mu = M_PI - M_MU - e_nu_pi
    # muon decay at rest (unpolarised, m_e -> 0): <E_e> = 7/20, <E_numu> = 7/20, <E_nuebar> = 3/10 of m_mu
    e_e, e_nu_mu = 0.35 * M_MU, 0.65 * M_MU
    o['pion_decay'] = {'E_nubar_MeV': e_nu_pi, 'T_mu_MeV': t_mu}
    o['muon_decay'] = {'E_e_mean_MeV': e_e, 'E_neutrinos_MeV': e_nu_mu}
    o['lost_to_neutrinos_per_muon_MeV'] = e_nu_pi + e_nu_mu
    o['recoverable_decay_energy_per_muon_MeV'] = e_e + t_mu
    o['nn_to_pi_threshold_lab_MeV'] = 2 * M_PI + M_PI**2 / (2 * M_N)
    rec = e_e + t_mu
    # break-even muon cost (energy invested per muon) at measured sticking
    be = {}
    for X, tag in ((150, 'record'), (200, 'sticking_cap')):
        for ef, ftag in ((E_F, 'dt'), (E_F + E_LI, 'dt+Li6')):
            out_MeV = X * ef + rec
            be[f'{tag}_{ftag}'] = {
                'scientific_GeV': out_MeV / 1000,
                'beam_GeV_at_acc0.4_th0.4': 0.16 * out_MeV / 1000,
                'beam_GeV_at_acc0.18_th0.4': 0.072 * out_MeV / 1000}
    o['breakeven_cost_per_muon'] = be
    # routes: energy invested per stopped mu- (sources in Muon_Economy.md §7)
    routes = {
        'deuteron_beam_W_target_sim (Kelly 2021)': 4.70,
        'literature_estimate (Jandel 1989)': 5.5,
        'stated_theoretical_limit (Froelich c.1989)': 2.0,
        'e_beam_pair_production_sim (Rao et al.)': 10.0 * 6.2e8 / 4000,
        'rest_energy_floor_pion_route': M_PI / 1000,
        'rest_energy_floor_pair_route': 2 * M_MU / 1000,
    }
    ref = be['record_dt']['scientific_GeV']
    o['routes_GeV_per_muon'] = {k: {'GeV': v, 'ratio_to_scientific_breakeven_X150': v / ref}
                                for k, v in routes.items()}
    json.dump(o, open('data/muon_production.json', 'w'), indent=1)
    print(json.dumps(o, indent=1))

if __name__ == '__main__':
    main()
