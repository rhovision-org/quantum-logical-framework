import QLF_StationaryPhase

set_option linter.unusedVariables false

/-!
# QLF_SignedCensusSign — **the signed census never cancels at return lengths `2m ≥ 2`, and straight lines are the floor**

Companion to [`No_Continuum_Conjecture.md`](../No_Continuum_Conjecture.md) §4, part of the
[Quantum Logical Framework (QLF)](../README.md). ZFA is equal and opposite quantum logical action
with zero free energy, the principle of QLF.

The signed census `A_L = amp L 0 0` (the sum of the certified phases of every closure of length `L`)
was computed as `−8, 120, −2144, 41896, …` at `L = 2, 4, 6, 8`. Its signs alternate and it never
comes near zero. [`QLF_StationaryPhase`](QLF_StationaryPhase.lean) proved the identity behind the
sign, `return_amplitude_sum_sq`: `A_{2m} = (−1)^m · Σ_y amp(m)(0,y)²`. That identity alone leaves
open whether the sum of squares could vanish, which would make the census cancel completely.

This module closes that gap, and the floor it finds is the straight line.

* **`filter_straight`** — the straight history `t^m` is the **only** way to reach its endpoint in
  `m` steps. Each step gains at most one unit in the direction of `t`, and only `t` itself gains a
  full unit (`step_gain`, `gain_le_and`).
* **`amp_straight`** — so the amplitude at a straight endpoint is a single phase, `±1`
  (`connAux_sq`), and cannot cancel.
* **`straightEnd_injective`** — the eight twists reach eight different straight endpoints.
* **`sum_sq_ge_eight`** — the half-way sum of squares is at least `8` for `m ≥ 1`.
* **`signed_census_floor`** — **`(−1)^m · A_{2m} ≥ 8`** for every `m ≥ 1`, from any start point.
  The computed `A_2 = −8` attains it at `m = 1` (a computation, not a theorem here).
* **`signed_census_ne_zero`**, **`signed_census_pos_of_even`**, **`signed_census_neg_of_odd`** —
  for `m ≥ 1` the signed census at length `2m` is never zero, and its sign is exactly `(−1)^m`.
  (Odd lengths cannot close; the empty return, `m = 0`, has amplitude `1`.)

The reading for the straight line law: a straight history is never a closure
(`closure_not_straight`, [`QLF_StraightLineKakeya`](QLF_StraightLineKakeya.lean)), and it carries a
vanishing share of the histories. Even so, the eight straight half-histories are what keeps the
signed census of closures from cancelling. Every closure of length `2m` that runs straight out and
straight back contributes to the square of an amplitude no other way can reach.

No axioms.
-/

namespace QLF.SignedCensusSign

open QLF QLF.PhaseRule QLF.EdgeSign QLF.StationaryPhase Finset

-- ==========================================
-- Gain along a direction
-- ==========================================

/-- One step's gain along the direction of `t`: `+1` for `t` itself, `−1` for its conjugate, `0`
    for a step on another axis. -/
theorem step_gain (x : Pos) (s t : Twist) :
    twistStep t * (stepPos x s (axisOf t) - x (axisOf t))
      = if s = t then 1 else if axisOf s = axisOf t then -1 else 0 := by
  cases s <;> cases t <;> simp [stepPos, axisOf, twistStep, isNegTwist]

/-- How far `u`, walked from `x`, moves the walker in the direction of `t`. -/
def gain (t : Twist) (x : Pos) (u : List Twist) : ℤ :=
  twistStep t * (positionFrom x u (axisOf t) - x (axisOf t))

theorem gain_cons (t s : Twist) (x : Pos) (u : List Twist) :
    gain t x (s :: u) = (if s = t then 1 else if axisOf s = axisOf t then -1 else 0)
      + gain t (stepPos x s) u := by
  unfold gain
  rw [← step_gain x s t]
  simp only [positionFrom]
  ring

/-- **A history gains at most its length**, and gains its full length only if it is straight. -/
theorem gain_le_and (t : Twist) (u : List Twist) : ∀ x : Pos,
    gain t x u ≤ u.length ∧ (gain t x u = u.length → u = List.replicate u.length t) := by
  induction u with
  | nil => intro x; simp [gain, positionFrom]
  | cons s u ih =>
      intro x
      obtain ⟨h1, h2⟩ := ih (stepPos x s)
      rw [gain_cons]
      simp only [List.length_cons]
      by_cases hst : s = t
      · rw [if_pos hst]
        refine ⟨by omega, fun h => ?_⟩
        rw [List.replicate_succ, hst]
        exact congrArg (t :: ·) (h2 (by omega))
      · rw [if_neg hst]
        split_ifs
        · exact ⟨by omega, fun h => absurd h (by omega)⟩
        · exact ⟨by omega, fun h => absurd h (by omega)⟩

theorem gain_replicate (t : Twist) (m : ℕ) : ∀ x : Pos, gain t x (List.replicate m t) = m := by
  induction m with
  | zero => intro x; simp [gain, positionFrom]
  | succ m ih =>
      intro x
      rw [List.replicate_succ, gain_cons, if_pos rfl, ih]
      omega

/-- **The straight endpoint has one way in.** A history of length `m` that ends where `t^m` ends
    is `t^m`. -/
