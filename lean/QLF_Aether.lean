import QLF_LorentzSymbol
import Mathlib

/-!
# QLF_Aether — **a medium without a state of motion, and whose frame a joint closure counts in**

Companion to [`Aether_QLF.md`](../Aether_QLF.md). Einstein's ether of 1920 has physical qualities but
no state of motion; Lorentz's has a rest frame. This module proves what separates them, with no
axioms.

**§1 No state of motion.**
* `no_invariant_rest_frame` — the only four-vector fixed by a boost along each axis is zero. A medium
  that looks the same to every inertial observer has no rest frame to point to.
* `one_boost_fixes_metric` — a quadratic form with the substrate's frame symmetry is `diag(a,b,b,b)`
  (`quadratic_form_frame_invariant`); invariance of its time entry under **one** non-trivial boost
  forces `b = −a`, the Minkowski form.

**§2 Each perspective counting in its own frame (Hypothesis R).**
* `own_frame_law` — every perspective reaches its own tick in the same number of ways.
* `tick_disagreement_symmetric` — each needs exactly seven of its own steps for the *other's* tick.

**§3 Joint closure in relative motion.**
* `joint_tick_cost` — with the integer boost, one open tick on either side takes the other side
  exactly seven steps to close.
* `incommensurate_no_joint_closure` — if `γ` is irrational and `u` rational, two histories drawn in
  their own frames close jointly only if each is already balanced on time and on the axis of motion.
  `half_light_example` is the case `γ = √2`, `u = 1`, speed `c/√2`.
* `shared_frame_always_closes` — drawn in one shared frame, every history can be closed.

**§4 Lorentz's contraction.**
* `perp_time_unique`, `michelson_null_iff_contraction` — in a medium where light moves at `c`, the two
  arms of an interferometer take equal times iff the arm along the motion is shorter by `√(1−v²)`.
* `light_clock_slows` — a light clock slows by the same factor.
* `lorentz_aether_is_boost` — contracted rods and slowed clocks, synchronized by light, read exactly
  the coordinates of a Lorentz boost: in this kinematics no measurement separates the two theories.

These are classical results in §1 and §4 (Lorentz, Einstein, Minkowski); §2 and §3 are about the
substrate census. Nothing here treats interactions with amplitudes or loops.
-/

namespace QLF.Aether

open Finset QLF QLF.RelativityScale QLF.LorentzSymbol

-- ==========================================
-- §1  No state of motion
-- ==========================================

/-- Boost of a four-vector along spatial axis `a`, with `γ² − u² = 1`. -/
def boostAlong (a : Fin 4) (γ u : ℝ) (v : Fin 4 → ℝ) (i : Fin 4) : ℝ :=
  if i = 0 then γ * v 0 + u * v a else if i = a then u * v 0 + γ * v a else v i

/-- A vector fixed by a non-trivial boost along `a` has no time part and no part along `a`. -/
theorem fixed_by_boost {a : Fin 4} (ha : a ≠ 0) {γ u : ℝ} (hγ : γ ^ 2 - u ^ 2 = 1) (hu : u ≠ 0)
    {v : Fin 4 → ℝ} (h : boostAlong a γ u v = v) : v 0 = 0 ∧ v a = 0 := by
  have h0 := congrFun h 0
  have h1 := congrFun h a
  simp only [boostAlong, ↓reduceIte, ha] at h0 h1
  have hu2 : 0 < u ^ 2 := by positivity
  have hne : 2 - 2 * γ ≠ 0 := by
    intro hc
    have : γ = 1 := by linarith
    rw [this] at hγ
    linarith
  constructor
  · apply (mul_eq_zero.mp (?_ : (2 - 2 * γ) * v 0 = 0)).resolve_left hne
    linear_combination (γ - 1) * h0 - u * h1 - v 0 * hγ
  · apply (mul_eq_zero.mp (?_ : (2 - 2 * γ) * v a = 0)).resolve_left hne
    linear_combination (γ - 1) * h1 - u * h0 - v a * hγ

/-- **No invariant rest frame.** A four-vector that a non-trivial boost along each spatial axis
    leaves unchanged is zero. So a medium that is the same for every inertial observer has no
    four-velocity: the idea of motion does not apply to it. -/
