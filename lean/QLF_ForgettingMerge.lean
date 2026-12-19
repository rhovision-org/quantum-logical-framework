import QLF_Abstraction

/-!
# Forgetting merges perspectives onto shared abstractions

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF.

Jim (2026-12-19): *"when we lose specific memories we retain an abstraction that feeds
dreams/fantasies. Aging connects us at an abstract level when we have memory loss."* This module
proves the structural part of that on top of P26 ([`QLF_Abstraction`](QLF_Abstraction.lean)), with
no axioms. A perspective holds a history `x`; its specific memory is a record `D x`; forgetting is a
further record `g` applied to the memory, so what is kept is the abstraction `g (D x)`.

* §1 **Merging.** Two perspectives *merge* under `g` when their memories differ and `g` forgets
  that difference (`Merges`, `merges_iff_forgets`). Forgetting never separates perspectives that
  already share a memory (`forgetting_never_separates`), and a merge leaves two distinct specific
  abstractions with one coarser abstraction in common (`merge_leaves_shared_abstraction`).
* §2 **A population.** The number of distinct abstractions a finite population holds can only fall
  under a common forgetting (`forgetting_reduces_kinds`); it stays the same exactly when no two
  members merge (`kinds_eq_iff_no_merge`) and falls exactly when some two do
  (`kinds_lt_iff_merge`). Each member's kin, the members sharing its abstraction, can only grow
  (`kin_grows`, `kin_card_grows`), and total forgetting leaves at most one abstraction
  (`total_forgetting_one_kind`).
* §3 **Dreams and fantasies as completions.** The completions of an abstraction are the histories it
  cannot tell from the one remembered (`Completions`). The remembered history is one of them
  (`memory_is_completion`); forgetting only adds completions (`completions_grow`), and a merge adds
  the merged history as a new one (`merge_adds_completion`). From the abstraction, a completion and
  the memory are one abstraction (`completion_indistinguishable`). Every completion keeps every
  property that survived (`completion_keeps_invariants`), and a completion can vary a property
  exactly when that property did not survive (`fantasy_varies_iff_not_descends`). So a fantasy is
  constrained by what is kept and free in what is lost.
* §4 **Idiosyncratic forgetting (the exception).** Forgetting merges only when it is common: two
  perspectives with the *same* memory that forget differently can be separated
  (`idiosyncratic_forgetting_separates`). They meet again at any common coarsening
  (`common_coarsening_remerges`).
* §5 **The cost.** The information a merge loses is exactly the conditional entropy of the memory
  given its abstraction, for any measure (`merge_cost`), and it is never negative
  (`merge_entropy_le`). The connection is a side effect of a loss; it does not make the loss free.
* §6 **QLF instances, derived from A01.** Under the ZFA filter the routes `[+,−]` and `[−,+]` merge
  (`routes_merge_at_closure`), so a population of the two holds fewer abstractions after closure
  (`closure_reduces_kinds`); every completion of a closure keeps its ledger
  (`closure_completion_keeps_ledger`); and under the binary projection a completion can vary colour
  (`binary_completion_varies_colour`).

**Scope.** Everything here is elementary mathematics about functions, as P26 is. The QLF content is
in §6. That human forgetting is a *common* coarsening across people, which is what §2 needs, that
aging forgets that way, and that dreams draw on the completions of retained abstractions are
**conjectures**; §4 shows the first is a real hypothesis, not a consequence. Sharing an abstraction
is not a joint closure: two perspectives in one class agree on what survived, which is common
ground, not communication (C13). No axioms.
-/

namespace QLF.ForgettingMerge

open Function QLF.Abstraction QLF.RecordForgetting

variable {H R V W : Type*}

/-! ## 1. Merging -/

/-- Two perspectives holding `x` and `y` **merge** under the forgetting `g` when their specific
memories `D x`, `D y` differ and `g` cannot tell them apart. -/
def Merges (D : H → R) (g : R → V) (x y : H) : Prop := D x ≠ D y ∧ g (D x) = g (D y)

