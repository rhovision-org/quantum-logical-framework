import QLF_RulerClock
import QLF_ClausiusFromCounting
import Mathlib

/-!
# QLF_EntanglementMetric — the metric's variation from the density of shared pairs

`QLF_MetricSinglet` proves the flat metric *is* the singlet, `Σ η_ab σ_a ⊗ σ_b = 4|s⟩⟨s|`: the
metric's form at a point is the shared pair. In the lattice gravity modules the perturbation `h`
that varies from site to site was a free input. Jim: *"If the system is quantum logical, how can
anything but entanglement have any effect?"* (proved: bodies with no shared pair share only
constants, `QLF_SharedReality.endpoints_share_only_constants`). So `h` must be a function of the
entanglement. This module builds it from the local density `n` of shared pairs, relative to the
vacuum density `n₀`.

* **The entanglement metric** (`entMetric`): static, isotropic, clock and ruler equal (`γ = 1`,
  `QLF_RulerClock`), `h_tt = h_xx = −(n − n₀)/n₀`. Where pairs are denser than the vacuum, clocks
  run fast and the cross-section area element `1 − ½h_⊥` grows as `n/n₀`.
* **Its horizon focusing is the entanglement deficit** (`focusing_entMetric`): for every cell horizon,
  `focusing = −k_t² ∇²n / n₀`, with `∇²` the forward-stencil Laplacian.
* **Bits crossing = entanglement deficit** (`bits_eq_deficit`): with one bit per vacuum pair per unit
  area, `η = n₀ log 2`, the area premise of `QLF_ClausiusFromCounting.CellCount` is exactly
  `m = −k_t² ∇²n`: the closures crossing a cell horizon are the local deficit of shared pairs.
* **Mass density is the entanglement deficit** (`mass_is_deficit`): the entanglement metric solves
  the lattice field equations (`G_ab = κ T_ab`, `κ = 1`, `Λ = 0`) with dust density `ρ = −∇²n / n₀`.

**Scope.** Linearized (`|n − n₀| ≪ n₀`), static, isotropic. The metric is *defined* from the pair
density; that this is the right definition is the reading "only entanglement has an effect", with
the isotropic, `γ = 1` form forced by `QLF_RulerClock` once `h` is static and isotropic. The
Unruh-temperature premise of `CellCount` is untouched. No axioms.
-/

namespace QLF.EntanglementMetric

open QLF.NullTensor QLF.Bianchi QLF.LatticeDivergence QLF.LatticeRaychaudhuri QLF.RulerClock

/-- The clock/ruler potential of a pair density `n` against the vacuum density `n₀`. -/
noncomputable def entPotential (n₀ : ℝ) (n : Site → ℝ) : Site → ℝ := fun q => -(n q - n₀) / (2 * n₀)

/-- **The entanglement metric**: `h_tt = h_xx = h_yy = h_zz = −(n − n₀)/n₀`. -/
noncomputable def entMetric (n₀ : ℝ) (n : Site → ℝ) : TensorField Site :=
  isoPert (entPotential n₀ n)

theorem lap_entPotential (n₀ : ℝ) (n : Site → ℝ) (p : Site) :
    lap (entPotential n₀ n) p = -(lap n p) / (2 * n₀) := by
  simp only [lap, D, entPotential]; ring

