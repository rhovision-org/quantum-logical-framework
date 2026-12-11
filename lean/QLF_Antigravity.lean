import QLF_Handedness

/-!
# QLF_Antigravity — antigravity first, then gravity from it

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Companion doc:
[`Antigravity.md`](../Antigravity.md).

A **source** is any coupling that adds up over a history's twists: each twist `t` contributes a weight
`w t`, and a history contributes `source w h = Σ w t`. Mass-energy as a count of steps, charge, and the
four handedness components are all sources. The **antimatter** of a history is its Hermitian conjugate
`anti h = h.map conj` (`^ ↔ v`, `< ↔ >`, `/ ↔ \`, `+ ↔ −`).

**Antigravity** is a source that the conjugate carries with the opposite sign, `w (conj t) = −w t`
(`IsOdd`): an antiparticle would then fall up. **Gravity** is a source the conjugate carries with the
same sign (`IsEven`). Every source is uniquely the sum of the two (`evenPart`, `oddPart`).

## Part A · Antigravity

* `odd_source_vanishes` — an antigravity source is zero on every closure.
* `closure_iff_odd_sources_vanish` — **ZFA is exactly the vanishing of every antigravity source.** The
  antigravity sources are the four handedness components (`axisSource_eq_handednessOn`) and their sums,
  so antigravity is ZFA's own equal-and-opposite ledger, which nets to zero on every event.
* `antigravity_on_open_history` — the ledger is non-zero only off closures: the charged electron carries
  gauge antigravity source `1`. What does not close is not an event and has no effect.
* `odd_source_anti` — under an antigravity source, antimatter is exactly opposite to matter.

## Part B · Gravity from antigravity

* `closure_sees_even_part` — on a closure every source equals its even part: removing antigravity leaves
  gravity.
* **`antimatter_falls_like_matter`** — for **every** additive source, a closure and its antimatter
  conjugate have the same source. No premise on `w`. Whatever matter does in an additive coupling,
  antimatter does, with the same sign and the same magnitude.
* `free_fall_ratio_equal` — with free fall read as passive source over inertial source (both
  additive), the closure and its conjugate have the same acceleration. That acceleration map is a
  premise.
* `pair_closes`, `annihilation_cancels_odd`, `annihilation_doubles_even` — every history and its
  conjugate close together; annihilation cancels the antigravity ledger and keeps twice the gravity
  ledger. What unwinds to the Void is the signed action, not the count.
* `no_screening`, `screen_needs_negative_even`, `antimatter_screen_iff_matter_screen` — with
  non-negative weights a closure can only add source; lowering the source needs a closure of negative
  even source, and antimatter screens exactly when the matter it conjugates does.
* `universality_iff_proportional` — two sources give one ratio on every closure iff their even parts are
  proportional. The equivalence principle is that proportionality, not a consequence of closure.

No axioms.
-/

namespace QLF.Antigravity

open QLF

/-- An additive source: each twist contributes `w t`. -/
def source (w : Twist → ℝ) (h : List Twist) : ℝ := (h.map w).sum

/-- The antimatter (Hermitian conjugate) of a history. -/
def anti (h : List Twist) : List Twist := h.map Twist.conj

/-- Antigravity: the conjugate carries the opposite sign. -/
def IsOdd (w : Twist → ℝ) : Prop := ∀ t, w t.conj = - w t

/-- Gravity-type: the conjugate carries the same sign. -/
def IsEven (w : Twist → ℝ) : Prop := ∀ t, w t.conj = w t

/-- The part of a source a twist shares with its conjugate. -/
noncomputable def evenPart (w : Twist → ℝ) (t : Twist) : ℝ := (w t + w t.conj) / 2

/-- The part of a source a twist carries opposite to its conjugate. -/
noncomputable def oddPart (w : Twist → ℝ) (t : Twist) : ℝ := (w t - w t.conj) / 2

theorem conj_conj (t : Twist) : t.conj.conj = t := by cases t <;> rfl

theorem evenPart_isEven (w : Twist → ℝ) : IsEven (evenPart w) := by
  intro t; simp only [evenPart, conj_conj]; ring

theorem oddPart_isOdd (w : Twist → ℝ) : IsOdd (oddPart w) := by
  intro t; simp only [oddPart, conj_conj]; ring

theorem even_add_odd (w : Twist → ℝ) : w = fun t => evenPart w t + oddPart w t := by
  funext t; simp only [evenPart, oddPart]; ring

/-- The decomposition is unique: a source both even and odd is zero. -/
theorem even_and_odd_zero {w : Twist → ℝ} (he : IsEven w) (ho : IsOdd w) (t : Twist) : w t = 0 := by
  have h1 := he t
  have h2 := ho t
  linarith

-- ==========================================
-- Source algebra
-- ==========================================

@[simp] theorem source_nil (w : Twist → ℝ) : source w [] = 0 := by simp [source]

@[simp] theorem source_cons (w : Twist → ℝ) (t : Twist) (h : List Twist) :
    source w (t :: h) = w t + source w h := by simp [source]

theorem source_append (w : Twist → ℝ) (h k : List Twist) :
    source w (h ++ k) = source w h + source w k := by
  simp [source, List.map_append, List.sum_append]

theorem source_add (f g : Twist → ℝ) (h : List Twist) :
    source (fun t => f t + g t) h = source f h + source g h := by
  induction h with
  | nil => simp
  | cons t h ih => simp only [source_cons, ih]; ring

theorem source_smul (c : ℝ) (f : Twist → ℝ) (h : List Twist) :
    source (fun t => c * f t) h = c * source f h := by
  induction h with
  | nil => simp
  | cons t h ih => simp only [source_cons, ih]; ring

/-- A source is order-blind: it depends only on the twist counts. -/
theorem source_eq_counts (w : Twist → ℝ) (h : List Twist) :
    source w h =
      (h.count Twist.up : ℝ) * w Twist.up + (h.count Twist.down : ℝ) * w Twist.down
      + (h.count Twist.left : ℝ) * w Twist.left + (h.count Twist.right : ℝ) * w Twist.right
      + (h.count Twist.slash : ℝ) * w Twist.slash
      + (h.count Twist.backslash : ℝ) * w Twist.backslash
      + (h.count Twist.plus : ℝ) * w Twist.plus + (h.count Twist.minus : ℝ) * w Twist.minus := by
  induction h with
  | nil => simp
  | cons t h ih =>
    rw [source_cons, ih]
    cases t <;> simp +decide [List.count_cons] <;> ring

-- ==========================================
-- Part A · Antigravity
-- ==========================================

/-- **An antigravity source is zero on every closure.** -/
theorem odd_source_vanishes {w : Twist → ℝ} (hw : IsOdd w) {h : List Twist}
    (hb : countBalanced h) : source w h = 0 := by
  rw [source_eq_counts]
  obtain ⟨h1, h2, h3, h4⟩ := hb
  have e1 : w Twist.down = - w Twist.up := hw Twist.up
  have e2 : w Twist.left = - w Twist.right := hw Twist.right
  have e3 : w Twist.backslash = - w Twist.slash := hw Twist.slash
  have e4 : w Twist.minus = - w Twist.plus := hw Twist.plus
  rw [e1, e2, e3, e4, h1, h2, h3, h4]
  ring

/-- The antigravity source of one axis: `+1` for its right-handed twist, `−1` for its left-handed one. -/
noncomputable def axisSource (a : Axis) (t : Twist) : ℝ :=
  if twistAxis t = a then (handedness t : ℝ) else 0

theorem axisSource_isOdd (a : Axis) : IsOdd (axisSource a) := by
  intro t
  simp only [axisSource, twistAxis_conj, handedness_conj]
  split <;> push_cast <;> ring

/-- The axis source of a history is its net handedness on that axis. -/
theorem axisSource_eq_handednessOn (a : Axis) (h : List Twist) :
    source (axisSource a) h = (handednessOn a h : ℝ) := by
  induction h with
  | nil => simp [handednessOn_nil]
  | cons t h ih =>
    rw [source_cons, ih, handednessOn_cons]
    simp only [axisSource]
    split <;> push_cast <;> ring

/-- **ZFA is exactly the vanishing of every antigravity source.** A history closes iff no
    conjugation-odd additive source can tell it from the Void. -/
theorem closure_iff_odd_sources_vanish (h : List Twist) :
    countBalanced h ↔ ∀ w : Twist → ℝ, IsOdd w → source w h = 0 := by
  constructor
  · intro hb w hw
    exact odd_source_vanishes hw hb
  · intro hall
    rw [zfa_iff_handedness_balanced]
    intro a
    have := hall (axisSource a) (axisSource_isOdd a)
    rw [axisSource_eq_handednessOn] at this
    exact_mod_cast this

/-- **The antigravity ledger is non-zero only off closures.** The charged electron (cycle plus one
    unmatched gauge twist) carries gauge antigravity source `1`; it is not a closure. -/
theorem antigravity_on_open_history :
    source (axisSource Axis.I) electronCharged = 1 ∧ ¬ countBalanced electronCharged := by
  refine ⟨?_, electronCharged_not_countBalanced⟩
  rw [axisSource_eq_handednessOn, ← chiralCharge_eq_handednessOn_gauge, electronCharged_charge]
  norm_num

theorem source_anti (w : Twist → ℝ) (h : List Twist) :
    source w (anti h) = source (fun t => w t.conj) h := by
  induction h with
  | nil => simp [anti]
  | cons t h ih =>
    have : anti (t :: h) = t.conj :: anti h := rfl
    rw [this, source_cons, source_cons, ih]

/-- Under an antigravity source, antimatter is exactly opposite to matter. -/
theorem odd_source_anti {w : Twist → ℝ} (hw : IsOdd w) (h : List Twist) :
    source w (anti h) = - source w h := by
  rw [source_anti]
  have : (fun t => w t.conj) = fun t => (-1) * w t := by funext t; rw [hw t]; ring
  rw [this, source_smul]; ring

/-- Under a gravity-type source, antimatter equals matter. -/
theorem even_source_anti {w : Twist → ℝ} (hw : IsEven w) (h : List Twist) :
    source w (anti h) = source w h := by
  rw [source_anti]
  have : (fun t => w t.conj) = w := by funext t; rw [hw t]
  rw [this]

-- ==========================================
-- Part B · Gravity from antigravity
-- ==========================================

theorem source_split (w : Twist → ℝ) (h : List Twist) :
    source w h = source (evenPart w) h + source (oddPart w) h := by
  conv_lhs => rw [even_add_odd w]
  exact source_add _ _ h

/-- **Removing antigravity leaves gravity.** On a closure every source equals its even part. -/
theorem closure_sees_even_part (w : Twist → ℝ) {h : List Twist} (hb : countBalanced h) :
    source w h = source (evenPart w) h := by
  rw [source_split, odd_source_vanishes (oddPart_isOdd w) hb, add_zero]

/-- The conjugate of a closure is a closure. -/
theorem anti_countBalanced {h : List Twist} (hb : countBalanced h) : countBalanced (anti h) := by
  rw [zfa_iff_handedness_balanced] at hb ⊢
  intro a
  rw [anti, handednessOn_map_conj, hb a, neg_zero]

/-- **Antimatter falls like matter.** For every additive source whatsoever, a closure and its
    antimatter conjugate carry the same source. -/
theorem antimatter_falls_like_matter (w : Twist → ℝ) {h : List Twist} (hb : countBalanced h) :
    source w (anti h) = source w h := by
  rw [closure_sees_even_part w (anti_countBalanced hb),
    even_source_anti (evenPart_isEven w), ← closure_sees_even_part w hb]

/-- **Free fall, with the acceleration map explicit.** If free-fall acceleration is the ratio of a
    passive gravitational source `wg` to an inertial source `wi` (both additive), then a closure and
    its antimatter conjugate have the same ratio. The inertial source must be non-zero for the ratio
    to be an acceleration; the identity itself holds regardless (both sides use the same division). -/
theorem free_fall_ratio_equal (wg wi : Twist → ℝ) {h : List Twist} (hb : countBalanced h) :
    source wg (anti h) / source wi (anti h) = source wg h / source wi h := by
  rw [antimatter_falls_like_matter wg hb, antimatter_falls_like_matter wi hb]

/-- Repulsion would need a source that reverses sign on the conjugate closure; none exists unless
    the closure's source is zero. -/
theorem no_repulsive_antimatter (w : Twist → ℝ) {h : List Twist} (hb : countBalanced h)
    (hrep : source w (anti h) = - source w h) : source w h = 0 := by
  rw [antimatter_falls_like_matter w hb] at hrep
  linarith

/-- **Every history closes with its conjugate.** -/
theorem pair_closes (h : List Twist) : countBalanced (h ++ anti h) := by
  rw [zfa_iff_handedness_balanced]
  intro a
  rw [handednessOn_append, anti, handednessOn_map_conj]; ring

/-- Annihilation cancels the antigravity ledger. -/
theorem annihilation_cancels_odd {w : Twist → ℝ} (hw : IsOdd w) (h : List Twist) :
    source w (h ++ anti h) = 0 :=
  odd_source_vanishes hw (pair_closes h)

/-- **Annihilation keeps twice the gravity ledger.** What unwinds is the signed action, not the
    count: the pair's source is twice the even part of either member, for any history. -/
theorem annihilation_doubles_even (w : Twist → ℝ) (h : List Twist) :
    source w (h ++ anti h) = 2 * source (evenPart w) h := by
  rw [closure_sees_even_part w (pair_closes h), source_append,
    even_source_anti (evenPart_isEven w)]
  ring

/-- **No screening with non-negative weights.** Adding any history only adds source. -/
theorem no_screening {w : Twist → ℝ} (hpos : ∀ t, 0 ≤ w t) (h k : List Twist) :
    source w h ≤ source w (h ++ k) := by
  rw [source_append]
  have : 0 ≤ source w k := by
    induction k with
    | nil => simp
    | cons t k ih => rw [source_cons]; linarith [hpos t]
  linarith

/-- Lowering the source by adding a closure needs a closure of negative even source. -/
theorem screen_needs_negative_even (w : Twist → ℝ) (h : List Twist) {k : List Twist}
    (hk : countBalanced k) (hlow : source w (h ++ k) < source w h) :
    source (evenPart w) k < 0 := by
  rw [source_append, closure_sees_even_part w hk] at hlow
  linarith

/-- Antimatter screens exactly when the matter it conjugates does. -/
theorem antimatter_screen_iff_matter_screen (w : Twist → ℝ) (h : List Twist) {k : List Twist}
    (hk : countBalanced k) :
    source w (h ++ anti k) < source w h ↔ source w (h ++ k) < source w h := by
  rw [source_append, source_append, antimatter_falls_like_matter w hk]

/-- **Universality iff proportionality.** Two sources stand in one ratio on every closure iff their
    even parts are proportional. -/
theorem universality_iff_proportional (w₁ w₂ : Twist → ℝ) :
    (∃ c : ℝ, ∀ h, countBalanced h → source w₂ h = c * source w₁ h) ↔
      (∃ c : ℝ, ∀ t, evenPart w₂ t = c * evenPart w₁ t) := by
  constructor
  · rintro ⟨c, hc⟩
    refine ⟨c, fun t => ?_⟩
    have := hc [t, t.conj] (pair_closes [t])
    simp only [source_cons, source_nil, add_zero] at this
    simp only [evenPart]
    linarith
  · rintro ⟨c, hc⟩
    refine ⟨c, fun h hb => ?_⟩
    rw [closure_sees_even_part w₂ hb, closure_sees_even_part w₁ hb]
    have : evenPart w₂ = fun t => c * evenPart w₁ t := funext hc
    rw [this, source_smul]

end QLF.Antigravity