/-- A merge is the forgetting of the distinction between two memories. -/
theorem merges_iff_forgets (D : H → R) (g : R → V) (x y : H) :
    Merges D g x y ↔ Forgets g (D x) (D y) := Iff.rfl

/-- **Forgetting never separates.** Perspectives that share a memory share its abstraction. -/
theorem forgetting_never_separates (D : H → R) (g : R → V) {x y : H} (h : D x = D y) :
    (g ∘ D) x = (g ∘ D) y := congrArg g h

/-- **A merge leaves a shared abstraction.** The two specific abstractions are distinct, and the
coarser one is common. -/
theorem merge_leaves_shared_abstraction (D : H → R) (g : R → V) {x y : H}
    (h : Merges D g x y) :
    abstract D x ≠ abstract D y ∧ abstract (g ∘ D) x = abstract (g ∘ D) y :=
  ⟨fun e => h.1 ((abstraction_iff D x y).1 e), (abstraction_iff (g ∘ D) x y).2 h.2⟩

/-- Merged perspectives agree on every property that survives the forgetting. -/
theorem merged_agree (E : H → R) (O : H → V)
    (hO : ∃ Ō : AbstractionSpace E → V, ∀ h, O h = Ō (abstract E h)) {x y : H}
    (h : E x = E y) : O x = O y := by
  obtain ⟨Ō, hŌ⟩ := hO
  rw [hŌ x, hŌ y, (abstraction_iff E x y).2 h]

/-! ## 2. A population -/

section Population

variable [DecidableEq R] [DecidableEq V]

/-- The number of distinct abstractions a finite population `S` holds under the record `E`. -/
def kinds (E : H → R) (S : Finset H) : ℕ := (S.image E).card

/-- **A common forgetting can only reduce the number of abstractions a population holds.** -/
theorem forgetting_reduces_kinds (D : H → R) (g : R → V) (S : Finset H) :
    kinds (g ∘ D) S ≤ kinds D S := by
  unfold kinds
  rw [← Finset.image_image]
  exact Finset.card_image_le

/-- The count is unchanged exactly when no two members merge. -/
theorem kinds_eq_iff_no_merge (D : H → R) (g : R → V) (S : Finset H) :
    kinds (g ∘ D) S = kinds D S ↔ ∀ x ∈ S, ∀ y ∈ S, g (D x) = g (D y) → D x = D y := by
  unfold kinds
  rw [← Finset.image_image, Finset.card_image_iff]
  constructor
  · intro h x hx y hy hxy
    exact h (Finset.mem_coe.2 (Finset.mem_image_of_mem D hx))
      (Finset.mem_coe.2 (Finset.mem_image_of_mem D hy)) hxy
  · intro h a ha b hb hab
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 ha)
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hb)
    exact h x hx y hy hab

/-- **The count falls exactly when two members merge.** -/
theorem kinds_lt_iff_merge (D : H → R) (g : R → V) (S : Finset H) :
    kinds (g ∘ D) S < kinds D S ↔ ∃ x ∈ S, ∃ y ∈ S, Merges D g x y := by
  constructor
  · intro hlt
    by_contra hno
    have heq : kinds (g ∘ D) S = kinds D S := by
      rw [kinds_eq_iff_no_merge]
      intro x hx y hy hxy
      by_contra hne
      exact hno ⟨x, hx, y, hy, hne, hxy⟩
    omega
  · rintro ⟨x, hx, y, hy, hne, hxy⟩
    rcases lt_or_eq_of_le (forgetting_reduces_kinds D g S) with h | h
    · exact h
    · exact absurd ((kinds_eq_iff_no_merge D g S).1 h x hx y hy hxy) hne

/-- The members of `S` that share `x`'s abstraction under `E`. -/
def kin (E : H → R) (S : Finset H) (x : H) : Finset H := S.filter (fun y => E y = E x)

