"""D5 of data/doubling_registration.md: photon cost of stripping a stuck muon from (alpha mu)+.

Part of the Quantum Logical Framework (QLF), see README.md. Measured inputs only (no fit):
hydrogen 1s threshold photoionization cross-section 6.30e-18 cm^2 (standard; hydrogenic ions scale
as 1/Z^2, and all lengths scale as 1/reduced mass, so cross-sections at the scaled energy scale as
1/mu^2), CODATA mass ratios, D-T fusion energy 17.59 MeV, and from Muon_Economy.md the record 150
fusions per muon, the sticking ceiling 200 and the muon cost 4.70 GeV. Writes data/muon_photostrip.json.
"""
import json, math

RY_EV = 13.605693
SIGMA_H_CM2 = 6.30e-18
ME_MU = 206.7682827
ME_ALPHA = 7294.29954
Z = 2
HC_EV_NM = 1239.84198
EV_J = 1.602176634e-19
E_DT_MEV = 17.59


def main():
    mu_red = ME_MU * ME_ALPHA / (ME_MU + ME_ALPHA)
    binding_ev = RY_EV * Z ** 2 * mu_red
    sigma = SIGMA_H_CM2 / (Z ** 2 * mu_red ** 2)
    lam_nm = HC_EV_NM / binding_ev
    fluence_photons = 1.0 / sigma                      # photons/cm^2 for 1 - 1/e strip probability
    fluence_J = fluence_photons * binding_ev * EV_J    # J/cm^2
    spots = {
        "diffraction (lambda/2)^2": (lam_nm * 1e-7 / 2) ** 2,
        "10 nm x 10 nm": (10e-7) ** 2,
        "1 um x 1 um": (1e-4) ** 2,
    }
    ret_record_ev = 150 * E_DT_MEV * 1e6
    ret_ceiling_ev = 200 * E_DT_MEV * 1e6
    rows = {}
    for name, area in spots.items():
        e_ev = fluence_photons * area * binding_ev
        rows[name] = {"area_cm2": area, "photon_energy_per_strip_eV": e_ev,
                      "ratio_to_ceiling_return": e_ev / ret_ceiling_ev}
    res = {"registration": "data/doubling_registration.md",
           "reduced_mass_me": mu_red, "binding_eV": binding_ev, "threshold_wavelength_nm": lam_nm,
           "sigma_threshold_cm2": sigma, "fluence_photons_per_cm2": fluence_photons,
           "fluence_J_per_cm2": fluence_J,
           "return_per_reactivated_muon_eV": {"record_150": ret_record_ev, "ceiling_200": ret_ceiling_ev},
           "muon_cost_eV": 4.70e9, "spots": rows,
           "kill_condition_met_at_diffraction_limit": rows["diffraction (lambda/2)^2"]["ratio_to_ceiling_return"] > 1}
    json.dump(res, open("data/muon_photostrip.json", "w"), indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