theorem no_invariant_rest_frame {γ u : ℝ} (hγ : γ ^ 2 - u ^ 2 = 1) (hu : u ≠ 0)
    {v : Fin 4 → ℝ} (h : ∀ a : Fin 4, a ≠ 0 → boostAlong a γ u v = v) : v = 0 := by
  funext i
  by_cases hi : i = 0
  · subst hi
    exact (fixed_by_boost (by decide : (1 : Fin 4) ≠ 0) hγ hu (h 1 (by decide))).1
  · exact (fixed_by_boost hi hγ hu (h i hi)).2

/-- **One boost fixes the metric.** A quadratic form with the substrate's frame symmetry (axis
    reflections and spatial permutations) has one free ratio left. If the boosted tick
    `(γ, u, 0, 0)` has the same value as the tick `(1, 0, 0, 0)` for a single non-trivial boost, the
    ratio is `−1` and the form is a multiple of Minkowski's. -/
theorem one_boost_fixes_metric (Q : Fin 4 → Fin 4 → ℝ)
    (hflip : ∀ a i j, Q i j = LorentzSymbol.flip a i * LorentzSymbol.flip a j * Q i j)
    (hxy : ∀ i j, Q (Equiv.swap 1 2 i) (Equiv.swap 1 2 j) = Q i j)
    (hyz : ∀ i j, Q (Equiv.swap 2 3 i) (Equiv.swap 2 3 j) = Q i j)
    {γ u : ℝ} (hγ : γ ^ 2 - u ^ 2 = 1) (hu : u ≠ 0)
    (hb : γ ^ 2 * Q 0 0 + 2 * (γ * u) * Q 0 1 + u ^ 2 * Q 1 1 = Q 0 0) :
    ∀ i j, Q i j = Q 0 0 * (if i = j then (if i = 0 then 1 else -1) else 0) := by
  have hd := quadratic_form_frame_invariant Q hflip hxy hyz
  have h01 : Q 0 1 = 0 := by simpa using hd 0 1
  have hu2 : u ^ 2 ≠ 0 := pow_ne_zero 2 hu
  have h11 : Q 1 1 = -Q 0 0 := by
    have : u ^ 2 * (Q 0 0 + Q 1 1) = 0 := by
      rw [h01] at hb
      linear_combination hb - Q 0 0 * hγ
    have := (mul_eq_zero.mp this).resolve_left hu2
    linarith
  intro i j
  rw [hd i j, h11]
  split_ifs <;> ring

-- ==========================================
-- §2  Each perspective counting in its own frame
-- ==========================================

/-- The number of ways a perspective reaches the event `v` in `L` of **its own** steps, when `toOwn`
    rewrites a displacement in its own twist axes. -/
def ownReach (toOwn : (Fin 4 → ℤ) → (Fin 4 → ℤ)) (L : ℕ) (v : Fin 4 → ℤ) : ℕ := reach L (toOwn v)

/-- **One law for both.** The moving perspective counts its own events exactly as the first counts
    its own. -/
theorem own_frame_law (L : ℕ) (v : Fin 4 → ℤ) : ownReach unboost L (boost v) = reach L v := by
  rw [ownReach, unboost_boost]

theorem unboost_eT : unboost eT = ![3, -2, -2, 0] := by
  funext i; fin_cases i <;> simp [unboost, eT]

theorem reach_pos_of_word {v : Fin 4 → ℤ} (w : List Twist) (h : disp w = v) :
    0 < reach w.length v := by
  rw [reach, Finset.card_pos]
  exact ⟨w, by rw [Finset.mem_filter, mem_words]; exact ⟨rfl, h⟩⟩

/-- Seven steps to the boosted tick. -/
def toBoosted : List Twist := [.plus, .plus, .plus, .right, .right, .up, .up]
/-- Seven steps to the unboosted tick. -/
def toUnboosted : List Twist := [.plus, .plus, .plus, .left, .left, .down, .down]

theorem disp_toBoosted : disp toBoosted = boost eT := by
  rw [boost_eT]; funext i; fin_cases i <;> simp [toBoosted, step]

