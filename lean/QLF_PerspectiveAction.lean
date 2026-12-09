import QLF_PerpetualClock
import QLF_ClosureDepthLaw

/-!
# QLF_PerspectiveAction — free action is a residue a perspective cannot resolve

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Companion:
[`Free_Action_Research_Plan.md`](../Free_Action_Research_Plan.md) track T1 (gates H0 and H2);
tracking issue #376, Phase 0.

**H0 · Perspective partition.** Split the occurrences of a history `h` between a perspective `B` and
its complement `C`, in any order (`h ~ B ++ C`, a permutation).

* `perspective_action_additive` — `disp h = disp B + disp C`: signed action is additive over any
  partition of occurrences, not only over a prefix cut.
* `closed_complement_opposite` — if `h` closes, `disp B = −disp C`: the two sides carry equal and
  opposite action.
* `local_nonzero_global_zero` — the witness `[^, v]` split into `[^]` and `[v]`: the whole closes and
  each side carries a non-zero residue.
* `free_action_not_implies_accessibility` — a non-zero residue is not by itself a reachable
  completion: a perspective holding `[^]` whose only available partners are copies of `[^]` never
  closes, however many it takes.

**H2 · The residue at capacity `R`.** On the one-axis walk of
[`QLF_ClosureDepthLaw`](QLF_ClosureDepthLaw.lean), the residue at a moment is the level of the prefix
up to that moment.

* `prefix_residue_le_excursion` — every moment's residue is at most the closure's depth
  (`maxExcursion`).
* `excursion_attained` — some moment's residue equals the depth.
* `horizon_residue_iff` — **H2.** For a balanced, gauge-free history and any capacity `R`, the
  capacity-`R` horizon fails to close it **iff some moment carries a residue larger than `R`**. With
  `closedAtHorizon_iff_maxExcursion_le` this reads: what a perspective sees as unresolved free
  action is exactly the part of a closure deeper than its capacity. A deeper closure is a
  lower-frequency one (`QLF_FrequencyBridge.internalFrequency`), so a perspective sees as free action
  the low-frequency closures it cannot resolve, and raising capacity turns that free action into
  closed action. The frequency sentence is a reading of the depth statement, which is the theorem.

