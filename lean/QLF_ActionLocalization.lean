import QLF_PlanckScale
import QLF_CensusTemperature

/-!
# QLF_ActionLocalization — the action quantum is universal; Planck localization is not

Issue [#369](https://github.com/rhovision-org/quantum-logical-framework/issues/369); prose in
[`Action_Quantum_Planck_Localization.md`](../Action_Quantum_Planck_Localization.md).

Two statements that are often run together are separated here. Planck units throughout
(`ħ = c = G = k_B = 1`), so an energy, a mass, an inverse length and a temperature share one scale and
`E_P = ℓ_P = T_P = 1`. The readings used are the existing ones of
[`QLF_QuantumBlackHole`](QLF_QuantumBlackHole.lean): a closure of depth `R` has mass
`mass_from_depth R = 1/R`, and a mass `μ` has Compton radius `compton_radius μ = 1/μ`.

* **A1 · The action quantum belongs to the closure and has no temperature.** `closureAction R = 1`
  for every depth (`closureAction_eq_one`). A lighter closure is a longer one
  (`lighter_closure_longer_period`) carrying the same action. No temperature enters the definition,
  so none can change it (`closureAction_temperature_free`, bookkeeping by construction).
* **A2 · Localization costs energy.** A closure is localized within radius `r` iff its energy is at
  least `1/r` (`localized_iff_energy`); Planck localization (`r ≤ 1`) needs at least the Planck energy
  (`planck_localization_needs_planck_energy`).
* **A3 · Closed contexts: an energy budget below `1/r` forbids it outright** (`budget_forbids_localization`).
* **A4 · Coherence pins the tightest localization.** With `QLF_PlanckScale.planck_length_floor`, a
  coherent localized closure needs `r > √2` (`coherent_localization_floor`), and for every `r > √2` the
  inequalities have a real solution (`coherent_localization_exists`). That is algebraic: no ZFA history
  with that mass is constructed.
* **A5 · Thermal baths: suppression of the expected count.** Any closure localized within `r` has
  Boltzmann factor at most `exp(−1/(rT))` (`boltzmann_localized_le`). Over `N > 1` tries, each with
  probability at most that factor, the expected count is below one iff `T < 1/log N`
  (`expected_count_lt_one_iff`); an expected count below one is not absence. With `N = 10²⁴⁶` (an
  illustrative estimate in Planck 4-cells, not a derived bound) any `T < 1/2214` suffices
  (`cosmic_count_lt_one`), room temperature included (`room_temperature_count_lt_one`).
* **A6 · The action quantum leaves the tick free.** The action identity holds for any physical length
  of a logical step (`action_does_not_fix_tick`).
* **A7 · Macroscopic exclusion.** With additive energies, `N` structures costing `≥ e₀` number at most
  `E/e₀` (`planck_structure_count_bounded`); Planck-localized structures fill at most a fraction `ρ` of
  the Planck cells (`planck_occupation_fraction_bounded`), so below the Planck density they cannot fill
  space (`subplanck_density_excludes_full_occupation`).
* **A8 · Relative thermometry.** On one census, `T/T_W = ε/ε_W` (`relative_census_temperature`).

**Status.** All proved, no axioms. A1–A3 are short algebra on the existing readings, and the doc says
so. What is *not* derived here: the Boltzmann weight itself (borrowed from equilibrium
thermodynamics; `QLF_CensusTemperature` L5 has a per-step one), the readings `energy = 1/depth` and
Compton localization (existing bridges), and horizon physics at the Planck point itself.
-/

namespace QLF.ActionLocalization

open QLF QLF.PlanckScale

/-! ### A1 · The action quantum -/

/-- The action of a closure of depth `R`: its energy (`mass_from_depth R`) times its period (`R` ticks). -/
noncomputable def closureAction (R : ℝ) : ℝ := mass_from_depth R * R

/-- **One quantum of action per closure, at every depth.** -/
theorem closureAction_eq_one (R : ℝ) (h : R ≠ 0) : closureAction R = 1 :=
  mass_depth_product R h

/-- **No temperature enters.** The action of a closure is the same at every bath temperature, because
    it is defined without one. Bookkeeping by construction; recorded so the doc can cite it. -/
theorem closureAction_temperature_free (R : ℝ) (T₁ T₂ : ℝ) :
    (fun _ : ℝ => closureAction R) T₁ = (fun _ : ℝ => closureAction R) T₂ := rfl

/-- **Low energy stretches the closure, not the quantum.** Of two closures, the lighter one has the
    longer period, and both carry action `1`. -/
theorem lighter_closure_longer_period (R₁ R₂ : ℝ) (h0 : 0 < R₁) (h12 : R₁ < R₂) :
    mass_from_depth R₂ < mass_from_depth R₁ ∧ closureAction R₁ = 1 ∧ closureAction R₂ = 1 :=
  ⟨lighter_is_deeper R₁ R₂ h0 h12, closureAction_eq_one R₁ (ne_of_gt h0),
    closureAction_eq_one R₂ (by linarith)⟩

/-! ### A2 · Localization costs energy -/

/-- **Localized within `r` iff energy at least `1/r`** (the confinement relation `E ≳ ħc/R`). -/
theorem localized_iff_energy (μ r : ℝ) (hμ : 0 < μ) (hr : 0 < r) :
    compton_radius μ ≤ r ↔ 1 / r ≤ μ := by
  unfold compton_radius
  rw [div_le_iff₀ hμ, div_le_iff₀ hr, mul_comm]

/-- **Planck localization needs the Planck energy.** -/
theorem planck_localization_needs_planck_energy (μ : ℝ) (hμ : 0 < μ)
    (hloc : compton_radius μ ≤ 1) : 1 ≤ μ := by
  have := (localized_iff_energy μ 1 hμ one_pos).mp hloc
  simpa using this

/-! ### A3 · Closed contexts -/

/-- **Energy budget no-go.** In a context whose total energy is `B`, a closure of energy `μ ≤ B` is not
    localized within `r` when `B < 1/r`. -/
theorem budget_forbids_localization (μ B r : ℝ) (hμ : 0 < μ) (hr : 0 < r)
    (hμB : μ ≤ B) (hB : B < 1 / r) : r < compton_radius μ := by
  by_contra h
  have := (localized_iff_energy μ r hμ hr).mp (not_lt.mp h)
  linarith

/-! ### A4 · Coherence pins the tightest localization -/

/-- **No coherent closure localizes within `√2`.** A coherent closure (horizon inside its Compton
    extent) localized within `r` has `2 < r²`. Reuses `planck_length_floor`. -/
theorem coherent_localization_floor (μ r : ℝ) (hμ : 0 < μ)
    (hcoh : schwarzschild_radius μ < compton_radius μ) (hloc : compton_radius μ ≤ r) :
    2 < r ^ 2 := by
  have hf := planck_length_floor μ hμ hcoh
  have hc : 0 < compton_radius μ := by unfold compton_radius; positivity
  nlinarith [hf, hc, hloc]

/-- **Above the floor the inequalities are satisfiable**: `μ = 1/r` is coherent and localized within `r`.
    A real-valued solution only; it does not construct a ZFA history with that mass. -/
theorem coherent_localization_exists (r : ℝ) (hr : 0 < r) (h2 : 2 < r ^ 2) :
    ∃ μ : ℝ, 0 < μ ∧ schwarzschild_radius μ < compton_radius μ ∧ compton_radius μ ≤ r := by
  refine ⟨1 / r, by positivity, ?_, ?_⟩
  · have hμ : (0 : ℝ) < 1 / r := by positivity
    rw [coherent_iff_subplanck (1 / r) hμ]
    rw [div_pow, one_pow, div_lt_div_iff₀ (by positivity) (by norm_num)]
    linarith
  · unfold compton_radius
    rw [one_div_one_div]

/-! ### A5 · Thermal suppression -/

/-- **Boltzmann bound for a localized closure.** Energy at least `1/r` ⟹ factor at most `exp(−1/(rT))`. -/
theorem boltzmann_localized_le (E T r : ℝ) (hT : 0 < T) (hE : 1 / r ≤ E) :
    Real.exp (-(E / T)) ≤ Real.exp (-(1 / (r * T))) := by
  apply Real.exp_le_exp.mpr
  have h1 : 1 / (r * T) = (1 / r) / T := by rw [div_div]
  rw [h1, neg_le_neg_iff]
  exact div_le_div_of_nonneg_right hE hT.le

/-- **Expected count below one iff the bath is below `1/log N`.** For `N > 1` independent tries at a
    Planck-energy cost (`E = 1`), `N · exp(−1/T) < 1 ↔ T < 1/log N`. -/
theorem expected_count_lt_one_iff (N T : ℝ) (hN : 1 < N) (hT : 0 < T) :
    N * Real.exp (-(1 / T)) < 1 ↔ T < 1 / Real.log N := by
  have hN0 : 0 < N := by linarith
  have hlog : 0 < Real.log N := Real.log_pos hN
  have e : N * Real.exp (-(1 / T)) = Real.exp (Real.log N - 1 / T) := by
    rw [sub_eq_add_neg, Real.exp_add, Real.exp_log hN0]
  rw [e, Real.exp_lt_one_iff, sub_neg, lt_one_div hlog hT]

/-- `log 10²⁴⁶ ≤ 2214`, from `log x ≤ x − 1`. Loose; the true value is `566.4`. -/
theorem log_cosmic_le : Real.log ((10 : ℝ) ^ 246) ≤ 2214 := by
  have h10 : Real.log 10 ≤ 9 := by
    have := Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 10)
    linarith
  rw [Real.log_pow]
  push_cast
  linarith