theorem disp_toUnboosted : disp toUnboosted = unboost eT := by
  rw [unboost_eT]; funext i; fin_cases i <;> simp [toUnboosted, step]

/-- **The disagreement about ticks is symmetric.** The first perspective needs exactly seven of its
    steps to reach the other's tick, and the other needs exactly seven of *its* steps to reach the
    first's. Neither count singles out a frame. -/
theorem tick_disagreement_symmetric :
    ((∀ L < 7, reach L (boost eT) = 0) ∧ 0 < reach 7 (boost eT)) ∧
      ((∀ L < 7, ownReach unboost L eT = 0) ∧ 0 < ownReach unboost 7 eT) := by
  refine ⟨⟨step_census_frame_dependent.2, reach_pos_of_word toBoosted disp_toBoosted⟩,
    ⟨fun L hL => ?_, reach_pos_of_word toUnboosted disp_toUnboosted⟩⟩
  rw [ownReach]
  apply reach_eq_zero_of_lt
  rw [unboost_eT]
  have : (L : ℤ) < 7 := by exact_mod_cast hL
  simpa [l1] using this

-- ==========================================
-- §3  Joint closure in relative motion
-- ==========================================

/-- `A` draws in its axes and `B`, moving with the integer boost, in its own. They close jointly when
    their displacements cancel in `A`'s coordinates. -/
def JointClosure (wA wB : List Twist) : Prop := ∀ i, disp wA i + boost (disp wB) i = 0

theorem l1_neg (v : Fin 4 → ℤ) : l1 (fun i => -v i) = l1 v := by simp [l1]

/-- **The cost of closing a moving partner's tick is seven steps, whichever side pays.** If `B` holds
    one open tick, `A` needs at least seven steps to close it; if `A` holds one, `B` needs at least
    seven. Both are attained. Bodies at relative rest need one step. -/
theorem joint_tick_cost :
    (∀ w, JointClosure w [.plus] → 7 ≤ w.length) ∧ (∀ w, JointClosure [.plus] w → 7 ≤ w.length) ∧
      (∃ w, JointClosure w [.plus] ∧ w.length = 7) ∧
      (∃ w, JointClosure [.plus] w ∧ w.length = 7) := by
  have e : disp [Twist.plus] = eT := by funext i; fin_cases i <;> simp [step, eT]
  refine ⟨fun w h => ?_, fun w h => ?_,
    ⟨[.minus, .minus, .minus, .left, .left, .down, .down], ?_, rfl⟩,
    ⟨[.minus, .minus, .minus, .right, .right, .up, .up], ?_, rfl⟩⟩
  · have hd : disp w = ![-3, -2, -2, 0] := by
      funext i
      have := h i
      rw [e, boost_eT] at this
      fin_cases i <;> simp at this ⊢ <;> linarith
    have := l1_le_length w
    rw [hd] at this
    simp [l1] at this
    exact_mod_cast this
  · have hb : boost (disp w) = fun i => -eT i := by
      funext i
      have := h i
      rw [e] at this
      linarith
    have hd : disp w = ![-3, 2, 2, 0] := by
      rw [← unboost_boost (disp w), hb]
      funext i; fin_cases i <;> simp [unboost, eT]
    have := l1_le_length w
    rw [hd] at this
    simp [l1] at this
    exact_mod_cast this
  · intro i; rw [e, boost_eT]; fin_cases i <;> simp [step]
  · intro i; rw [e]; fin_cases i <;> simp [step, boost, eT]

/-- An irrational multiple of an integer plus a rational is zero only when the integer is. -/
theorem int_zero_of_irrational {γ : ℝ} (hγ : Irrational γ) (n : ℤ) (q : ℚ)
    (h : γ * n + q = 0) : n = 0 := by
  by_contra hn
  apply hγ
  refine ⟨-q / n, ?_⟩
  have : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  push_cast
  field_simp
  linarith

/-- **Incommensurate frames do not close jointly.** Let `B` move along the first spatial axis with
    `γ` irrational and `u = γv` rational, each body drawing in its own frame. If their displacements
    cancel, then both are already balanced on time and on the axis of motion: neither can supply what
    the other lacks there. Only the axes across the motion can be shared. -/
