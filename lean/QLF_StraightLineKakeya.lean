-- QLF_StraightLineKakeya.lean
-- The straight line law as one number, and finite-field Kakeya in the plane.
--
-- Companion to [`Straight_Line_Kakeya.md`](../Straight_Line_Kakeya.md).
--
-- Part A. The straight line law of `No_Continuum_Conjecture.md` §3 (S1, S2) collapses into a single
-- identity. For a twist history `h`, let the *turning count* be `Σ_a min(n_a⁺, n_a⁻)` over the four
-- conjugate pairs. Then
--
--     |x(h)|₁ + 2·turning(h) = |h|                               (`straight_line_law`)
--
-- so a straight (geodesic) history is `turning = 0` and a ZFA closure is `2·turning = |h|`: the two
-- ends of one scale. S1 (no closure is straight) and S2 (slower than one step per step needs a
-- reversal) are corollaries.
--
-- Part B. Finite-field Kakeya in the plane: a subset of `F × F` that contains a full line of every
-- slope has at least `q(q+1)/2` points, `q = |F|`. Classical and elementary (two lines of different
-- slopes meet at most once); Dvir (2009) proved the analogue in every dimension.
--
-- No axioms.

import Mathlib.Algebra.Field.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.NumberTheory.Real.Irrational
import QLF_TwistAlphabet

namespace QLF.StraightLineKakeya

open QLF

/-! ## Part A. The straight line law as one number -/

/-- Net displacement along one axis, from its two signed counts: `|p − n|` in `ℕ`. -/
def disp (p n : ℕ) : ℕ := max p n - min p n

/-- The `ℓ¹` length of a history's net displacement `x(h) ∈ ℤ⁴`. -/
def netL1 (h : List Twist) : ℕ :=
  disp (h.count .up) (h.count .down) + disp (h.count .right) (h.count .left) +
  disp (h.count .slash) (h.count .backslash) + disp (h.count .plus) (h.count .minus)

/-- The *turning count*: on each axis, how many steps are undone by a step the other way. -/
def turning (h : List Twist) : ℕ :=
  min (h.count .up) (h.count .down) + min (h.count .right) (h.count .left) +
  min (h.count .slash) (h.count .backslash) + min (h.count .plus) (h.count .minus)

/-- The derived `BEq` on twists agrees with equality. -/
theorem twist_beq_eq (a b : Twist) : (a == b) = decide (a = b) := by
  cases a <;> cases b <;> rfl

/-- A history's length is the sum of its eight twist counts. -/
theorem length_eq_counts (h : List Twist) :
    h.length = h.count .up + h.count .down + h.count .right + h.count .left +
      h.count .slash + h.count .backslash + h.count .plus + h.count .minus := by
  induction h with
  | nil => rfl
  | cons t h ih =>
    cases t <;> simp [List.count_cons, ih, twist_beq_eq] <;> omega

/-- **The straight line law, one identity.** Net displacement plus twice the turning count is the
    length. -/
theorem straight_line_law (h : List Twist) : netL1 h + 2 * turning h = h.length := by
  rw [length_eq_counts]; unfold netL1 turning disp; omega

/-- The turning count is at most half the length. -/
theorem two_turning_le_length (h : List Twist) : 2 * turning h ≤ h.length := by
  have := straight_line_law h; omega

/-- **Straight means no turning.** A history is geodesic (`|x|₁ = |h|`) iff its turning count is
    zero. -/
theorem straight_iff_no_turning (h : List Twist) : netL1 h = h.length ↔ turning h = 0 := by
  have := straight_line_law h
  exact ⟨fun e => by omega, fun e => by omega⟩

/-- A history is back at the origin (`|x|₁ = 0`) iff it is count balanced. -/
theorem netL1_eq_zero_iff (h : List Twist) : netL1 h = 0 ↔ countBalanced h := by
  unfold netL1 disp countBalanced
  constructor
  · intro hz; refine ⟨?_, ?_, ?_, ?_⟩ <;> omega
  · rintro ⟨h1, h2, h3, h4⟩; omega

/-- **Closure means full turning.** A history is a ZFA closure (count balanced, hence Pauli closed
    by `count_balanced_pauli_closed`) iff every step is undone: `2·turning = |h|`. -/
theorem closure_iff_full_turning (h : List Twist) :
    countBalanced h ↔ 2 * turning h = h.length := by
  rw [← netL1_eq_zero_iff]; have := straight_line_law h
  exact ⟨fun e => by omega, fun e => by omega⟩

/-- **S1. No closure is a straight line.** -/
theorem closure_not_straight (h : List Twist) (hc : countBalanced h) (hne : h ≠ []) :
    netL1 h < h.length := by
  have h0 := (netL1_eq_zero_iff h).2 hc
  have hpos : 0 < h.length := by
    cases h with
    | nil => exact absurd rfl hne
    | cons _ t => exact Nat.succ_pos t.length
  omega

/-- **S2. Net motion slower than one step per step needs a reversal.** A history falls short of a
    straight line iff some axis carries both a twist and its conjugate. -/