theorem eq_replicate_of_reach {t : Twist} {m : ℕ} {x : Pos} {u : List Twist}
    (hl : u.length = m) (hp : positionFrom x u = positionFrom x (List.replicate m t)) :
    u = List.replicate m t := by
  have hg : gain t x u = m := by
    have h := gain_replicate t m x
    unfold gain at h ⊢
    rw [hp]
    exact h
  have h := (gain_le_and t u x).2 (by rw [hg, hl])
  rwa [hl] at h

-- ==========================================
-- The straight amplitudes
-- ==========================================

/-- Where the straight history `t^m` ends, walked from `x`. -/
def straightEnd (m : ℕ) (x : Pos) (t : Twist) : Pos := positionFrom x (List.replicate m t)

theorem filter_straight (m : ℕ) (x : Pos) (t : Twist) :
    (paths m).filter (fun u => positionFrom x u = straightEnd m x t) = {List.replicate m t} := by
  ext u
  rw [Finset.mem_filter, Finset.mem_singleton]
  constructor
  · rintro ⟨hl, hp⟩
    exact eq_replicate_of_reach ((mem_words m u).1 hl) hp
  · rintro rfl
    exact ⟨(mem_words m _).2 (by simp), rfl⟩

/-- The amplitude at a straight endpoint is the phase of the one straight history. -/
theorem amp_straight (m : ℕ) (x : Pos) (t : Twist) :
    amp m x (straightEnd m x t) = connAux x (List.replicate m t) := by
  unfold amp
  rw [filter_straight, Finset.sum_singleton]

theorem edgeSign_sq (x : Pos) (t : Twist) : edgeSign x t ^ 2 = 1 := by
  unfold edgeSign twistStep sgn
  split_ifs <;> norm_num

/-- Every phase is `±1`. -/
theorem connAux_sq (u : List Twist) : ∀ x : Pos, connAux x u ^ 2 = 1 := by
  induction u with
  | nil => intro x; simp [connAux]
  | cons t u ih =>
      intro x
      simp only [connAux]
      rw [mul_pow, edgeSign_sq, ih]
      norm_num

/-- The eight straight lines end at eight different points. -/
theorem straightEnd_injective (m : ℕ) (x : Pos) (hm : 0 < m) :
    Function.Injective (straightEnd m x) := by
  intro t t' h
  have hr : List.replicate m t' = List.replicate m t :=
    eq_replicate_of_reach (x := x) (by simp) (by unfold straightEnd at h; exact h.symm)
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  simp only [List.replicate_succ, List.cons.injEq] at hr
  exact hr.1.symm

/-- The eight twists. -/
def twists : Finset Twist :=
  {Twist.up, Twist.down, Twist.left, Twist.right,
   Twist.slash, Twist.backslash, Twist.plus, Twist.minus}

theorem card_twists : twists.card = 8 := by decide

-- ==========================================
-- The floor
-- ==========================================

/-- **The half-way sum of squares is at least 8:** each straight endpoint contributes exactly `1`. -/
theorem sum_sq_ge_eight (m : ℕ) (x : Pos) (hm : 0 < m) :
    8 ≤ ∑ y ∈ reachSet m x, amp m x y ^ 2 := by
  have hsub : twists.image (straightEnd m x) ⊆ reachSet m x := by
    intro y hy
    obtain ⟨t, -, rfl⟩ := Finset.mem_image.1 hy
    unfold reachSet
    exact Finset.mem_image.2 ⟨List.replicate m t, by simp [paths, mem_words], rfl⟩
  calc (8 : ℤ) = ∑ y ∈ twists.image (straightEnd m x), amp m x y ^ 2 := by
        rw [Finset.sum_image (fun a _ b _ h => straightEnd_injective m x hm h)]
        simp [amp_straight, connAux_sq, card_twists]
    _ ≤ ∑ y ∈ reachSet m x, amp m x y ^ 2 :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub (fun y _ _ => sq_nonneg _)

/-- **The signed census never cancels:** `(−1)^m · A_{2m} ≥ 8` for every `m ≥ 1`, from any start
    point. The computed `A_2 = −8` attains it at `m = 1`. -/
theorem signed_census_floor (m : ℕ) (x : Pos) (hm : 0 < m) :
    8 ≤ (-1) ^ m * amp (m + m) x x := by
  rw [return_amplitude_sum_sq, ← mul_assoc, ← mul_pow]
  have h : ((-1 : ℤ) * -1) ^ m = 1 := by norm_num
  rw [h, one_mul]
  exact sum_sq_ge_eight m x hm

theorem signed_census_ne_zero (m : ℕ) (hm : 0 < m) : amp (m + m) 0 0 ≠ 0 := by
  intro h
  have := signed_census_floor m 0 hm
  rw [h, mul_zero] at this
  norm_num at this

/-- At even half-length the signed census is positive. -/
theorem signed_census_pos_of_even {m : ℕ} (hm : 0 < m) (he : Even m) : 0 < amp (m + m) 0 0 := by
  have := signed_census_floor m 0 hm
  rw [he.neg_one_pow, one_mul] at this
  omega

/-- At odd half-length the signed census is negative. -/
theorem signed_census_neg_of_odd {m : ℕ} (ho : Odd m) : amp (m + m) 0 0 < 0 := by
  have hm : 0 < m := by obtain ⟨k, rfl⟩ := ho; omega
  have := signed_census_floor m 0 hm
  rw [ho.neg_one_pow] at this
  omega

end QLF.SignedCensusSign
