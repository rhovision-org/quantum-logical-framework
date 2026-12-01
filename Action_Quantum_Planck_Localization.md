# The action quantum is universal; Planck localization is not

Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and opposite quantum logical action with zero free energy, the principle of QLF. This document answers [issue #369](https://github.com/rhovision-org/quantum-logical-framework/issues/369). The Lean module is [`lean/QLF_ActionLocalization.lean`](lean/QLF_ActionLocalization.lean), with no axioms.

## 0. The result in one paragraph

Two things are often run together: the quantum of action `ħ`, and structure at the Planck length `ℓ_P`. In QLF they separate cleanly. Every closure carries one quantum of action whatever its depth, and no temperature enters (A1). A low-energy closure is a deep one: the same quantum spread over a longer period and a larger region. Squeezing a closure into a region of radius `r` costs energy at least `ħc/r` (A2), so a Planck-localized closure costs about the Planck energy. A closed context with less energy than that cannot form one (A3), coherence puts the tightest localization at `√2` Planck lengths (A4), and in a thermal bath the Boltzmann factor makes it absent over the whole history of the observable universe at any temperature below about `T_P/566` (A5). Room temperature is about `10⁻³⁰ T_P`.

## 1. Units and readings

Planck units throughout (`ħ = c = G = k_B = 1`), so `E_P = ℓ_P = t_P = T_P = 1`. Two readings come from [`lean/QLF_QuantumBlackHole.lean`](lean/QLF_QuantumBlackHole.lean) and are used as they stand:

- a closure of depth `R` has energy `mass_from_depth R = 1/R` and period `R` ticks;
- a mass `μ` has Compton radius `compton_radius μ = 1/μ`, the radius it is localized within.

Both are bridges (energy as inverse depth, localization as Compton radius). This document builds on them and does not derive them from the walk.

**A correction to the wording of the issue.** The ChatGPT text says each *twist step* carries `ħ`. In QLF the step is the Planck tick ([`Planck_Scale.md`](Planck_Scale.md), [`lean/QLF_PlanckScale.lean`](lean/QLF_PlanckScale.lean)) and the energy per step is an input ([`lean/QLF_CensusTemperature.lean`](lean/QLF_CensusTemperature.lean)). The action quantum belongs to the **closure**: depth `R`, energy `1/R`, action `1`. "Stretching over a longer period" means a deeper closure, not a slower step.

## 2. What is proved

| | Statement (Planck units) | Lean | Kind |
|---|---|---|---|
| A1 | `closureAction R = mass_from_depth R · R = 1` for every depth `R ≠ 0`; a lighter closure has a longer period and the same action; no temperature appears | `closureAction_eq_one`, `lighter_closure_longer_period`, `closureAction_temperature_free` | Proved; one line from `mass_depth_product`. Temperature-freedom is true by construction (bookkeeping) |
| A2 | Localized within `r` ⟺ energy `≥ 1/r`; localized within one Planck length ⟹ energy `≥ E_P` | `localized_iff_energy`, `planck_localization_needs_planck_energy` | Proved; algebra on the Compton reading |
| A3 | In a context of total energy `B`, any closure with `μ ≤ B` is not localized within `r` when `B < 1/r` | `budget_forbids_localization` | Proved |
| A4 | A coherent closure (its horizon inside its Compton extent) localized within `r` has `r² > 2`; every `r` with `r² > 2` admits one | `coherent_localization_floor`, `coherent_localization_exists` | Proved; reuses `planck_length_floor`, `coherent_iff_subplanck` |
| A5a | A closure localized within `r` has Boltzmann factor `exp(−E/T) ≤ exp(−1/(rT))` | `boltzmann_localized_le` | Proved, given the Boltzmann weight |
| A5b | For `N > 1` independent tries at cost `E_P`: `N·exp(−1/T) < 1 ⟺ T < 1/ln N` | `expected_count_lt_one_iff` | Proved, given the Boltzmann weight |
| A5c | With `N = 10²⁴⁶` tries: `T < 1/2214` ⟹ expected count `< 1`; room temperature satisfies it | `log_cosmic_le`, `cosmic_count_lt_one`, `room_temperature_count_lt_one` | Proved; `N` is a numerical input (§3) |

A1 to A3 are short. Their use is to state the separation exactly, on the readings QLF already has, so that later work can cite one place. A4 is where QLF adds something the textbook statement lacks: localization is bounded below by coherence as well as by energy, and the two bounds meet at the Compton–Schwarzschild self-dual point.

## 3. Numbers, checked

Computed from CODATA 2018 `ħ`, `c`, `G`, `k_B` (the issue's values were checked, not taken on trust).

| Quantity | Value |
|---|---|
| `E_P = √(ħc⁵/G) = ħc/ℓ_P` | 1.2209 × 10¹⁹ GeV |
| `ℓ_P` | 1.6163 × 10⁻³⁵ m |
| `T_P = E_P/k_B` | 1.4168 × 10³² K |
| `E_P/(k_B · 300 K)` | 4.72 × 10²⁹ (with the reduced Planck energy, 9.4 × 10²⁸) |
| Boltzmann factor at 300 K | `exp(−4.72 × 10²⁹)` = 10^(−2.05 × 10²⁹) |
| Planck 4-cells in the observable universe's history | ≈ 7 × 10²⁴⁵ (13.8 Gyr in Planck times × today's comoving volume in Planck volumes; generous, since the volume was smaller earlier) |
| Temperature at which `10²⁴⁶` tries expect one event | `T_P / (246 ln 10) = T_P/566 ≈ 2.5 × 10²⁹ K` (Lean proves the looser `T_P/2214`) |
| Compton radius and period at `k_B · 300 K` | 7.6 µm and 2.5 × 10⁻¹⁴ s |

So the issue's conclusion holds with margin: room temperature sits about 27 orders of magnitude below the cosmic threshold. Note what the threshold says about the other end: a Planck-localized thermal event becomes expected only within a factor of a few hundred of `T_P`, which is the early-universe regime that [`Planck_Dispersion_Prediction.md`](Planck_Dispersion_Prediction.md) and [`Planck_Scale.md`](Planck_Scale.md) treat.

## 4. Principle, exception, status

Recorded in the form of [`Principle_Ladder.md`](Principle_Ladder.md), and as candidate **C41** in [`Principles.md`](Principles.md) §C.

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| C41 Action is universal, localization is priced | Every closure carries one quantum of action at every depth and temperature; confining it within `r` costs energy `≥ 1/r`, and coherence forbids `r ≤ √2` | A1–A5 above, [`QLF_ActionLocalization`](lean/QLF_ActionLocalization.lean) | The thermal half rests on the Boltzmann weight, which is borrowed, not derived. The coherence floor ignores what happens at the self-dual point itself (`planck_self_dual`): there a localized closure is at its own horizon, and the Boltzmann factor for a single free excitation is not the right count. Otherwise `unknown` | Proved, given the two readings and the Boltzmann weight; candidate (no empirical comparator) |

No empirical agreement is claimed, so this is not promoted under [`Framing.md`](Framing.md) §2a. A comparator would be anything that bounds Planck-localized events in a bath, which no experiment reaches.

## 5. What is open

1. **The Boltzmann weight from the census.** [`lean/QLF_CensusTemperature.lean`](lean/QLF_CensusTemperature.lean) L5 has a per-step weight `e^{−ε/T}` and a census temperature. Deriving the suppression of a *localized* closure from that census, by counting closures of excursion at most `r`, would replace the borrowed weight with a count of ways.
2. **The readings.** `energy = 1/depth` and Compton localization are bridges. The walk's own dispersion ([`Planck_Dispersion_Prediction.md`](Planck_Dispersion_Prediction.md)) is the natural place to derive the localization cost.
3. **At the floor.** Near `r = √2` the closure is near its own horizon ([`lean/QLF_PlanckScale.lean`](lean/QLF_PlanckScale.lean)); a correct count there needs the horizon's entropy, not one excitation's energy.

Related: [`Planck_Scale.md`](Planck_Scale.md), [`Per_Qubit_Mass_Quantum.md`](Per_Qubit_Mass_Quantum.md), [`Planck_Dispersion_Prediction.md`](Planck_Dispersion_Prediction.md), [`Theory_Of_Everything.md`](Theory_Of_Everything.md).