theorem incommensurate_no_joint_closure {γ : ℝ} (hγ : Irrational γ) (u : ℚ) (wA wB : List Twist)
    (h : ∀ i, (disp wA i : ℝ) + boostAlong 1 γ u (fun j => (disp wB j : ℝ)) i = 0) :
    disp wB 0 = 0 ∧ disp wB 1 = 0 ∧ disp wA 0 = 0 ∧ disp wA 1 = 0 := by
  have h0 := h 0
  have h1 := h 1
  simp only [boostAlong, ↓reduceIte, one_ne_zero] at h0 h1
  have b0 : disp wB 0 = 0 := int_zero_of_irrational hγ _ (disp wA 0 + u * disp wB 1) (by
    push_cast; linarith)
  have b1 : disp wB 1 = 0 := int_zero_of_irrational hγ _ (disp wA 1 + u * disp wB 0) (by
    push_cast; linarith)
  rw [b0, b1] at h0 h1
  simp at h0 h1
  exact ⟨b0, b1, h0, h1⟩

/-- **At `c/√2` it happens**: `γ = √2`, `u = 1` is a boost, and an open gauge twist on `B` has no
    partner drawn in `A`'s frame. -/
theorem half_light_example :
    Real.sqrt 2 ^ 2 - (1 : ℝ) ^ 2 = 1 ∧
      ¬ ∃ wA : List Twist, ∀ i, (disp wA i : ℝ) +
        boostAlong 1 (Real.sqrt 2) ((1 : ℚ) : ℝ) (fun j => (disp [Twist.plus] j : ℝ)) i = 0 := by
  refine ⟨by rw [Real.sq_sqrt (by norm_num)]; norm_num, ?_⟩
  rintro ⟨wA, h⟩
  have := (incommensurate_no_joint_closure irrational_sqrt_two 1 wA [Twist.plus] h).1
  simp [step] at this

theorem disp_conj (w : List Twist) (i : Fin 4) : disp (w.map Twist.conj) i = -disp w i := by
  induction w with
  | nil => simp
  | cons t w ih =>
      rw [List.map_cons, disp_cons, disp_cons, ih]
      have : step t.conj i = -step t i := by cases t <;> fin_cases i <;> simp [step, Twist.conj]
      rw [this]; ring

/-- **In one shared frame every history can be closed**, by its conjugate, at no extra cost in
    steps. -/
theorem shared_frame_always_closes (wB : List Twist) :
    ∃ wA : List Twist, wA.length = wB.length ∧ ∀ i, disp wA i + disp wB i = 0 :=
  ⟨wB.map Twist.conj, by simp, fun i => by rw [disp_conj]; ring⟩

-- ==========================================
-- §4  Lorentz's contraction
-- ==========================================

/-- Round-trip light time along the motion, for an arm of length `ℓ` moving at speed `v` (`c = 1`). -/
noncomputable def alongTime (ℓ v : ℝ) : ℝ := ℓ / (1 - v) + ℓ / (1 + v)

/-- Round-trip light time across the motion. -/
noncomputable def acrossTime (ℓ v : ℝ) : ℝ := 2 * ℓ / Real.sqrt (1 - v ^ 2)

/-- `acrossTime` is the time of the two slanted legs: the unique `T ≥ 0` with
    `T² = (2ℓ)² + (vT)²`. -/
