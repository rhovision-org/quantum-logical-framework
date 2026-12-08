-- QLF_FrequencyGradient.lean
-- A frequency gradient bends the average of every way.
--
-- Companion to [`Spacetime_Geometry_Of_Ways.md`](../Spacetime_Geometry_Of_Ways.md).
--
-- A way across an `a × (n − a)` box is an ordering of `a` right steps and `n − a` up steps
-- (`f : Fin n → Bool`, `true` = right). After `k` steps it sits at `x = xAt f k`. With no gradient
-- the average over every way is the straight line, `x̄_k = k·a/n` (`mean_position_straight`,
-- `QLF_StraightLineKakeya`). Here each site carries a weight `g x k` (read: the delay, the
-- inverse of the local closure frequency, at the site reached at step `k` with `x` right steps),
-- and a way is weighted by the product over the sites it visits.
--
-- Theorem (`gradient_bends_mean`). If the weight never decreases toward `+x` (`g x k ≤ g (x+1) k`),
-- the weighted average way runs ahead of the straight line at every step:
--     `k · a · Σ W ≤ n · Σ W · xAt f k`.
-- The average bows toward the side of larger weight. The proof: swapping an adjacent
-- "up, right" into "right, up" moves exactly one visited site one step toward `+x`, so it never
-- lowers the weight (`weight_swap_ge`); hence the weighted chance of a right step never increases
-- along the path (`rightWeight_antitone`), and a non-increasing sequence front-loads its sum
-- (`front_loaded`).
--
-- No axioms.

import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Data.Finset.Fin
import Mathlib.Data.Nat.Multiplicity

namespace QLF.FrequencyGradient

variable {n : ℕ}

/-- Right steps among the first `k`: the `x` coordinate after `k` steps. -/
def xAt (f : Fin n → Bool) (k : ℕ) : ℕ :=
  ∑ m : Fin n, if m.val < k ∧ f m = true then 1 else 0

/-- The weight of a way: the product of the site weights `g x k` over the sites it visits. -/
def weight (g : ℕ → ℕ → ℚ) (f : Fin n → Bool) : ℚ :=
  ∏ k ∈ Finset.range (n + 1), g (xAt f k) k

/-- Every way across the box with `a` right steps. -/
def paths (a : ℕ) : Finset (Fin n → Bool) :=
  Finset.univ.filter fun f => xAt f n = a

theorem xAt_succ (f : Fin n → Bool) (m : Fin n) :
    xAt f (m.val + 1) = xAt f m.val + (if f m = true then 1 else 0) := by
  unfold xAt
  have e : (if f m = true then 1 else 0) =
      ∑ x : Fin n, if x = m then (if f m = true then 1 else 0) else 0 := by simp
  rw [e, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun x _ => ?_)
  by_cases hx : x = m
  · subst hx; by_cases h : f x = true <;> simp [h]
  · have hv : x.val ≠ m.val := fun h => hx (Fin.ext h)
    by_cases h : f x = true
    · by_cases hl : x.val < m.val
      · simp [h, hl, hx, show x.val < m.val + 1 by omega]
      · simp [h, hl, hx, show ¬ x.val < m.val + 1 by omega]
    · simp [h, hx]

section Swap

variable (i j : Fin n) (hij : j.val = i.val + 1)
include hij

/-- Swapping two adjacent steps changes the position only between them. -/
theorem xAt_swap_ne (f : Fin n → Bool) (k : ℕ) (hk : k ≠ j.val) :
    xAt (f ∘ Equiv.swap i j) k = xAt f k := by
  unfold xAt
  rw [← Equiv.sum_comp (Equiv.swap i j) (fun m => if m.val < k ∧ f m = true then 1 else 0)]
  refine Finset.sum_congr rfl (fun m _ => ?_)
  simp only [Function.comp]
  have key : (Equiv.swap i j m).val < k ↔ m.val < k := by
    by_cases h1 : m = i
    · subst h1; rw [Equiv.swap_apply_left]; omega
    · by_cases h2 : m = j
      · subst h2; rw [Equiv.swap_apply_right]; omega
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
  by_cases h : f (Equiv.swap i j m) = true <;> simp [h, key]

