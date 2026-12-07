import Mathlib
import QLF_AlphaBound

/-!
# QLF_ProperVelocityAlpha — the proper-velocity reading of α, audited

Proposal under test ([`Alpha_Proper_Velocity.md`](../Alpha_Proper_Velocity.md); issues #117, #116):
read the census inverse coupling as `c/u` (`α_u = u/c`, `u` the *proper* velocity of the hydrogen
ground-state electron in the Bohr–Sommerfeld model), and convert to the coordinate velocity `v/c = u/√(1+u²)`, i.e. `α⁻¹ = √(α_u⁻² + 1)`. Applied to the
equal-weight census value `137.032002` this gives `137.035651`.

What this module proves, with no axioms:

1. **The transform and its size** (§1). `coordOfProper_inv`: `(u/√(1+u²))⁻¹ = √(u⁻² + 1)`.
   `half_alpha_shift`: for every `a ≥ 1`, `1/(2a) − 1/(8a³) ≤ √(a²+1) − a ≤ 1/(2a)`. So the
   transform adds the universal `≈ α/2` to *whatever* value it is applied to; it reads nothing of the
   census. The opposite reading (census = coordinate, physical = proper) subtracts at least `1/(2a)`
   (`reverse_shift`). The equal-weight value has the closed form `135 + 8√62/31`
   (`equalWeight_eq`), and its transform lies in `(137.03565, 137.03566)`, below CODATA
   (`transformed_equalWeight_bounds`). The proposal's arithmetic is right.
2. **The resummation cancellation** (§2). For any additive statistic on prime closures, the marked
   total over words of `k` primes is `k·W^(k−1)·S` (`marked_words_eq`), so for any multiplicity
   `m_k` given to `k`-prime compositions up to a finite cutoff, with fixed prime weights, two marked
   totals stand in the prime ratio, as a cross-product equality (`ratio_blind_to_resummation`); the
   quotient needs nonzero denominators (`ratio_same_for_all_resummations`). The generating-function
   form for `G = 1/(1 − I)` is `gf_ratio_cancels`, also cross-multiplied. An infinite resummation
   needs convergence and the same factorization, and nothing here excludes a preparation-dependent or
   non-factorizing weight. The flip side: within this scope the ratio is blind to `w`.
3. **The natural marking is axis-blind** (§3). On closures the net displacement on every axis is
   zero (`closure_net_displacement_zero`), so "net directed propagation" marks nothing. The unsigned
   per-axis step count, summed unweighted, is the same on every axis for any axis-blind family —
   all closures, prime closures, at any length (`axis_marks_equal`, `balanced_axisBlind`,
   `primeClosure_axisBlind`) — so spatial : gauge totals are `3 : 1` (`spatial_eq_three_gauge`).
   This extends to weights invariant under all axis permutations, not to arbitrary weights: at
   length 2, spatial words weighted `2` and gauge words `1` give `24 : 4`. A proper-velocity bridge
   needs a family or weighting that breaks the four-axis symmetry; separating gauge from spatial is
   already enough. None is defined yet.

What stays open: the identification of the census coupling with a proper velocity. Nothing here
derives it; §1 shows that the improvement it buys does not depend on the census at all.
-/

namespace QLF.ProperVelocityAlpha

open Real

/-! ## 1. The proper → coordinate transform -/

/-- Coordinate speed (units of `c`) from proper speed: `v = u/√(1+u²)`. -/
noncomputable def coordOfProper (u : ℝ) : ℝ := u / Real.sqrt (1 + u ^ 2)

/-- `(u/√(1+u²))⁻¹ = √(u⁻² + 1)`: the inverse-coupling form of the transform. -/
theorem coordOfProper_inv {u : ℝ} (hu : 0 < u) :
    (coordOfProper u)⁻¹ = Real.sqrt ((u⁻¹) ^ 2 + 1) := by
  unfold coordOfProper
  rw [inv_div]
  have h : (u⁻¹) ^ 2 + 1 = (1 + u ^ 2) / u ^ 2 := by
    field_simp
  rw [h, Real.sqrt_div' _ (sq_nonneg u), Real.sqrt_sq hu.le]

/-- Upper bound: `√(a²+1) ≤ a + 1/(2a)`. -/
theorem shift_le {a : ℝ} (ha : 0 < a) : Real.sqrt (a ^ 2 + 1) - a ≤ 1 / (2 * a) := by
  have hpos : 0 ≤ a + 1 / (2 * a) := by positivity
  have hsq : a ^ 2 + 1 ≤ (a + 1 / (2 * a)) ^ 2 := by
    have : (a + 1 / (2 * a)) ^ 2 = a ^ 2 + 1 + 1 / (4 * a ^ 2) := by
      field_simp
      ring
    rw [this]
    have : 0 ≤ 1 / (4 * a ^ 2) := by positivity
    linarith
  have := Real.sqrt_le_sqrt hsq
  rw [Real.sqrt_sq hpos] at this
  linarith

/-- Lower bound: `a + 1/(2a) − 1/(8a³) ≤ √(a²+1)` for `a ≥ 1`. -/
theorem shift_ge {a : ℝ} (ha : 1 ≤ a) :
    1 / (2 * a) - 1 / (8 * a ^ 3) ≤ Real.sqrt (a ^ 2 + 1) - a := by
  have ha0 : 0 < a := by linarith
  set y := a + 1 / (2 * a) - 1 / (8 * a ^ 3) with hy
  have hy0 : 0 ≤ y := by
    have h1 : 1 / (8 * a ^ 3) ≤ 1 / (2 * a) := by
      apply one_div_le_one_div_of_le (by positivity)
      have h2 : 1 ≤ a ^ 2 := by nlinarith
      have h3 : a * 1 ≤ a * a ^ 2 := mul_le_mul_of_nonneg_left h2 ha0.le
      nlinarith
    linarith
  have hexp : y ^ 2 = a ^ 2 + 1 - (8 * a ^ 2 - 1) / (64 * a ^ 6) := by
    rw [hy]
    field_simp
    ring
  have hneg : 0 ≤ (8 * a ^ 2 - 1) / (64 * a ^ 6) := by
    apply div_nonneg _ (by positivity)
    nlinarith
  have hsq : y ^ 2 ≤ a ^ 2 + 1 := by linarith
  have := Real.sqrt_le_sqrt hsq
  rw [Real.sqrt_sq hy0] at this
  linarith

/-- **The transform is the universal `≈ α/2` shift.** For every `a ≥ 1` the inverse coupling moves
    by between `1/(2a) − 1/(8a³)` and `1/(2a)`, whatever `a` is. It carries no census information. -/
theorem half_alpha_shift {a : ℝ} (ha : 1 ≤ a) :
    1 / (2 * a) - 1 / (8 * a ^ 3) ≤ Real.sqrt (a ^ 2 + 1) - a ∧
      Real.sqrt (a ^ 2 + 1) - a ≤ 1 / (2 * a) :=
  ⟨shift_ge ha, shift_le (by linarith)⟩

/-- **The opposite reading** (`α⁻¹ = √(a² − 1)`, census = coordinate) lowers the inverse coupling by
    at least `1/(2a)`. Both directions are available; the proposal takes the one that helps. -/
theorem reverse_shift {a : ℝ} (ha : 1 ≤ a) : 1 / (2 * a) ≤ a - Real.sqrt (a ^ 2 - 1) := by
  have ha0 : 0 < a := by linarith
  have hpos : 0 ≤ a - 1 / (2 * a) := by
    have : 1 / (2 * a) ≤ 1 / 2 := by
      apply one_div_le_one_div_of_le (by norm_num); linarith
    linarith
  have hsq : a ^ 2 - 1 ≤ (a - 1 / (2 * a)) ^ 2 := by
    have : (a - 1 / (2 * a)) ^ 2 = a ^ 2 - 1 + 1 / (4 * a ^ 2) := by
      field_simp
      ring
    rw [this]
    have : 0 ≤ 1 / (4 * a ^ 2) := by positivity
    linarith
  have := Real.sqrt_le_sqrt hsq
  rw [Real.sqrt_sq hpos] at this
  linarith

/-- The equal-weight (`w = ½`) census value has the closed form `135 + 8√62/31 ≈ 137.032002`. -/
theorem equalWeight_eq :
    (137 : ℝ) + (QLF.AlphaBound.irreducibleTail + QLF.AlphaBound.censusTail) / 2
      = 135 + 8 * Real.sqrt 62 / 31 := by
  rw [QLF.AlphaBound.irreducibleTail_eq, QLF.AlphaBound.censusTail_eq]
  ring

/-- `7.8740078 < √62 < 7.8740079`. -/
theorem sqrt62_bounds :
    (78740078 : ℝ) / 10000000 < Real.sqrt 62 ∧ Real.sqrt 62 < (78740079 : ℝ) / 10000000 := by
  constructor
  · rw [show (78740078 : ℝ) / 10000000 = Real.sqrt ((78740078 / 10000000) ^ 2) by
      rw [Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  · rw [show (78740079 : ℝ) / 10000000 = Real.sqrt ((78740079 / 10000000) ^ 2) by
      rw [Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

/-- **The proposal's number, checked.** The transform of the equal-weight value lies in
    `(137.03565, 137.03566)`, so it sits `≈ 0.00035` below CODATA's `137.035999177`. -/
theorem transformed_equalWeight_bounds :
    let w : ℝ := 135 + 8 * Real.sqrt 62 / 31
    (13703565 : ℝ) / 100000 < Real.sqrt (w ^ 2 + 1) ∧
      Real.sqrt (w ^ 2 + 1) < (13703566 : ℝ) / 100000 ∧
      Real.sqrt (w ^ 2 + 1) < (137035999177 : ℝ) / 1000000000 := by
  intro w
  obtain ⟨hl, hu⟩ := sqrt62_bounds
  have hw1 : (137032002 : ℝ) / 1000000 < w := by simp only [w]; linarith
  have hw2 : w < (137032003 : ℝ) / 1000000 := by simp only [w]; linarith
  have hw0 : (1 : ℝ) ≤ w := by linarith
  obtain ⟨hlo, hhi⟩ := half_alpha_shift hw0
  have hw0' : (0 : ℝ) < w := by linarith
  -- 1/(2w) < 1/(2·137.032002) and > 1/(2·137.032003); 1/(8w³) is tiny
  have e1 : 1 / (2 * w) < (36488 : ℝ) / 10000000 := by
    rw [div_lt_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have e2 : (36487 : ℝ) / 10000000 < 1 / (2 * w) := by
    rw [div_lt_div_iff₀ (by norm_num) (by positivity)]; nlinarith
  have e3 : 1 / (8 * w ^ 3) < (1 : ℝ) / 10000000 := by
    rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
    have : (1 : ℝ) ≤ w ^ 3 := one_le_pow₀ hw0
    nlinarith
  refine ⟨by linarith, by linarith, by linarith⟩

/-! ## 2. The resummation cancellation

A closure is a word of prime closures (unique factorisation, `census_irreducible_resummation`). Give
each prime `p` a weight `w p` and two additive statistics `s p`, `τ p` (additive: a word's statistic is
the sum over its primes). Over all words of `k` primes, the weighted marked total is
`k · W^(k−1) · S`, with `W = Σ w`, `S = Σ w·s`. -/

section Cancellation

variable {P : Type*} [Fintype P]

/-- **Marked words.** `Σ_{words f of k primes} (∏ᵢ w(fᵢ)) · (Σᵢ s(fᵢ)) = k · W^(k−1) · S`. -/
theorem marked_words_eq [DecidableEq P] (w s : P → ℝ) (k : ℕ) :
    ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, s (f i))
      = k * (∑ p, w p) ^ (k - 1) * (∑ p, w p * s p) := by
  have step1 : ∀ (f : Fin k → P) (i : Fin k), (∏ j, w (f j)) * s (f i)
      = ∏ j, (if j = i then w (f j) * s (f j) else w (f j)) := by
    intro f i
    have : (fun j => if j = i then w (f j) * s (f j) else w (f j))
        = (fun j => w (f j) * (if j = i then s (f j) else 1)) := by
      funext j; split_ifs <;> ring
    rw [this, Finset.prod_mul_distrib]
    simp
  have step3 : ∀ i : Fin k, ∏ j : Fin k, (∑ p, (if j = i then w p * s p else w p))
      = (∑ p, w p * s p) * (∑ p, w p) ^ (k - 1) := by
    intro i
    have : (fun j : Fin k => ∑ p, (if j = i then w p * s p else w p))
        = (fun j => if j = i then ∑ p, w p * s p else ∑ p, w p) := by
      funext j; split_ifs <;> rfl
    rw [this, ← Finset.mul_prod_erase Finset.univ _ (Finset.mem_univ i)]
    simp only [ite_true]
    rw [Finset.prod_congr rfl (fun j hj => if_neg (Finset.ne_of_mem_erase hj)),
      Finset.prod_const, Finset.card_erase_of_mem (Finset.mem_univ i), Finset.card_univ,
      Fintype.card_fin]
  calc ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, s (f i))
      = ∑ i : Fin k, ∑ f : Fin k → P, ∏ j, (if j = i then w (f j) * s (f j) else w (f j)) := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl (fun f _ => ?_)
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl (fun i _ => step1 f i)
    _ = ∑ i : Fin k, ∏ j : Fin k, ∑ p, (if j = i then w p * s p else w p) := by
        refine Finset.sum_congr rfl (fun i _ => ?_)
        rw [Finset.prod_univ_sum]
        refine Fintype.sum_congr _ _ (fun f => ?_)
        refine Finset.prod_congr rfl (fun j _ => ?_)
        split_ifs <;> rfl
    _ = ∑ i : Fin k, (∑ p, w p * s p) * (∑ p, w p) ^ (k - 1) :=
        Finset.sum_congr rfl (fun i _ => step3 i)
    _ = k * (∑ p, w p) ^ (k - 1) * (∑ p, w p * s p) := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        ring

/-- **Resummation cancels from the ratio.** Whatever multiplicity `m k` the `k`-prime compositions
    are given — the full census (`m ≡ 1`), primes only (`m = [k = 1]`), or any partial resummation
    between — the two marked totals stand in the prime ratio `S : T`. -/
theorem ratio_blind_to_resummation [DecidableEq P] (w s τ : P → ℝ) (m : ℕ → ℝ) (N : ℕ) :
    (∑ k ∈ Finset.range N, m k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, s (f i)))
        * (∑ p, w p * τ p)
      = (∑ k ∈ Finset.range N, m k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, τ (f i)))
        * (∑ p, w p * s p) := by
  simp only [marked_words_eq]
  rw [Finset.sum_mul, Finset.sum_mul]
  refine Finset.sum_congr rfl (fun k _ => ?_)
  ring

/-- Corollary: two different resummations give the same ratio, so the ratio carries no information
    about which partial resummation (which `w`) is physical. -/
theorem ratio_same_for_all_resummations [DecidableEq P] (w s τ : P → ℝ) (m m' : ℕ → ℝ) (N : ℕ)
    (hT : (∑ p, w p * τ p) ≠ 0)
    (hd : (∑ k ∈ Finset.range N, m k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, τ (f i))) ≠ 0)
    (hd' : (∑ k ∈ Finset.range N, m' k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, τ (f i))) ≠ 0) :
    (∑ k ∈ Finset.range N, m k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, s (f i)))
        / (∑ k ∈ Finset.range N, m k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, τ (f i)))
      = (∑ k ∈ Finset.range N, m' k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, s (f i)))
        / (∑ k ∈ Finset.range N, m' k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, τ (f i))) := by
  have h1 := ratio_blind_to_resummation w s τ m N
  have h2 := ratio_blind_to_resummation w s τ m' N
  set A := ∑ k ∈ Finset.range N, m k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, s (f i))
  set B := ∑ k ∈ Finset.range N, m k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, τ (f i))
  set A' := ∑ k ∈ Finset.range N, m' k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, s (f i))
  set B' := ∑ k ∈ Finset.range N, m' k * ∑ f : Fin k → P, (∏ i, w (f i)) * (∑ i, τ (f i))
  set S := ∑ p, w p * s p
  set T := ∑ p, w p * τ p
  rw [div_eq_div_iff hd hd']
  apply mul_right_cancel₀ hT
  calc A * B' * T = (A * T) * B' := by ring
    _ = (B * S) * B' := by rw [h1]
    _ = B * (B' * S) := by ring
    _ = B * (A' * T) := by rw [h2]
    _ = A' * B * T := by ring

end Cancellation

/-- **Generating-function form.** If `G = 1/(1 − I)` and `I` has partial derivative `a` in `x` and
    `b` in `y` at a point where `I ≠ 1`, then `G` has partials `a/(1−I)²`, `b/(1−I)²`. -/
theorem gf_hasDerivAt {f : ℝ → ℝ} {a x : ℝ} (hf : HasDerivAt f a x) (h1 : f x ≠ 1) :
    HasDerivAt (fun t => 1 / (1 - f t)) (a / (1 - f x) ^ 2) x := by
  have hne : 1 - f x ≠ 0 := sub_ne_zero.mpr (Ne.symm h1)
  have h2 : HasDerivAt (fun t => (1 - f t)⁻¹) (-(-a) / (1 - f x) ^ 2) x :=
    (hf.const_sub 1).inv hne
  simp only [one_div]
  exact h2.congr_deriv (by ring)

/-- **The cancellation `x∂ₓG / y∂ᵧG = x∂ₓI / y∂ᵧI`** for `G = 1/(1 − I)`: the common resummation
    factor `(1 − I)⁻²` divides out. -/
theorem gf_ratio_cancels (I : ℝ → ℝ → ℝ) {x y a b : ℝ}
    (hx : HasDerivAt (fun s => I s y) a x) (hy : HasDerivAt (fun t => I x t) b y)
    (h1 : I x y ≠ 1) :
    ∃ ga gb, HasDerivAt (fun s => 1 / (1 - I s y)) ga x ∧
      HasDerivAt (fun t => 1 / (1 - I x t)) gb y ∧ x * ga * (y * b) = y * gb * (x * a) := by
  refine ⟨a / (1 - I x y) ^ 2, b / (1 - I x y) ^ 2, gf_hasDerivAt hx h1, gf_hasDerivAt hy h1, ?_⟩
  ring

/-! ## 3. The natural marking is axis-blind

Twist histories of length `L` over four axes (three spatial, axis `3` the gauge axis) and two signs. -/

section AxisBlind

/-- A twist: an axis and a sign. -/
abbrev Letter := Fin 4 × Bool

/-- A twist history of length `L`. -/
abbrev Hist (L : ℕ) := Fin L → Letter

variable {L : ℕ}

/-- Steps on axis `a` among the first `n`. -/
def axisCountUpTo (n : ℕ) (a : Fin 4) (h : Hist L) : ℕ :=
  (Finset.univ.filter (fun i : Fin L => i.val < n ∧ (h i).1 = a)).card

/-- Steps of letter `(a, b)` among the first `n`. -/
def signCountUpTo (n : ℕ) (a : Fin 4) (b : Bool) (h : Hist L) : ℕ :=
  (Finset.univ.filter (fun i : Fin L => i.val < n ∧ h i = (a, b))).card

/-- Count balance of the first `n` steps on every axis. -/
def BalancedUpTo (n : ℕ) (h : Hist L) : Prop :=
  ∀ a, signCountUpTo n a true h = signCountUpTo n a false h

/-- A closure: the whole history is count-balanced. -/
def Balanced (h : Hist L) : Prop := BalancedUpTo L h

/-- A prime closure: balanced, nonempty, with no proper nonempty balanced prefix (first return). -/
def PrimeClosure (h : Hist L) : Prop :=
  0 < L ∧ Balanced h ∧ ∀ n, 0 < n → n < L → ¬ BalancedUpTo n h

/-- **No net propagation on a closure.** The signed displacement on every axis is zero. -/
theorem closure_net_displacement_zero {h : Hist L} (hb : Balanced h) (a : Fin 4) :
    (signCountUpTo L a true h : ℤ) - signCountUpTo L a false h = 0 := by
  rw [hb a]; ring

/-- Relabel the axes of a history by `σ`. -/
def act (σ : Equiv.Perm (Fin 4)) (h : Hist L) : Hist L := fun i => (σ (h i).1, (h i).2)

/-- Axis relabelling as an equivalence of histories. -/
def actEquiv (σ : Equiv.Perm (Fin 4)) : Hist L ≃ Hist L where
  toFun := act σ
  invFun := act σ⁻¹
  left_inv h := by funext i; simp [act]
  right_inv h := by funext i; simp [act]

theorem axisCountUpTo_act (σ : Equiv.Perm (Fin 4)) (n : ℕ) (a : Fin 4) (h : Hist L) :
    axisCountUpTo n (σ a) (act σ h) = axisCountUpTo n a h := by
  unfold axisCountUpTo act
  congr 1
  ext i
  simp

theorem signCountUpTo_act (σ : Equiv.Perm (Fin 4)) (n : ℕ) (a : Fin 4) (b : Bool) (h : Hist L) :
    signCountUpTo n (σ a) b (act σ h) = signCountUpTo n a b h := by
  unfold signCountUpTo act
  congr 1
  ext i
  simp [Prod.ext_iff]

theorem act_inv_act (σ : Equiv.Perm (Fin 4)) (h : Hist L) : act σ⁻¹ (act σ h) = h := by
  funext i; simp [act]

theorem balancedUpTo_of_act (σ : Equiv.Perm (Fin 4)) (n : ℕ) (h : Hist L)
    (hb : BalancedUpTo n (act σ h)) : BalancedUpTo n h := by
  intro a
  have := hb (σ a)
  rwa [signCountUpTo_act, signCountUpTo_act] at this

theorem balancedUpTo_act (σ : Equiv.Perm (Fin 4)) (n : ℕ) (h : Hist L) :
    BalancedUpTo n (act σ h) ↔ BalancedUpTo n h := by
  constructor
  · exact balancedUpTo_of_act σ n h
  · intro hb
    apply balancedUpTo_of_act σ⁻¹ n (act σ h)
    rwa [act_inv_act]

/-- A family of histories is axis-blind if relabelling axes never moves a history in or out. -/
def AxisBlind (Fam : Hist L → Prop) : Prop := ∀ σ h, Fam (act σ h) ↔ Fam h

theorem balanced_axisBlind : AxisBlind (Balanced (L := L)) :=
  fun σ h => balancedUpTo_act σ L h

theorem primeClosure_axisBlind : AxisBlind (PrimeClosure (L := L)) := by
  intro σ h
  unfold PrimeClosure Balanced
  simp only [balancedUpTo_act]

/-- **Every axis carries the same marked total** on an axis-blind family. -/
theorem axis_marks_equal (Fam : Hist L → Prop) [DecidablePred Fam] (hF : AxisBlind Fam)
    (a b : Fin 4) :
    ∑ h ∈ Finset.univ.filter Fam, axisCountUpTo L a h
      = ∑ h ∈ Finset.univ.filter Fam, axisCountUpTo L b h := by
  refine Finset.sum_equiv (actEquiv (Equiv.swap a b)) (fun h => ?_) (fun h _ => ?_)
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact (hF _ h).symm
  · show axisCountUpTo L a h = axisCountUpTo L b (act (Equiv.swap a b) h)
    rw [← axisCountUpTo_act (Equiv.swap a b) L a h, Equiv.swap_apply_left]

/-- **Spatial : gauge totals = 3 : 1** on any axis-blind family — all closures, prime closures, any
    length — for unweighted sums. It extends to weights invariant under all axis permutations (for
    example length-only weights), not to arbitrary weights. The literal ratio needs a nonempty
    family of positive length. -/
theorem spatial_eq_three_gauge (Fam : Hist L → Prop) [DecidablePred Fam] (hF : AxisBlind Fam) :
    ∑ h ∈ Finset.univ.filter Fam,
        (axisCountUpTo L 0 h + axisCountUpTo L 1 h + axisCountUpTo L 2 h)
      = 3 * ∑ h ∈ Finset.univ.filter Fam, axisCountUpTo L 3 h := by
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, axis_marks_equal Fam hF 0 3,
    axis_marks_equal Fam hF 1 3, axis_marks_equal Fam hF 2 3]
  ring

end AxisBlind

end QLF.ProperVelocityAlpha