set_option maxHeartbeats 4000000 in
/-- The linearized Ricci tensor of `isoPert Φ` contracted with any vector. -/
theorem contract_ricci_isoPert (Φ : Site → ℝ) (hs : ∀ q, Φ (q + step 0) = Φ q) (p : Site)
    (k : Form) :
    contract (linRicci (isoPert Φ) p) k = lap Φ p * (k.t ^ 2 + k.x ^ 2 + k.y ^ 2 + k.z ^ 2) := by
  have h0 : ∀ a b, D 0 (hc (isoPert Φ) a b) = 0 := D0_zero (isoPert_isotropic Φ hs)
  have ht : D 0 (htr (isoPert Φ)) = 0 := D0_tr (isoPert_isotropic Φ hs)
  have htr' : htr (isoPert Φ) = fun q => -4 * Φ q := by
    funext q; simp [htr, Fin.sum_univ_four, isoPert]; ring
  have hs' : ∀ q (i : Fin 4), Φ (q + step 0 + step i) = Φ (q + step i) := by
    intro q i; rw [site_swap, hs]
  have hcv : ∀ a b, hc (isoPert Φ) a b = fun q => if a = b then 2 * Φ q else 0 := by
    intro a b; funext q; fin_cases a <;> fin_cases b <;> simp [isoPert, hc, LatticeDivergence.cmp]
  simp only [contract, linRicci, ricC, Fin.sum_univ_four, h0, ht, D_zero_fn, htr', hcv, lap]
  simp [D, etaL, hs, hs']
  ring_nf

/-- The nine probes are null: `k_x² + k_y² + k_z² = k_t²`. -/
theorem probe_null (P : Probe) :
    P.frame.k.x ^ 2 + P.frame.k.y ^ 2 + P.frame.k.z ^ 2 = P.frame.k.t ^ 2 := by
  cases P <;> norm_num [Probe.frame, kxP, kxM, kyP, kyM, kzP, kzM, kxy, kxz, kyz]

/-- **The horizon focusing of the entanglement metric is the entanglement deficit.** -/
theorem focusing_entMetric (n₀ : ℝ) (n : Site → ℝ) (hs : ∀ q, n (q + step 0) = n q)
    (P : Probe) (p : Site) :
    horizonFocusing P (entMetric n₀ n) p = -(P.frame.k.t ^ 2) * lap n p / n₀ := by
  have hsΦ : ∀ q, entPotential n₀ n (q + step 0) = entPotential n₀ n q := by
    intro q; simp [entPotential, hs]
  rw [horizon_raychaudhuri, ricKK, entMetric, contract_ricci_isoPert _ hsΦ, lap_entPotential]
  have hn := probe_null P
  by_cases h0 : n₀ = 0
  · simp [h0]
  have : P.frame.k.t ^ 2 + P.frame.k.x ^ 2 + P.frame.k.y ^ 2 + P.frame.k.z ^ 2
      = 2 * P.frame.k.t ^ 2 := by linarith
  rw [this]
  field_simp

/-- **Bits crossing a cell horizon are the local entanglement deficit.** With one bit per vacuum
    pair per unit area (`η = n₀ log 2`), the area premise of `CellCount` holds exactly when the
    number of crossing closures is `−k_t² ∇²n`. -/
theorem bits_eq_deficit (n₀ : ℝ) (hn₀ : n₀ ≠ 0) (n : Site → ℝ) (hs : ∀ q, n (q + step 0) = n q)
    (P : Probe) (p : Site) (m : ℕ) :
    (m : ℝ) * Real.log 2 = (n₀ * Real.log 2) * horizonFocusing P (entMetric n₀ n) p ↔
      (m : ℝ) = -(P.frame.k.t ^ 2) * lap n p := by
  rw [focusing_entMetric n₀ n hs]
  have hl : Real.log 2 ≠ 0 := (Real.log_pos one_lt_two).ne'
  constructor
  · intro h
    have : (m : ℝ) * Real.log 2 = (-(P.frame.k.t ^ 2) * lap n p) * Real.log 2 := by
      rw [h]; field_simp
    exact mul_right_cancel₀ hl this
  · intro h
    rw [h]; field_simp

/-- **Mass density is the entanglement deficit.** The entanglement metric solves the lattice field
    equations with `κ = 1`, `Λ = 0` and dust density `ρ = −∇²n / n₀`. -/
theorem mass_is_deficit (n₀ : ℝ) (n : Site → ℝ) (hs : ∀ q, n (q + step 0) = n q) :
    FieldEqs (entMetric n₀ n) 1 0 (fun q => -(lap n q) / n₀) := by
  have hsΦ : ∀ q, entPotential n₀ n (q + step 0) = entPotential n₀ n q := by
    intro q; simp [entPotential, hs]
  have h := fieldEqs_satisfiable (entPotential n₀ n) hsΦ
  have e : (fun q => 2 * lap (entPotential n₀ n) q) = fun q => -(lap n q) / n₀ := by
    funext q
    rw [lap_entPotential]
    by_cases h0 : n₀ = 0
    · simp [h0]
    field_simp
  rw [e] at h
  exact h

end QLF.EntanglementMetric