/-- **Expected count below one in `10²⁴⁶` tries whenever `T < T_P/2214`.** -/
theorem cosmic_count_lt_one (T : ℝ) (hT : 0 < T) (hlow : T < 1 / 2214) :
    (10 : ℝ) ^ 246 * Real.exp (-(1 / T)) < 1 := by
  have hN : (1 : ℝ) < 10 ^ 246 := by norm_num
  rw [expected_count_lt_one_iff _ _ hN hT]
  have hlog : 0 < Real.log ((10 : ℝ) ^ 246) := Real.log_pos hN
  calc T < 1 / 2214 := hlow
    _ ≤ 1 / Real.log ((10 : ℝ) ^ 246) :=
        one_div_le_one_div_of_le hlog log_cosmic_le

/-- **Room temperature.** `T = 1/(4.7·10²⁹)` in Planck units (300 K is `1/(4.72·10²⁹)`, colder still):
    the expected number of Planck-localized thermal events in `10²⁴⁶` tries is below one. -/
theorem room_temperature_count_lt_one :
    (10 : ℝ) ^ 246 * Real.exp (-(1 / (1 / (4.7e29 : ℝ)))) < 1 :=
  cosmic_count_lt_one _ (by norm_num) (by norm_num)

/-! ### A6 · The action quantum does not fix the physical tick -/