theorem perp_time_unique {ℓ v T : ℝ} (hℓ : 0 ≤ ℓ) (hv : v ^ 2 < 1) (hT : 0 ≤ T) :
    T ^ 2 = (2 * ℓ) ^ 2 + (v * T) ^ 2 ↔ T = acrossTime ℓ v := by
  have hp : 0 < 1 - v ^ 2 := by linarith
  have hs : 0 < Real.sqrt (1 - v ^ 2) := Real.sqrt_pos.mpr hp
  have hq : Real.sqrt (1 - v ^ 2) ^ 2 = 1 - v ^ 2 := Real.sq_sqrt hp.le
  rw [acrossTime, eq_div_iff hs.ne']
  constructor
  · intro h
    have h2 : (T * Real.sqrt (1 - v ^ 2)) ^ 2 = (2 * ℓ) ^ 2 := by
      rw [mul_pow, hq]; linarith
    exact (sq_eq_sq₀ (by positivity) (by positivity)).mp h2
  · intro h
    have h2 : (T * Real.sqrt (1 - v ^ 2)) ^ 2 = (2 * ℓ) ^ 2 := by rw [h]
    rw [mul_pow, hq] at h2
    linarith

/-- **The null result is the contraction.** In a medium where light moves at `c`, an arm `ℓ'` along
    the motion and an arm `ℓ` across it return light together iff `ℓ' = ℓ √(1 − v²)`. Read with
    distance as delay: a body whose lengths are set by equal light delays contracts. -/
theorem michelson_null_iff_contraction {ℓ ℓ' v : ℝ} (hv : v ^ 2 < 1) :
    alongTime ℓ' v = acrossTime ℓ v ↔ ℓ' = ℓ * Real.sqrt (1 - v ^ 2) := by
  have hp : 0 < 1 - v ^ 2 := by linarith
  have hs : 0 < Real.sqrt (1 - v ^ 2) := Real.sqrt_pos.mpr hp
  have hq : Real.sqrt (1 - v ^ 2) ^ 2 = 1 - v ^ 2 := Real.sq_sqrt hp.le
  have hab := abs_lt.mp ((sq_lt_one_iff_abs_lt_one v).mp hv)
  have h1 : 1 - v ≠ 0 := by linarith [hab.2]
  have h2 : 1 + v ≠ 0 := by linarith [hab.1]
  have ha : alongTime ℓ' v = 2 * ℓ' / Real.sqrt (1 - v ^ 2) ^ 2 := by
    rw [hq, alongTime, div_add_div _ _ h1 h2]
    congr 1 <;> ring
  rw [ha, acrossTime, div_eq_div_iff (pow_ne_zero 2 hs.ne') hs.ne']
  constructor
  · intro h
    have : 2 * Real.sqrt (1 - v ^ 2) * (ℓ' - ℓ * Real.sqrt (1 - v ^ 2)) = 0 := by
      linear_combination h
    have := (mul_eq_zero.mp this).resolve_left (by positivity)
    linarith
  · intro h
    rw [h]; ring

/-- **A light clock runs slow by the same factor.** One round trip across the motion takes
    `1/√(1 − v²)` times as long as at rest. -/
theorem light_clock_slows {ℓ v : ℝ} (hv : v ^ 2 < 1) :
    acrossTime ℓ v * Real.sqrt (1 - v ^ 2) = acrossTime ℓ 0 := by
  have hs : 0 < Real.sqrt (1 - v ^ 2) := Real.sqrt_pos.mpr (by linarith)
  rw [acrossTime, div_mul_cancel₀ _ hs.ne']
  simp [acrossTime]

/-- **Lorentz's aether reads the coordinates of a boost.** An observer moving at `v` through the
    medium measures position with rods shortened by `s = √(1 − v²)`, `x' = (x − vt)/s`, and time with
    clocks slowed by `s` and synchronized by light, `t' = s t − v x'`. These are the coordinates
    `γ(x − vt)`, `γ(t − vx)` of the Lorentz boost, and the interval is unchanged. -/
theorem lorentz_aether_is_boost {v s : ℝ} (hs : s ≠ 0) (hsv : s ^ 2 = 1 - v ^ 2) (t x : ℝ) :
    s * t - v * ((x - v * t) / s) = (1 / s) * (t - v * x) ∧
      (s * t - v * ((x - v * t) / s)) ^ 2 - ((x - v * t) / s) ^ 2 = t ^ 2 - x ^ 2 := by
  have h1 : s * t - v * ((x - v * t) / s) = (1 / s) * (t - v * x) := by
    field_simp
    linear_combination t * hsv
  refine ⟨h1, ?_⟩
  rw [h1]
  have : ((1 / s) * (t - v * x)) ^ 2 - ((x - v * t) / s) ^ 2
      = (1 - v ^ 2) * (t ^ 2 - x ^ 2) / s ^ 2 := by
    field_simp
    ring
  rw [this, hsv]
  have hne : 1 - v ^ 2 ≠ 0 := by rw [← hsv]; exact pow_ne_zero 2 hs
  field_simp

end QLF.Aether