**VG1 · Splitting a closure between perspectives** (issue #396). H0's partition is order-blind;
closure depth is not, so here a perspective holds an order-preserving strand (`Interleave`, `Splits`).

* `maxExcursion_interleave_le` — merging two strands raises depth by at most the sum of theirs.
* `split_resolves` — `N` strands, each closed at capacity `R`, resolve the joint history at `N · R`.
* `cooperative_depth_witness` — `d` capacity-1 strands `+ −` make the depth-`d` fold, which no
  capacity-1 perspective closes; the bound is attained. Contrast `pooled_capacity`
  ([`QLF_CooperativeLimits`](QLF_CooperativeLimits.lean)): listeners that each hear the whole
  history pool only to the largest capacity. Pooling gives the maximum, splitting gives the sum.
* `splits_close_only_balanced` — a split adds no signed action, so it resolves only balanced
  histories (QG2 of the spatial grating, for the depth grating).
* `refinement_can_break_closure` — splitting `+ −` into `[+]` and `[−]` leaves strands no capacity
  closes, so a finer split is not a more capable one.

All of this is about the signed-action ledger. None of it is a statement about joules: a residue is
not work until an energy rendering is derived (#376 FE5). No axioms.
-/

namespace QLF.PerspectiveAction

open QLF QLF.ClosureChannels QLF.PerpetualClock QLF.Morphogenesis
open QLF.HorizonClosure QLF.ClosureDepth QLF.ClosureDepthLaw

/-! ## H0  Partition of a history between perspectives -/

/-- Signed action does not depend on the order of occurrences. -/
theorem disp_perm {h h' : List Twist} (hp : h.Perm h') : disp h = disp h' := by
  simp only [disp, hp.count_eq]

/-- **H0a.** Signed action is additive over any partition of the occurrences. -/
theorem perspective_action_additive {h B C : List Twist} (hp : h.Perm (B ++ C)) :
    disp h = disp B + disp C := by
  rw [disp_perm hp, disp_append]

/-- **H0b.** Within a closure, a perspective and its complement carry equal and opposite action. -/
theorem closed_complement_opposite {h B C : List Twist} (hb : countBalanced h)
    (hp : h.Perm (B ++ C)) : disp B = -disp C := by
  have h0 : disp h = 0 := (balanced_iff_disp h).1 hb
  rw [perspective_action_additive hp] at h0
  exact eq_neg_of_add_eq_zero_left h0

/-- **H0c.** The whole closes while each side carries a non-zero residue. -/
theorem local_nonzero_global_zero :
    countBalanced [Twist.up, Twist.down] ∧
      disp [Twist.up] ≠ 0 ∧ disp [Twist.down] ≠ 0 := by
  refine ⟨by unfold countBalanced; decide, ?_, ?_⟩ <;> simp [disp]

/-- **H0d.** A residue is not a completion: a perspective holding `[^]` with only copies of `[^]`
    available never closes. -/
theorem free_action_not_implies_accessibility (k : ℕ) :
    ¬ countBalanced ([Twist.up] ++ ticks [Twist.up] k) := by
  rw [balanced_iff_disp, disp_append, open_ticks_disp]
  simp only [disp, Prod.smul_mk, nsmul_eq_mul, Prod.mk_add_mk, Prod.mk_eq_zero]
  simp
  omega

/-! ## H2  The residue a capacity-`R` horizon cannot resolve -/

/-- The residue after the first `n` steps, walking from `c`, is within the running maximum. -/
theorem exc_ge_prefix : ∀ (c : Int) (s : TopoString) (n : ℕ),
    (c + level (s.take n)).natAbs ≤ exc c s
  | c, [], n => by simp [exc]
  | c, x :: t, 0 => by simp [exc]
  | c, x :: t, n + 1 => by
      have ih := exc_ge_prefix (c + imb x) t n
      have e : c + level ((x :: t).take (n + 1)) = c + imb x + level (t.take n) := by
        simp only [List.take_succ_cons, level_cons]; ring
      simp only [exc]
      rw [e]
      exact le_max_of_le_right ih

theorem exc_attained : ∀ (c : Int) (s : TopoString),
    ∃ n : ℕ, (c + level (s.take n)).natAbs = exc c s
  | c, [] => ⟨0, by simp [exc]⟩
  | c, x :: t => by
      obtain ⟨n, hn⟩ := exc_attained (c + imb x) t
      simp only [exc]
      rcases le_total c.natAbs (exc (c + imb x) t) with h | h
      · refine ⟨n + 1, ?_⟩
        have e : c + level ((x :: t).take (n + 1)) = c + imb x + level (t.take n) := by
          simp only [List.take_succ_cons, level_cons]; ring
        rw [e, hn, max_eq_right h]
      · exact ⟨0, by simp [max_eq_left h]⟩

/-- Every moment's residue is at most the closure's depth. -/
theorem prefix_residue_le_excursion (s : TopoString) (n : ℕ) :
    (level (s.take n)).natAbs ≤ maxExcursion s := by
  have := exc_ge_prefix 0 s n
  simpa [maxExcursion] using this

/-- Some moment's residue equals the closure's depth. -/
theorem excursion_attained (s : TopoString) :
    ∃ n : ℕ, (level (s.take n)).natAbs = maxExcursion s := by
  obtain ⟨n, hn⟩ := exc_attained 0 s
  exact ⟨n, by simpa [maxExcursion] using hn⟩

/-- **H2.** A capacity-`R` horizon fails to close a balanced, gauge-free history iff some moment of
    it carries a residue larger than `R`. -/
theorem horizon_residue_iff {s : TopoString} (hng : NoGauge s) (hbal : level s = 0) (R : ℕ) :
    ¬ closedAtHorizon R s ↔ ∃ n : ℕ, R < (level (s.take n)).natAbs := by
  rw [closedAtHorizon_iff_maxExcursion_le hng hbal, not_le]
  constructor
  · intro h
    obtain ⟨n, hn⟩ := excursion_attained s
    exact ⟨n, hn ▸ h⟩
  · rintro ⟨n, hn⟩
    exact lt_of_lt_of_le hn (prefix_residue_le_excursion s n)

/-- **H2, the other side.** At capacity at least the depth, every moment's residue is resolved. -/
theorem horizon_resolves_iff {s : TopoString} (hng : NoGauge s) (hbal : level s = 0) (R : ℕ) :
    closedAtHorizon R s ↔ ∀ n : ℕ, (level (s.take n)).natAbs ≤ R := by
  have h := horizon_residue_iff hng hbal R
  constructor
  · intro hc n
    by_contra hlt
    exact h.2 ⟨n, by omega⟩ hc
  · intro hall
    by_contra hc
    obtain ⟨n, hn⟩ := h.1 hc
    have := hall n
    omega

/-! ## VG1  Splitting a closure between perspectives: capacity adds

Issue #376, child issue on the vacuum grating (VG1). The H0 partition above is order-blind (a
permutation), and closure depth is not, so here a perspective holds an **order-preserving strand**
of the history: `Interleave a b h` says `h` is `a` and `b` merged with each one's order kept.
The result: perspectives that each hear the whole history pool to the **largest** capacity
(`QLF_CooperativeLimits.pooled_capacity`); perspectives that each hold a strand reach the **sum**
of their capacities, and no more. -/

/-- `Interleave a b h`: `h` merges `a` and `b`, each in its own order. -/
inductive Interleave {α : Type} : List α → List α → List α → Prop
  | nil : Interleave [] [] []
  | left (x : α) {a b h : List α} : Interleave a b h → Interleave (x :: a) b (x :: h)
  | right (x : α) {a b h : List α} : Interleave a b h → Interleave a (x :: b) (x :: h)

/-- One element added at the end of the other strand. -/
theorem interleave_single_right {α : Type} (y : α) : ∀ b : List α, Interleave [y] b (b ++ [y])
  | [] => .left y .nil
  | x :: b => .right x (interleave_single_right y b)

theorem interleave_mem {α : Type} {a b h : List α} (hi : Interleave a b h) {x : α} :
    x ∈ h → x ∈ a ∨ x ∈ b := by
  induction hi with
  | nil => intro hx; simp at hx
  | @left y a b h _ ih =>
      intro hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact Or.inl (by simp)
      · rcases ih hx with h' | h'
        · exact Or.inl (by simp [h'])
        · exact Or.inr h'
  | @right y a b h _ ih =>
      intro hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact Or.inr (by simp)
      · rcases ih hx with h' | h'
        · exact Or.inl h'
        · exact Or.inr (by simp [h'])

theorem noGauge_interleave {a b h : TopoString} (hi : Interleave a b h) (ha : NoGauge a)
    (hb : NoGauge b) : NoGauge h := by
  intro hm
  rcases interleave_mem hi hm with h' | h'
  · exact ha h'
  · exact hb h'

/-- **A split adds no signed action**: the joint level is the sum of the strands' levels. -/
theorem level_interleave {a b h : TopoString} (hi : Interleave a b h) :
    level h = level a + level b := by
  induction hi with
  | nil => rfl
  | @left x a b h _ ih => simp only [level_cons, ih]; ring
  | @right x a b h _ ih => simp only [level_cons, ih]; ring

theorem natAbs_le_exc (c : Int) (s : TopoString) : c.natAbs ≤ exc c s := by
  cases s with
  | nil => simp [exc]
  | cons x t => simp only [exc]; exact le_max_left _ _

theorem exc_interleave {a b h : TopoString} (hi : Interleave a b h) :
    ∀ c₁ c₂ : Int, exc (c₁ + c₂) h ≤ exc c₁ a + exc c₂ b := by
  induction hi with
  | nil => intro c₁ c₂; simp only [exc]; exact Int.natAbs_add_le c₁ c₂
  | @left x a b h _ ih =>
      intro c₁ c₂
      simp only [exc]
      have h1 := ih (c₁ + imb x) c₂
      rw [show c₁ + imb x + c₂ = c₁ + c₂ + imb x by ring] at h1
      refine max_le ?_ ?_
      · exact (Int.natAbs_add_le c₁ c₂).trans
          (Nat.add_le_add (le_max_left _ _) (natAbs_le_exc c₂ b))
      · exact h1.trans (Nat.add_le_add_right (le_max_right _ _) _)
  | @right x a b h _ ih =>
      intro c₁ c₂
      simp only [exc]
      have h1 := ih c₁ (c₂ + imb x)
      rw [show c₁ + (c₂ + imb x) = c₁ + c₂ + imb x by ring] at h1
      refine max_le ?_ ?_
      · exact (Int.natAbs_add_le c₁ c₂).trans
          (Nat.add_le_add (natAbs_le_exc c₁ a) (le_max_left _ _))
      · exact h1.trans (Nat.add_le_add_left (le_max_right _ _) _)

/-- **VG1, the bound.** Interleaving two strands raises closure depth by at most the sum. -/
theorem maxExcursion_interleave_le {a b h : TopoString} (hi : Interleave a b h) :
    maxExcursion h ≤ maxExcursion a + maxExcursion b := by
  simpa [maxExcursion] using exc_interleave hi 0 0

/-- **VG1, two perspectives.** Strands closed at capacities `Ra` and `Rb` make a joint history
    closed at `Ra + Rb`. -/
theorem split_capacity_adds {a b h : TopoString} (hi : Interleave a b h)
    (hga : NoGauge a) (hgb : NoGauge b) (hba : level a = 0) (hbb : level b = 0)
    {Ra Rb : ℕ} (ca : closedAtHorizon Ra a) (cb : closedAtHorizon Rb b) :
    closedAtHorizon (Ra + Rb) h := by
  have hg := noGauge_interleave hi hga hgb
  have hl : level h = 0 := by simp [level_interleave hi, hba, hbb]
  rw [closedAtHorizon_iff_maxExcursion_le hg hl]
  rw [closedAtHorizon_iff_maxExcursion_le hga hba] at ca
  rw [closedAtHorizon_iff_maxExcursion_le hgb hbb] at cb
  exact (maxExcursion_interleave_le hi).trans (Nat.add_le_add ca cb)

/-- `Splits ss h`: `h` is the strands `ss` merged, each in its own order. -/
inductive Splits : List TopoString → TopoString → Prop
  | nil : Splits [] []
  | cons {s h h' : TopoString} {ss : List TopoString} :
      Interleave s h h' → Splits ss h → Splits (s :: ss) h'

/-- **VG1, `N` perspectives.** `N` gauge-free closing strands of depth at most `R` merge into a
    closure of depth at most `N · R`. -/
theorem splits_bound {ss : List TopoString} {h : TopoString} (hs : Splits ss h) (R : ℕ) :
    (∀ s ∈ ss, NoGauge s ∧ level s = 0 ∧ maxExcursion s ≤ R) →
      NoGauge h ∧ level h = 0 ∧ maxExcursion h ≤ ss.length * R := by
  induction hs with
  | nil =>
      intro _
      refine ⟨?_, rfl, by simp [maxExcursion, exc]⟩
      intro hm; simp at hm
  | @cons s h h' ss hi _ ih =>
      intro hall
      have hs' := hall s (by simp)
      obtain ⟨g, l, e⟩ := ih (fun t ht => hall t (by simp [ht]))
      refine ⟨noGauge_interleave hi hs'.1 g, by simp [level_interleave hi, hs'.2.1, l], ?_⟩
      calc maxExcursion h' ≤ maxExcursion s + maxExcursion h := maxExcursion_interleave_le hi
        _ ≤ R + ss.length * R := Nat.add_le_add hs'.2.2 e
        _ = (s :: ss).length * R := by simp only [List.length_cons]; ring

/-- **VG1, in horizon form.** `N` strands, each closed at capacity `R`, resolve the joint history
    at capacity `N · R`. -/
theorem split_resolves {ss : List TopoString} {h : TopoString} (hs : Splits ss h) (R : ℕ)
    (hall : ∀ s ∈ ss, NoGauge s ∧ level s = 0 ∧ closedAtHorizon R s) :
    closedAtHorizon (ss.length * R) h := by
  obtain ⟨g, l, e⟩ := splits_bound hs R (fun s hs' => by
    obtain ⟨g, l, c⟩ := hall s hs'
    exact ⟨g, l, (closedAtHorizon_iff_maxExcursion_le g l R).1 c⟩)
  exact (closedAtHorizon_iff_maxExcursion_le g l _).2 e

/-! ### The bound is attained: `d` depth-one strands make the depth-`d` fold -/

/-- The depth-one closure `+ −`. -/
def pair : TopoString := [TopoElement.phase LogicPhase.pos, TopoElement.phase LogicPhase.neg]

theorem pair_eq_nested_one : pair = nested 1 := rfl

theorem pair_closes : NoGauge pair ∧ level pair = 0 ∧ closedAtHorizon 1 pair := by
  refine ⟨?_, rfl, pair_eq_nested_one ▸ nested_closed_at_d 1⟩
  unfold NoGauge pair; simp

theorem nested_succ_eq (d : ℕ) :
    nested (d + 1) =
      TopoElement.phase LogicPhase.pos :: (nested d ++ [TopoElement.phase LogicPhase.neg]) := by
  unfold nested poss negs
  rw [List.replicate_succ, List.replicate_succ']
  simp

theorem pair_interleave_nested (d : ℕ) : Interleave pair (nested d) (nested (d + 1)) := by
  rw [nested_succ_eq]
  exact .left _ (interleave_single_right _ _)

/-- The depth-`d` fold `+^d −^d` is `d` copies of `+ −`, interleaved. -/
theorem nested_splits_into_pairs : ∀ d : ℕ, Splits (List.replicate d pair) (nested d)
  | 0 => Splits.nil
  | d + 1 => by
      rw [List.replicate_succ]
      exact .cons (pair_interleave_nested d) (nested_splits_into_pairs d)

/-- **VG1, cooperative accessibility.** For `d ≥ 2`, `d` perspectives of capacity `1` each close
    their own strand of the depth-`d` fold, which no capacity-`1` perspective closes, and `d · 1` is
    exactly its depth: the additive bound is attained. -/
theorem cooperative_depth_witness (d : ℕ) (hd : 1 < d) :
    (∀ s ∈ List.replicate d pair, NoGauge s ∧ level s = 0 ∧ closedAtHorizon 1 s) ∧
      Splits (List.replicate d pair) (nested d) ∧
      ¬ closedAtHorizon 1 (nested d) ∧
      maxExcursion (nested d) = (List.replicate d pair).length * 1 := by
  refine ⟨fun s hs => ?_, nested_splits_into_pairs d, nested_not_closed_before d 1 hd, ?_⟩
  · rw [List.eq_of_mem_replicate hs]; exact pair_closes
  · simp [maxExcursion_nested]

/-! ### What a split cannot do -/

theorem level_boundedPrune_any : ∀ (R : ℕ) (s : TopoString), level (boundedPrune R s) = level s
  | 0, _ => rfl
  | R + 1, s => by
      simp only [boundedPrune]
      rw [level_zeno_prune, level_boundedPrune_any R s]

theorem closed_level_zero {R : ℕ} {s : TopoString} (h : closedAtHorizon R s) : level s = 0 := by
  rw [← level_boundedPrune_any R s]
  unfold closedAtHorizon at h
  rw [h]; rfl

/-- **VG1, no new action.** If every strand closes at some capacity, the joint history is
    balanced: splitting a history between perspectives cannot resolve an unbalanced one. This is
    `QLF_QuantumGrating`'s QG2 (a grating that adds no signed action opens no open channel) for
    the depth grating. -/
theorem splits_close_only_balanced {ss : List TopoString} {h : TopoString} (hs : Splits ss h) :
    (∀ s ∈ ss, ∃ R, closedAtHorizon R s) → level h = 0 := by
  induction hs with
  | nil => intro _; rfl
  | @cons s h h' ss hi _ ih =>
      intro hall
      obtain ⟨R, hR⟩ := hall s (by simp)
      rw [level_interleave hi, closed_level_zero hR, ih (fun t ht => hall t (by simp [ht]))]
      rfl

/-- **VG1, refinement can break closure.** Splitting the closed `+ −` into `[+]` and `[−]` leaves
    two strands that no capacity closes: a finer partition is not a more capable one. -/
theorem refinement_can_break_closure :
    Interleave [TopoElement.phase LogicPhase.pos] [TopoElement.phase LogicPhase.neg] pair ∧
      closedAtHorizon 1 pair ∧
      (∀ R, ¬ closedAtHorizon R [TopoElement.phase LogicPhase.pos]) ∧
      (∀ R, ¬ closedAtHorizon R [TopoElement.phase LogicPhase.neg]) := by
  refine ⟨.left _ (.right _ .nil), pair_closes.2.2, fun R hR => ?_, fun R hR => ?_⟩
  · have := closed_level_zero hR; simp [level, imb] at this
  · have := closed_level_zero hR; simp [level, imb] at this

end QLF.PerspectiveAction