/-- **Each member's kin can only grow under forgetting.** -/
theorem kin_grows (D : H → R) (g : R → V) (S : Finset H) (x : H) :
    kin D S x ⊆ kin (g ∘ D) S x := by
  intro y hy
  simp only [kin, Finset.mem_filter, comp_apply] at hy ⊢
  exact ⟨hy.1, congrArg g hy.2⟩

theorem kin_card_grows (D : H → R) (g : R → V) (S : Finset H) (x : H) :
    (kin D S x).card ≤ (kin (g ∘ D) S x).card :=
  Finset.card_le_card (kin_grows D g S x)

omit [DecidableEq R] in
/-- **Total forgetting leaves at most one abstraction.** -/
theorem total_forgetting_one_kind [Subsingleton V] (D : H → R) (g : R → V) (S : Finset H) :
    kinds (g ∘ D) S ≤ 1 :=
  Finset.card_le_one.2 (fun _ _ _ _ => Subsingleton.elim _ _)

end Population

/-! ## 3. Dreams and fantasies as completions -/

/-- The **completions** of `x`'s abstraction under `E`: every history the abstraction cannot tell
from `x`. A dream or fantasy built on a retained abstraction is read as one of them. -/
def Completions (E : H → R) (x : H) : Set H := {y | E y = E x}

/-- The remembered history is one completion among the others. -/
theorem memory_is_completion (E : H → R) (x : H) : x ∈ Completions E x := rfl

/-- **Forgetting only adds completions.** -/
theorem completions_grow (D : H → R) (g : R → V) (x : H) :
    Completions D x ⊆ Completions (g ∘ D) x :=
  fun _ hy => congrArg g hy

/-- **A merge adds a new completion**: the merged history is a completion after the forgetting and
was not one before. -/
theorem merge_adds_completion (D : H → R) (g : R → V) {x y : H} (h : Merges D g x y) :
    y ∈ Completions (g ∘ D) x ∧ y ∉ Completions D x :=
  ⟨h.2.symm, fun e => h.1 e.symm⟩

/-- **From the abstraction, a completion and the memory are one.** -/
theorem completion_indistinguishable (E : H → R) {x y : H} (h : y ∈ Completions E x) :
    abstract E y = abstract E x :=
  (abstraction_iff E y x).2 h

/-- **Every completion keeps what survived.** A property that descends to the abstraction has the
same value on every completion as on the memory. -/
theorem completion_keeps_invariants (E : H → R) (O : H → V)
    (hO : ∃ Ō : AbstractionSpace E → V, ∀ h, O h = Ō (abstract E h)) {x y : H}
    (h : y ∈ Completions E x) : O y = O x :=
  merged_agree E O hO h

/-- **A fantasy can vary exactly what was lost.** Some completion differs from its memory in `O`
iff `O` does not survive the abstraction. -/
theorem fantasy_varies_iff_not_descends (E : H → R) (O : H → V) :
    (∃ x y, y ∈ Completions E x ∧ O y ≠ O x) ↔
      ¬ ∃ Ō : AbstractionSpace E → V, ∀ h, O h = Ō (abstract E h) := by
  rw [invariant_descends_iff]
  constructor
  · rintro ⟨x, y, hy, hO⟩ h
    exact hO (h y x hy)
  · intro h
    push Not at h
    obtain ⟨x, y, hxy, hO⟩ := h
    exact ⟨y, x, hxy, hO⟩

/-! ## 4. Idiosyncratic forgetting: the exception -/

/-- **Forgetting merges only when it is common.** Two perspectives with the same memory, each
forgetting in its own way, can end with different abstractions. -/
theorem idiosyncratic_forgetting_separates :
    ∃ (D : Bool → Bool) (gp gq : Bool → Bool) (x y : Bool),
      D x = D y ∧ gp (D x) ≠ gq (D y) :=
  ⟨id, id, not, true, true, rfl, by decide⟩

/-- Idiosyncratic forgettings meet again at any common coarsening. -/
theorem common_coarsening_remerges (D : H → R) (gp gq : R → V) (c : V → W)
    (hc : c ∘ gp = c ∘ gq) {x y : H} (h : D x = D y) : c (gp (D x)) = c (gq (D y)) := by
  rw [h]
  exact congrFun hc (D y)

