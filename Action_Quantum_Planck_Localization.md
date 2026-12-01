# The action quantum is universal; Planck localization is not

Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and opposite quantum logical action with zero free energy, the principle of QLF. This document answers part of [issue #369](https://github.com/rhovision-org/quantum-logical-framework/issues/369). The Lean module is [`lean/QLF_ActionLocalization.lean`](lean/QLF_ActionLocalization.lean), with no axioms.

## 0. The result in one paragraph

Two things are often run together: the quantum of action `ħ`, and structure at the Planck length `ℓ_P`. On QLF's existing readings they separate. Every closure carries one quantum of action whatever its depth, and no temperature enters (A1); that identity holds for any physical length of a logical step, so it does not fix a Planck tick (A6). Squeezing a closure into a region of radius `r` costs energy at least `ħc/r` (A2), so a Planck-localized closure costs about the Planck energy. A closed context with less energy than that cannot form one (A3), and coherence puts the tightest localization at `√2` Planck lengths (A4). Energy accounting then bounds how much of space such structures can fill: at most the fraction `ρ/ρ_P`, which is `10⁻⁹⁴` for water and `10⁻¹²³` for the cosmic mean (A7). In a thermal bath the Boltzmann factor makes the *expected* number of Planck-localized events negligible at ordinary temperatures (A5). Temperatures can be compared without Planck units at all (A8).

The larger aim of [#369](https://github.com/rhovision-org/quantum-logical-framework/issues/369), that space need not have Planck-scale geometric structure, is not proved here; §6 lists the gates.

## 1. Units and readings

Planck units throughout (`ħ = c = G = k_B = 1`), so `E_P = ℓ_P = t_P = T_P = 1`. Planck units are a normalization; using them does not by itself assert a physical lattice. Two readings come from [`lean/QLF_QuantumBlackHole.lean`](lean/QLF_QuantumBlackHole.lean) and are used as they stand:

- a closure of depth `R` has energy `mass_from_depth R = 1/R`;
- a mass `μ` has Compton radius `compton_radius μ = 1/μ`, the radius it is localized within.

Both are bridges (energy as inverse depth, localization as Compton radius). This document builds on them and does not derive them from the walk.

**Logical step and physical time.** The ChatGPT text in the issue says each *twist step* carries `ħ`. In QLF the quantum belongs to the **closure**: a depth-`R` closure has energy `1/R` over `R` steps, so action `1`. "Stretching over a longer period" means a deeper closure. Whether a logical step lasts a fixed physical interval is a separate question. [`Planck_Scale.md`](Planck_Scale.md) reads it as one Planck tick; A6 shows the action identity holds for *any* tick length `τ` (energy `1/(Rτ)`, duration `Rτ`), so the action quantum does not force that reading. The fixed Planck tick is a reading, not a consequence of `ħ`.

**Phase time and period.** With `ħ = 1`, energy `1/R` is an angular frequency, so `R` is the phase time `1/ω`. A full cycle is `2πR`, with action `2π` (that is, `h`). The identity `closureAction R = 1` is this bridge identity in phase units. It is not a derivation that every physical closure, including composite or winding ones, carries exactly `ħ`.

## 2. What is proved

| | Statement (Planck units) | Lean | Kind |
|---|---|---|---|
| A1 | `closureAction R = mass_from_depth R · R = 1` for every depth `R ≠ 0`; a lighter closure has a longer period and the same action; no temperature appears | `closureAction_eq_one`, `lighter_closure_longer_period`, `closureAction_temperature_free` | Bridge identity, one line from `mass_depth_product`. Temperature-freedom is true by construction (bookkeeping) |
| A2 | Localized within `r` ⟺ energy `≥ 1/r`; localized within one Planck length ⟹ energy `≥ E_P` | `localized_iff_energy`, `planck_localization_needs_planck_energy` | Proved; algebra on the Compton reading |
| A3 | In a context of total energy `B`, any closure with `μ ≤ B` is not localized within `r` when `B < 1/r` | `budget_forbids_localization` | Proved |
| A4 | A coherent closure (its horizon inside its Compton extent) localized within `r` has `r² > 2`; for every `r` with `r² > 2` the inequalities have a real solution `μ = 1/r` | `coherent_localization_floor`, `coherent_localization_exists` | Proved; reuses `planck_length_floor`, `coherent_iff_subplanck`. The existence half is algebraic: no ZFA history with that mass is constructed |
| A5a | A closure localized within `r` has Boltzmann factor `exp(−E/T) ≤ exp(−1/(rT))` | `boltzmann_localized_le` | Proved, given the Boltzmann weight |
| A5b | For `N > 1` tries, each with probability at most `e^{−1/T}`: `N·e^{−1/T} < 1 ⟺ T < 1/ln N` | `expected_count_lt_one_iff` | Proved, given the Boltzmann weight. An expected count, not absence; by the union bound it also bounds the probability that any event occurs |
| A5c | With `N = 10²⁴⁶` tries: `T < 1/2214` ⟹ expected count `< 1`; room temperature satisfies it | `log_cosmic_le`, `cosmic_count_lt_one`, `room_temperature_count_lt_one` | Proved; `N` is an illustrative numerical input (§3), not a derived bound |
| A6 | For any tick length `τ ≠ 0`: `(1/(Rτ))·(Rτ) = 1` | `action_does_not_fix_tick` | Proved; shows the action quantum leaves the physical tick free |
| A7a | `N` structures each costing `≥ e₀`, with additive energies totalling `≤ E`, number `≤ E/e₀` | `planck_structure_count_bounded` | Proved |
| A7b | In `V` Planck volumes at energy density `ρ`, Planck-localized structures occupy a fraction `N/V ≤ ρ`; if `ρ < 1`, then `N < V` | `planck_occupation_fraction_bounded`, `subplanck_density_excludes_full_occupation` | Proved, given additive energy accounting |
| A8 | Two ensembles on the same `K`-letter census: `T/T_W = ε/ε_W` | `relative_census_temperature` | Proved; reuses `censusTemperature` from [`QLF_CensusTemperature`](lean/QLF_CensusTemperature.lean) |

A1 to A3 are short. Their use is to state the separation exactly, on the readings QLF already has, so later work can cite one place. A4 adds something the textbook statement lacks: localization is bounded below by coherence as well as by energy, and the two bounds meet at the Compton–Schwarzschild self-dual point. A7 is the macroscopic statement: whatever the substrate's logical step is, ordinary matter cannot be a space-filling array of independently energetic Planck-localized structures.

## 3. Numbers, checked

Computed from CODATA 2018 `ħ`, `c`, `G`, `k_B` (the issue's values were checked, not taken on trust).

| Quantity | Value |
|---|---|
| `E_P = √(ħc⁵/G) = ħc/ℓ_P` | 1.2209 × 10¹⁹ GeV |
| `ℓ_P` | 1.6163 × 10⁻³⁵ m |
| `T_P = E_P/k_B` | 1.4168 × 10³² K |
| `ρ_P = c⁵/(ħG²)` | 5.155 × 10⁹⁶ kg/m³ |
| `E_P/(k_B · 300 K)` | 4.72 × 10²⁹ (with the reduced Planck energy, 9.4 × 10²⁸) |
| Boltzmann factor at 300 K | `exp(−4.72 × 10²⁹)` = 10^(−2.05 × 10²⁹) |
| Illustrative opportunity count: Planck volumes × Planck times in the observable universe's history | ≈ 7 × 10²⁴⁵ (13.8 Gyr × today's comoving volume; generous, since the volume was smaller earlier). An estimate in Planck units, not a claim that physical Planck cells exist |
| Temperature at which `10²⁴⁶` tries expect one event | `T_P / (246 ln 10) = T_P/566 ≈ 2.5 × 10²⁹ K` (Lean proves the looser `T_P/2214`) |
| Compton radius and phase time at `k_B · 300 K` | 7.6 µm and 2.5 × 10⁻¹⁴ s |

**Occupation bound `η_P ≤ ρ/ρ_P` (A7).**

| Matter | `ρ` (kg/m³) | Largest fraction of Planck cells |
|---|---|---|
| Cosmic mean (critical density, `H₀ = 67.4`) | 8.5 × 10⁻²⁷ | 1.7 × 10⁻¹²³ |
| Water | 1000 | 1.9 × 10⁻⁹⁴ |
| Nuclear matter | 2.3 × 10¹⁷ | 4.5 × 10⁻⁸⁰ |
| Planck density | 5.2 × 10⁹⁶ | 1 |

Even nuclear matter is about 80 orders of magnitude too dilute to be made of space-filling, independently energetic Planck structures. This is stronger than the thermal argument, and it needs no temperature: it rests only on additive energy accounting and A2.

## 4. Principle, exception, status

Recorded in the form of [`Principle_Ladder.md`](Principle_Ladder.md), and as candidate **C41** in [`Principles.md`](Principles.md) §C.

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| C41 Action is universal, localization is priced | Every closure carries one quantum of action at every depth and temperature, for any physical length of a step; confining it within `r` costs energy `≥ 1/r`, coherence forbids `r ≤ √2`, and Planck-localized structures fill at most `ρ/ρ_P` of space | A1–A8 above, [`QLF_ActionLocalization`](lean/QLF_ActionLocalization.lean) | Rests on the readings energy = 1/depth and Compton localization, on additive energy accounting (A7), and on a borrowed Boltzmann weight (A5). At the self-dual point a localized closure is at its own horizon (`planck_self_dual`) and counting one excitation is not the right count. Otherwise `unknown` | Proved, given the readings; candidate (no empirical comparator) |

No empirical agreement is claimed, so this is not promoted under [`Framing.md`](Framing.md) §2a.

## 5. Relation to the registered dispersion prediction

[`Planck_Dispersion_Prediction.md`](Planck_Dispersion_Prediction.md) registers `v_g/c = 1 − (1 − Σnᵢ⁴)/4 · (E/E_P)² + …` from the Dirac walk, with "step = Planck time" listed as one of its bridges. Nothing here changes that prediction. A6 makes explicit that this bridge is a reading: if a logical step does not have a fixed physical length, the walk's spacing, direction and momentum need their own justification. Two outcomes would be informative: the same correction arising from logical realization without a background lattice (which would strengthen it), or the correction proving specific to one geometric rendering (which would call for a new prediction, with the registered one kept as registered).

## 6. What is open

The gates below are tracked in [#369](https://github.com/rhovision-org/quantum-logical-framework/issues/369).

1. **Reachability (A4).** Construct a ZFA history realizing a coherent localized closure, using [`lean/QLF_ReachableEvent.lean`](lean/QLF_ReachableEvent.lean). An algebraically allowed mass is not a reachable event ([`Law_Of_Exceptions.md`](Law_Of_Exceptions.md)).
2. **The Boltzmann weight from the census (A5).** [`lean/QLF_CensusTemperature.lean`](lean/QLF_CensusTemperature.lean) L5 has a per-step weight `e^{−ε/T}`. Deriving the suppression of a localized closure from it, counting closures of excursion at most `r` with their multiplicity, would replace the borrowed weight (`planck_census_tail_bound`).
3. **The opportunity count (A5c).** Replace the Planck 4-cell estimate with a bound derived from causal history and closure capacity, so the argument does not assume the cells it is meant to question.
4. **Logical scale freedom (G3).** Beyond A6: show logical depth does not fix geometric extent (`logical_discreteness_does_not_fix_metric`).
5. **Macroscopic rendering (G4).** Derive geometry from relational closures without spatial pixels (`macroscopic_metric_without_planck_grid`, `logical_refinement_invariant_rendering`).
6. **Reconciliation (G5).** Bring [`Planck_Scale.md`](Planck_Scale.md) (its "one Planck length and one Planck tick per event"), [`SpaceTime.md`](SpaceTime.md), [`Holographic.md`](Holographic.md), [`VacuumEnergy.md`](VacuumEnergy.md), [`Cosmological_Constant.md`](Cosmological_Constant.md) and §5 into line with whatever G3–G4 establish.
7. **The readings.** Energy = 1/depth and Compton localization are bridges; the walk's own dispersion is the natural place to derive the localization cost.

Related: [`Planck_Scale.md`](Planck_Scale.md), [`Per_Qubit_Mass_Quantum.md`](Per_Qubit_Mass_Quantum.md), [`Theory_Of_Everything.md`](Theory_Of_Everything.md).