/-- Swapping "up, right" into "right, up" moves the site between them one step toward `+x`. -/
theorem xAt_swap_mid (f : Fin n → Bool) (hi : f i = false) (hj : f j = true) :
    xAt (f ∘ Equiv.swap i j) j.val = xAt f j.val + 1 := by
  rw [hij, xAt_succ, xAt_succ, xAt_swap_ne i j hij f i.val (by omega)]
  simp [Function.comp, Equiv.swap_apply_left, hi, hj]

theorem swap_mem_paths (a : ℕ) {f : Fin n → Bool} (hf : f ∈ paths a) :
    f ∘ Equiv.swap i j ∈ paths a := by
  simp only [paths, Finset.mem_filter, Finset.mem_univ, true_and] at hf ⊢
  rw [xAt_swap_ne i j hij f n (by omega)]; exact hf

/-- **A swap toward `+x` never lowers the weight** when the site weight never decreases toward
    `+x`. -/
theorem weight_swap_ge (g : ℕ → ℕ → ℚ) (hpos : ∀ x k, 0 ≤ g x k)
    (hmono : ∀ x k, g x k ≤ g (x + 1) k) (f : Fin n → Bool) (hi : f i = false)
    (hj : f j = true) :
    weight g f ≤ weight g (f ∘ Equiv.swap i j) := by
  unfold weight
  apply Finset.prod_le_prod
  · intro k _; exact hpos _ _
  · intro k _
    by_cases hk : k = j.val
    · subst hk; rw [xAt_swap_mid i j hij f hi hj]; exact hmono _ _
    · rw [xAt_swap_ne i j hij f k hk]

end Swap

/-- The weighted count of ways that step right at position `m`. -/
def rightWeight (g : ℕ → ℕ → ℚ) (a : ℕ) (m : Fin n) : ℚ :=
  ∑ f ∈ paths (n := n) a, if f m = true then weight g f else 0

/-- **The weighted chance of a right step never increases along the path.** -/
theorem rightWeight_step (g : ℕ → ℕ → ℚ) (hpos : ∀ x k, 0 ≤ g x k)
    (hmono : ∀ x k, g x k ≤ g (x + 1) k) (a : ℕ) (i j : Fin n) (hij : j.val = i.val + 1) :
    rightWeight g a j ≤ rightWeight g a i := by
  unfold rightWeight
  -- split each indicator by the other position
  have split : ∀ (m o : Fin n) (f : Fin n → Bool), (if f m = true then weight g f else 0) =
      (if f m = true ∧ f o = true then weight g f else 0) +
      (if f m = true ∧ f o = false then weight g f else 0) := by
    intro m o f
    by_cases h1 : f m = true <;> by_cases h2 : f o = true <;> simp [h1, h2]
  rw [Finset.sum_congr rfl (fun f _ => split j i f), Finset.sum_congr rfl (fun f _ => split i j f),
    Finset.sum_add_distrib, Finset.sum_add_distrib]
  have hboth : (∑ f ∈ paths (n := n) a, if f j = true ∧ f i = true then weight g f else 0) =
      ∑ f ∈ paths (n := n) a, if f i = true ∧ f j = true then weight g f else 0 := by
    refine Finset.sum_congr rfl (fun f _ => ?_); simp only [and_comm]
  rw [hboth]
  apply add_le_add (le_refl _)
  -- the "up, right" ways inject into the "right, up" ways, and gain weight
  rw [← Finset.sum_filter, ← Finset.sum_filter]
  calc (∑ f ∈ (paths (n := n) a).filter (fun f => f j = true ∧ f i = false), weight g f)
      ≤ ∑ f ∈ (paths (n := n) a).filter (fun f => f j = true ∧ f i = false),
          weight g (f ∘ Equiv.swap i j) := by
        apply Finset.sum_le_sum
        intro f hf
        simp only [Finset.mem_filter] at hf
        exact weight_swap_ge i j hij g hpos hmono f hf.2.2 hf.2.1
    _ = ∑ f ∈ (paths (n := n) a).filter (fun f => f i = true ∧ f j = false), weight g f := by
        refine Finset.sum_nbij' (fun f => f ∘ Equiv.swap i j) (fun f => f ∘ Equiv.swap i j)
          ?_ ?_ ?_ ?_ ?_
        · intro f hf
          simp only [Finset.mem_filter] at hf ⊢
          refine ⟨swap_mem_paths i j hij a hf.1, ?_, ?_⟩
          · simp [Function.comp, Equiv.swap_apply_left, hf.2.1]
          · simp [Function.comp, Equiv.swap_apply_right, hf.2.2]
        · intro f hf
          simp only [Finset.mem_filter] at hf ⊢
          refine ⟨swap_mem_paths i j hij a hf.1, ?_, ?_⟩
          · simp [Function.comp, Equiv.swap_apply_right, hf.2.1]
          · simp [Function.comp, Equiv.swap_apply_left, hf.2.2]
        · intro f _; funext x; simp
        · intro f _; funext x; simp
        · intro f _; rfl

