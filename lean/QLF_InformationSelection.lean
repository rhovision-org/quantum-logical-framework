import QLF_Abstraction
import QLF_ClosureDepthLaw

/-!
# QLF_InformationSelection — structures that create information for others prevail, in a model

Registry: [`Principles.md`](../Principles.md) C40; ladder rung 8a
([`Principle_Ladder.md`](../Principle_Ladder.md)); write-up
[`Information_Selection.md`](../Information_Selection.md). No axiom.

Jim (2026-11-30): *"what's good for society eventually will triumph and what is bad will die"*, with
*"what creates information is good, what destroys it is bad"* and *"intelligence is the creation of
information."* If *good* meant *survives*, the claim would be circular. This module defines *good*
without reference to persistence and then proves what persistence advantage it carries, in a stated
model, with the exceptions proved beside it.

**Information, defined.** What a structure creates or destroys is the number of **distinguishable
closures accessible to others**: the outcomes others can tell apart, `(X.image O).card` for the
distinctions `O` that their closures test. It is *not* the number of raw distinctions stored. That
choice is forced: every closure forgets its route (`closure_not_injective`, P26e), so if information
meant raw distinctions, every closure would destroy information and nothing could be good. Forgetting
what no closure tests leaves the accessible options unchanged (`forgetting_untested_keeps_options`)
while the raw count falls (`useful_forgetting_witness`). This is P28's relevance condition, and it
resolves the tension with useful forgetting (P26, P28): forgetting is bad only when it removes an
option someone's closure tests.

* **§1 Relevant information.** `options`, `forgetting_untested_keeps_options`,
  `useful_forgetting_witness`.
* **§2 The joint-closure model.** A structure opens `create` closures for others and removes
  `destroy` closures from them each round. A fraction `r` of every closure it opens or removes is a
  joint closure it takes part in itself (every closure is cooperative, `closure_is_cooperative`); the
  rest spills over uniformly. Its persistence weight is `base + spill + r·(create − destroy) − harm`,
  with `harm` the closures others remove from it. The advantage identity (`advantage_eq`) is
  bookkeeping in this linear model; its content is the three conditions it exposes:
  - with untargeted harm and `r > 0`, more net creation is strictly more persistence, and conversely
    (`creators_outpersist_iff`);
  - with `r = 0`, nothing a structure does to others affects its own weight: free riders keep pace
    (`free_rider_keeps_pace`);
  - harm targeted at creators wins locally exactly when `r·c < (1 − r)·h`
    (`targeted_harm_wins_iff`, witness `targeted_harm_witness`), and never when every closure is
    joint (`joint_closure_defeats_targeted_harm`).
* **§3 Eventually.** Under multiplicative persistence with fixed positive weights `0 < w₂ < w₁`
  and positive starting masses, a structure with the larger weight takes a share tending to one
  (`stronger_share_tendsto_one`), however rare it starts. That is **relative** selection, not
  absolute persistence: `creators_outpersist_iff` orders weights and does not make them positive,
  and a weight below one sends a mass to zero while its share still tends to one
  (`mass_vanishes_of_weight_lt_one`); with both weights above one the losing structure grows in
  absolute mass. *Eventually* has no
  bound: for every horizon there is a starting mass so small that the stronger structure is still
  outweighed then (`no_uniform_horizon`).
* **§4 Bad dies absolutely.** A shared pool of accessible closures that loses more than it gains
  each round is exhausted within its starting size (`net_destruction_exhausts`), and one that gains
  more than it loses grows without bound (`net_creation_grows`). A structure needs an accessible
  closure to persist, so a population that destroys more than it creates dies, destroyers included.
  That last sentence is a **model interpretation**, not a theorem: it needs the survival premise
  (persistence requires an accessible closure) and continued fixed net loss, and the pool is not
  formally coupled to `mass` or `share`. A destroyer carried by creators does not die this way.

