import QLF_LorentzSymbol
import QLF_RelativisticRocket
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
* `own_frame_closure_iff_rational` — the exact condition (Aria's review of PR #460): such a closure
  exists iff the light-cone scale `γ + u` is rational. `three_ticks_close` is a rational example and
  `scales_multiply` the consistency rule around a loop.
* `shared_frame_always_closes` — histories already written in one basis can be closed.

**§4 Lorentz's contraction.**
* `perp_time_unique`, `michelson_null_iff_contraction` — in a medium where light moves at `c`, the two
  arms of an interferometer take equal times iff the arm along the motion is shorter by `√(1−v²)`.
* `light_clock_slows` — a light clock slows by the same factor.
* `lorentz_aether_is_boost` — contracted rods and slowed clocks, synchronized by light, read exactly
  the coordinates of a Lorentz boost: in this kinematics no measurement separates the two theories.

**§5 Zero free action picks the pair's frame** (Jim, 2026-12-29: *"in every interaction there must be
a frame where the action is equal and opposite. zfa picks the frame!"*).
* `zfa_picks_frame` — two bodies slower than light have exactly one frame in which their spatial
  actions are equal and opposite; `pair_frame_covariant` — every observer agrees which.
* `exchange_purely_spatial` — in it, a mass-preserving exchange has no time component.
* `pairs_need_different_frames` — it belongs to the pair, not to the world.
* `equal_pair_scale`, `pair_frame_can_block` — the choice of frame is continuous: whole-number
  histories need not go over into it, so a discrete transport rule is still open.
* `null_total_no_frame`, `full_closure_every_frame` — the two exceptions.

**§6 One twist, zero distance** (Jim, 2026-12-29: *"the only whole number twist is one! distance is
zero on a light path!"*).
* `light_path_zero_every_frame`, `light_step_scale` — a light path has zero interval in every frame, and
  a boost changes only the size of its step.
* `transport_count`, `transport_closes_iff`, `transport_loop` — counting steps instead of coordinates,
  histories go over to any frame, keep closure, and compose around loops.
* `one_light_step_not_elastic`, `light_step_each_way` — one light step cannot leave both masses
  unchanged; one each way can, equal and opposite in the pair's frame.

**§7 The light-cone horizon** (Jim, 2026-12-29: *"consider the light cone horizon, we already have shown
the earth disappears as we approach light speed"*).
Premises: every body has the same closed band of step sizes, floor `f > 0` and ceiling `N f`, in its own
frame, and light runs along the line of motion.
* `exchange_iff_within_horizon`, `no_exchange_iff_rapidity`, `edge_single_step`, `horizon_mutual` — a pair
  can exchange a light step iff its scale is at most `N`; at `N` exactly one step size gets through.
* `off_axis_no_shift` — in some other direction there is no shift, so this is not a causal horizon.
* `horizon_before_light_speed` — every finite horizon is crossed before light speed.
* `relay_iff`, `relay_in_pair_frame`, `unequal_pair_frame_relay_fails`, `horizon_not_transitive`, `hops_iff`,
  `relays_bridge` — which intermediate frames can relay; for `N > 1` horizons do not chain, and finitely many
  hops in scale bridge any pair.

§1, §4, §5 and §6 are classical results (Lorentz, Einstein, Minkowski; §5 is the centre-of-momentum
frame); §2 and §3 are about the substrate census. Nothing here treats interactions with amplitudes or loops.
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

/-! ### The exact condition

Along the motion a boost is a single number, its light-cone scale `r = γ + u`: it multiplies `t + x`
by `r` and `t − x` by `1/r`. The classification below is from Aria's review of PR #460. -/

/-- `A` and `B` draw in frames related by the boost `(γ, u)` along the first spatial axis, and their
    displacements cancel in `A`'s coordinates. -/
def OwnFrameClosure (γ u : ℝ) (wA wB : List Twist) : Prop :=
  ∀ i, (disp wA i : ℝ) + boostAlong 1 γ u (fun j => (disp wB j : ℝ)) i = 0

/-- **A joint closure along the motion forces a rational scale.** -/
theorem closure_forces_rational_scale {γ u : ℝ} (hγ : γ ^ 2 - u ^ 2 = 1) {wA wB : List Twist}
    (h : OwnFrameClosure γ u wA wB) (hne : disp wB 0 ≠ 0 ∨ disp wB 1 ≠ 0) :
    ∃ q : ℚ, (q : ℝ) = γ + u := by
  have h0 := h 0
  have h1 := h 1
  simp only [boostAlong, ↓reduceIte, one_ne_zero] at h0 h1
  by_cases hs : disp wB 0 + disp wB 1 = 0
  · have hd : disp wB 0 - disp wB 1 ≠ 0 := by omega
    have hdR : ((disp wB 0 : ℝ) - disp wB 1) ≠ 0 := by exact_mod_cast hd
    have e : ((disp wA 0 : ℝ) - disp wA 1) + (γ - u) * ((disp wB 0 : ℝ) - disp wB 1) = 0 := by
      linear_combination h0 - h1
    have hp : (γ + u) * (γ - u) = 1 := by linear_combination hγ
    have k : (γ + u) * ((disp wA 0 : ℝ) - disp wA 1) = -((disp wB 0 : ℝ) - disp wB 1) := by
      linear_combination (γ + u) * e - ((disp wB 0 : ℝ) - disp wB 1) * hp
    have ha : ((disp wA 0 : ℝ) - disp wA 1) ≠ 0 := by
      intro hz
      rw [hz, mul_zero] at k
      exact hdR (by linarith)
    refine ⟨-(disp wB 0 - disp wB 1) / (disp wA 0 - disp wA 1), ?_⟩
    push_cast
    rw [div_eq_iff ha]
    linarith
  · have hsR : ((disp wB 0 : ℝ) + disp wB 1) ≠ 0 := by exact_mod_cast hs
    refine ⟨-(disp wA 0 + disp wA 1) / (disp wB 0 + disp wB 1), ?_⟩
    push_cast
    rw [div_eq_iff hsR]
    linear_combination -h0 - h1

theorem disp_append (v w : List Twist) (i : Fin 4) : disp (v ++ w) i = disp v i + disp w i := by
  simp [disp]

theorem disp_replicate (n : ℕ) (t : Twist) (i : Fin 4) :
    disp (List.replicate n t) i = n * step t i := by
  simp [disp]

/-- **Every rational scale allows one.** For `r = p/q`, `2pq` ticks of `B` are closed by `p² + q²`
    ticks and `p² − q²` spatial steps of `A`. -/
theorem rational_scale_closes {p q : ℕ} (hp : 0 < p) (hq : 0 < q) {γ u : ℝ}
    (hγ : γ ^ 2 - u ^ 2 = 1) (hr : γ + u = p / q) :
    ∃ wA wB : List Twist, OwnFrameClosure γ u wA wB ∧ disp wB 0 ≠ 0 := by
  have hpR : (p : ℝ) ≠ 0 := by positivity
  have hqR : (q : ℝ) ≠ 0 := by positivity
  have hm : γ - u = q / p := by
    have h1 : (γ + u) * (γ - u) = 1 := by linear_combination hγ
    rw [hr] at h1
    field_simp at h1 ⊢
    linarith
  have hg : 2 * p * q * γ = p ^ 2 + q ^ 2 := by
    have : γ = (p / q + q / p) / 2 := by linarith
    rw [this]; field_simp
  have hu : 2 * p * q * u = p ^ 2 - q ^ 2 := by
    have : u = (p / q - q / p) / 2 := by linarith
    rw [this]; field_simp
  refine ⟨List.replicate (p ^ 2 + q ^ 2) .minus ++ (List.replicate (p ^ 2) .left ++
    List.replicate (q ^ 2) .right), List.replicate (2 * p * q) .plus, ?_, ?_⟩
  · intro i
    simp only [disp_append, disp_replicate, boostAlong]
    fin_cases i <;> simp [step]
    · linarith
    · linarith
  · rw [disp_replicate]
    simp [step]
    omega

/-- **The exact condition.** Two bodies drawing whole-number histories each in its own frame can
    exchange action on time or along the motion iff the light-cone scale `r = γ + u` is rational. -/
theorem own_frame_closure_iff_rational {γ u : ℝ} (hγ : γ ^ 2 - u ^ 2 = 1) (hpos : 0 < γ + u) :
    (∃ wA wB : List Twist, OwnFrameClosure γ u wA wB ∧ (disp wB 0 ≠ 0 ∨ disp wB 1 ≠ 0)) ↔
      ∃ r : ℚ, (r : ℝ) = γ + u := by
  constructor
  · rintro ⟨wA, wB, h, hne⟩
    exact closure_forces_rational_scale hγ h hne
  · rintro ⟨r, hr⟩
    have hr0 : 0 < r := by
      have : (0 : ℝ) < r := by rw [hr]; exact hpos
      exact_mod_cast this
    have hn : 0 < r.num := Rat.num_pos.mpr hr0
    have hcast : γ + u = (r.num.toNat : ℝ) / (r.den : ℝ) := by
      have h1 : ((r.num.toNat : ℤ) : ℝ) = (r.num : ℝ) := by rw [Int.toNat_of_nonneg hn.le]
      rw [← hr, Rat.cast_def, ← h1, Int.cast_natCast]
    obtain ⟨wA, wB, h, hne⟩ := rational_scale_closes (by omega) r.den_pos hγ hcast
    exact ⟨wA, wB, h, Or.inl hne⟩

/-- **A closing example at `4/5` of light speed** (`r = 3`): one open tick has no partner, three do. -/
theorem three_ticks_close :
    (∃ wA, OwnFrameClosure (5 / 3) (4 / 3) wA [.plus, .plus, .plus]) ∧
      ¬ ∃ wA, OwnFrameClosure (5 / 3) (4 / 3) wA [.plus] := by
  constructor
  · refine ⟨[.minus, .minus, .minus, .minus, .minus, .left, .left, .left, .left], fun i => ?_⟩
    fin_cases i <;> norm_num [boostAlong, step]
  · rintro ⟨wA, h⟩
    have h0 := h 0
    simp [boostAlong, step] at h0
    have : 3 * disp wA 0 + 5 = 0 := by
      have : (3 * (disp wA 0 : ℝ) + 5) = 0 := by linarith
      exact_mod_cast this
    omega

/-- **Scales multiply around a loop.** Boosting by `(γ, u)` and then `(γ', u')` along one axis is one
    boost, whose scale is the product. Pair scales in a three-body loop are therefore not free, and
    rational scales stay rational. -/
theorem scales_multiply (γ u γ' u' : ℝ) (v : Fin 4 → ℝ) :
    boostAlong 1 γ' u' (boostAlong 1 γ u v) = boostAlong 1 (γ' * γ + u' * u) (γ' * u + u' * γ) v ∧
      (γ' * γ + u' * u) + (γ' * u + u' * γ) = (γ' + u') * (γ + u) := by
  refine ⟨?_, by ring⟩
  funext i
  fin_cases i <;> simp [boostAlong] <;> ring

theorem disp_conj (w : List Twist) (i : Fin 4) : disp (w.map Twist.conj) i = -disp w i := by
  induction w with
  | nil => simp
  | cons t w ih =>
      rw [List.map_cons, disp_cons, disp_cons, ih]
      have : step t.conj i = -step t i := by cases t <;> fin_cases i <;> simp [step, Twist.conj]
      rw [this]; ring

/-- **Histories already written in one basis can always be closed**, by the conjugate, at no extra
    cost in steps. This does not carry two own-frame histories into one basis. -/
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

-- ==========================================
-- §5  Zero free action picks the pair's frame
-- ==========================================

section PairFrame

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The Minkowski product of two action vectors `(time, space)`. -/
def mink (P Q : ℝ × V) : ℝ := P.1 * Q.1 - inner ℝ P.2 Q.2

theorem mink_self (P : ℝ × V) : mink P P = P.1 ^ 2 - ‖P.2‖ ^ 2 := by
  rw [mink, real_inner_self_eq_norm_sq]; ring

theorem mink_smul_right (P Q : ℝ × V) (c : ℝ) : mink P (c • Q) = c * mink P Q := by
  simp only [mink, Prod.smul_fst, Prod.smul_snd, real_inner_smul_right, smul_eq_mul]; ring

theorem mink_smul_left (P Q : ℝ × V) (c : ℝ) : mink (c • P) Q = c * mink P Q := by
  simp only [mink, Prod.smul_fst, Prod.smul_snd, real_inner_smul_left, smul_eq_mul]; ring

theorem mink_add_left (P Q R : ℝ × V) : mink (P + Q) R = mink P R + mink Q R := by
  simp only [mink, Prod.fst_add, Prod.snd_add, inner_add_left]; ring

/-- A frame: a unit vector pointing to the future, the time axis of an observer. -/
def IsFrame (u : ℝ × V) : Prop := mink u u = 1 ∧ 0 < u.1

/-- The action vector of a body slower than light. -/
def Timelike (P : ℝ × V) : Prop := ‖P.2‖ < P.1

/-- The spatial part of `P` as the frame `u` sees it. -/
def spatialIn (u P : ℝ × V) : ℝ × V := P - mink P u • u

theorem spatialIn_add (u P Q : ℝ × V) :
    spatialIn u (P + Q) = spatialIn u P + spatialIn u Q := by
  simp only [spatialIn, mink_add_left, add_smul]; abel

/-- The frame `u` sees the spatial actions of `A` and `B` as equal and opposite. -/
def EqualOpposite (u A B : ℝ × V) : Prop := spatialIn u A = -spatialIn u B

theorem equalOpposite_iff (u A B : ℝ × V) :
    EqualOpposite u A B ↔ A + B = mink (A + B) u • u := by
  rw [EqualOpposite, ← add_eq_zero_iff_eq_neg, ← spatialIn_add, spatialIn, sub_eq_zero]

omit [InnerProductSpace ℝ V] in
theorem timelike_add {A B : ℝ × V} (hA : Timelike A) (hB : Timelike B) : Timelike (A + B) := by
  unfold Timelike at *
  exact lt_of_le_of_lt (norm_add_le _ _) (add_lt_add hA hB)

/-- **Zero free action picks the frame.** For any two bodies slower than light there is exactly one
    frame in which their spatial actions are equal and opposite. (Classically, the centre-of-momentum
    frame.) -/
theorem zfa_picks_frame {A B : ℝ × V} (hA : Timelike A) (hB : Timelike B) :
    ∃! u : ℝ × V, IsFrame u ∧ EqualOpposite u A B := by
  have hP := timelike_add hA hB
  set P := A + B with hPdef
  have h0 : 0 < P.1 := lt_of_le_of_lt (norm_nonneg _) hP
  have hm : 0 < mink P P := by
    rw [mink_self]
    have := pow_lt_pow_left₀ hP (norm_nonneg _) two_ne_zero
    linarith
  set M := Real.sqrt (mink P P) with hM
  have hM0 : 0 < M := Real.sqrt_pos.mpr hm
  have hM2 : M ^ 2 = mink P P := Real.sq_sqrt hm.le
  refine ⟨M⁻¹ • P, ⟨⟨?_, ?_⟩, ?_⟩, ?_⟩
  · rw [mink_smul_left, mink_smul_right, ← hM2]; field_simp
  · simpa using mul_pos (inv_pos.mpr hM0) h0
  · rw [equalOpposite_iff, ← hPdef, mink_smul_right, ← hM2, smul_smul]
    have : M⁻¹ * M ^ 2 * M⁻¹ = 1 := by field_simp
    rw [this, one_smul]
  · rintro u ⟨⟨hu1, hu0⟩, hu⟩
    rw [equalOpposite_iff, ← hPdef] at hu
    set c := mink P u with hc
    have hc2 : c ^ 2 = M ^ 2 := by
      rw [hM2]; conv_rhs => rw [hu]
      rw [mink_smul_left, mink_smul_right, hu1]; ring
    have hcpos : 0 < c := by
      have h1 : P.1 = c * u.1 := by
        have := congrArg Prod.fst hu
        simpa using this
      rw [h1] at h0
      exact (pos_iff_pos_of_mul_pos h0).mpr hu0
    have hcM : c = M := (sq_eq_sq₀ hcpos.le hM0.le).mp hc2
    rw [hu, hcM, smul_smul, inv_mul_cancel₀ hM0.ne', one_smul]

/-- **Every observer agrees which frame it is.** A linear map that keeps the Minkowski product and keeps
    this time axis pointing to the future carries the pair's frame to the pair's frame. (Without the
    second condition a time reversal would be allowed.) -/
theorem pair_frame_covariant (Λ : (ℝ × V) →ₗ[ℝ] (ℝ × V)) (hΛ : ∀ P Q, mink (Λ P) (Λ Q) = mink P Q)
    {u A B : ℝ × V} (hf : IsFrame u) (hfut : 0 < (Λ u).1) (h : EqualOpposite u A B) :
    IsFrame (Λ u) ∧ EqualOpposite (Λ u) (Λ A) (Λ B) := by
  refine ⟨⟨by rw [hΛ]; exact hf.1, hfut⟩, ?_⟩
  rw [equalOpposite_iff] at h ⊢
  rw [← map_add, hΛ, ← map_smul, ← h]

/-- **In the pair's frame the exchange is purely spatial.** If `A` gains `q`, `B` loses it, and both
    keep their mass, then `q` has no time component in the frame that sees them equal and opposite. -/
theorem exchange_purely_spatial {u A B q : ℝ × V} (hu : EqualOpposite u A B)
    (hne : mink (A + B) u ≠ 0) (hA : mink (A + q) (A + q) = mink A A)
    (hB : mink (B - q) (B - q) = mink B B) : mink q u = 0 := by
  have h : mink (A + B) q = 0 := by
    simp only [mink, Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub, inner_add_left,
      inner_add_right, inner_sub_left, inner_sub_right] at hA hB ⊢
    rw [real_inner_comm A.2 q.2] at hA
    rw [real_inner_comm B.2 q.2] at hB
    linarith
  rw [equalOpposite_iff] at hu
  rw [hu, mink_smul_left] at h
  have h2 := (mul_eq_zero.mp h).resolve_left hne
  rw [mink, real_inner_comm, mul_comm] at h2
  exact h2

/-- **The exception: light running in parallel.** If the pair's total action is null and not zero, no
    frame sees it as equal and opposite. -/
theorem null_total_no_frame {A B : ℝ × V} (hn : mink (A + B) (A + B) = 0) (h0 : A + B ≠ 0) :
    ¬ ∃ u : ℝ × V, IsFrame u ∧ EqualOpposite u A B := by
  rintro ⟨u, ⟨hu1, -⟩, hu⟩
  rw [equalOpposite_iff] at hu
  have hc : mink (A + B) u = 0 := by
    have h2 : mink (A + B) (A + B) = mink (A + B) u ^ 2 := by
      conv_lhs => rw [hu]
      rw [mink_smul_left, mink_smul_right, hu1]; ring
    rw [hn] at h2
    exact pow_eq_zero_iff two_ne_zero |>.mp h2.symm
  rw [hc, zero_smul] at hu
  exact h0 hu

/-- **Full cancellation picks no frame**: a total action that is zero on every axis, time included, is
    zero in every frame. -/
theorem full_closure_every_frame {A B : ℝ × V} (h : A + B = 0) (u : ℝ × V) :
    EqualOpposite u A B := by
  rw [equalOpposite_iff, h]; simp [mink]

end PairFrame

/-- **Different pairs, different frames.** One body at rest and two partners moving opposite ways at
    `4/5` of light speed: no single frame balances both pairs. So the frame belongs to the pair. -/
theorem pairs_need_different_frames :
    ¬ ∃ u : ℝ × ℝ, EqualOpposite u ((1, 0) : ℝ × ℝ) (5 / 3, 4 / 3) ∧
      EqualOpposite u ((1, 0) : ℝ × ℝ) (5 / 3, -(4 / 3)) := by
  rintro ⟨u, h1, h2⟩
  rw [equalOpposite_iff] at h1 h2
  set c := mink ((1, 0) + (5 / 3, 4 / 3) : ℝ × ℝ) u
  set d := mink ((1, 0) + (5 / 3, -(4 / 3)) : ℝ × ℝ) u
  have a1 := congrArg Prod.fst h1
  have a2 := congrArg Prod.snd h1
  have b1 := congrArg Prod.fst h2
  have b2 := congrArg Prod.snd h2
  simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at a1 a2 b1 b2
  have e : (c * u.1) * (d * u.2) = (c * u.2) * (d * u.1) := by ring
  rw [← a1, ← a2, ← b1, ← b2] at e
  norm_num at e

/-- **The pair frame of equal bodies sits at the square root of their scale.** If `g² − w² = 1`, the
    frame `(g, w)` sees the body at rest and the equal body `(2g² − 1, 2gw)` as equal and opposite, and
    their relative scale is `(g + w)²`. -/
theorem equal_pair_scale {g w : ℝ} (h : g ^ 2 - w ^ 2 = 1) :
    EqualOpposite ((g, w) : ℝ × ℝ) (1, 0) (2 * g ^ 2 - 1, 2 * g * w) ∧
      (2 * g ^ 2 - 1) + 2 * g * w = (g + w) ^ 2 := by
  refine ⟨?_, by linear_combination h⟩
  rw [equalOpposite_iff]
  have hc : mink (((1, 0) : ℝ × ℝ) + (2 * g ^ 2 - 1, 2 * g * w)) (g, w) = 2 * g := by
    simp [mink]
    linear_combination (2 * g) * h
  rw [hc]
  ext <;> simp <;> ring

/-- **The pair frame can block whole-number histories.** A body at rest and an equal one at `4/5` of
    light speed can close in their own frames (`three_ticks_close`), but their pair frame lies at scale
    `√3`: no whole-number history open on time or along the motion goes over into it as a whole-number
    history. Selecting the frame does not by itself draw the histories in it. -/
theorem pair_frame_can_block {g w : ℝ} (h : g ^ 2 - w ^ 2 = 1) (hs : g + w = Real.sqrt 3) :
    ¬ ∃ wA wB : List Twist, OwnFrameClosure g w wA wB ∧ (disp wB 0 ≠ 0 ∨ disp wB 1 ≠ 0) := by
  rw [own_frame_closure_iff_rational h (by rw [hs]; positivity), hs]
  rintro ⟨r, hr⟩
  have : Irrational (Real.sqrt 3) := by
    simpa using Nat.Prime.irrational_sqrt (by norm_num : Nat.Prime 3)
  exact this ⟨r, hr⟩

/-- **At `c/√2` the pair has a frame**: a body at rest and an equal moving one have exactly one frame
    that sees them equal and opposite. Whole-number histories do not go over into it
    (`own_frame_closure_iff_rational`: its scale squared is `√2 + 1`). -/
theorem half_light_pair_frame :
    ∃! u : ℝ × ℝ, IsFrame u ∧ EqualOpposite u ((1, 0) : ℝ × ℝ) (Real.sqrt 2, 1) := by
  apply zfa_picks_frame
  · simp [Timelike]
  · have : (1 : ℝ) < Real.sqrt 2 := by
      rw [Real.lt_sqrt (by norm_num)]; norm_num
    simpa [Timelike] using this

-- ==========================================
-- §6  One twist, and zero distance on a light path
-- ==========================================

/-- One tick with one step of space is a light step: its interval is zero. -/
theorem tick_and_step_null : interval (disp [Twist.plus, Twist.right]) = 0 := by
  simp [interval, step]

/-- **A boost changes only the size of a light step.** The light step along the motion keeps its
    direction and is multiplied by the scale `γ + u`, the Doppler factor. -/
theorem light_step_scale (γ u : ℝ) :
    boostAlong 1 γ u ![1, 1, 0, 0] = (γ + u) • ![1, 1, 0, 0] := by
  funext i
  fin_cases i <;> simp [boostAlong] <;> ring

section OneTwist

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- **Distance is zero on a light path, in every frame.** For any number of steps along one light
    direction the interval between the ends is zero, and a map that keeps the Minkowski product keeps
    it zero. -/
theorem light_path_zero_every_frame (Λ : (ℝ × V) →ₗ[ℝ] (ℝ × V))
    (hΛ : ∀ P Q, mink (Λ P) (Λ Q) = mink P Q) {k : ℝ × V} (hk : mink k k = 0) (n : ℕ) :
    mink ((n : ℝ) • k) ((n : ℝ) • k) = 0 ∧ mink (Λ ((n : ℝ) • k)) (Λ ((n : ℝ) • k)) = 0 := by
  have h : mink ((n : ℝ) • k) ((n : ℝ) • k) = 0 := by
    rw [mink_smul_left, mink_smul_right, hk]; ring
  exact ⟨h, by rw [hΛ]; exact h⟩

/-- Carry a history of steps to another frame: keep every step, one for one, and re-express each. The
    whole number is the number of steps, not the coordinates. -/
def transport (Λ : (ℝ × V) ≃ₗ[ℝ] (ℝ × V)) (w : List (ℝ × V)) : List (ℝ × V) := w.map Λ

/-- One step stays one step. -/
theorem transport_count (Λ : (ℝ × V) ≃ₗ[ℝ] (ℝ × V)) (w : List (ℝ × V)) :
    (transport Λ w).length = w.length := by simp [transport]

/-- A history closes in one frame iff it closes in the other. No rationality is needed. -/
theorem transport_closes_iff (Λ : (ℝ × V) ≃ₗ[ℝ] (ℝ × V)) (w : List (ℝ × V)) :
    (transport Λ w).sum = 0 ↔ w.sum = 0 := by
  rw [transport, ← map_list_sum, map_eq_zero_iff _ Λ.injective]

/-- Around a loop of frames, transports compose. -/
theorem transport_loop (Λ₁ Λ₂ : (ℝ × V) ≃ₗ[ℝ] (ℝ × V)) (w : List (ℝ × V)) :
    transport Λ₂ (transport Λ₁ w) = transport (Λ₁.trans Λ₂) w := by
  simp [transport]

/-- **One light step alone cannot leave both masses unchanged.** If a slower-than-light pair exchanges
    a single light step and both keep their mass, the step is zero. -/
theorem one_light_step_not_elastic {A B q : ℝ × V} (hA : Timelike A) (hB : Timelike B)
    (hq : mink q q = 0) (mA : mink (A + q) (A + q) = mink A A)
    (mB : mink (B - q) (B - q) = mink B B) : q = 0 := by
  have hP := timelike_add hA hB
  have h : mink (A + B) q = 0 := by
    simp only [mink, Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub, inner_add_left,
      inner_add_right, inner_sub_left, inner_sub_right] at mA mB ⊢
    rw [real_inner_comm A.2 q.2] at mA
    rw [real_inner_comm B.2 q.2] at mB
    linarith
  rw [mink_self] at hq
  have hn : ‖q.2‖ = |q.1| := by
    rw [← abs_of_nonneg (norm_nonneg q.2)]
    exact (sq_eq_sq_iff_abs_eq_abs _ _).mp (by linarith)
  have hcs := abs_real_inner_le_norm (A + B).2 q.2
  have he : (A + B).1 * q.1 = inner ℝ (A + B).2 q.2 := by
    rw [mink] at h; linarith
  rw [← he, abs_mul, hn] at hcs
  have hpos : ‖(A + B).2‖ < |(A + B).1| := lt_of_lt_of_le hP (le_abs_self _)
  have hz : |q.1| = 0 := by
    by_contra hne
    have : 0 < |q.1| := lt_of_le_of_ne (abs_nonneg _) (Ne.symm hne)
    nlinarith
  ext1
  · simpa using hz
  · rw [hz] at hn; simpa using hn

/-- **One light step each way does.** In the pair's frame the bodies carry `(E, p)` and `(F, −p)`.
    `A` sends the light step `(‖p‖, p)` and `B` sends `(‖p‖, −p)`. Each step is light, the two are
    equal and opposite in space, both bodies turn back, and both keep their mass. -/
theorem light_step_each_way (E F : ℝ) (p : V) :
    mink ((‖p‖, p) : ℝ × V) (‖p‖, p) = 0 ∧ mink ((‖p‖, -p) : ℝ × V) (‖p‖, -p) = 0 ∧
      ((E, p) : ℝ × V) - (‖p‖, p) + (‖p‖, -p) = (E, -p) ∧
      ((F, -p) : ℝ × V) - (‖p‖, -p) + (‖p‖, p) = (F, p) ∧
      mink ((E, -p) : ℝ × V) (E, -p) = mink ((E, p) : ℝ × V) (E, p) ∧
      mink ((F, p) : ℝ × V) (F, p) = mink ((F, -p) : ℝ × V) (F, -p) := by
  refine ⟨by simp [mink_self], by simp [mink_self], ?_, ?_, by simp [mink_self],
    by simp [mink_self]⟩ <;> ext1 <;> simp

end OneTwist

-- ==========================================
-- §7  The light-cone horizon
-- ==========================================

/-- An observer can use steps of size `f` up to `N f`, both ends included: a floor and a ceiling. Giving
    every observer the same `f` and `N` in its own frame is a premise. -/
def InBand (f N s : ℝ) : Prop := f ≤ s ∧ s ≤ N * f

/-- Two observers with the same band, at light-cone scale `r`, can exchange a light step **along the line
    of motion**: some step is in the sender's band and, shifted by `1/r`, in the receiver's. Light in other
    directions is shifted differently (`off_axis_no_shift`). -/
def CanExchange (f N r : ℝ) : Prop := ∃ s, InBand f N s ∧ InBand f N (s / r)

/-- The light-cone scale is the Doppler factor `e^η` of the rapidity. -/
theorem scale_eq_exp (η : ℝ) : Real.cosh η + Real.sinh η = Real.exp η := Real.cosh_add_sinh η

/-- **The horizon of a pair.** Two bodies moving apart (`r ≥ 1`) can exchange a light step iff
    `r ≤ N`. Past that, no step one can send is one the other can receive. -/
theorem exchange_iff_within_horizon {f N r : ℝ} (hf : 0 < f) (hr : 1 ≤ r) :
    CanExchange f N r ↔ r ≤ N := by
  have hr0 : 0 < r := by linarith
  constructor
  · rintro ⟨s, ⟨-, h2⟩, ⟨h3, -⟩⟩
    rw [le_div_iff₀ hr0] at h3
    have : f * r ≤ f * N := by linarith [mul_comm N f]
    exact le_of_mul_le_mul_left this hf
  · intro h
    have hN : 0 ≤ N * f := by nlinarith
    refine ⟨N * f, ⟨by nlinarith, le_rfl⟩, ⟨?_, div_le_self hN hr⟩⟩
    rw [le_div_iff₀ hr0]
    nlinarith

/-- **The edge.** At `r = N` exactly one step gets through, the largest: sent at the ceiling, received at
    the floor. -/
theorem edge_single_step {f N s : ℝ} (hN : 0 < N) :
    (InBand f N s ∧ InBand f N (s / N)) ↔ (s = N * f ∧ f ≤ N * f) := by
  constructor
  · rintro ⟨⟨h1, h2⟩, h3, -⟩
    rw [le_div_iff₀ hN] at h3
    exact ⟨le_antisymm h2 (by linarith [mul_comm N f]), h1.trans h2⟩
  · rintro ⟨rfl, h⟩
    have e : N * f / N = f := by field_simp
    exact ⟨⟨h, le_rfl⟩, by rw [e]; exact ⟨le_rfl, h⟩⟩

/-- The same condition in rapidity: the pair cannot exchange iff `log N < η`.
    `QLF_RelativisticRocket.inertial_redshift_horizon` says when the threshold is *reached*, `log N ≤ η`;
    the two differ only at the edge, where one step still gets through (`edge_single_step`). -/
theorem no_exchange_iff_rapidity {f N η : ℝ} (hf : 0 < f) (hN : 0 < N) (hη : 0 ≤ η) :
    ¬ CanExchange f N (Real.cosh η + Real.sinh η) ↔ Real.log N < η := by
  rw [scale_eq_exp, exchange_iff_within_horizon hf (Real.one_le_exp hη), not_le,
    Real.log_lt_iff_lt_exp hN]

/-- **Off the line of motion the shift can vanish.** At any speed `0 < β < 1` there is a direction, with
    cosine `c` in `(0, 1)`, in which the Doppler ratio `γ(1 − βc)` is `1`. So the band limits light along
    the motion, and is not a causal horizon. -/
theorem off_axis_no_shift {γ β : ℝ} (hγ : 0 < γ) (h : γ ^ 2 * (1 - β ^ 2) = 1) (hβ : 0 < β)
    (hβ1 : β < 1) : ∃ c, 0 < c ∧ c < 1 ∧ γ * (1 - β * c) = 1 := by
  have h1 : 1 < γ := by
    by_contra hc
    push Not at hc
    nlinarith [mul_pos (pow_pos hγ 2) (pow_pos hβ 2), mul_le_mul hc hc hγ.le zero_le_one]
  refine ⟨(1 - 1 / γ) / β, ?_, ?_, by field_simp; ring⟩
  · apply div_pos _ hβ
    rw [sub_pos, div_lt_one hγ]
    exact h1
  · rw [div_lt_one hβ, sub_lt_comm, lt_div_iff₀ hγ]
    have h2 : ((1 - β) * γ) ^ 2 < 1 := by
      have : 0 < β * (1 - β) * γ ^ 2 := by
        have : 0 < 1 - β := by linarith
        positivity
      nlinarith
    nlinarith [mul_pos (sub_pos.mpr hβ1) hγ]

/-- **Horizons are mutual**: the pair can exchange at scale `r` iff it can at `1/r`. -/
theorem horizon_mutual {f N r : ℝ} (hr : 0 < r) : CanExchange f N r ↔ CanExchange f N r⁻¹ := by
  constructor
  · rintro ⟨s, h1, h2⟩
    exact ⟨s / r, h2, by rwa [div_inv_eq_mul, div_mul_cancel₀ _ hr.ne']⟩
  · rintro ⟨s, h1, h2⟩
    exact ⟨s / r⁻¹, h2, by rwa [div_inv_eq_mul, mul_div_cancel_right₀ _ hr.ne']⟩

/-- **Every finite horizon is crossed before light speed.** The squared scale `(1 + v)/(1 − v)` passes
    `N²` exactly when `v` passes `(N² − 1)/(N² + 1)`, which is below `1`. -/
theorem horizon_before_light_speed {N v : ℝ} (hv : v < 1) :
    (N ^ 2 < (1 + v) / (1 - v) ↔ (N ^ 2 - 1) / (N ^ 2 + 1) < v) ∧
      (N ^ 2 - 1) / (N ^ 2 + 1) < 1 := by
  have h1 : 0 < 1 - v := by linarith
  have h2 : 0 < N ^ 2 + 1 := by positivity
  refine ⟨?_, by rw [div_lt_one h2]; linarith⟩
  rw [lt_div_iff₀ h1, div_lt_iff₀ h2]
  constructor <;> intro h <;> linarith

/-- **A relay between them.** If the relay splits the scale `r` into `q` and `r/q`, both hops are possible
    iff both parts are at most `N`. -/
theorem relay_iff {f N r q : ℝ} (hf : 0 < f) (hq : 1 ≤ q) (hqr : q ≤ r) :
    (CanExchange f N q ∧ CanExchange f N (r / q)) ↔ (q ≤ N ∧ r / q ≤ N) := by
  rw [exchange_iff_within_horizon hf hq,
    exchange_iff_within_horizon hf ((one_le_div (by linarith)).mpr hqr)]

/-- **The pair frame of unequal bodies can be the wrong place for a relay.** With `N = 2`, a body at rest
    with mass `11` and one of mass `4` at scale `4` have their pair frame at scale `3/2`. It reaches the
    first and not the second (`8/3 > 2`), though the frame halfway in rapidity, at scale `2`, reaches both
    (Aria's example, review of PR #460). -/
theorem unequal_pair_frame_relay_fails {f : ℝ} (hf : 0 < f) :
    EqualOpposite ((13 / 12, 5 / 12) : ℝ × ℝ) (11, 0) (17 / 2, 15 / 2) ∧
      CanExchange f 2 (13 / 12 + 5 / 12) ∧ ¬ CanExchange f 2 (4 / (13 / 12 + 5 / 12)) ∧
      CanExchange f 2 2 ∧ CanExchange f 2 (4 / 2) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [equalOpposite_iff]
    ext <;> simp [mink] <;> norm_num
  all_goals rw [exchange_iff_within_horizon hf (by norm_num)] <;> norm_num

/-- **An equal pair's own frame reaches further.** Equal bodies at relative scale `s²` each sit at scale `s`
    from their pair frame (`equal_pair_scale`). A relay there can exchange with both iff `s² ≤ N²`,
    while the bodies can exchange directly only if `s² ≤ N`. -/
theorem relay_in_pair_frame {f N s : ℝ} (hf : 0 < f) (hN : 0 ≤ N) (hs : 1 ≤ s) :
    (CanExchange f N s ↔ s ^ 2 ≤ N ^ 2) ∧ (CanExchange f N (s ^ 2) ↔ s ^ 2 ≤ N) := by
  refine ⟨?_, exchange_iff_within_horizon hf (one_le_pow₀ hs)⟩
  rw [exchange_iff_within_horizon hf hs]
  exact (pow_le_pow_iff_left₀ (by linarith) hN two_ne_zero).symm

/-- **Being within the horizon is not transitive**: `A` reaches `B`, `B` reaches `C`, and `A` does not
    reach `C`. Scales multiply, so horizons do not chain. -/
theorem horizon_not_transitive {f N : ℝ} (hf : 0 < f) (hN : 1 < N) :
    CanExchange f N N ∧ ¬ CanExchange f N (N * N) := by
  refine ⟨(exchange_iff_within_horizon hf hN.le).mpr le_rfl, ?_⟩
  rw [exchange_iff_within_horizon hf (by nlinarith)]
  intro h
  nlinarith

/-- **How many hops.** `n` equal hops reach scale `r` iff `r ≤ N ^ n`. With `N = 1` no number of hops
    reaches any `r > 1`. -/
theorem hops_iff {f N r : ℝ} {n : ℕ} (hf : 0 < f) (hN : 0 ≤ N) (hr : 1 ≤ r) (hn : n ≠ 0) :
    (∃ h : ℝ, 1 ≤ h ∧ h ^ n = r ∧ CanExchange f N h) ↔ r ≤ N ^ n := by
  constructor
  · rintro ⟨h, h1, rfl, hx⟩
    exact pow_le_pow_left₀ (by linarith) ((exchange_iff_within_horizon hf h1).mp hx) n
  · intro h
    have hr0 : 0 ≤ r := by linarith
    have e : (r ^ ((n : ℝ)⁻¹)) ^ n = r := Real.rpow_inv_natCast_pow hr0 hn
    have h1 : 1 ≤ r ^ ((n : ℝ)⁻¹) := Real.one_le_rpow hr (by positivity)
    refine ⟨_, h1, e, (exchange_iff_within_horizon hf h1).mpr ?_⟩
    refine (pow_le_pow_iff_left₀ (Real.rpow_nonneg hr0 _) hN hn).mp ?_
    rwa [e]

/-- **Relays can bridge any scale** when `N > 1`: for every finite `r ≥ 1` there is a number `n` of equal
    hops, each inside the horizon, whose scales multiply to `r`. This is a fact about scales. That bodies
    occupy those frames, and that signals between them arrive, is not claimed. -/
theorem relays_bridge {f N r : ℝ} (hf : 0 < f) (hN : 1 < N) (hr : 1 ≤ r) :
    ∃ (n : ℕ) (h : ℝ), 0 < n ∧ h ^ n = r ∧ CanExchange f N h := by
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt r hN
  have hn0 : n ≠ 0 := by
    rintro rfl
    simp at hn
    linarith
  obtain ⟨h, -, e, hx⟩ := (hops_iff hf (by linarith) hr hn0).mpr hn.le
  exact ⟨n, h, Nat.pos_of_ne_zero hn0, e, hx⟩

end QLF.Aether