/-- **The action identity holds for every tick length.** If one logical step is rendered as a physical
    interval `τ > 0`, a depth-`R` closure lasts `R·τ` and carries energy `1/(R·τ)`; its action is `1`
    whatever `τ` is. So the action quantum does not determine how long a step physically lasts: a
    fixed Planck tick is a further reading, not a consequence of `ħ`. -/
theorem action_does_not_fix_tick (R τ : ℝ) (hR : R ≠ 0) (hτ : τ ≠ 0) :
    (1 / (R * τ)) * (R * τ) = 1 := by
  have h : R * τ ≠ 0 := mul_ne_zero hR hτ
  field_simp

/-! ### A7 · Macroscopic exclusion by energy accounting -/

/-- **Count bound.** `N` structures each costing at least `e₀ > 0`, with additive energies summing to at
    most `E`, number at most `E/e₀`. For Planck-localized structures `e₀ = 1` (A2). -/
theorem planck_structure_count_bounded (N : ℕ) (e : Fin N → ℝ) (e₀ E : ℝ) (he₀ : 0 < e₀)
    (hmin : ∀ i, e₀ ≤ e i) (hsum : ∑ i, e i ≤ E) : (N : ℝ) ≤ E / e₀ := by
  have h1 : (Finset.univ : Finset (Fin N)).card • e₀ ≤ ∑ i, e i :=
    Finset.card_nsmul_le_sum _ _ _ (fun i _ => hmin i)
  rw [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h1
  rw [le_div_iff₀ he₀]
  linarith

/-- **Occupation bound.** In a region of `V > 0` Planck volumes with energy density `ρ` (Planck units),
    `N ≤ ρ V` Planck-localized structures (from the count bound with `E = ρ V`) occupy a fraction
    `N / V ≤ ρ` of the cells: `η_P ≤ ρ/ρ_P` in physical units. -/
theorem planck_occupation_fraction_bounded (N V ρ : ℝ) (hV : 0 < V) (hN : N ≤ ρ * V) :
    N / V ≤ ρ := by
  rw [div_le_iff₀ hV]; linarith

/-- **Sub-Planck density excludes full occupation.** If `ρ < 1` (below the Planck density), fewer
    structures than cells: space cannot be filled with independently energetic Planck-localized
    structures. Water is `ρ ≈ 10⁻⁹⁴`, nuclear matter `≈ 10⁻⁸⁰`, the cosmic mean `≈ 10⁻¹²³`. -/
theorem subplanck_density_excludes_full_occupation (N V ρ : ℝ) (hV : 0 < V) (hρ : ρ < 1)
    (hN : N ≤ ρ * V) : N < V := by
  have := planck_occupation_fraction_bounded N V ρ hV hN
  have h2 : N / V < 1 := lt_of_le_of_lt this hρ
  rwa [div_lt_one hV] at h2

/-! ### A8 · Relative thermometry -/

/-- **Relative census temperature.** Two ensembles on the same `K`-letter census have temperatures in
    the ratio of their step energies, `T/T_W = ε/ε_W`, with no Planck unit needed: a reference
    ensemble (water, say) calibrates the scale. -/
theorem relative_census_temperature (K ε ε_W : ℝ) (hK : 1 < K) (hW : ε_W ≠ 0) :
    QLF.CensusTemperature.censusTemperature K ε / QLF.CensusTemperature.censusTemperature K ε_W
      = ε / ε_W := by
  unfold QLF.CensusTemperature.censusTemperature
  have hlog : Real.log K ≠ 0 := ne_of_gt (Real.log_pos hK)
  field_simp

end QLF.ActionLocalization