**Assumed, not derived:** `Conduct.create`/`destroy` are not derived from transitions of the
accessible sets counted by `options`, and the linear weight is an assumption of the model, not a
consequence of ZFA. **Not proved here:** that real societies satisfy the model, the value of `r` in any of them, whether
the linear weight is the right one, or any statement about a society before it is encoded as closures
and compared ([`Framing.md`](../Framing.md) §2a). The social reading is a conjecture.
-/

namespace QLF.InformationSelection

open Filter Topology

-- ============================================================================
-- §1  Information as distinguishable accessible closures
-- ============================================================================

section Relevant

variable {H R V : Type*} [DecidableEq R] [DecidableEq V]

/-- The outcomes others' closures can tell apart in `X`, when those closures test `O`. -/
def options (O : H → V) (X : Finset H) : ℕ := (X.image O).card

/-- **Forgetting what no closure tests keeps every option.** If the tested distinctions `O` factor
    through a record `D` (`O = g ∘ D`), the options read off the record equal the options read off the
    full histories, however much `D` forgets. -/
theorem forgetting_untested_keeps_options (D : H → R) (g : R → V) (X : Finset H) :
    options g (X.image D) = options (g ∘ D) X := by
  unfold options
  rw [Finset.image_image]

/-- **Useful forgetting: raw distinctions fall, options do not.** Two histories, a record that
    forgets the difference between them, and a test that never saw it. -/
theorem useful_forgetting_witness :
    ((Finset.univ : Finset Bool).image (fun _ => ())).card < (Finset.univ : Finset Bool).card ∧
      options (fun (_ : Unit) => true) ((Finset.univ : Finset Bool).image (fun _ => ())) =
        options (fun (_ : Bool) => true) Finset.univ := by
  decide

end Relevant

-- ============================================================================
-- §1a  The listener's horizon covers gauge twists
-- ============================================================================

/-- **No twist projects to the unsigned gauge symbol.** The gauge twists `+` and `−` project to the
    signed phases `pos` and `neg` like every other axis, so the `NoGauge` hypothesis of the depth law
    holds for the projection of every twist history, gauge twists included. -/
theorem noGauge_twist_projection (h : List Twist) :
    QLF.ClosureDepthLaw.NoGauge (h.map QLF.ColourClosure.topoOf) := by
  intro hm
  obtain ⟨t, -, ht⟩ := List.mem_map.1 hm
  cases t <;> simp [QLF.ColourClosure.topoOf] at ht

/-- **The listener's horizon on twist histories, gauge twists included.** For any twist history whose
    projected walk is balanced, a listener of capacity `R` closes it iff its excursion stays within
    `R`. The projection is blind to axis (`binary_projection_blind`), so this is a statement about the
    projected walk, not about the eight-twist count balance. -/
theorem listener_horizon_twists (h : List Twist)
    (hbal : QLF.ClosureDepthLaw.level (h.map QLF.ColourClosure.topoOf) = 0) (R : ℕ) :
    QLF.HorizonClosure.closedAtHorizon R (h.map QLF.ColourClosure.topoOf) ↔
      QLF.ClosureDepth.maxExcursion (h.map QLF.ColourClosure.topoOf) ≤ R :=
  QLF.ClosureDepthLaw.closedAtHorizon_iff_maxExcursion_le (noGauge_twist_projection h) hbal R

-- ============================================================================
-- §2  The joint-closure persistence model
-- ============================================================================

/-- What a structure does to others each round: closures it opens and closures it removes. Defined
    without reference to its own persistence. -/
structure Conduct where
  create : ℝ
  destroy : ℝ

/-- Net information created for others. -/
def Conduct.net (k : Conduct) : ℝ := k.create - k.destroy

/-- Persistence weight: a fraction `r` of what a structure opens or removes is joint with itself;
    `spill` is the uniform share of everyone's non-joint creation; `harm` is what others remove from
    it. -/
def weight (base spill r : ℝ) (k : Conduct) (harm : ℝ) : ℝ :=
  base + spill + r * k.net - harm