theorem slower_iff_reversal (h : List Twist) :
    netL1 h < h.length ↔
      (0 < h.count .up ∧ 0 < h.count .down) ∨ (0 < h.count .right ∧ 0 < h.count .left) ∨
      (0 < h.count .slash ∧ 0 < h.count .backslash) ∨ (0 < h.count .plus ∧ 0 < h.count .minus) := by
  have := straight_line_law h
  unfold turning at this
  constructor
  · intro hlt
    rcases Nat.eq_zero_or_pos (min (h.count .up) (h.count .down)) with h1 | h1
    · rcases Nat.eq_zero_or_pos (min (h.count .right) (h.count .left)) with h2 | h2
      · rcases Nat.eq_zero_or_pos (min (h.count .slash) (h.count .backslash)) with h3 | h3
        · rcases Nat.eq_zero_or_pos (min (h.count .plus) (h.count .minus)) with h4 | h4
          · exact absurd hlt (by omega)
          · exact Or.inr (Or.inr (Or.inr ⟨by omega, by omega⟩))
        · exact Or.inr (Or.inr (Or.inl ⟨by omega, by omega⟩))
      · exact Or.inr (Or.inl ⟨by omega, by omega⟩)
    · exact Or.inl ⟨by omega, by omega⟩
  · rintro (⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩) <;> omega

/-- One step leaves the origin by exactly one unit. -/
theorem one_step_netL1 (t : Twist) : netL1 [t] = 1 := by
  cases t <;> decide

/-- **Every nonempty history leaves the origin first.** Its one-step prefix sits at `ℓ¹` distance
    exactly 1. This is why, in the spacetime constructor, the first possibilities never sit at the
    centre: a closure is a walk out and back, never a point. -/
theorem first_step_leaves_origin (t : Twist) (h : List Twist) :
    ∃ p, p <+: t :: h ∧ netL1 p = 1 :=
  ⟨[t], List.prefix_append [t] h, one_step_netL1 t⟩

/-! ## Part B. Finite-field Kakeya in the plane -/

section Kakeya

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- The line through `b` with slope `m`: `{(b₁ + t, b₂ + m·t) : t ∈ F}`. -/
def line (b : F × F) (m : F) : Finset (F × F) :=
  Finset.univ.image fun t => (b.1 + t, b.2 + m * t)

/-- A line has `q` points. -/
theorem card_line (b : F × F) (m : F) : (line b m).card = Fintype.card F := by
  unfold line
  rw [Finset.card_image_of_injective _ ?_, Finset.card_univ]
  intro s t hst
  have := congrArg Prod.fst hst
  simpa using this

