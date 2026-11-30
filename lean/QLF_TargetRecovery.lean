import QLF_PerspectiveHolography
import QLF_RecordForgetting
import QLF_ClosureDepthLaw

/-!
# Target-relative recovery and admissible futures (#349, rows 2 and 12)

The domain of a permanence claim must be explicit. Record-local futures
factor through the retained record; a fresh observation need not. For the
gauge-free balanced phase census, the depth law identifies the threshold
test exactly. The full residual after bounded pruning supports deterministic
extra passes; a single Boolean closure verdict does not.

A pooled record is the joint map, not a list of pairwise independence tests.
Recovery of a designated target, informational refinement, provenance and
statistical reliability are different obligations. This module handles the
first two only. No physical access law or energy allocation is assumed.
-/

namespace QLF.TargetRecovery

open QLF.PerspectiveHolography

section Records

variable {H B C X I : Type*}

/-- Every declared future respects the fibers of the current record. -/
def RecordLocal (r : H → B) (future : I → H → X) : Prop :=
  ∀ i x y, r x = r y → future i x = future i y

/-- A record-local future family cannot recover a collision. -/
theorem record_local_preserves_collision (r : H → B) (future : I → H → X)
    (hl : RecordLocal r future) {x y : H} (h : r x = r y) :
    ∀ i, future i x = future i y :=
  fun i => hl i x y h

/-- The existing reconstruction criterion applies separately to each
admissible future; the nonempty codomain allows total decoders. -/
theorem record_local_iff_factors [Nonempty X] (r : H → B) (future : I → H → X) :
    RecordLocal r future ↔ ∀ i, Reconstructs r (future i) := by
  constructor
  · intro h i
    exact (reconstructs_iff r (future i)).2 (h i)
  · intro h i
    exact (reconstructs_iff r (future i)).1 (h i)

/-- A fresh witness is not a record-local continuation if it splits a fiber. -/
theorem fresh_witness_not_local (r : H → B) (future : I → H → X)
    (i : I) {x y : H} (hr : r x = r y) (hf : future i x ≠ future i y) :
    ¬ RecordLocal r future :=
  fun h => hf (h i x y hr)

/-- Target recovery requires exactly target constancy on pooled fibers. -/
theorem target_recovery_iff [Nonempty X] (r : H → B) (s : H → C) (q : H → X) :
    Reconstructs (fun h => (r h, s h)) q ↔
      ∀ x y, r x = r y → s x = s y → q x = q y := by
  rw [reconstructs_iff]
  constructor
  · intro h x y hr hs
    exact h x y (by rw [hr, hs])
  · intro h x y hp
    exact h x y (congrArg Prod.fst hp) (congrArg Prod.snd hp)

/-- Dependent joint record: each participant may have a different type. -/
def joint {V : I → Type*} (r : ∀ i, H → V i) (h : H) : ∀ i, V i :=
  fun i => r i h

/-- Redundancy relative to the entire pool, not each component alone. -/
theorem joint_redundancy_iff {V : I → Type*} [Nonempty C]
    (r : ∀ i, H → V i) (s : H → C) :
    Reconstructs (joint r) s ↔
      ∀ x y, (∀ i, r i x = r i y) → s x = s y := by
  rw [reconstructs_iff]
  constructor
  · intro h x y he
    exact h x y (funext he)
  · intro h x y he
    exact h x y (fun i => congrFun he i)

/-- If the new report is redundant relative to the pool, adjoining it
does not refine the pool's history partition. -/
theorem redundant_pool_same_fibers {V : I → Type*} [Nonempty C]
    (r : ∀ i, H → V i) (s : H → C)
    (hs : Reconstructs (joint r) s) (x y : H) :
    (joint r x, s x) = (joint r y, s y) ↔ joint r x = joint r y := by
  constructor
  · intro h
    exact congrArg Prod.fst h
  · intro h
    have he := (reconstructs_iff (joint r) s).1 hs x y h
    rw [h, he]

/-- Strict refinement of a constant record by the first bit need not
recover the target second bit. -/
theorem refinement_not_target :
    (∃ x y : Bool × Bool, x.1 ≠ y.1) ∧
    ¬ Reconstructs (fun h : Bool × Bool => h.1) (fun h => h.2) := by
  constructor
  · exact ⟨(false, false), (true, false), by decide⟩
  · intro h
    have he := (reconstructs_iff (fun h : Bool × Bool => h.1)
      (fun h => h.2)).1 h (false, false) (false, true) rfl
    exact (by decide : false ≠ true) he