/-- **The advantage identity** (bookkeeping in the linear model). -/
theorem advantage_eq (base spill r : ℝ) (k₁ k₂ : Conduct) (h₁ h₂ : ℝ) :
    weight base spill r k₁ h₁ - weight base spill r k₂ h₂ = r * (k₁.net - k₂.net) - (h₁ - h₂) := by
  unfold weight; ring

/-- **Creators outpersist destroyers, when harm is untargeted and closures are partly joint.** With
    equal harm received and `r > 0`, a structure persists strictly more iff it creates strictly more
    net information for others. -/
theorem creators_outpersist_iff (base spill harm : ℝ) {r : ℝ} (hr : 0 < r) (k₁ k₂ : Conduct) :
    weight base spill r k₂ harm < weight base spill r k₁ harm ↔ k₂.net < k₁.net := by
  unfold weight
  constructor
  · intro h; by_contra hc; nlinarith [not_lt.1 hc]
  · intro h; nlinarith

/-- **Exception: free riders keep pace when no closure is joint.** With `r = 0`, a structure's own
    weight does not depend on what it does to others. -/
theorem free_rider_keeps_pace (base spill harm : ℝ) (k₁ k₂ : Conduct) :
    weight base spill 0 k₁ harm = weight base spill 0 k₂ harm := by
  unfold weight; ring

/-- A creator: opens `c`, removes nothing. -/
def creator (c : ℝ) : Conduct := ⟨c, 0⟩

/-- A destroyer: opens nothing, removes `h`. -/
def destroyer (h : ℝ) : Conduct := ⟨0, h⟩

/-- **Exception: harm targeted at creators wins locally exactly when `r·c < (1 − r)·h`.** The
    destroyer's removals fall wholly on the creator; the joint part `r·h` it removes from itself too. -/
theorem targeted_harm_wins_iff (base spill r c h : ℝ) :
    weight base spill r (creator c) h < weight base spill r (destroyer h) 0 ↔
      r * c < (1 - r) * h := by
  unfold weight creator destroyer Conduct.net
  constructor <;> intro hlt <;> linarith

/-- A local win for the destroyer exists: half the closures joint, one opened, two removed. With
    base `3` both weights are positive (`3/2` and `2`), so it is a valid multiplicative-persistence
    example. -/
theorem targeted_harm_witness :
    0 < weight 3 0 (1 / 2) (creator 1) 2 ∧
      weight 3 0 (1 / 2) (creator 1) 2 < weight 3 0 (1 / 2) (destroyer 2) 0 := by
  refine ⟨?_, (targeted_harm_wins_iff _ _ _ _ _).2 (by norm_num)⟩
  unfold weight creator Conduct.net; norm_num

/-- **When every closure is joint, targeted harm never wins.** Removing a joint closure removes it
    from the remover as well, so harm costs both sides equally and only creation separates them. -/
theorem joint_closure_defeats_targeted_harm (base spill : ℝ) {c : ℝ} (hc : 0 < c) (h : ℝ) :
    weight base spill 1 (destroyer h) 0 < weight base spill 1 (creator c) h := by
  unfold weight creator destroyer Conduct.net; linarith

-- ============================================================================
-- §3  Eventually, and with no uniform horizon
-- ============================================================================

/-- Mass of a structure after `n` rounds of multiplicative persistence with weight `w`. -/
def mass (a w : ℝ) (n : ℕ) : ℝ := a * w ^ n

/-- Share of the first structure in a two-structure population. -/
noncomputable def share (a b w₁ w₂ : ℝ) (n : ℕ) : ℝ := mass a w₁ n / (mass a w₁ n + mass b w₂ n)