/-- **Two lines of different slopes meet in at most one point.** -/
theorem card_line_inter_le_one (b c : F × F) {m m' : F} (hm : m ≠ m') :
    (line b m ∩ line c m').card ≤ 1 := by
  rw [Finset.card_le_one]
  intro p hp p' hp'
  simp only [line, Finset.mem_inter, Finset.mem_image, Finset.mem_univ, true_and] at hp hp'
  obtain ⟨⟨t, rfl⟩, ⟨s, hs⟩⟩ := hp
  obtain ⟨⟨t', rfl⟩, ⟨s', hs'⟩⟩ := hp'
  simp only [Prod.mk.injEq] at hs hs'
  obtain ⟨hs1, hs2⟩ := hs
  obtain ⟨hs1', hs2'⟩ := hs'
  have key : (m - m') * (t - t') = 0 := by
    have e1 : s = b.1 + t - c.1 := by linear_combination hs1
    have e2 : s' = b.1 + t' - c.1 := by linear_combination hs1'
    subst e1 e2
    linear_combination hs2' - hs2
  rcases mul_eq_zero.1 key with h | h
  · exact absurd (sub_eq_zero.1 h) hm
  · have htt := sub_eq_zero.1 h
    subst htt
    rfl

/-- The union of chosen lines over a set of slopes. -/
def lineUnion (b : F → F × F) (S : Finset F) : Finset (F × F) :=
  S.biUnion fun m => line (b m) m

/-- Counting bound for a union of lines with distinct slopes: `2|U| + s² ≥ s(2q+1)`, i.e.
    `|U| ≥ Σ_{k<s} (q − k)`. -/
theorem lineUnion_card_bound (b : F → F × F) (S : Finset F) :
    S.card * (2 * Fintype.card F + 1) ≤ 2 * (lineUnion b S).card + S.card * S.card := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert m S hmS ih =>
    have hU : lineUnion b (insert m S) = line (b m) m ∪ lineUnion b S := by
      simp [lineUnion, Finset.biUnion_insert]
    have hinter : (line (b m) m ∩ lineUnion b S).card ≤ S.card := by
      unfold lineUnion
      rw [Finset.inter_biUnion]
      calc (S.biUnion fun m' => line (b m) m ∩ line (b m') m').card
          ≤ ∑ m' ∈ S, (line (b m) m ∩ line (b m') m').card := Finset.card_biUnion_le
        _ ≤ ∑ _m' ∈ S, 1 := by
            apply Finset.sum_le_sum
            intro m' hm'
            exact card_line_inter_le_one _ _ (fun h => hmS (h ▸ hm'))
        _ = S.card := by simp
    have hstep := Finset.card_union_add_card_inter (line (b m) m) (lineUnion b S)
    rw [card_line] at hstep
    rw [hU, Finset.card_insert_of_notMem hmS]
    nlinarith [hstep, hinter, ih]

omit [DecidableEq F] in
/-- **On a finite field every straight line closes.** Stepping `q` times along direction `(1, m)`
    returns to the start, because `q = 0` in `F`. Contrast S1 (`closure_not_straight`): on the
    unbounded lattice `ℤ⁴` no closure is straight. The straight line law is a fact about an
    unbounded substrate; on a periodic one, straight lines are closures. -/
theorem straight_line_closes (m : F) :
    (Fintype.card F) • ((1 : F), m) = 0 := by
  ext <;> simp

/-- A plane Kakeya set: it contains a full line of every slope. -/
def IsKakeya (K : Finset (F × F)) : Prop :=
  ∀ m : F, ∃ b : F × F, line b m ⊆ K

/-- **Finite-field Kakeya in the plane.** A set containing a line of every slope has at least
    `q(q+1)/2` points: it is two-dimensional, `≥ q²/2`, though only `q` lines of `q` points each are
    required. -/
theorem kakeya_plane (K : Finset (F × F)) (hK : IsKakeya K) :
    Fintype.card F * (Fintype.card F + 1) ≤ 2 * K.card := by
  choose b hb using hK
  have hsub : lineUnion b Finset.univ ⊆ K := by
    intro p hp
    simp only [lineUnion, Finset.mem_biUnion, Finset.mem_univ, true_and] at hp
    obtain ⟨m, hm⟩ := hp
    exact hb m hm
  have hcard := Finset.card_le_card hsub
  have hbound := lineUnion_card_bound b Finset.univ
  rw [Finset.card_univ] at hbound
  nlinarith [hcard, hbound]

end Kakeya

/-! ## Part C. Every way between two points averages to the straight line

Fix the steps a path takes (how many of each twist) and let the order vary. `ways c` is the set of
*every* ordering with step counts `c`: every way to make those steps. No single way need be straight,
but their average is: after `k` of `n` steps the mean count of each twist is exactly `k/n` of its
total, so the mean position is `(k/n)·x`, the straight segment from the start to the end, traversed
at uniform speed. With no conjugate pair in `c` (turning count 0) these are the shortest paths;
with turning they are longer paths to the same endpoint, and the statement still holds. -/

section EveryWay

variable {α : Type*} [Fintype α] [DecidableEq α] {n : ℕ}

/-- Every ordering of `n` steps with step counts `c`. -/
def ways (c : α → ℕ) : Finset (Fin n → α) :=
  Finset.univ.filter fun f => ∀ t, (Finset.univ.filter fun i => f i = t).card = c t

/-- How many of the first `k` steps of `f` are `t`. -/
def visits (f : Fin n → α) (t : α) (k : ℕ) : ℕ :=
  (Finset.univ.filter fun i : Fin n => i.val < k ∧ f i = t).card

theorem card_filter_perm (σ : Equiv.Perm (Fin n)) (p : Fin n → Prop) [DecidablePred p] :
    (Finset.univ.filter fun x => p (σ x)).card = (Finset.univ.filter p).card :=
  Finset.card_equiv σ (by simp)

/-- Reordering steps keeps every way a way. -/
theorem comp_perm_mem {c : α → ℕ} {f : Fin n → α} (hf : f ∈ ways c) (σ : Equiv.Perm (Fin n)) :
    f ∘ σ ∈ ways c := by
  simp only [ways, Finset.mem_filter, Finset.mem_univ, true_and, Function.comp] at hf ⊢
  intro t
  rw [card_filter_perm σ (fun x => f x = t)]
  exact hf t

/-- Every step position is alike: the number of ways with `t` at position `i` does not depend
    on `i`. -/
theorem position_sum_eq (c : α → ℕ) (t : α) (i j : Fin n) :
    (∑ f ∈ ways c, if f i = t then 1 else 0 : ℕ) = ∑ f ∈ ways c, if f j = t then 1 else 0 := by
  refine Finset.sum_bij' (fun f _ => f ∘ Equiv.swap i j) (fun f _ => f ∘ Equiv.swap i j)
    (fun f hf => comp_perm_mem hf _) (fun f hf => comp_perm_mem hf _) ?_ ?_ ?_
  · intro f _; funext x; simp [Equiv.swap_apply_self]
  · intro f _; funext x; simp [Equiv.swap_apply_self]
  · intro f _; simp [Equiv.swap_apply_right]

/-- Summed over positions, each way contributes its count of `t`. -/
theorem total_sum (c : α → ℕ) (t : α) :
    (∑ i : Fin n, ∑ f ∈ ways c, if f i = t then 1 else 0 : ℕ) = c t * (ways (n := n) c).card := by
  rw [Finset.sum_comm]
  have : ∀ f ∈ ways (n := n) c, (∑ i : Fin n, if f i = t then 1 else 0 : ℕ) = c t := by
    intro f hf
    simp only [ways, Finset.mem_filter, Finset.mem_univ, true_and] at hf
    rw [Finset.sum_boole, ← hf t]; simp
  rw [Finset.sum_congr rfl this, Finset.sum_const, smul_eq_mul, mul_comm]

/-- At any one position, `n` times the number of ways with `t` there is `c t` times the number of
    ways. -/
theorem position_sum (c : α → ℕ) (t : α) (i : Fin n) :
    n * (∑ f ∈ ways c, if f i = t then 1 else 0 : ℕ) = c t * (ways (n := n) c).card := by
  rw [← total_sum c t]
  have : ∀ j : Fin n, (∑ f ∈ ways c, if f j = t then 1 else 0 : ℕ) =
      ∑ f ∈ ways c, if f i = t then 1 else 0 := fun j => position_sum_eq c t j i
  rw [Finset.sum_congr rfl (fun j _ => this j), Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, smul_eq_mul]

/-- **Every way averages to the straight line.** Summed over every ordering, the number of `t`
    steps among the first `k` is `k/n` of the total: `n·Σ visits = k·c(t)·|ways|`, for `k ≤ n`. -/
theorem mean_visits (c : α → ℕ) (t : α) (k : ℕ) (hk : k ≤ n) :
    n * (∑ f ∈ ways (n := n) c, visits f t k) = k * c t * (ways (n := n) c).card := by
  have hv : ∀ f : Fin n → α, visits f t k =
      ∑ i ∈ (Finset.univ.filter fun i : Fin n => i.val < k), if f i = t then 1 else 0 := by
    intro f
    rw [Finset.sum_boole, visits, Finset.filter_filter, Nat.cast_id]
  simp_rw [hv]
  rw [Finset.sum_comm, Finset.mul_sum]
  have hcard : (Finset.univ.filter fun i : Fin n => i.val < k).card = k := by
    have : (Finset.univ.filter fun i : Fin n => i.val < k) =
        (Finset.range k).attachFin (fun m hm => lt_of_lt_of_le (Finset.mem_range.1 hm) hk) := by
      ext i; simp
    rw [this, Finset.card_attachFin, Finset.card_range]
  rw [Finset.sum_congr rfl (fun i _ => position_sum c t i), Finset.sum_const, hcard, smul_eq_mul]
  ring

/-- **The mean position is the straight segment.** Along the axis of a twist `p` and its conjugate
    `q`, the net position after `k` steps, summed over every way, is `k/n` of the net displacement:
    `n·Σ (visits p − visits q) = k·(c p − c q)·|ways|`. -/
theorem mean_position_straight (c : α → ℕ) (p q : α) (k : ℕ) (hk : k ≤ n) :
    (n : ℤ) * (∑ f ∈ ways (n := n) c, ((visits f p k : ℤ) - visits f q k)) =
      k * ((c p : ℤ) - c q) * (ways (n := n) c).card := by
  rw [Finset.sum_sub_distrib, mul_sub]
  have hp := mean_visits c p k hk
  have hq := mean_visits c q k hk
  have hp' : (n : ℤ) * ∑ f ∈ ways (n := n) c, (visits f p k : ℤ) = k * c p * (ways (n := n) c).card := by
    exact_mod_cast hp
  have hq' : (n : ℤ) * ∑ f ∈ ways (n := n) c, (visits f q k : ℤ) = k * c q * (ways (n := n) c).card := by
    exact_mod_cast hq
  rw [hp', hq']; ring

/-! ### The cube of possibility

Start from the cube: the walk from one corner of an `N × N × N` cube to the opposite corner, one
step along an axis at a time, `N` steps on each of the three axes. Every ordering is a shortest
path (no step is undone), none of them is the diagonal, and their average is exactly the diagonal. -/

/-- **The cube's diagonal is the average of every way across it.** Among all orderings of `N`
    steps on each of three axes, the mean number of steps along any one axis after `k` steps is
    `k/3`: the average path runs straight down the main diagonal. -/
theorem cube_diagonal (N : ℕ) (hN : 0 < N) (a : Fin 3) (k : ℕ) (hk : k ≤ 3 * N) :
    3 * (∑ f ∈ ways (n := 3 * N) (fun _ : Fin 3 => N), visits f a k) =
      k * (ways (n := 3 * N) (fun _ : Fin 3 => N)).card := by
  have h := mean_visits (n := 3 * N) (fun _ : Fin 3 => N) a k hk
  have h' : N * (3 * (∑ f ∈ ways (n := 3 * N) (fun _ : Fin 3 => N), visits f a k)) =
      N * (k * (ways (n := 3 * N) (fun _ : Fin 3 => N)).card) := by
    rw [← mul_assoc, mul_comm N 3, h]; ring
  exact Nat.eq_of_mul_eq_mul_left hN h'

/-- The unit cube: six ways from a corner to the opposite corner (`3!`, one per order of the
    three axes). -/
theorem unit_cube_ways : (ways (n := 3) (fun _ : Fin 3 => 1)).card = 6 := by decide

/-- The `2 × 2 × 2` cube: ninety ways (`6!/(2!)³`). -/
theorem cube_two_ways : (ways (n := 6) (fun _ : Fin 3 => 2)).card = 90 := by decide

/-! ### Every step opens a new box: the recursion

From any corner the steps still to take form a smaller box with the same far corner. Counting by
first step: the ways across a box are the ways across each box one step in (Pascal's pyramid in
three dimensions). And since the ways still open from a corner are exactly the ways of the remaining
step counts, `mean_position_straight` applies to them: after every step the average is the straight
line from the current corner to the target. -/

omit [Fintype α] in
theorem card_filter_succ (g : Fin (n + 1) → α) (s : α) :
    (Finset.univ.filter fun i => g i = s).card =
      (if g 0 = s then 1 else 0) + (Finset.univ.filter fun i : Fin n => g i.succ = s).card := by
  rw [Finset.card_filter, Finset.card_filter, Fin.sum_univ_succ]

/-- The ways that start with step `t` are the ways of the remaining counts: dropping the first
    step is a bijection. -/
theorem card_ways_first (c : α → ℕ) (t : α) (ht : 0 < c t) :
    ((ways (n := n + 1) c).filter fun f => f 0 = t).card =
      (ways (n := n) (Function.update c t (c t - 1))).card := by
  refine Finset.card_bij' (fun f _ => Fin.tail f) (fun g _ => Fin.cons t g) ?_ ?_ ?_ ?_
  · intro f hf
    simp only [Finset.mem_filter, ways, Finset.mem_univ, true_and] at hf ⊢
    obtain ⟨hc, h0⟩ := hf
    intro s
    have := card_filter_succ f s
    rw [hc s, h0] at this
    by_cases hs : s = t
    · subst hs
      simp only [↓reduceIte] at this
      rw [Function.update_self]
      have e : (Finset.univ.filter fun i : Fin n => f i.succ = s).card = c s - 1 := by omega
      exact e
    · have hts : ¬ t = s := fun h => hs h.symm
      simp only [hts, ↓reduceIte] at this
      rw [Function.update_of_ne hs]
      have e : (Finset.univ.filter fun i : Fin n => f i.succ = s).card = c s := by omega
      exact e
  · intro g hg
    simp only [Finset.mem_filter, ways, Finset.mem_univ, true_and] at hg ⊢
    refine ⟨?_, by simp⟩
    intro s
    rw [card_filter_succ]
    simp only [Fin.cons_zero, Fin.cons_succ]
    rw [hg s]
    by_cases hs : s = t
    · subst hs; simp [Function.update_self]; omega
    · have hts : ¬ t = s := fun h => hs h.symm
      simp [hts, Function.update_of_ne hs]
  · intro f hf
    simp only [Finset.mem_filter] at hf
    rw [← hf.2]; exact Fin.cons_self_tail f
  · intro g _; exact Fin.tail_cons (α := fun _ => α) t g

/-- A way never starts with a step it has none of. -/
theorem card_ways_first_zero (c : α → ℕ) (t : α) (ht : c t = 0) :
    ((ways (n := n + 1) c).filter fun f => f 0 = t).card = 0 := by
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro f hf h0
  simp only [ways, Finset.mem_filter, Finset.mem_univ, true_and] at hf
  have := card_filter_succ f t
  rw [hf t, ht, h0] at this
  simp only [↓reduceIte] at this
  omega

/-- **Every step opens a new box.** The ways across a box are the sum, over the first step, of the
    ways across the box that step leaves. -/
theorem ways_recursion (c : α → ℕ) :
    (ways (n := n + 1) c).card =
      ∑ t, if 0 < c t then (ways (n := n) (Function.update c t (c t - 1))).card else 0 := by
  rw [Finset.card_eq_sum_card_fiberwise (f := fun f => f 0) (t := Finset.univ)
    (fun _ _ => Finset.mem_univ _)]
  refine Finset.sum_congr rfl (fun t _ => ?_)
  split_ifs with ht
  · exact card_ways_first c t ht
  · exact card_ways_first_zero c t (by omega)

/-! ### On the twist alphabet: tie to closures -/

instance : Fintype Twist where
  elems := {.up, .down, .left, .right, .slash, .backslash, .plus, .minus}
  complete := by intro x; cases x <;> decide

/-- A step-count vector on the eight twists is *balanced* when each twist and its conjugate occur
    equally often: every ordering of it is a ZFA closure (`countBalanced`). -/
def StepsBalanced (c : Twist → ℕ) : Prop :=
  c .up = c .down ∧ c .right = c .left ∧ c .slash = c .backslash ∧ c .plus = c .minus

/-- Counting a twist in `List.ofFn f` is summing its indicator over positions. -/
theorem count_ofFn_sum : ∀ {m : ℕ} (f : Fin m → Twist) (t : Twist),
    (List.ofFn f).count t = ∑ i, if f i = t then 1 else 0
  | 0, f, t => by simp
  | m + 1, f, t => by
    rw [List.ofFn_succ, List.count_cons, count_ofFn_sum (fun i => f i.succ) t, Fin.sum_univ_succ,
      twist_beq_eq]
    by_cases h : f 0 = t <;> simp [h, add_comm]

/-- Every ordering of a step-count vector has exactly those counts: each way, read as a twist
    history, has `List.count t = c t`. -/
theorem ways_count {c : Twist → ℕ} {f : Fin n → Twist} (hf : f ∈ ways c) (t : Twist) :
    (List.ofFn f).count t = c t := by
  simp only [ways, Finset.mem_filter, Finset.mem_univ, true_and] at hf
  rw [← hf t, count_ofFn_sum, Finset.card_filter]

/-- **Every way of a balanced step set is a ZFA closure.** -/
theorem ways_closed {c : Twist → ℕ} (hc : StepsBalanced c) {f : Fin n → Twist}
    (hf : f ∈ ways c) : countBalanced (List.ofFn f) := by
  obtain ⟨h1, h2, h3, h4⟩ := hc
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [ways_count hf] <;> omega

/-- Every way of a step set has the same turning count, fixed by the step set. -/
theorem ways_turning {c : Twist → ℕ} {f : Fin n → Twist} (hf : f ∈ ways c) :
    turning (List.ofFn f) = min (c .up) (c .down) + min (c .right) (c .left) +
      min (c .slash) (c .backslash) + min (c .plus) (c .minus) := by
  unfold turning; simp only [ways_count hf]

/-- **The average closure stays at the origin.** For a balanced step set, every way is a closure,
    and summed over every way the net position along the `^v` axis is zero after every number of
    steps. The same holds on each axis. A single closure wanders out and back; the average of every
    closure never leaves the start. -/
theorem closure_mean_at_origin (c : Twist → ℕ) (hc : StepsBalanced c) (k : ℕ) (hk : k ≤ n) :
    (n : ℤ) * (∑ f ∈ ways (n := n) c, ((visits f .up k : ℤ) - visits f .down k)) = 0 := by
  rw [mean_position_straight c .up .down k hk, hc.1]; ring

/-! ### The spectrum of a way: same zero-frequency part, same energy, white on average

Read a way's steps along one axis as a signal: `+1` for the twist `p`, `−1` for its conjugate `q`,
`0` otherwise. Its zero-frequency component is the sum (the net displacement) and, by Parseval, its
total spectral energy is `n` times the sum of squares. Both are the same for every way. Averaged over
every way, the product of the signal at two different positions does not depend on which two
(`pair_sum_eq`), so the averaged autocorrelation is a spike plus a constant: by Wiener–Khinchin, a
flat (white) spectrum away from zero frequency. The same pair symmetry gives the exact spread of the
ways around the straight line (`mean_sq_visits`). -/

/-- The signal of a way along the `p`/`q` axis. -/
def sig (p q : α) (a : α) : ℤ := if a = p then 1 else if a = q then -1 else 0

omit [Fintype α] in
theorem card_filter_eq_sum (f : Fin n → α) (t : α) :
    ((Finset.univ.filter fun i => f i = t).card : ℤ) = ∑ i, if f i = t then (1 : ℤ) else 0 := by
  rw [Finset.card_filter]; push_cast; rfl

/-- **Every way has the same zero-frequency part:** the sum of its signal is the net displacement. -/
theorem way_dc (c : α → ℕ) (p q : α) (hpq : p ≠ q) {f : Fin n → α} (hf : f ∈ ways c) :
    ∑ i, sig p q (f i) = (c p : ℤ) - c q := by
  simp only [ways, Finset.mem_filter, Finset.mem_univ, true_and] at hf
  have h1 := card_filter_eq_sum f p
  have h2 := card_filter_eq_sum f q
  rw [hf p] at h1; rw [hf q] at h2
  rw [h1, h2, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  unfold sig
  by_cases a : f i = p
  · subst a; simp [hpq]
  · by_cases b : f i = q <;> simp [a, b, Ne.symm hpq]

/-- **Every way has the same energy:** the sum of the squared signal is the number of steps on the
    axis. With Parseval, every way's total spectral energy is the same. -/
theorem way_energy (c : α → ℕ) (p q : α) (hpq : p ≠ q) {f : Fin n → α} (hf : f ∈ ways c) :
    ∑ i, sig p q (f i) ^ 2 = (c p : ℤ) + c q := by
  simp only [ways, Finset.mem_filter, Finset.mem_univ, true_and] at hf
  have h1 := card_filter_eq_sum f p
  have h2 := card_filter_eq_sum f q
  rw [hf p] at h1; rw [hf q] at h2
  rw [h1, h2, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  unfold sig
  by_cases a : f i = p
  · subst a; simp [hpq]
  · by_cases b : f i = q <;> simp [a, b, Ne.symm hpq]

/-- Any ordered pair of distinct positions can be carried to any other by a permutation. -/
theorem exists_perm_pair {i j i' j' : Fin n} (hij : i ≠ j) (hij' : i' ≠ j') :
    ∃ σ : Equiv.Perm (Fin n), σ i' = i ∧ σ j' = j := by
  set k := Equiv.swap i' i j' with hk
  have hki : k ≠ i := by
    intro h
    have : Equiv.swap i' i j' = Equiv.swap i' i i' := by rw [← hk, h, Equiv.swap_apply_left]
    exact hij' ((Equiv.swap i' i).injective this).symm
  refine ⟨(Equiv.swap i' i).trans (Equiv.swap k j), ?_, ?_⟩
  · simp only [Equiv.trans_apply, Equiv.swap_apply_left]
    exact Equiv.swap_apply_of_ne_of_ne (Ne.symm hki) hij
  · simp only [Equiv.trans_apply]
    rw [← hk, Equiv.swap_apply_left]

/-- **Every pair of positions is alike.** Summed over every way, the product of a function at two
    distinct positions does not depend on which two. -/
theorem pair_sum_eq (c : α → ℕ) (g : α → α → ℤ) {i j i' j' : Fin n} (hij : i ≠ j)
    (hij' : i' ≠ j') :
    ∑ f ∈ ways c, g (f i) (f j) = ∑ f ∈ ways c, g (f i') (f j') := by
  obtain ⟨σ, h1, h2⟩ := exists_perm_pair hij hij'
  refine Finset.sum_bij' (fun f _ => f ∘ σ) (fun f _ => f ∘ σ.symm)
    (fun f hf => comp_perm_mem hf _) (fun f hf => comp_perm_mem hf _) ?_ ?_ ?_
  · intro f _; funext x; simp
  · intro f _; funext x; simp
  · intro f _
    simp only [Function.comp, h1, h2]

/-- **White on average.** Summed over every way, the autocorrelation of the signal at two distinct
    positions is the same for every pair: the averaged autocorrelation is a spike at lag zero plus a
    constant, whose spectrum is flat away from zero frequency (Wiener–Khinchin). -/
theorem autocorrelation_flat (c : α → ℕ) (p q : α) {i j i' j' : Fin n} (hij : i ≠ j)
    (hij' : i' ≠ j') :
    ∑ f ∈ ways c, sig p q (f i) * sig p q (f j) =
      ∑ f ∈ ways c, sig p q (f i') * sig p q (f j') :=
  pair_sum_eq c (fun a b => sig p q a * sig p q b) hij hij'

/-- Indicator of a step, in `ℤ`. -/
def ind (t a : α) : ℤ := if a = t then 1 else 0

omit [Fintype α] in
/-- For one way, the sum of `ind` over a set of positions, squared, splits into the diagonal and
    the off-diagonal pairs. -/
theorem sq_sum_split (f : Fin n → α) (t : α) (S : Finset (Fin n)) :
    (∑ i ∈ S, ind t (f i)) ^ 2 =
      (∑ i ∈ S, ind t (f i)) + ∑ x ∈ S.offDiag, ind t (f x.1) * ind t (f x.2) := by
  have hsq : ∀ a : α, ind t a * ind t a = ind t a := by
    intro a; unfold ind; split_ifs <;> simp
  rw [sq, Finset.sum_mul_sum, ← Finset.sum_product']
  rw [← Finset.sum_filter_add_sum_filter_not (S ×ˢ S) (fun x => x.1 = x.2)]
  congr 1
  · rw [Finset.sum_filter]
    rw [Finset.sum_product]
    refine Finset.sum_congr rfl (fun i hi => ?_)
    rw [Finset.sum_ite_eq S i]
    simp [hi, hsq]
  · refine Finset.sum_congr ?_ (fun _ _ => rfl)
    ext x; simp [Finset.mem_offDiag, and_assoc]

/-- **The pair count.** For distinct positions `i ≠ j`,
    `n(n−1) · Σ_ways [f i = t][f j = t] = c(c−1) · |ways|`. -/
theorem pair_count (c : α → ℕ) (t : α) {i j : Fin n} (hij : i ≠ j) :
    ((n : ℤ) * n - n) * (∑ f ∈ ways c, ind t (f i) * ind t (f j)) =
      ((c t : ℤ) * c t - c t) * (ways (n := n) c).card := by
  have hway : ∀ f ∈ ways (n := n) c,
      ∑ x ∈ (Finset.univ : Finset (Fin n)).offDiag, ind t (f x.1) * ind t (f x.2) =
        (c t : ℤ) * c t - c t := by
    intro f hf
    have hs : ∑ i, ind t (f i) = (c t : ℤ) := by
      simp only [ways, Finset.mem_filter, Finset.mem_univ, true_and] at hf
      rw [← hf t, card_filter_eq_sum]; rfl
    have := sq_sum_split f t Finset.univ
    rw [hs] at this
    linarith [this]
  have hsum : ∑ f ∈ ways (n := n) c,
      ∑ x ∈ (Finset.univ : Finset (Fin n)).offDiag, ind t (f x.1) * ind t (f x.2) =
        ((c t : ℤ) * c t - c t) * (ways (n := n) c).card := by
    rw [Finset.sum_congr rfl hway, Finset.sum_const, nsmul_eq_mul, mul_comm]
  rw [Finset.sum_comm] at hsum
  have hconst : ∀ x ∈ (Finset.univ : Finset (Fin n)).offDiag,
      ∑ f ∈ ways c, ind t (f x.1) * ind t (f x.2) = ∑ f ∈ ways c, ind t (f i) * ind t (f j) := by
    intro x hx
    rw [Finset.mem_offDiag] at hx
    exact pair_sum_eq c (fun a b => ind t a * ind t b) hx.2.2 hij
  rw [Finset.sum_congr rfl hconst, Finset.sum_const, nsmul_eq_mul, Finset.offDiag_card,
    Finset.card_univ, Fintype.card_fin] at hsum
  rw [Nat.cast_sub (Nat.le_mul_self n), Nat.cast_mul] at hsum
  exact hsum

/-- **The spread around the straight line, exactly.** Summed over every way, the squared count of
    `t` among the first `k` steps is the hypergeometric second moment:
    `n(n−1)·Σ visits² = k(n−1)·c·|ways| + k(k−1)·c(c−1)·|ways|`. With `mean_visits` this gives the
    variance `k·(c/n)·(1−c/n)·(n−k)/(n−1)`, so the ways close in on the straight line: their spread
    grows like `√n` while the path grows like `n`. -/
theorem mean_sq_visits (c : α → ℕ) (t : α) (k : ℕ) (hk : k ≤ n) :
    ((n : ℤ) * n - n) * (∑ f ∈ ways (n := n) c, (visits f t k : ℤ) ^ 2) =
      ((k : ℤ) * (n - 1) * c t + k * (k - 1) * ((c t : ℤ) * c t - c t)) *
        (ways (n := n) c).card := by
  set S := (Finset.univ.filter fun i : Fin n => i.val < k) with hS
  have hcard : S.card = k := by
    have : S = (Finset.range k).attachFin
        (fun m hm => lt_of_lt_of_le (Finset.mem_range.1 hm) hk) := by
      ext i; simp [hS]
    rw [this, Finset.card_attachFin, Finset.card_range]
  have hv : ∀ f : Fin n → α, (visits f t k : ℤ) = ∑ i ∈ S, ind t (f i) := by
    intro f
    rw [visits, Finset.card_filter]; push_cast
    rw [hS, Finset.sum_filter]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    unfold ind; split_ifs <;> simp_all
  simp_rw [hv, sq_sum_split]
  rw [Finset.sum_add_distrib, Finset.sum_comm, Finset.sum_comm (s := ways c)]
  have hdiag : ∀ i ∈ S, (n : ℤ) * (∑ f ∈ ways c, ind t (f i)) = c t * (ways (n := n) c).card := by
    intro i _
    have := position_sum c t i
    have e : (∑ f ∈ ways c, ind t (f i)) = ((∑ f ∈ ways c, if f i = t then 1 else 0 : ℕ) : ℤ) := by
      push_cast; rfl
    rw [e]; exact_mod_cast this
  have hoff : ∀ x ∈ S.offDiag, ((n : ℤ) * n - n) * (∑ f ∈ ways c, ind t (f x.1) * ind t (f x.2)) =
      ((c t : ℤ) * c t - c t) * (ways (n := n) c).card := by
    intro x hx
    rw [Finset.mem_offDiag] at hx
    exact pair_count c t hx.2.2
  rw [mul_add, Finset.mul_sum, Finset.mul_sum]
  have h1 : ∑ i ∈ S, ((n : ℤ) * n - n) * ∑ f ∈ ways c, ind t (f i) =
      ∑ i ∈ S, ((n : ℤ) - 1) * (c t * (ways (n := n) c).card) := by
    refine Finset.sum_congr rfl (fun i hi => ?_)
    rw [← hdiag i hi]; ring
  rw [h1, Finset.sum_congr rfl hoff, Finset.sum_const, Finset.sum_const, Finset.offDiag_card,
    hcard, nsmul_eq_mul, nsmul_eq_mul]
  rw [Nat.cast_sub (Nat.le_mul_self k)]; push_cast; ring

end EveryWay



/-! ## Part D. No way is irrational; every direction is approached

A finite history's direction in the `^`/`>` plane is the ratio of two counts, so it is rational. An
irrational direction is never reached by any way; it is the limit of ways. This is the scoped
statement: it says nothing against irrational numbers as mathematical objects, which are the names
of those limits. -/

/-- The slope of a history in the `^`/`>` plane: ups per right. -/
noncomputable def slope (h : List Twist) : ℝ := (h.count .up : ℝ) / (h.count .right : ℝ)

/-- **No way has an irrational slope.** -/
theorem no_way_irrational (h : List Twist) {r : ℝ} (hr : Irrational r) : slope h ≠ r := by
  intro heq
  apply hr
  refine ⟨((h.count .up : ℚ) / (h.count .right : ℚ)), ?_⟩
  rw [← heq, slope]; push_cast; rfl

/-- In particular, no way runs along slope `√2`. -/
theorem no_way_sqrt_two (h : List Twist) : slope h ≠ Real.sqrt 2 :=
  no_way_irrational h irrational_sqrt_two

theorem count_rep (a t : Twist) : ∀ k : ℕ, (List.replicate k a).count t = if a = t then k else 0
  | 0 => by simp
  | k + 1 => by
    rw [List.replicate_succ, List.count_cons, count_rep a t k, twist_beq_eq]
    by_cases h : a = t <;> simp [h]

/-- **Every positive direction is approached by ways.** For every real `r > 0` and tolerance
    `ε > 0` there is a finite history (some ups, some rights) whose slope is within `ε` of `r`. -/
theorem every_direction_approached (r ε : ℝ) (hr : 0 < r) (hε : 0 < ε) :
    ∃ h : List Twist, 0 < h.count .right ∧ |slope h - r| < ε := by
  obtain ⟨s, hs1, hs2⟩ := exists_rat_btwn (show r < r + ε by linarith)
  have hspos : (0 : ℝ) < s := lt_trans hr hs1
  have hnum : 0 < s.num := Rat.num_pos.2 (by exact_mod_cast hspos)
  refine ⟨List.replicate s.num.toNat .up ++ List.replicate s.den .right, ?_, ?_⟩
  · rw [List.count_append, count_rep, count_rep]; simp [s.den_pos]
  · have hcu : (List.replicate s.num.toNat Twist.up ++ List.replicate s.den Twist.right).count .up
        = s.num.toNat := by rw [List.count_append, count_rep, count_rep]; simp
    have hcr : (List.replicate s.num.toNat Twist.up ++ List.replicate s.den Twist.right).count .right
        = s.den := by rw [List.count_append, count_rep, count_rep]; simp
    have hsl : slope (List.replicate s.num.toNat .up ++ List.replicate s.den .right) = (s : ℝ) := by
      rw [slope, hcu, hcr]
      have h1 : ((s.num.toNat : ℕ) : ℝ) = (s.num : ℝ) := by
        exact_mod_cast Int.toNat_of_nonneg hnum.le
      rw [h1]
      exact_mod_cast (Rat.num_div_den s)
    rw [hsl, abs_lt]; constructor <;> linarith

/-! ## Part E. The eight twists are the corners of a cube; histories are corners of a hypercube -/

/-- Each twist is three bits, a corner of the cube: `(spatial pair?, which axis, sign)`. The first
    two bits pick the axis (`σ_y`, `σ_x`, `σ_z`, gauge), the third the direction. -/
def corner : Twist → Bool × Bool × Bool
  | .up => (false, false, true)
  | .down => (false, false, false)
  | .right => (false, true, true)
  | .left => (false, true, false)
  | .slash => (true, false, true)
  | .backslash => (true, false, false)
  | .plus => (true, true, true)
  | .minus => (true, true, false)

def ofCorner : Bool × Bool × Bool → Twist
  | (false, false, true) => .up
  | (false, false, false) => .down
  | (false, true, true) => .right
  | (false, true, false) => .left
  | (true, false, true) => .slash
  | (true, false, false) => .backslash
  | (true, true, true) => .plus
  | (true, true, false) => .minus

/-- **The eight twists are the eight corners of a cube.** -/
def twistCube : Twist ≃ Bool × Bool × Bool where
  toFun := corner
  invFun := ofCorner
  left_inv := by intro t; cases t <;> rfl
  right_inv := by rintro ⟨a, b, c⟩; cases a <;> cases b <;> cases c <;> rfl

/-- The Hermitian conjugate flips only the sign bit: a conjugate pair is one edge of the cube. -/
theorem corner_conj (t : Twist) :
    corner t.conj = ((corner t).1, (corner t).2.1, !(corner t).2.2) := by
  cases t <;> rfl

/-- **A history of `n` steps is a corner of the `3n`-dimensional hypercube.** Each step chooses a
    corner of a fresh cube, adding three dimensions; there are `2^(3n) = 8^n` histories. -/
theorem histories_hypercube (n : ℕ) :
    Fintype.card (Fin n → Twist) = 2 ^ (3 * n) := by
  rw [Fintype.card_congr (Equiv.arrowCongr (Equiv.refl _) twistCube), Fintype.card_fun]
  simp [pow_mul]

end QLF.StraightLineKakeya