/-- Neither component alone reconstructs the paired report, although
the two components together do. -/
theorem pairwise_not_joint_independence :
    (¬ Reconstructs (fun h : Bool × Bool => h.1) id) ∧
    (¬ Reconstructs (fun h : Bool × Bool => h.2) id) ∧
    Reconstructs (fun h : Bool × Bool => (h.1, h.2)) id := by
  refine ⟨?_, ?_, ⟨id, fun h => by cases h; rfl⟩⟩
  · intro h
    have he := (reconstructs_iff (fun h : Bool × Bool => h.1)
      (id : Bool × Bool → Bool × Bool)).1 h (false, false) (false, true) rfl
    exact (by decide : (false, false) ≠ (false, true)) he
  · intro h
    have he := (reconstructs_iff (fun h : Bool × Bool => h.2)
      (id : Bool × Bool → Bool × Bool)).1 h (false, false) (true, false) rfl
    exact (by decide : (false, false) ≠ (true, false)) he

end Records

section Horizon

open QLF QLF.HorizonClosure QLF.ClosureDepth QLF.ClosureDepthLaw

/-- Additional pruning passes compose with the initial pass budget. -/
theorem prune_add (s : TopoString) (R k : ℕ) :
    boundedPrune k (boundedPrune R s) = boundedPrune (R + k) s := by
  induction k with
  | zero => rfl
  | succ k ih =>
      change zeno_prune (boundedPrune k (boundedPrune R s)) =
        zeno_prune (boundedPrune (R + k) s)
      exact congrArg zeno_prune ih

/-- Equal retained residuals remain equal under every further pruning
budget. This is a concrete record-local continuation family. -/
theorem residual_permanent_for_pruning (R : ℕ) (x y : TopoString)
    (h : boundedPrune R x = boundedPrune R y) :
    ∀ k : ℕ, boundedPrune (R + k) x = boundedPrune (R + k) y := by
  intro k
  rw [← prune_add x R k, ← prune_add y R k, h]

/-- The actual gauge-free balanced domain of the depth law. -/
abbrev BalancedHistory := {s : TopoString // NoGauge s ∧ level s = 0}

/-- Explicit family of accessible horizon tests after declared history
transformations. The transformations are supplied, not derived from physics. -/
theorem horizon_family_iff {J : Type*} (capacity : J → ℕ)
    (continuation : J → BalancedHistory → BalancedHistory) (x y : BalancedHistory) :
    (∀ i, closedAtHorizon (capacity i) (continuation i x).1 ↔
      closedAtHorizon (capacity i) (continuation i y).1) ↔
    (∀ i, maxExcursion (continuation i x).1 ≤ capacity i ↔
      maxExcursion (continuation i y).1 ≤ capacity i) := by
  constructor
  · intro h i
    exact (closedAtHorizon_iff_maxExcursion_le (continuation i x).2.1
      (continuation i x).2.2 (capacity i)).symm.trans
      ((h i).trans (closedAtHorizon_iff_maxExcursion_le (continuation i y).2.1
        (continuation i y).2.2 (capacity i)))
  · intro h i
    exact (closedAtHorizon_iff_maxExcursion_le (continuation i x).2.1
      (continuation i x).2.2 (capacity i)).trans
      ((h i).trans (closedAtHorizon_iff_maxExcursion_le (continuation i y).2.1
        (continuation i y).2.2 (capacity i)).symm)

/-- A shallow Boolean verdict is not the full residual: nested depths two
and three agree at capacity one, but capacity two separates them. -/
theorem shallow_verdict_not_permanent :
    ¬ closedAtHorizon 1 (nested 2) ∧
    ¬ closedAtHorizon 1 (nested 3) ∧
    closedAtHorizon 2 (nested 2) ∧
    ¬ closedAtHorizon 2 (nested 3) := by
  have depth (d R : ℕ) : closedAtHorizon R (nested d) ↔ d ≤ R := by
    rw [closedAtHorizon_iff_maxExcursion_le (noGauge_nested d) (level_nested d),
      maxExcursion_nested]
  simp only [depth]
  decide

end Horizon
end QLF.TargetRecovery

-- Print observed footprints during the first build; register them in the
-- central exact-footprint manifest only after a successful kernel run.
#print axioms QLF.TargetRecovery.record_local_preserves_collision
#print axioms QLF.TargetRecovery.record_local_iff_factors
#print axioms QLF.TargetRecovery.fresh_witness_not_local
#print axioms QLF.TargetRecovery.target_recovery_iff
#print axioms QLF.TargetRecovery.joint_redundancy_iff
#print axioms QLF.TargetRecovery.redundant_pool_same_fibers
#print axioms QLF.TargetRecovery.refinement_not_target
#print axioms QLF.TargetRecovery.pairwise_not_joint_independence
#print axioms QLF.TargetRecovery.prune_add
#print axioms QLF.TargetRecovery.residual_permanent_for_pruning
#print axioms QLF.TargetRecovery.horizon_family_iff
#print axioms QLF.TargetRecovery.shallow_verdict_not_permanent