/-- **The stronger structure eventually takes the whole share**, however small its starting mass. -/
theorem stronger_share_tendsto_one {a b w₁ w₂ : ℝ} (ha : 0 < a) (hb : 0 < b) (h₂ : 0 < w₂)
    (hlt : w₂ < w₁) : Tendsto (share a b w₁ w₂) atTop (𝓝 1) := by
  have h₁ : 0 < w₁ := h₂.trans hlt
  have hq : Tendsto (fun n : ℕ => (w₂ / w₁) ^ n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg h₂.le h₁.le) ((div_lt_one h₁).2 hlt)
  have hden : Tendsto (fun n : ℕ => 1 + b / a * (w₂ / w₁) ^ n) atTop (𝓝 (1 + b / a * 0)) :=
    tendsto_const_nhds.add (hq.const_mul _)
  rw [mul_zero, add_zero] at hden
  have hinv := hden.inv₀ one_ne_zero
  rw [inv_one] at hinv
  refine hinv.congr (fun n => ?_)
  have hw1 : 0 < w₁ ^ n := pow_pos h₁ n
  have hw2 : 0 < w₂ ^ n := pow_pos h₂ n
  unfold share mass
  rw [div_pow]
  field_simp

/-- **Relative selection is not absolute persistence.** A weight below one drives a structure's mass
    to zero even while its share tends to one: winning share is not surviving. -/
theorem mass_vanishes_of_weight_lt_one (a : ℝ) {w : ℝ} (h0 : 0 ≤ w) (h1 : w < 1) :
    Tendsto (mass a w) atTop (𝓝 0) := by
  have := (tendsto_pow_atTop_nhds_zero_of_lt_one h0 h1).const_mul a
  rw [mul_zero] at this
  exact this

/-- **No uniform horizon.** For every number of rounds there is a starting mass so small that the
    stronger structure is still outweighed at that round. *Eventually* carries no time bound. -/
theorem no_uniform_horizon {b w₁ w₂ : ℝ} (hb : 0 < b) (h₂ : 0 < w₂) (hlt : w₂ < w₁) (N : ℕ) :
    ∃ a, 0 < a ∧ mass a w₁ N < mass b w₂ N := by
  have h₁ : 0 < w₁ := h₂.trans hlt
  have hw1 : 0 < w₁ ^ N := pow_pos h₁ N
  have hw2 : 0 < w₂ ^ N := pow_pos h₂ N
  refine ⟨b * w₂ ^ N / (2 * w₁ ^ N), by positivity, ?_⟩
  unfold mass
  have : b * w₂ ^ N / (2 * w₁ ^ N) * w₁ ^ N = b * w₂ ^ N / 2 := by
    field_simp
  rw [this]
  linarith [mul_pos hb hw2]

-- ============================================================================
-- §4  Net destruction exhausts the shared pool
-- ============================================================================

/-- A shared pool of accessible closures: `K₀` at the start, `gain` opened and `loss` removed each
    round (truncated at zero). -/
def pool (K₀ gain loss : ℕ) : ℕ → ℕ
  | 0 => K₀
  | n + 1 => pool K₀ gain loss n + gain - loss

/-- **Bad dies: net destruction exhausts the pool within its starting size.** -/
theorem net_destruction_exhausts {K₀ gain loss : ℕ} (h : gain < loss) (n : ℕ) :
    pool K₀ gain loss n ≤ K₀ - n := by
  induction n with
  | zero => simp [pool]
  | succ n ih => simp only [pool]; omega

/-- So after `K₀` rounds no closure is accessible, and nothing that needs one persists. -/
theorem net_destruction_extinct {K₀ gain loss : ℕ} (h : gain < loss) :
    pool K₀ gain loss K₀ = 0 := by
  have := net_destruction_exhausts (K₀ := K₀) h K₀
  omega

/-- **Good grows: net creation grows the pool without bound.** -/
theorem net_creation_grows {K₀ gain loss : ℕ} (h : loss < gain) (n : ℕ) :
    K₀ + n ≤ pool K₀ gain loss n := by
  induction n with
  | zero => simp [pool]
  | succ n ih => simp only [pool]; omega

end QLF.InformationSelection
