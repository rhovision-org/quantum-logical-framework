import SpacetimeDynamics
import Mathlib

/-!
# QLF_TwoSidedUncertainty — the uncertainty bound is one-sided

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Write-up:
[`UncertaintyPrinciple.md`](../UncertaintyPrinciple.md) §3b.

The bound `Δx·Δp ≥ ħ/2` limits *prediction*: what a preparation (one boundary, in the past) says about
the outcome of either measurement. Given a second boundary in the future as well, the outcome of a
measurement made in between is *retrodicted*, by the rule of Aharonov, Bergmann and Lebowitz (1964):
weight `Tr(E P ρ P)`, with `ρ` from the past and `E` from the future. This module proves what that
second boundary does. The rule is taken as input (it is Born's rule applied twice), not derived.

## Results (no axioms)

* **Spin-½, exact.** `one_sided_spin_bound`: every state has `Var σz + Var σx ≥ 1`.
  `two_sided_spin_sharp`: between a `z` boundary and an `x` boundary both variances are `0`.
  `average_over_future`: summed over `E` and `1 − E` the unnormalized weights are the one-sided
  ones. For a complete valid future measurement and nonzero total weight, the future boundary
  selects, it does not signal.
* **Count and phase on `N` steps.** `count_sharp_phase_flat`: a definite count has a perfectly flat
  phase. `two_sided_count_phase_sharp`: between a count boundary and a phase boundary only one count
  and only one phase have non-zero weight.
* **Gaussian quadratures** (`ħ = 1`, bound `1/4` on the product of variances). `gaussian_fusion`: the
  two boundaries' variances combine as `ac/(a+c)`. `two_sided_product_lt`: the product is strictly
  below each one-sided product, always. `two_sided_below_bound`: strictly below `1/4` when either
  boundary has the minimum product `1/4` (purity alone is not enough if the quadratures correlate). `two_sided_can_exceed_bound`: **not** below `1/4` in general.
  `symmetric_below_iff` is the exact threshold for equal quadratures, `symmetric_floor` the floor
  `1/4` there, 3 dB below the one-boundary limit `1/2`, and `no_two_sided_floor` shows there is no floor without that symmetry.
  `two_sided_information_gain`: the reduction factor is `exp(−2(Iₓ+Iₚ))`, with `I = ½ log(1 + a/c)`
  the Gaussian mutual information carried by the future record.
* **The census: closure is a future boundary for the count.** `closure_bridge`: over the balanced
  words of length `n` on one axis the mean square net count after `k` steps is `k(n−k)/(n−1)`, for `n ≥ 2` and a nonempty
  closing set (the theorem is the cross-multiplied form);
  `free_walk` gives `k` when the end is left open, and `closure_sharpens_count` is the strict
  inequality for `1 < k`.

The census result concerns the count alone. A joint count–phase statement for the signed census is
open.
-/

namespace QLF.TwoSidedUncertainty

open Matrix Finset

/-! ## 1. Spin-½ -/

/-- Two-boundary (Aharonov–Bergmann–Lebowitz) weight of outcome `P`, past `ρ`, future `E`. -/
noncomputable def weight (E P ρ : Matrix (Fin 2) (Fin 2) ℂ) : ℝ := (E * P * ρ * P).trace.re

/-- Variance of a `±1` outcome with (unnormalised) weights `p`, `q`: `4pq/(p+q)²`. -/
noncomputable def var2 (p q : ℝ) : ℝ := 4 * p * q / (p + q) ^ 2

noncomputable def zUp : Form := ⟨1/2, 0, 0, 1/2⟩
noncomputable def zDn : Form := ⟨1/2, 0, 0, -1/2⟩
noncomputable def xUp : Form := ⟨1/2, 1/2, 0, 0⟩
noncomputable def xDn : Form := ⟨1/2, -1/2, 0, 0⟩

/-- Variance of `σz` between past `ρ` and future `E`; `E = 1` is the one-sided case. -/
noncomputable def varZ (E ρ : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  var2 (weight E zUp.toMatrix ρ) (weight E zDn.toMatrix ρ)

/-- Variance of `σx` between past `ρ` and future `E`. -/
noncomputable def varX (E ρ : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  var2 (weight E xUp.toMatrix ρ) (weight E xDn.toMatrix ρ)

/-- `var2` is the variance `⟨s²⟩ − ⟨s⟩²` of the `±1` outcome. -/
theorem var2_eq_variance {p q : ℝ} (h : p + q ≠ 0) :
    var2 p q = 1 - ((p - q) / (p + q)) ^ 2 := by
  unfold var2; field_simp; ring

theorem one_sided_varZ (f : Form) (ht : f.t = 1/2) : varZ 1 f.toMatrix = 1 - 4 * f.z ^ 2 := by
  have h1 : weight 1 zUp.toMatrix f.toMatrix = 1/2 + f.z := by
    simp [weight, zUp, Form.toMatrix, Matrix.trace, Fin.sum_univ_two, ht]
    norm_num
  have h2 : weight 1 zDn.toMatrix f.toMatrix = 1/2 - f.z := by
    simp [weight, zDn, Form.toMatrix, Matrix.trace, Fin.sum_univ_two, ht]
    norm_num
  rw [varZ, h1, h2, var2]; ring

theorem one_sided_varX (f : Form) (ht : f.t = 1/2) : varX 1 f.toMatrix = 1 - 4 * f.x ^ 2 := by
  have h1 : weight 1 xUp.toMatrix f.toMatrix = 1/2 + f.x := by
    simp [weight, xUp, Form.toMatrix, Matrix.trace, Fin.sum_univ_two, ht]
    ring
  have h2 : weight 1 xDn.toMatrix f.toMatrix = 1/2 - f.x := by
    simp [weight, xDn, Form.toMatrix, Matrix.trace, Fin.sum_univ_two, ht]
    ring
  rw [varX, h1, h2, var2]; ring

/-- **One boundary.** In every spin-½ state the two variances sum to at least `1`: `σz` and `σx`
    cannot both be predicted. (The *product* is no use here, since it vanishes in an eigenstate.) -/
theorem one_sided_spin_bound (f : Form) (ht : f.t = 1/2)
    (hb : f.x ^ 2 + f.y ^ 2 + f.z ^ 2 ≤ 1/4) :
    1 ≤ varZ 1 f.toMatrix + varX 1 f.toMatrix := by
  rw [one_sided_varZ f ht, one_sided_varX f ht]
  nlinarith [sq_nonneg f.y]

/-- **Two boundaries.** Prepared in `z`-up and later found in `x`-up, a measurement in between of
    either `σz` or `σx` has a certain outcome: both variances are `0`, and neither is `0/0`. -/
theorem two_sided_spin_sharp :
    varZ xUp.toMatrix zUp.toMatrix = 0 ∧ varX xUp.toMatrix zUp.toMatrix = 0 ∧
    0 < weight xUp.toMatrix zUp.toMatrix zUp.toMatrix ∧
    0 < weight xUp.toMatrix xUp.toMatrix zUp.toMatrix := by
  have h1 : weight xUp.toMatrix zDn.toMatrix zUp.toMatrix = 0 := by
    simp [weight, xUp, zUp, zDn, Form.toMatrix, Matrix.trace, Fin.sum_univ_two]
    try norm_num
  have h2 : weight xUp.toMatrix xDn.toMatrix zUp.toMatrix = 0 := by
    simp [weight, xUp, zUp, xDn, Form.toMatrix, Matrix.trace, Fin.sum_univ_two]
    try norm_num
  refine ⟨by simp [varZ, var2, h1], by simp [varX, var2, h2], ?_, ?_⟩ <;>
  · simp [weight, xUp, zUp, Form.toMatrix, Matrix.trace, Fin.sum_univ_two]
    try norm_num

/-- **The future selects, it does not signal.** Summed over a future measurement's two outcomes `E`
    and `1 − E`, the unnormalized two-sided weights are the one-sided ones. Reading this as a
    statement about the normalized earlier distribution needs a valid effect `0 ≤ E ≤ 1` and a
    nonzero total weight; the identity itself needs neither. -/
theorem average_over_future (E P ρ : Matrix (Fin 2) (Fin 2) ℂ) :
    weight E P ρ + weight (1 - E) P ρ = weight 1 P ρ := by
  simp only [weight, ← Complex.add_re, ← Matrix.trace_add, ← Matrix.add_mul, add_sub_cancel]

/-! ## 2. Count and phase on `N` steps -/

section CountPhase

variable {N : ℕ} [NeZero N]

/-- Phase amplitude `k` of a state given by its count amplitudes. -/
noncomputable def phaseAmp (ψ : ZMod N → ℂ) (k : ZMod N) : ℂ :=
  ∑ n, ZMod.stdAddChar (-(n * k)) * ψ n

/-- The state with definite count `m`. -/
def countState (m : ZMod N) : ZMod N → ℂ := Pi.single m 1

/-- The state with definite phase `k₀`. -/
noncomputable def phaseState (k₀ : ZMod N) : ZMod N → ℂ := fun n => ZMod.stdAddChar (n * k₀)

/-- Two-boundary weight of count `n`, past `ψ`, future `φ`. -/
noncomputable def countWeight (φ ψ : ZMod N → ℂ) (n : ZMod N) : ℝ := ‖star (φ n) * ψ n‖ ^ 2

/-- Two-boundary weight of phase `k`, past `ψ`, future `φ`. -/
noncomputable def phaseWeight (φ ψ : ZMod N → ℂ) (k : ZMod N) : ℝ :=
  ‖star (phaseAmp φ k) * phaseAmp ψ k‖ ^ 2

/-- **One boundary.** A definite count leaves the phase perfectly flat. -/
theorem count_sharp_phase_flat (m k : ZMod N) : ‖phaseAmp (countState m) k‖ = 1 := by
  have : phaseAmp (countState m) k = ZMod.stdAddChar (-(m * k)) := by
    simp [phaseAmp, countState, Pi.single_apply]
  rw [this]
  exact AddChar.norm_apply _ _

theorem phaseAmp_phaseState (k₀ k : ZMod N) :
    phaseAmp (phaseState k₀) k = if k = k₀ then (N : ℂ) else 0 := by
  have h : phaseAmp (phaseState k₀) k = ∑ n : ZMod N, ZMod.stdAddChar (n * (k₀ - k)) := by
    unfold phaseAmp phaseState
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [← AddChar.map_add_eq_mul]; congr 1; ring
  rw [h, AddChar.sum_mulShift _ (ZMod.isPrimitive_stdAddChar N)]
  simp [sub_eq_zero, eq_comm, ZMod.card]

/-- **Two boundaries.** With a definite count before and a definite phase after, a measurement in
    between of either one has a single possible outcome. -/
theorem two_sided_count_phase_sharp (m k₀ : ZMod N) :
    (∀ n, 0 < countWeight (phaseState k₀) (countState m) n ↔ n = m) ∧
    (∀ k, 0 < phaseWeight (phaseState k₀) (countState m) k ↔ k = k₀) := by
  constructor
  · intro n
    have h : ‖(ZMod.stdAddChar (n * k₀) : ℂ)‖ = 1 := AddChar.norm_apply _ _
    by_cases hn : n = m
    · subst hn; simp [countWeight, phaseState, countState, h]
    · simp [countWeight, phaseState, countState, hn]
  · intro k
    have hN : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne N)
    by_cases hk : k = k₀
    · have : 0 < phaseWeight (phaseState k₀) (countState m) k := by
        rw [phaseWeight, norm_mul, norm_star, count_sharp_phase_flat, phaseAmp_phaseState, ite_eq_left hk]
        have : 0 < (N : ℝ) := lt_of_le_of_ne (Nat.cast_nonneg N) hN.symm
        simp only [Complex.norm_natCast, mul_one]; positivity
      exact ⟨fun _ => hk, fun _ => this⟩
    · simp [phaseWeight, phaseAmp_phaseState, hk]

end CountPhase

/-! ## 3. Gaussian quadratures -/

/-- Variance of an outcome between two Gaussian boundaries of variances `a` (past), `c` (future). -/
noncomputable def fuse (a c : ℝ) : ℝ := a * c / (a + c)

/-- **Where `fuse` comes from.** The outcome density is the product of the past's and the future's;
    a product of Gaussians is a Gaussian of variance `fuse a c` about the precision-weighted mean. -/
theorem gaussian_fusion {a c : ℝ} (ha : 0 < a) (hc : 0 < c) (m₁ m₂ x : ℝ) :
    Real.exp (-(x - m₁) ^ 2 / (2 * a)) * Real.exp (-(x - m₂) ^ 2 / (2 * c)) =
      Real.exp (-(m₁ - m₂) ^ 2 / (2 * (a + c))) *
        Real.exp (-(x - (m₁ * c + m₂ * a) / (a + c)) ^ 2 / (2 * fuse a c)) := by
  have hac : a + c ≠ 0 := by positivity
  rw [← Real.exp_add, ← Real.exp_add]
  congr 1
  unfold fuse
  field_simp
  ring

theorem fuse_pos {a c : ℝ} (ha : 0 < a) (hc : 0 < c) : 0 < fuse a c := by
  unfold fuse; positivity

theorem fuse_comm (a c : ℝ) : fuse a c = fuse c a := by
  unfold fuse; rw [mul_comm, add_comm]

theorem fuse_lt_left {a c : ℝ} (ha : 0 < a) (hc : 0 < c) : fuse a c < a := by
  unfold fuse; rw [div_lt_iff₀ (by positivity)]; nlinarith [mul_pos ha ha]

/-- **Always sharper than either side alone.** -/
theorem two_sided_product_lt {a b c d : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    fuse a c * fuse b d < a * b ∧ fuse a c * fuse b d < c * d := by
  constructor
  · exact mul_lt_mul'' (fuse_lt_left ha hc) (fuse_lt_left hb hd)
      (fuse_pos ha hc).le (fuse_pos hb hd).le
  · rw [fuse_comm a c, fuse_comm b d]
    exact mul_lt_mul'' (fuse_lt_left hc ha) (fuse_lt_left hd hb)
      (fuse_pos hc ha).le (fuse_pos hd hb).le

/-- **Below the Heisenberg value** when the past boundary has the minimum product (`ab = 1/4`), whatever the future
    record. By `fuse_comm` the same holds with the roles exchanged. -/
theorem two_sided_below_bound {a b c d : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hmin : a * b = 1/4) : fuse a c * fuse b d < 1/4 :=
  hmin ▸ (two_sided_product_lt ha hb hc hd).1

/-- **Not below it in general.** Two noisy boundaries, each allowed, whose two-sided product is still
    above `1/4`. A second boundary always helps; it does not always beat the bound. -/
theorem two_sided_can_exceed_bound :
    ∃ a b c d : ℝ, 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ 1/4 ≤ a * b ∧ 1/4 ≤ c * d ∧
      1/4 < fuse a c * fuse b d :=
  ⟨2, 2, 2, 2, by norm_num [fuse]⟩

/-- **The exact threshold** for equal quadratures: the total precision must exceed `2`, the most one
    boundary can supply. -/
theorem symmetric_below_iff {a c : ℝ} (ha : 0 < a) (hc : 0 < c) :
    fuse a c * fuse a c < 1/4 ↔ 2 < 1 / a + 1 / c := by
  have h : 1 / a + 1 / c = 1 / fuse a c := by unfold fuse; field_simp; ring
  have hp := fuse_pos ha hc
  rw [h, lt_div_iff₀ hp]
  constructor <;> intro h' <;> nlinarith

/-- **Floor for equal quadratures.** Each boundary has variance at least `1/2`, so the two-sided
    variance is at least `1/4`, reached when both are `1/2`: 3 dB below the one-boundary limit. This
    is an absolute floor, not a cap on the improvement over a noisy boundary. -/
theorem symmetric_floor {a c : ℝ} (ha : 1/2 ≤ a) (hc : 1/2 ≤ c) :
    1/4 ≤ fuse a c ∧ fuse (1/2) (1/2) = 1/4 := by
  constructor
  · unfold fuse; rw [le_div_iff₀ (by linarith)]
    nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hc)]
  · norm_num [fuse]

/-- **No floor without that symmetry.** A past squeezed in one quadrature and a future squeezed in the
    other, both of minimum product, bring the two-sided product below any positive number. -/
theorem no_two_sided_floor {ε : ℝ} (hε : 0 < ε) :
    ∃ a b c d : ℝ, 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ a * b = 1/4 ∧ c * d = 1/4 ∧
      fuse a c * fuse b d < ε := by
  set s := min ε 1 with hs
  have s0 : 0 < s := lt_min hε one_pos
  have s1 : s ≤ 1 := min_le_right _ _
  have hd : 0 < 1 / (4 * s) := by positivity
  refine ⟨s, 1/(4*s), 1/(4*s), s, s0, hd, hd, s0, by field_simp, by field_simp, ?_⟩
  have h1 := fuse_lt_left s0 hd
  have h2 : fuse (1/(4*s)) s < s := by rw [fuse_comm]; exact h1
  calc _ < s * s := mul_lt_mul'' h1 h2 (fuse_pos s0 hd).le (fuse_pos hd s0).le
    _ ≤ s := by nlinarith
    _ ≤ ε := min_le_left _ _

/-- Mutual information between a Gaussian of variance `a` and a record of it with noise `c`. -/
noncomputable def info (a c : ℝ) : ℝ := Real.log (1 + a / c) / 2

theorem info_pos {a c : ℝ} (ha : 0 < a) (hc : 0 < c) : 0 < info a c := by
  have : 0 < a / c := div_pos ha hc
  exact div_pos (Real.log_pos (by linarith)) two_pos

theorem fuse_eq_exp_info {a c : ℝ} (ha : 0 < a) (hc : 0 < c) :
    fuse a c = a * Real.exp (-(2 * info a c)) := by
  have h : 0 < 1 + a / c := by positivity
  rw [info, mul_div_cancel₀ _ (two_ne_zero), Real.exp_neg, Real.exp_log h, fuse]
  field_simp
  ring

/-- **The reduction is the future's information**, exactly. -/
theorem two_sided_information_gain {a b c d : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hd : 0 < d) :
    fuse a c * fuse b d = a * b * Real.exp (-(2 * (info a c + info b d))) := by
  rw [fuse_eq_exp_info ha hc, fuse_eq_exp_info hb hd, mul_add, neg_add, Real.exp_add]
  ring

/-! ## 4. The census: closure as a future boundary for the count -/

section Census

variable {n : ℕ}

/-- A twist on one axis as `±1`. -/
def sgn (b : Bool) : ℤ := if b then 1 else -1

theorem sgn_sq (b : Bool) : sgn b * sgn b = 1 := by cases b <;> rfl

/-- Net count after the first `k` steps. -/
def net (k : ℕ) (w : Fin n → Bool) : ℤ := ∑ i with i.val < k, sgn (w i)

/-- The one-axis words of length `n` that close. -/
def closing (n : ℕ) : Finset (Fin n → Bool) := univ.filter fun w => ∑ i, sgn (w i) = 0

/-- Pair correlation summed over a set of words. -/
def corr (B : Finset (Fin n → Bool)) (i j : Fin n) : ℤ := ∑ w ∈ B, sgn (w i) * sgn (w j)

theorem corr_self (B : Finset (Fin n → Bool)) (i : Fin n) : corr B i i = B.card := by
  simp [corr, sgn_sq]

theorem corr_perm (σ : Equiv.Perm (Fin n)) (i j : Fin n) :
    corr (closing n) (σ i) (σ j) = corr (closing n) i j := by
  unfold corr
  refine Finset.sum_equiv (Equiv.arrowCongr σ.symm (Equiv.refl Bool)) ?_ ?_
  · intro w
    simp only [closing, mem_filter, mem_univ, true_and, Equiv.arrowCongr_apply, Function.comp,
      Equiv.symm_symm, Equiv.refl_apply]
    rw [Equiv.sum_comp σ (fun i => sgn (w i))]
  · intro w _
    simp [Equiv.arrowCongr_apply]

theorem corr_const {i j i' j' : Fin n} (h : i ≠ j) (h' : i' ≠ j') :
    corr (closing n) i j = corr (closing n) i' j' := by
  -- a permutation carrying the pair `(i, j)` to `(i', j')`
  let σ₁ := Equiv.swap i i'
  have hne : σ₁ j ≠ i' := by
    intro e
    have : σ₁ j = σ₁ i := by rw [e]; simp [σ₁]
    exact h (σ₁.injective this).symm
  let σ := σ₁.trans (Equiv.swap (σ₁ j) j')
  have e1 : σ i = i' := by
    simp only [σ, Equiv.trans_apply]
    rw [show σ₁ i = i' by simp [σ₁]]
    exact Equiv.swap_apply_of_ne_of_ne hne.symm h'
  have e2 : σ j = j' := by simp [σ]
  rw [← corr_perm σ i j, e1, e2]

theorem corr_row_sum (i : Fin n) : ∑ j, corr (closing n) i j = 0 := by
  unfold corr
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun w hw => ?_
  rw [← Finset.mul_sum, (mem_filter.mp hw).2, mul_zero]

/-- Two different steps of a closing word are anticorrelated: `(n−1)·Σ s_i s_j = −#closings`. -/
theorem corr_offdiag {i j : Fin n} (h : i ≠ j) :
    ((n : ℤ) - 1) * corr (closing n) i j = -((closing n).card : ℤ) := by
  have hs := corr_row_sum i
  rw [← Finset.add_sum_erase _ _ (mem_univ i), corr_self,
    Finset.sum_congr rfl fun j' hj' => corr_const (Finset.ne_of_mem_erase hj').symm h] at hs
  rw [Finset.sum_const, Finset.card_erase_of_mem (mem_univ i), Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, Nat.cast_sub (Fin.pos i)] at hs
  push_cast at hs
  linarith

theorem card_prefix {k : ℕ} (hk : k ≤ n) :
    (univ.filter fun i : Fin n => i.val < k).card = k := by
  rw [Fin.card_filter_val_lt]; exact min_eq_right hk

theorem sum_net_sq (B : Finset (Fin n → Bool)) (k : ℕ) :
    ∑ w ∈ B, net k w ^ 2 =
      ∑ i with i.val < k, ∑ j with j.val < k, corr B i j := by
  simp only [net, sq, Finset.sum_mul_sum, corr]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_comm

/-- **Closure as a future boundary.** Over the closing words, the mean square net count after `k`
    steps is `k(n−k)/(n−1)`, stated without division. (The mean is `0` by the mirror symmetry.) -/
theorem closure_bridge {k : ℕ} (hk : k ≤ n) :
    ((n : ℤ) - 1) * ∑ w ∈ closing n, net k w ^ 2 = k * (n - k) * (closing n).card := by
  rw [sum_net_sq, Finset.mul_sum]
  have row : ∀ i ∈ univ.filter (fun i : Fin n => i.val < k),
      ((n : ℤ) - 1) * ∑ j with j.val < k, corr (closing n) i j
        = ((n : ℤ) - k) * (closing n).card := by
    intro i hi
    rw [← Finset.add_sum_erase _ _ hi, corr_self, mul_add, Finset.mul_sum,
      Finset.sum_congr rfl fun j hj => corr_offdiag (Finset.ne_of_mem_erase hj).symm,
      Finset.sum_const, Finset.card_erase_of_mem hi, card_prefix hk, nsmul_eq_mul,
      Nat.cast_sub (by have := (mem_filter.mp hi).2; omega)]
    push_cast; ring
  rw [Finset.sum_congr rfl row, Finset.sum_const, card_prefix hk, nsmul_eq_mul]
  ring

/-- **The end left open.** Over all words the mean square net count after `k` steps is `k`. -/
theorem free_walk {k : ℕ} (hk : k ≤ n) :
    ∑ w : Fin n → Bool, net k w ^ 2 = k * 2 ^ n := by
  have off : ∀ i j : Fin n, i ≠ j → corr univ i j = 0 := by
    intro i j h
    -- flipping step `i` negates the product
    have : corr univ i j = -corr univ i j := by
      conv_lhs => unfold corr
      rw [corr, ← Finset.sum_neg_distrib]
      refine Finset.sum_bij' (fun w _ => Function.update w i (!w i))
        (fun w _ => Function.update w i (!w i)) (by simp) (by simp) (by simp) (by simp) ?_
      intro w _
      rw [Function.update_self, Function.update_of_ne h.symm]
      cases w i <;> cases w j <;> simp [sgn]
    omega
  rw [sum_net_sq]
  have row : ∀ i ∈ univ.filter (fun i : Fin n => i.val < k),
      ∑ j with j.val < k, corr univ i j = 2 ^ n := by
    intro i hi
    rw [Finset.sum_eq_single_of_mem i hi fun j _ hj => off i j hj.symm, corr_self]
    simp
  rw [Finset.sum_congr rfl row, Finset.sum_const, card_prefix hk, nsmul_eq_mul]

/-- **Closure sharpens the intermediate count.** From the second step on, the mean square net count
    among closing words is strictly less than `k`, its value with the end left open. -/
theorem closure_sharpens_count {k : ℕ} (h1 : 1 < k) (hk : k ≤ n) (hne : (closing n).Nonempty) :
    ∑ w ∈ closing n, net k w ^ 2 < k * (closing n).card := by
  have h := closure_bridge hk
  have hc : (0 : ℤ) < (closing n).card := by exact_mod_cast hne.card_pos
  have h1' : (1 : ℤ) < k := by exact_mod_cast h1
  have hk' : (k : ℤ) ≤ n := by exact_mod_cast hk
  have hn : (0 : ℤ) < n - 1 := by linarith
  refine lt_of_mul_lt_mul_left ?_ hn.le
  rw [h]
  have : (0 : ℤ) < k * (k - 1) * (closing n).card := by
    have : (0 : ℤ) < k - 1 := by linarith
    positivity
  nlinarith

/-- The smallest case: `6` words of length `4` close, and halfway through their squared net counts sum
    to `8`, a mean of `4/3` against `2` with the end left open. -/
theorem closure_bridge_four :
    (closing 4).card = 6 ∧ ∑ w ∈ closing 4, net 2 w ^ 2 = 8 := by decide

end Census

end QLF.TwoSidedUncertainty