/-- Iterating: `rightWeight` is antitone along the path. -/
theorem rightWeight_antitone (g : ℕ → ℕ → ℚ) (hpos : ∀ x k, 0 ≤ g x k)
    (hmono : ∀ x k, g x k ≤ g (x + 1) k) (a : ℕ) :
    ∀ (i j : Fin n), i ≤ j → rightWeight g a j ≤ rightWeight g a i := by
  intro i j hle
  obtain ⟨d, hd⟩ : ∃ d, j.val = i.val + d := ⟨j.val - i.val, by omega⟩
  induction d generalizing j with
  | zero => have : j = i := Fin.ext (by omega); rw [this]
  | succ d ih =>
    have hlt : i.val + d < n := by omega
    let j' : Fin n := ⟨i.val + d, hlt⟩
    have h1 := ih j' (by simp [Fin.le_def, j']) rfl
    have h2 := rightWeight_step g hpos hmono a j' j (by simp [j']; omega)
    linarith

/-- **A non-increasing sequence front-loads its sum:** `n · Σ_{m<k} p m ≥ k · Σ_m p m`. -/
theorem front_loaded (p : Fin n → ℚ) (hp : ∀ i j : Fin n, i ≤ j → p j ≤ p i) (k : ℕ)
    (hk : k ≤ n) :
    (k : ℚ) * ∑ m, p m ≤ n * ∑ m ∈ Finset.univ.filter (fun m : Fin n => m.val < k), p m := by
  set S := Finset.univ.filter (fun m : Fin n => m.val < k) with hS
  have hcard : S.card = k := by
    have : S = (Finset.range k).attachFin
        (fun m hm => lt_of_lt_of_le (Finset.mem_range.1 hm) hk) := by
      ext i; simp [hS]
    rw [this, Finset.card_attachFin, Finset.card_range]
  -- n·A_S − k·A = Σ_{m∈S} Σ_{m'} (p m − p m')
  have hdiff : (n : ℚ) * ∑ m ∈ S, p m - k * ∑ m, p m =
      ∑ m ∈ S, ∑ m' : Fin n, (p m - p m') := by
    simp only [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, hcard]
    rw [Finset.mul_sum]
  have hsplit : ∀ m ∈ S, ∑ m' : Fin n, (p m - p m') =
      ∑ m' ∈ S, (p m - p m') + ∑ m' ∈ Finset.univ.filter (fun m' : Fin n => ¬ m'.val < k),
        (p m - p m') := by
    intro m _
    rw [hS, Finset.sum_filter_add_sum_filter_not]
  rw [Finset.sum_congr rfl hsplit, Finset.sum_add_distrib] at hdiff
  have hzero : ∑ m ∈ S, ∑ m' ∈ S, (p m - p m') = 0 := by
    simp only [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul]
    rw [← Finset.mul_sum]; ring
  have hpos : 0 ≤ ∑ m ∈ S, ∑ m' ∈ Finset.univ.filter (fun m' : Fin n => ¬ m'.val < k),
      (p m - p m') := by
    apply Finset.sum_nonneg; intro m hm
    apply Finset.sum_nonneg; intro m' hm'
    simp only [hS, Finset.mem_filter, Finset.mem_univ, true_and] at hm hm'
    have : m ≤ m' := by rw [Fin.le_def]; omega
    linarith [hp m m' this]
  linarith

/-- The weighted position sum is the sum of the right-step weights before step `k`. -/
theorem weighted_xAt (g : ℕ → ℕ → ℚ) (a k : ℕ) :
    ∑ f ∈ paths (n := n) a, weight g f * (xAt f k : ℚ) =
      ∑ m ∈ Finset.univ.filter (fun m : Fin n => m.val < k), rightWeight g a m := by
  unfold rightWeight
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun f _ => ?_)
  unfold xAt
  push_cast
  rw [Finset.mul_sum, Finset.sum_filter]
  refine Finset.sum_congr rfl (fun m _ => ?_)
  by_cases h1 : m.val < k <;> by_cases h2 : f m = true <;> simp [h1, h2]

/-- **A frequency gradient bends the average of every way.** If the site weight never decreases
    toward `+x`, the weighted average position after `k` of `n` steps is at least the straight
    line's `k·a/n`: `k·a·Σ W ≤ n·Σ W·x_k`. The average way bows toward the larger weight. -/
theorem gradient_bends_mean (g : ℕ → ℕ → ℚ) (hpos : ∀ x k, 0 ≤ g x k)
    (hmono : ∀ x k, g x k ≤ g (x + 1) k) (a k : ℕ) (hk : k ≤ n) :
    (k : ℚ) * a * (∑ f ∈ paths (n := n) a, weight g f) ≤
      n * ∑ f ∈ paths (n := n) a, weight g f * (xAt f k : ℚ) := by
  have htot : ∑ m : Fin n, rightWeight g a m = a * ∑ f ∈ paths (n := n) a, weight g f := by
    have := weighted_xAt g a n (n := n)
    have hall : Finset.univ.filter (fun m : Fin n => m.val < n) = Finset.univ := by
      ext m; simp
    rw [hall] at this
    rw [← this, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun f hf => ?_)
    simp only [paths, Finset.mem_filter, Finset.mem_univ, true_and] at hf
    rw [hf]; ring
  rw [weighted_xAt, mul_assoc, ← htot]
  exact front_loaded _ (rightWeight_antitone g hpos hmono a) k hk

/-- With no gradient (`g` independent of `x`) every way has the same weight. -/
theorem no_gradient_equal_weight (h : ℕ → ℚ) (f f' : Fin n → Bool) :
    weight (fun _ k => h k) f = weight (fun _ k => h k) f' := rfl

/-! ## Frequency is delay: counting every timed way forces the delay weight

A site whose closure period is `d` ticks (frequency `1/d`) can be left at any one of its `d` ticks.
A *timed way* is a way together with, at each site it visits, the tick at which it leaves. Counting
every timed way once, with no weight chosen, gives each spatial way multiplicity `∏ d`, the product
of the periods it passes through (`card_timed_fiber`). So the plain average over every timed way is
the delay-weighted average over ways (`timed_sum_eq`), and a period that grows toward `+x` bends it
(`timed_ways_bend`). -/

/-- Every timed way: a way across the box, and at each step `k ≤ n` a tick below the period
    `d (x_k) k` of the site it occupies. -/
def timedWays (d : ℕ → ℕ → ℕ) (a : ℕ) : Finset ((Fin n → Bool) × (Fin (n + 1) → ℕ)) :=
  (paths (n := n) a).biUnion fun f =>
    (Fintype.piFinset fun k : Fin (n + 1) => Finset.range (d (xAt f k.val) k.val)).map
      ⟨fun φ => (f, φ), fun _ _ h => (Prod.mk.inj h).2⟩

/-- The timed ways over one spatial way number the product of the periods it passes. -/
theorem card_timed_fiber (d : ℕ → ℕ → ℕ) (f : Fin n → Bool) :
    (Fintype.piFinset fun k : Fin (n + 1) => Finset.range (d (xAt f k.val) k.val)).card =
      ∏ k ∈ Finset.range (n + 1), d (xAt f k) k := by
  rw [Fintype.card_piFinset, ← Fin.prod_univ_eq_prod_range (fun k => d (xAt f k) k)]
  simp

/-- **The average over every timed way is the delay-weighted average over ways.** -/
theorem timed_sum_eq (d : ℕ → ℕ → ℕ) (a k : ℕ) :
    (∑ w ∈ timedWays (n := n) d a, (xAt w.1 k : ℚ)) =
      ∑ f ∈ paths (n := n) a, weight (fun x j => (d x j : ℚ)) f * (xAt f k : ℚ) ∧
    ((timedWays (n := n) d a).card : ℚ) = ∑ f ∈ paths (n := n) a, weight (fun x j => (d x j : ℚ)) f := by
  have hdisj : (↑(paths (n := n) a) : Set (Fin n → Bool)).PairwiseDisjoint fun f =>
      (Fintype.piFinset fun k : Fin (n + 1) => Finset.range (d (xAt f k.val) k.val)).map
        ⟨fun φ => (f, φ), fun _ _ h => (Prod.mk.inj h).2⟩ := by
    intro f _ g _ hfg
    rw [Function.onFun, Finset.disjoint_left]
    intro w hw hw'
    simp only [Finset.mem_map] at hw hw'
    obtain ⟨φ, _, rfl⟩ := hw
    obtain ⟨ψ, _, h⟩ := hw'
    exact hfg (Prod.mk.inj h).1.symm
  have hw : ∀ f : Fin n → Bool, weight (fun x j => (d x j : ℚ)) f =
      ((Fintype.piFinset fun k : Fin (n + 1) => Finset.range (d (xAt f k.val) k.val)).card : ℚ) := by
    intro f; rw [card_timed_fiber, weight]; push_cast; rfl
  constructor
  · rw [timedWays, Finset.sum_biUnion hdisj]
    refine Finset.sum_congr rfl (fun f _ => ?_)
    rw [Finset.sum_map, hw]
    calc _ = ∑ _φ ∈ (Fintype.piFinset fun k : Fin (n + 1) => Finset.range (d (xAt f k.val) k.val)),
          (xAt f k : ℚ) := Finset.sum_congr rfl (fun _ _ => rfl)
      _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]
  · rw [timedWays, Finset.card_biUnion hdisj]
    push_cast
    refine Finset.sum_congr rfl (fun f _ => ?_)
    rw [Finset.card_map, hw]

/-- **Counting every timed way, the average bends toward the longer periods.** If the closure
    period never decreases toward `+x` (frequency never increases), the plain average position over
    every timed way runs ahead of the straight line: `k·a·|timed| ≤ n·Σ_timed x_k`. No weight is
    chosen; the bend comes from counting the ticks. -/
theorem timed_ways_bend (d : ℕ → ℕ → ℕ) (hmono : ∀ x k, d x k ≤ d (x + 1) k) (a k : ℕ)
    (hk : k ≤ n) :
    (k : ℚ) * a * ((timedWays (n := n) d a).card : ℚ) ≤
      n * ∑ w ∈ timedWays (n := n) d a, (xAt w.1 k : ℚ) := by
  obtain ⟨h1, h2⟩ := timed_sum_eq (n := n) d a k
  rw [h1, h2]
  exact gradient_bends_mean (fun x j => (d x j : ℚ)) (fun _ _ => by positivity)
    (fun x j => by exact_mod_cast hmono x j) a k hk

/-! ## Delay is inverse energy: energy moves from high to low

Jim: *"Delay is inverse energy. That's why energy moves from high to low."* A closure that recurs
every `d` ticks carries `E = ħ/d`. Near a mass its delay, in far-away ticks, is `d₀(1 − φ)` with
`φ = Φ/c² < 0`, so the energy a distant observer assigns it is `E₀/(1 − φ)`, which is
`E₀(1 + φ)` up to a second-order remainder `E₀φ²/(1 − φ)` (`delay_energy_expansion`): `E₀ + mΦ`,
Newton's potential energy, with `m = E₀/c²`. And since each timed way is weighted by its delays,
which are inverse energies, the ways run toward lower energy (`ways_flow_to_lower_energy`). -/

/-- **Energy from delay, exactly.** `E₀/(1 − φ) = E₀(1 + φ) + E₀φ²/(1 − φ)`. -/
theorem delay_energy_expansion (E₀ φ : ℚ) (h : φ ≠ 1) :
    E₀ / (1 - φ) = E₀ * (1 + φ) + E₀ * φ ^ 2 / (1 - φ) := by
  have : (1 : ℚ) - φ ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  field_simp
  ring

/-- **Energy moves from high to low.** If the closure energy `1/d` never increases toward `+x`,
    the average over every timed way runs ahead of the straight line toward `+x`. -/
theorem ways_flow_to_lower_energy (d : ℕ → ℕ → ℕ) (hpos : ∀ x k, 0 < d x k)
    (henergy : ∀ x k, (1 : ℚ) / d (x + 1) k ≤ 1 / d x k) (a k : ℕ) (hk : k ≤ n) :
    (k : ℚ) * a * ((timedWays (n := n) d a).card : ℚ) ≤
      n * ∑ w ∈ timedWays (n := n) d a, (xAt w.1 k : ℚ) := by
  refine timed_ways_bend d (fun x j => ?_) a k hk
  have h1 : (0 : ℚ) < d x j := by exact_mod_cast hpos x j
  have h2 : (0 : ℚ) < d (x + 1) j := by exact_mod_cast hpos (x + 1) j
  have := henergy x j
  rw [div_le_div_iff₀ h2 h1, one_mul, one_mul] at this
  exact_mod_cast this

/-! ## Free action at a cut: equal and opposite

Cut a way after `k` of `n` steps. Measured from the straight line, the part before the cut is off by
`D_k = x_k − k·a/n` and the part after by `(a − x_k) − (n − k)·a/n`; these are equal and opposite
(`cut_free_action_opposite`), because the endpoints are fixed. That is the shape of `H0` in
`QLF_PerspectiveAction` (PR #389): a perspective that cuts sees a nonzero residue, the whole sees
none. The identity itself is bookkeeping; the content is its average. With no gradient the average cut
residue is zero (`mean_position_straight`, PR #390); with a gradient it is non-negative at every cut
(`gradient_bends_mean`), so a frequency gradient gives every cut a residue of one sign while the
whole way still balances. -/

/-- **Equal and opposite across any cut.** -/
theorem cut_free_action_opposite (n k a x : ℚ) (hn : n ≠ 0) :
    (x - k * a / n) + ((a - x) - (n - k) * a / n) = 0 := by
  field_simp; ring

/-- **The gradient's cut residue has one sign.** With a site weight that never decreases toward
    `+x`, the weighted mean cut residue `Σ W·(x_k − k·a/n)` is non-negative at every cut. -/
theorem gradient_cut_residue_nonneg (g : ℕ → ℕ → ℚ) (hpos : ∀ x k, 0 ≤ g x k)
    (hmono : ∀ x k, g x k ≤ g (x + 1) k) (a k : ℕ) (hk : k ≤ n) (hn : 0 < n) :
    0 ≤ ∑ f ∈ paths (n := n) a, weight g f * ((xAt f k : ℚ) - k * a / n) := by
  have h := gradient_bends_mean g hpos hmono a k hk
  have hn' : (0 : ℚ) < n := by exact_mod_cast hn
  simp only [mul_sub, Finset.sum_sub_distrib]
  rw [← Finset.sum_mul]
  have : (∑ f ∈ paths (n := n) a, weight g f) * (k * a / n) =
      ((k : ℚ) * a * ∑ f ∈ paths (n := n) a, weight g f) / n := by ring
  rw [this, sub_nonneg, div_le_iff₀ hn']
  linarith [h]

/-! ## Clock and ruler: the second half of the delay

In GR's weak field (isotropic gauge) a mass slows clocks by `d ≈ 1 − Φ` (the `h_tt` half) and shrinks
rulers by the same factor (the `h_xx` half, PPN `γ = 1`). Light crossing one coordinate site then spends
`d` ticks per local step and `d` local steps per site, so its coordinate crossing delay is `d²`, and
the bending is twice the clock-only (Newtonian) value. Timed ways count the ticks a way spends at a
site, so with the crossing delay `d²` the weight is the square of the clock-only weight
(`weight_pow`), the average way still bends toward the mass (`clock_and_ruler_bend`), and for an
exponential delay `r^x` squaring the delay is exactly doubling the gradient (`weight_exp_double`).
That the ruler shrinks by the clock's factor is not assumed: the lattice field equations force it
(`gamma_one`, `QLF_RulerClock`). -/

/-- **A power of the site weight is the power of the way weight.** -/
theorem weight_pow (g : ℕ → ℕ → ℚ) (p : ℕ) (f : Fin n → Bool) :
    weight (fun x k => g x k ^ p) f = weight g f ^ p := by
  unfold weight; exact Finset.prod_pow _ _ _

/-- **Squaring an exponential delay doubles its gradient.** -/
theorem weight_exp_double (r : ℚ) (f : Fin n → Bool) :
    weight (fun x _ => (r ^ x) ^ 2) f = weight (fun x _ => (r ^ 2) ^ x) f := by
  unfold weight
  refine Finset.prod_congr rfl fun k _ => ?_
  simp only [← pow_mul, mul_comm]

/-- **Clock and ruler together still bend toward lower frequency.** Counting every timed way with
    crossing delay `d²` (clock slowed by `d`, `d` local steps per site). -/
theorem clock_and_ruler_bend (d : ℕ → ℕ → ℕ) (hmono : ∀ x k, d x k ≤ d (x + 1) k) (a k : ℕ)
    (hk : k ≤ n) :
    (k : ℚ) * a * ((timedWays (n := n) (fun x j => d x j ^ 2) a).card : ℚ) ≤
      n * ∑ w ∈ timedWays (n := n) (fun x j => d x j ^ 2) a, (xAt w.1 k : ℚ) :=
  timed_ways_bend _ (fun x j => Nat.pow_le_pow_left (hmono x j) 2) a k hk

/-! ## The discrete light cone

The straight line law (`straight_line_law`, `QLF_StraightLineKakeya`) says a history of `n` steps
with net `ℓ¹` displacement `x` and turning count `r` has `x + 2r = n`. Then the interval
`n² − x²` is `4r(n − r)`: zero exactly for a straight (null) history, largest for a closure (at
rest). Stated here from the identity `x + 2r = n` itself, so it holds for any history that obeys it. -/

/-- **The interval is the turning.** If `x + 2r = n`, then `n² − x² = 4r(n − r)`. -/
theorem interval_eq (n x r : ℕ) (h : x + 2 * r = n) :
    (n : ℤ) ^ 2 - (x : ℤ) ^ 2 = 4 * r * ((n : ℤ) - r) := by
  have : (x : ℤ) = n - 2 * r := by omega
  rw [this]; ring

/-- **Null means straight.** The interval vanishes iff there is no turning, for `n > 0`. -/
theorem null_iff_straight (n x r : ℕ) (h : x + 2 * r = n) :
    ((n : ℤ) ^ 2 - (x : ℤ) ^ 2 = 0) ↔ r = 0 := by
  rw [interval_eq n x r h]
  constructor
  · intro h0
    rcases mul_eq_zero.1 h0 with h1 | h1
    · omega
    · omega
  · intro h0; subst h0; ring

/-- **Rest has the largest interval.** For a history of `n` steps, `n² − x² ≤ n²`, with equality
    exactly at `x = 0`, a closure: the walk that goes nowhere ages most. -/
theorem rest_maximizes_interval (n x : ℕ) :
    (n : ℤ) ^ 2 - (x : ℤ) ^ 2 ≤ (n : ℤ) ^ 2 ∧
      ((n : ℤ) ^ 2 - (x : ℤ) ^ 2 = (n : ℤ) ^ 2 ↔ x = 0) := by
  refine ⟨by nlinarith [sq_nonneg (x : ℤ)], ?_⟩
  constructor
  · intro h
    have : (x : ℤ) ^ 2 = 0 := by linarith
    exact_mod_cast pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this
  · intro h; subst h; ring

/-! ## Self-similarity: boxes at every scale

The ways across a two-axis box of `j` steps one way and `2^m − j` the other number `C(2^m, j)`. For
every `0 < j < 2^m` that count is even (`box_ways_even`): only the two straight ways survive mod 2.
This is the doubling self-similarity of Pascal's triangle mod 2, the Sierpinski pattern (Lucas 1878),
and the box recursion `ways_recursion` (PR #390) is the rule that generates it scale by scale. -/

/-- **At every scale `2^m`, only the straight ways are odd in number.** -/
theorem box_ways_even (m j : ℕ) (hj0 : j ≠ 0) (hj : j ≠ 2 ^ m) : 2 ∣ (2 ^ m).choose j :=
  Nat.Prime.dvd_choose_pow Nat.prime_two hj0 hj

end QLF.FrequencyGradient