/-! ## 5. The cost of merging -/

section Cost

variable [Fintype H] [Fintype R] [DecidableEq R] [Fintype V] [DecidableEq V]

omit [Fintype R] in
private lemma pushforward_nonneg (D : H → R) {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (b : R) :
    0 ≤ pushforward D p b :=
  Finset.sum_nonneg (fun h _ => hp h)

/-- **What a merge loses.** For any measure on histories, the information in the specific memories
splits into the information in their abstraction and the uncertainty about which memory each
abstraction came from: `H(D X) = H(g (D X)) + H(D X | g (D X))`. -/
theorem merge_cost (D : H → R) (g : R → V) (p : H → ℝ) (hp : ∀ h, 0 ≤ p h) :
    entropy (pushforward D p) =
      entropy (pushforward g (pushforward D p)) + condEntropy g (pushforward D p) :=
  chain_rule g (pushforward D p) (pushforward_nonneg D hp)

/-- The shared abstraction never carries more information than the memories it merged. -/
theorem merge_entropy_le (D : H → R) (g : R → V) (p : H → ℝ) (hp : ∀ h, 0 ≤ p h) :
    entropy (pushforward g (pushforward D p)) ≤ entropy (pushforward D p) :=
  abstraction_entropy_le g (pushforward D p) (pushforward_nonneg D hp)

end Cost

/-! ## 6. QLF instances, derived from A01 -/

section Instances

/-- The route `[+,−]`. -/
def routePN : TopoString := [TopoElement.phase LogicPhase.pos, TopoElement.phase LogicPhase.neg]
/-- The route `[−,+]`. -/
def routeNP : TopoString := [TopoElement.phase LogicPhase.neg, TopoElement.phase LogicPhase.pos]

private lemma prune_routePN : full_zeno_prune routePN = [] := by
  rw [full_zeno_prune]; simp [routePN, zeno_prune, prune_nil]

private lemma prune_routeNP : full_zeno_prune routeNP = [] := by
  rw [full_zeno_prune]; simp [routeNP, zeno_prune, prune_nil]

/-- **Two routes merge at closure.** Remembered exactly (`D = id`), `[+,−]` and `[−,+]` are distinct;
the ZFA filter forgets the difference, so both hold the closed abstraction. -/
theorem routes_merge_at_closure : Merges id full_zeno_prune routePN routeNP :=
  ⟨by decide, by simp only [id, prune_routePN, prune_routeNP]⟩

/-- A population of the two routes holds fewer abstractions after closure than before. -/
theorem closure_reduces_kinds :
    kinds (full_zeno_prune ∘ id) {routePN, routeNP} < kinds id {routePN, routeNP} :=
  (kinds_lt_iff_merge _ _ _).2
    ⟨routePN, by simp, routeNP, by simp, routes_merge_at_closure⟩

/-- **Every completion of a closure keeps its ledger.** The net count survives the ZFA abstraction
(`ledger_survives_closure`), so whatever completion replaces a remembered route carries the same
ledger. -/
theorem closure_completion_keeps_ledger {x y : TopoString}
    (h : y ∈ Completions full_zeno_prune x) :
    count_pos y - count_neg y = count_pos x - count_neg x :=
  completion_keeps_invariants full_zeno_prune (fun s => count_pos s - count_neg s)
    ledger_survives_closure h

/-- **A completion can vary colour.** Colour does not survive the binary projection
(`binary_abstraction_forgets_colour`), so some completion of a binary abstraction carries a
different colour from its memory. -/
theorem binary_completion_varies_colour :
    ∃ x y, y ∈ Completions binaryProjection x ∧
      QLF.ColourClosure.colourTotal y ≠ QLF.ColourClosure.colourTotal x :=
  (fantasy_varies_iff_not_descends _ _).2 binary_abstraction_forgets_colour

end Instances

end QLF.ForgettingMerge
