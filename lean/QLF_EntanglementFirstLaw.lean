import Mathlib

/-!
# QLF_EntanglementFirstLaw — Clausius as the first law of entanglement, and what is still missing

`QLF_ClausiusFromCounting` reduces the cell Clausius law to two counting premises. A review (Gemini,
relayed by Jim, 2026-12-07) made two corrections and proposed a route:

1. Defining temperature as the average frequency per bit makes `heat = T × entropy` an accounting
   identity (`clausius_identity`), not a demonstration of physical temperature. All the physical
   content sits in premise 1 (average frequency = Unruh temperature).
2. Counting maximally entangled pairs (`space_from_entanglement`) fixes entropy, not temperature: a
   maximally mixed reduced state has infinite temperature relative to any energy.
3. Route: the **first law of entanglement**, `δS = Tr(δρ K)` with modular Hamiltonian `K = −log ρ`.
   If `K = β H + c` with `H` the boost energy, then `δS = β δE`, which is Clausius with `T = 1/β`.
   Bisognano–Wichmann supplies `β = 2π/κ_s` for the vacuum restricted to a Rindler wedge.

This module proves the parts that hold for a reduced state diagonal in the closure-energy basis
(commuting case), no axioms:

* **First law of entanglement** (`entanglement_first_law`): for `p` positive and a perturbation `δ`
  with `Σ δ = 0`, the derivative of `S = −Σ p log p` along `δ` is `Σ δᵢ (−log pᵢ)`.
* **Clausius from a Gibbs (modular) form** (`clausius_of_gibbs`): if `−log pᵢ = β Eᵢ + c`, then
  `δS = β δE`.
* **Detailed balance** (`detailed_balance`): the same form gives `pᵢ / pⱼ = e^{−β(Eᵢ − Eⱼ)}`, the
  operational test the review proposed.
* **Correction 2, proved** (`maximally_mixed_no_first_law`): for the maximally mixed state the
  first-law derivative is zero for every perturbation, so no finite temperature relates its entropy to
  any energy change. Counting pairs is not enough; the closure-frequency spectrum must weight them.
* **The cell law** (`cell_clausius_of_modular`): with `β = 2π/κ_s`, `δE = (κ_s/2π) δS`, the form
  `QLF_ClausiusFromCounting` needs.

**Still open (the named premise):** that the reduced state of a cell, cut by its horizon
perspective, has the Gibbs form in the closure energies with `β = 2π/κ_s`, the lattice analogue of
Bisognano–Wichmann (modular flow = boost flow). It is not derived here. Commuting case only.
-/

namespace QLF.EntanglementFirstLaw

open Finset

variable {ι : Type*} [Fintype ι]

/-- Shannon (von Neumann, for a diagonal state) entropy `S = −Σ p log p`. -/
noncomputable def entropy (p : ι → ℝ) : ℝ := -∑ i, p i * Real.log (p i)

/-- **The first law of entanglement** (diagonal case). Along a perturbation that keeps the total
    probability, `dS/dt|₀ = Σ δᵢ (−log pᵢ)` = `Tr(δρ K)` with `K = −log ρ`. -/
theorem entanglement_first_law (p δ : ι → ℝ) (hp : ∀ i, 0 < p i) (hδ : ∑ i, δ i = 0) :
    HasDerivAt (fun t => entropy (fun i => p i + t * δ i)) (∑ i, δ i * (-Real.log (p i))) 0 := by
  have hterm : ∀ i, HasDerivAt (fun t => (p i + t * δ i) * Real.log (p i + t * δ i))
      ((Real.log (p i) + 1) * δ i) 0 := by
    intro i
    have hlin : HasDerivAt (fun t : ℝ => p i + t * δ i) (δ i) 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).mul_const (δ i)).const_add (p i)
    have hne : p i + 0 * δ i ≠ 0 := by simpa using (hp i).ne'
    have h := hlin.mul (hlin.log hne)
    refine h.congr_deriv ?_
    have : p i ≠ 0 := (hp i).ne'
    simp only [zero_mul, add_zero]
    field_simp
  have hsum := (HasDerivAt.sum (u := Finset.univ) fun i _ => hterm i).neg
  have hval : -∑ i, (Real.log (p i) + 1) * δ i = ∑ i, δ i * (-Real.log (p i)) := by
    have : ∑ i, (Real.log (p i) + 1) * δ i = ∑ i, δ i * Real.log (p i) + ∑ i, δ i := by
      rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => by ring
    rw [this, hδ, add_zero, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  refine (hsum.congr_deriv hval).congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => ?_)
  simp [entropy, Finset.sum_apply]

/-- **Clausius from the modular (Gibbs) form.** If `−log pᵢ = β Eᵢ + c`, the first law reads
    `δS = β δE` with `δE = Σ δᵢ Eᵢ`. -/
theorem clausius_of_gibbs (p δ E : ι → ℝ) (β c : ℝ) (hδ : ∑ i, δ i = 0)
    (hgibbs : ∀ i, -Real.log (p i) = β * E i + c) :
    ∑ i, δ i * (-Real.log (p i)) = β * ∑ i, δ i * E i := by
  simp only [hgibbs, mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, hδ, zero_mul, add_zero,
    Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by ring

omit [Fintype ι] in
/-- **Detailed balance** from the Gibbs form: `pᵢ / pⱼ = e^{−β(Eᵢ − Eⱼ)}`. -/
theorem detailed_balance (p E : ι → ℝ) (β c : ℝ) (hp : ∀ i, 0 < p i)
    (hgibbs : ∀ i, -Real.log (p i) = β * E i + c) (i j : ι) :
    p i / p j = Real.exp (-(β * (E i - E j))) := by
  have hi : p i = Real.exp (-(β * E i + c)) := by
    rw [← hgibbs i, neg_neg, Real.exp_log (hp i)]
  have hj : p j = Real.exp (-(β * E j + c)) := by
    rw [← hgibbs j, neg_neg, Real.exp_log (hp j)]
  rw [hi, hj, ← Real.exp_sub]
  congr 1; ring

/-- **Maximally mixed: no first law.** For the uniform state the first-law derivative vanishes for
    every admissible perturbation: its entropy is stationary, so no finite temperature relates it to
    any energy change. -/
theorem maximally_mixed_no_first_law (N : ℝ) (δ : ι → ℝ) (hδ : ∑ i, δ i = 0) :
    ∑ i, δ i * (-Real.log ((fun _ : ι => 1 / N) i)) = 0 := by
  simp only [← Finset.sum_mul, hδ, zero_mul]

/-- **The cell law from the modular form.** With `β = 2π/κ_s`, `δE = (κ_s/2π) δS`. -/
theorem cell_clausius_of_modular (p δ E : ι → ℝ) (κs c : ℝ) (hκ : κs ≠ 0) (hδ : ∑ i, δ i = 0)
    (hgibbs : ∀ i, -Real.log (p i) = (2 * Real.pi / κs) * E i + c) :
    ∑ i, δ i * E i = κs / (2 * Real.pi) * ∑ i, δ i * (-Real.log (p i)) := by
  rw [clausius_of_gibbs p δ E _ c hδ hgibbs]
  have : (2 * Real.pi) ≠ 0 := by positivity
  field_simp

/-! ## The Gibbs shape from counting ways

Of all the reduced states a perspective can hold with a given mean energy, the one realized in the
most ways (largest entropy, possibilism's "every way counts once") is the Gibbs state
(`gibbs_maximizes_entropy`, the Gibbs inequality). So the **shape** of premise 1 follows from
counting: the cell's reduced state, fixed only by its energy, is Gibbs in the closure energies for
some `β`. What counting does not fix is the value of `β`. In boost units (closure energies
`E = κ_s Ω`, `Ω` the boost generator's eigenvalues) the premise is `β_boost = 2π`
(`gibbs_boost_units`): the period of the Euclidean boost angle, the content of Bisognano–Wichmann. -/

/-- **The most-ways state at fixed energy is Gibbs.** If `g` has the Gibbs form and `p` has the same
    total and the same mean energy, then `S(p) ≤ S(g)`. -/
theorem gibbs_maximizes_entropy (p g E : ι → ℝ) (β c : ℝ) (hp : ∀ i, 0 < p i)
    (hg : ∀ i, 0 < g i) (hgibbs : ∀ i, -Real.log (g i) = β * E i + c)
    (hsum : ∑ i, p i = ∑ i, g i) (henergy : ∑ i, p i * E i = ∑ i, g i * E i) :
    entropy p ≤ entropy g := by
  have key : ∀ i, p i * Real.log (g i) - p i * Real.log (p i) ≤ g i - p i := by
    intro i
    have hq : 0 < g i / p i := div_pos (hg i) (hp i)
    have hl := Real.log_le_sub_one_of_pos hq
    rw [Real.log_div (hg i).ne' (hp i).ne'] at hl
    have := mul_le_mul_of_nonneg_left hl (hp i).le
    have e : p i * (g i / p i - 1) = g i - p i := by
      rw [mul_sub, mul_div_cancel₀ _ (hp i).ne', mul_one]
    nlinarith [this, e]
  have hsumk := Finset.sum_le_sum fun i (_ : i ∈ Finset.univ) => key i
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, hsum, sub_self] at hsumk
  have hcross : -∑ i, p i * Real.log (g i) = entropy g := by
    unfold entropy
    have h1 : ∀ i, p i * Real.log (g i) = -(β * (p i * E i) + c * p i) := by
      intro i; have := hgibbs i; linarith [show p i * Real.log (g i) = -(p i * (β * E i + c)) by
        rw [← this]; ring]
    have h2 : ∀ i, g i * Real.log (g i) = -(β * (g i * E i) + c * g i) := by
      intro i; have := hgibbs i; linarith [show g i * Real.log (g i) = -(g i * (β * E i + c)) by
        rw [← this]; ring]
    simp only [h1, h2, Finset.sum_neg_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, neg_neg,
      henergy, hsum]
  unfold entropy at hcross ⊢
  linarith

omit [Fintype ι] in
/-- **Boost units.** Gibbs with weight `2π` in the boost generator `Ω` is Gibbs with `β = 2π/κ_s` in
    the energies `E = κ_s Ω`. -/
theorem gibbs_boost_units (p Ω : ι → ℝ) (κs c : ℝ) (hκ : κs ≠ 0)
    (hboost : ∀ i, -Real.log (p i) = 2 * Real.pi * Ω i + c) :
    ∀ i, -Real.log (p i) = (2 * Real.pi / κs) * (κs * Ω i) + c := by
  intro i; rw [hboost i]; field_simp

end QLF.EntanglementFirstLaw
