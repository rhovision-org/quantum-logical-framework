import QLF_RequisiteVariety
import QLF_CooperativeClosure

/-!
# QLF_SocialPrinciples — five social principles from requisite variety, abstraction and closure

Registry: [`Principles.md`](../Principles.md) C34–C39; ladder rung 8a
([`Principle_Ladder.md`](../Principle_Ladder.md)); write-up
[`Social_Principles.md`](../Social_Principles.md). No axiom.

The aim (Jim, 2026-11-30) is humanity acting with collective intelligence rather than collective
stupidity. This module proves the first social principles that follow from the foundations in
[`QLF_RequisiteVariety`](QLF_RequisiteVariety.lean), [`QLF_Abstraction`](QLF_Abstraction.lean) and
[`QLF_CooperativeClosure`](QLF_CooperativeClosure.lean). Each is a conditional mathematical
statement in a stated model, with its exception proved beside it; none is a claim about a
particular society until a model of that society is encoded and compared.

* **§1 Diversity is necessary for collective regulation.** A collective that closes every
  disturbance in `D` from its members' pooled repertoires needs at least as many distinct responses
  as `D` has ledgers, and the pool is at most the sum of the members' repertoires
  (`requisite_variety_cooperation`). Clones pool to one repertoire, so adding them adds no
  regulatory variety (`clones_add_no_variety`). Two members with different single responses regulate
  what neither can alone (`diversity_regulates_what_no_member_can`).
* **§2 Subsidiarity.** Every capable coalition contains an inclusion-minimal capable one
  (`minimal_capable_coalition`). Exception: for an irreducible obligation the only capable
  coalition is everyone (`irreducible_obligation_needs_everyone`, from `parity_resolves_iff`), and
  minimal coalitions need not be unique (`minimal_coalition_not_unique`).
* **§3 Forgiveness as constraint release.** Dropping remembered constraints never shrinks the set of
  admissible cooperative options (`constraint_release_expands_cooperation`), and every option it
  admits is one a released constraint excluded (`released_options_were_excluded`). So whether a
  release is safe is decided exactly by what the released constraints excluded: forgetting a
  constraint that guards against exploitation admits the exploitation (`unsafe_forgetting_admits`).
* **§4 Replication adds no information.** A record extended by any function of itself predicts every
  observable exactly as well as before (`replication_adds_no_information`): repetition is volume,
  not evidence (the Shannon form of `copy_adds_no_support`). An independent record can remove all
  the uncertainty (`independent_evidence_can_resolve`).
* **§5 Synthesis beyond fixed alternatives.** If an obligation's ledger has ℓ¹ norm at least 2, no
  single twist answers it, yet a composition of twists does (`synthesis_exceeds_fixed_alternatives`):
  choosing among fixed single contributions fails where composing them succeeds. This changes the
  problem Arrow's theorem is about (aggregation over fixed alternatives); it does not contradict it.

* **§6 Voluntary collective intelligence (C39).** Anchored ideation, where every submission is
  computed from the first, adds no information however many members submit
  (`anchored_ideation_adds_no_information`). A fork that keeps the dissent beside the official record
  predicts the dissent with no loss, while the official record alone loses it whenever two live
  histories share it and differ in dissent (`forks_preserve_dissent`). Overriding consent admits only
  options someone objected to (`coercion_admits_only_objected_options`). Scoped delegation is never
  worse than one delegate for everything, strictly better on the agency witness, and revocable
  delegation is never worse than representing oneself (`scoped_delegation_dominates`,
  `scoped_delegation_strict`, `revocable_delegation_never_worse_than_self`). Elementary corollaries
  of §3–§4 and `QLF_Agency`.

**Not proved here** (registered as conjectures in `Social_Principles.md`): comparative advantage,
social capital, fairness, freedom and power, institutional persistence beyond the tradition models,
resilience, incentive compatibility, endogenous self-governance, and any measured social entropy.
-/

namespace QLF.SocialPrinciples

set_option linter.unusedSectionVars false

open QLF QLF.ClosureInference QLF.Abstraction QLF.RequisiteVariety

-- ============================================================================
-- §1  Requisite variety for a collective
-- ============================================================================

section Cooperation

variable {ι : Type*} [DecidableEq ι]

/-- **Diversity is necessary for collective regulation.** A collective that answers every
    disturbance from its members' pooled repertoires, closing each, needs as many responses as there
    are disturbance ledgers, and its pool is at most the sum of its members' repertoires. -/
theorem requisite_variety_cooperation (M : Finset ι) (Rep : ι → Finset (List Twist))
    (D : Finset (List Twist)) (ρ : List Twist → List Twist)
    (hρ : ∀ d ∈ D, ρ d ∈ M.biUnion Rep) (h : ∀ d ∈ D, countBalanced (d ++ ρ d)) :
    (D.image netAction).card ≤ (M.biUnion Rep).card ∧
      (M.biUnion Rep).card ≤ ∑ i ∈ M, (Rep i).card := by
  refine ⟨le_trans (requisite_variety_from_balance D ρ h) (Finset.card_le_card ?_),
    Finset.card_biUnion_le⟩
  intro r hr
  obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 hr
  exact hρ d hd

/-- **Clones add no variety.** If every member has the same repertoire, the pool is that one
    repertoire, however many members there are. -/
theorem clones_add_no_variety (M : Finset ι) (Rep : ι → Finset (List Twist))
    (R₀ : Finset (List Twist)) (hM : M.Nonempty) (hclone : ∀ i ∈ M, Rep i = R₀) :
    M.biUnion Rep = R₀ := by
  ext r
  simp only [Finset.mem_biUnion]
  constructor
  · rintro ⟨i, hi, hr⟩; rwa [hclone i hi] at hr
  · intro hr
    obtain ⟨i, hi⟩ := hM
    exact ⟨i, hi, by rwa [hclone i hi]⟩

/-- So a collective of clones regulates no more ledgers than one member. -/
theorem clone_collective_bound (M : Finset ι) (Rep : ι → Finset (List Twist))
    (R₀ : Finset (List Twist)) (hM : M.Nonempty) (hclone : ∀ i ∈ M, Rep i = R₀)
    (D : Finset (List Twist)) (ρ : List Twist → List Twist)
    (hρ : ∀ d ∈ D, ρ d ∈ M.biUnion Rep) (h : ∀ d ∈ D, countBalanced (d ++ ρ d)) :
    (D.image netAction).card ≤ R₀.card := by
  have := (requisite_variety_cooperation M Rep D ρ hρ h).1
  rwa [clones_add_no_variety M Rep R₀ hM hclone] at this

/-- **Two different members regulate what neither can alone.** The disturbances `^` and `>` have two
    ledgers. A member whose only response is `v`, or one whose only response is `<`, cannot close
    both (one response, two ledgers); the two together can. -/
theorem diversity_regulates_what_no_member_can :
    (∀ ρ : List Twist → List Twist,
        (∀ d ∈ ({[Twist.up], [Twist.right]} : Finset (List Twist)), ρ d = [Twist.down]) →
        ¬ ∀ d ∈ ({[Twist.up], [Twist.right]} : Finset (List Twist)), countBalanced (d ++ ρ d)) ∧
    (∀ ρ : List Twist → List Twist,
        (∀ d ∈ ({[Twist.up], [Twist.right]} : Finset (List Twist)), ρ d = [Twist.left]) →
        ¬ ∀ d ∈ ({[Twist.up], [Twist.right]} : Finset (List Twist)), countBalanced (d ++ ρ d)) ∧
    (countBalanced ([Twist.up] ++ [Twist.down]) ∧
      countBalanced ([Twist.right] ++ [Twist.left])) := by
  refine ⟨fun ρ hρ hc => ?_, fun ρ hρ hc => ?_, by decide⟩
  · have h := hc [Twist.right] (by simp)
    rw [hρ [Twist.right] (by simp)] at h
    exact absurd h (by decide)
  · have h := hc [Twist.up] (by simp)
    rw [hρ [Twist.up] (by simp)] at h
    exact absurd h (by decide)

end Cooperation

-- ============================================================================
-- §2  Subsidiarity
-- ============================================================================

section Subsidiarity

variable {ι : Type*} [DecidableEq ι]

/-- **Subsidiarity: a minimal capable coalition exists.** For any capability `P` and any capable
    coalition `S`, some `T ⊆ S` is capable and no proper part of `T` is. No monotonicity is assumed. -/
theorem minimal_capable_coalition (P : Finset ι → Prop) (S : Finset ι) (hS : P S) :
    ∃ T ⊆ S, P T ∧ ∀ U ⊂ T, ¬ P U := by
  classical
  have hne : (S.powerset.filter P).Nonempty := ⟨S, Finset.mem_filter.2 ⟨Finset.mem_powerset_self S, hS⟩⟩
  obtain ⟨T, hT, hmin⟩ := Finset.exists_min_image (S.powerset.filter P) Finset.card hne
  obtain ⟨hTS, hPT⟩ := Finset.mem_filter.1 hT
  refine ⟨T, Finset.mem_powerset.1 hTS, hPT, fun U hU hPU => ?_⟩
  have hUS : U ⊆ S := hU.1.trans (Finset.mem_powerset.1 hTS)
  have := hmin U (Finset.mem_filter.2 ⟨Finset.mem_powerset.2 hUS, hPU⟩)
  exact absurd (Finset.card_lt_card hU) (not_lt.2 this)

/-- **Exception: an irreducible obligation has no local resolution.** For parity, the only coalition
    that resolves the question is everyone (`parity_resolves_iff`), so subsidiarity sends it to the
    whole collective. -/
theorem irreducible_obligation_needs_everyone {V : Type*} [Fintype V] [DecidableEq V]
    (T : Finset V) (hT : QLF.CooperativeClosure.Resolves T QLF.CooperativeClosure.parity) :
    T = Finset.univ :=
  (QLF.CooperativeClosure.parity_resolves_iff T).1 hT

/-- **Exception: minimal coalitions need not be unique.** If either of two members can close an
    obligation, `{0}` and `{1}` are both minimal. -/
theorem minimal_coalition_not_unique :
    let P : Finset (Fin 2) → Prop := fun T => T.Nonempty
    P {0} ∧ P {1} ∧ (∀ U ⊂ ({0} : Finset (Fin 2)), ¬ P U) ∧
      (∀ U ⊂ ({1} : Finset (Fin 2)), ¬ P U) ∧ ({0} : Finset (Fin 2)) ≠ {1} := by
  refine ⟨by simp, by simp, ?_, ?_, by decide⟩ <;>
  · intro U hU hne
    rw [Finset.ssubset_singleton_iff] at hU
    rw [hU] at hne
    exact Finset.not_nonempty_empty hne

end Subsidiarity

-- ============================================================================
-- §3  Forgiveness as constraint release
-- ============================================================================

section Forgiveness

variable {α κ : Type*} [DecidableEq α] [DecidableEq κ] (sat : κ → α → Prop)
  [∀ k a, Decidable (sat k a)]

/-- The options in `X` that satisfy every constraint in `C`. -/
def admissible (C : Finset κ) (X : Finset α) : Finset α :=
  X.filter (fun x => ∀ k ∈ C, sat k x)

/-- **Constraint release never shrinks the cooperative options.** -/
theorem constraint_release_expands_cooperation {C C' : Finset κ} (hC : C' ⊆ C) (X : Finset α) :
    admissible sat C X ⊆ admissible sat C' X ∧
      (admissible sat C X).card ≤ (admissible sat C' X).card := by
  have hsub : admissible sat C X ⊆ admissible sat C' X := by
    intro x hx
    obtain ⟨hxX, hsat⟩ := Finset.mem_filter.1 hx
    exact Finset.mem_filter.2 ⟨hxX, fun k hk => hsat k (hC hk)⟩
  exact ⟨hsub, Finset.card_le_card hsub⟩

/-- **What a release admits is exactly what a released constraint excluded.** -/
theorem released_options_were_excluded (C C' : Finset κ) (X : Finset α) (x : α) :
    x ∈ admissible sat C' X \ admissible sat C X ↔
      x ∈ admissible sat C' X ∧ ∃ k ∈ C \ C', ¬ sat k x := by
  constructor
  · intro hx
    obtain ⟨hx', hnot⟩ := Finset.mem_sdiff.1 hx
    refine ⟨hx', ?_⟩
    obtain ⟨hxX, hsat'⟩ := Finset.mem_filter.1 hx'
    by_contra hall
    push Not at hall
    apply hnot
    refine Finset.mem_filter.2 ⟨hxX, fun k hk => ?_⟩
    by_cases hk' : k ∈ C'
    · exact hsat' k hk'
    · exact hall k (Finset.mem_sdiff.2 ⟨hk, hk'⟩)
  · rintro ⟨hx', k, hk, hnk⟩
    refine Finset.mem_sdiff.2 ⟨hx', fun hx => ?_⟩
    exact hnk ((Finset.mem_filter.1 hx).2 k (Finset.mem_sdiff.1 hk).1)

/-- **Release strictly expands cooperation iff some option was blocked only by released
    constraints.** -/
theorem forgiveness_enables_new_option {C C' : Finset κ} (hC : C' ⊆ C) (X : Finset α) :
    (admissible sat C X).card < (admissible sat C' X).card ↔
      ∃ x ∈ admissible sat C' X, x ∉ admissible sat C X := by
  have hsub := (constraint_release_expands_cooperation sat hC X).1
  constructor
  · intro hlt
    by_contra h
    push Not at h
    exact absurd (Finset.card_le_card (fun x hx => h x hx)) (not_le.2 hlt)
  · rintro ⟨x, hx, hnx⟩
    exact Finset.card_lt_card (Finset.ssubset_iff_subset_ne.2 ⟨hsub, fun he => hnx (he ▸ hx)⟩)

/-- **Unsafe forgetting.** If the released constraint `k` is the one that excluded an exploitative
    option `x`, the release admits `x`. Forgiveness that keeps accountability keeps `k`. -/
theorem unsafe_forgetting_admits {C : Finset κ} {k : κ} (X : Finset α) {x : α}
    (hxX : x ∈ X) (hother : ∀ k' ∈ C.erase k, sat k' x) (hk : k ∈ C) (hx : ¬ sat k x) :
    x ∉ admissible sat C X ∧ x ∈ admissible sat (C.erase k) X :=
  ⟨fun h => hx ((Finset.mem_filter.1 h).2 k hk), Finset.mem_filter.2 ⟨hxX, hother⟩⟩

end Forgiveness

-- ============================================================================
-- §4  Replication adds no information
-- ============================================================================

section Replication

variable {H R S V : Type*} [Fintype H] [Fintype R] [Fintype S] [Fintype V]
  [DecidableEq R] [DecidableEq S] [DecidableEq V]

/-- **Replication adds no information.** Extending a collective record `D` by any function `f` of
    it (a repetition, a summary, a re-broadcast) leaves the remaining uncertainty about every
    observable `O` unchanged: `H(O | D, f D) = H(O | D)`. -/
theorem replication_adds_no_information (D : H → R) (f : R → S) (O : H → V) (p : H → ℝ) :
    predictiveLoss (fun x => (D x, f (D x))) O p = predictiveLoss D O p := by
  unfold predictiveLoss
  have h1 : pushforward (fun x => ((D x, f (D x)), O x)) p =
      pushforward (fun bv : R × V => ((bv.1, f bv.1), bv.2))
        (pushforward (fun x => (D x, O x)) p) := by
    rw [pushforward_comp]; rfl
  have h2 : pushforward (fun x => (D x, f (D x))) p =
      pushforward (fun b : R => (b, f b)) (pushforward D p) := by
    rw [pushforward_comp]; rfl
  have hinj1 : Function.Injective (fun bv : R × V => ((bv.1, f bv.1), bv.2)) := by
    rintro ⟨b, v⟩ ⟨b', v'⟩ h
    simp only [Prod.mk.injEq] at h
    rw [h.1.1, h.2]
  have hinj2 : Function.Injective (fun b : R => (b, f b)) := fun b b' h => congrArg Prod.fst h
  rw [h1, h2, entropy_pushforward_injective hinj1, entropy_pushforward_injective hinj2]

/-- **An independent record can resolve what the collective record cannot.** With a fair coin as
    the fact, a record that ignores it leaves positive uncertainty; adding one independent
    observation of the coin removes it. -/
theorem independent_evidence_can_resolve :
    0 < predictiveLoss (fun _ : Bool => ()) id (fun _ => (1 : ℝ) / 2) ∧
      predictiveLoss (fun b : Bool => ((), b)) id (fun _ => (1 : ℝ) / 2) = 0 := by
  have hp : ∀ b : Bool, (0 : ℝ) ≤ 1 / 2 := fun _ => by norm_num
  refine ⟨forgetting_relevant_distinction_costs _ _ hp (x := true) (y := false)
    (by norm_num) (by norm_num) rfl (by decide), ?_⟩
  exact invariant_preserves_predictive_information _ _ hp
    (fun x y h => congrArg Prod.snd h)

end Replication

-- ============================================================================
-- §5  Synthesis beyond fixed alternatives
-- ============================================================================

/-- **Synthesis exceeds selection among fixed alternatives.** If an obligation's ledger has ℓ¹ norm
    at least 2, no single contribution (one twist) answers it, yet a composition of twists does. -/
theorem synthesis_exceeds_fixed_alternatives (q : List Twist) (hq : 2 ≤ l1 (netAction q)) :
    (∀ t : Twist, ¬ countBalanced (q ++ [t])) ∧ countBalanced (q ++ wordOf (-netAction q)) := by
  refine ⟨fun t ht => ?_, ledger_regulator_closes q⟩
  have := response_length_ge ht
  simp at this
  omega

/-- The smallest case: the obligation `^>` is answered by neither `v` nor `<` alone, and by `v<`. -/
theorem synthesis_example :
    ¬ countBalanced ([Twist.up, Twist.right] ++ [Twist.down]) ∧
      ¬ countBalanced ([Twist.up, Twist.right] ++ [Twist.left]) ∧
      countBalanced ([Twist.up, Twist.right] ++ [Twist.down, Twist.left]) := by
  decide

-- ============================================================================
-- §6  Voluntary collective intelligence
-- ============================================================================

section Voluntary

variable {H R S V : Type*} [Fintype H] [Fintype R] [Fintype S] [Fintype V]
  [DecidableEq R] [DecidableEq S] [DecidableEq V]

/-- **Anchored ideation adds no information.** If every member's submission is computed from what
    the first submission said (anchoring, conformity), the pooled record of `n` members predicts every
    fact exactly as well as the first submission alone. This is the case blind ideation avoids. -/
theorem anchored_ideation_adds_no_information {n : ℕ} (D : H → R) (g : Fin n → R → S)
    (O : H → V) (p : H → ℝ) :
    predictiveLoss (fun x => (D x, fun i => g i (D x))) O p = predictiveLoss D O p :=
  replication_adds_no_information D (fun r i => g i r) O p

/-- **An official record that drops dissent loses it; a fork keeps it.** For any measure, the record
    that keeps the dissenting position beside the official one predicts the dissent with no loss.
    The official record alone loses information exactly when two live histories share the official
    record and differ in the dissent. -/
theorem forks_preserve_dissent (official : H → R) (dissent : H → V) {p : H → ℝ}
    (hp : ∀ h, 0 ≤ p h) :
    predictiveLoss (fun x => (official x, dissent x)) dissent p = 0 ∧
      (predictiveLoss official dissent p = 0 ↔
        ∀ x y, 0 < p x → 0 < p y → official x = official y → dissent x = dissent y) :=
  ⟨invariant_preserves_predictive_information _ _ hp (fun _ _ h => congrArg Prod.snd h),
    abstraction_preserves_predictive_information_iff _ _ hp⟩

end Voluntary

section Consent

variable {α κ : Type*} [DecidableEq α] [DecidableEq κ] (sat : κ → α → Prop)
  [∀ k a, Decidable (sat k a)]

/-- **Overriding consent admits exactly what someone objected to.** With each member's objection as a
    constraint, a decision that drops the objections of the members outside `C'` gains exactly the
    options one of those members rejected. Coercion adds no option nobody objected to. -/
theorem coercion_admits_only_objected_options (C C' : Finset κ) (X : Finset α)
    (x : α) (hx : x ∈ admissible sat C' X) (hnew : x ∉ admissible sat C X) :
    ∃ k ∈ C \ C', ¬ sat k x :=
  ((released_options_were_excluded sat C C' X x).1 (Finset.mem_sdiff.2 ⟨hx, hnew⟩)).2

end Consent

/-- **Scoped delegation is never worse than one delegate for everything.** If `W d a` scores how well
    delegate `a` represents a member in domain `d`, choosing per domain does at least as well as any
    single global delegate. Elementary (it is `adaptive_closure_advantage`). -/
theorem scoped_delegation_dominates {Dom A : Type*} [Fintype Dom] [Fintype A]
    (W : Dom → A → ℕ) (a : A) :
    ∑ d, W d a ≤ ∑ d, QLF.Agency.best W d :=
  QLF.Agency.adaptive_closure_advantage W a

/-- **Revocable delegation keeps self-representation available.** If the member can always take the
    vote back (`self` is an option), the best choice in each domain is never worse than representing
    oneself. -/
theorem revocable_delegation_never_worse_than_self {Dom A : Type*} [Fintype A]
    (W : Dom → A → ℕ) (self : A) (d : Dom) :
    W d self ≤ QLF.Agency.best W d :=
  Finset.le_sup (f := W d) (Finset.mem_univ self)

/-- The gain can be strict: on the agency witness, per-context choice scores 4 and any fixed choice 3. -/
theorem scoped_delegation_strict :
    ∀ a : Bool, ∑ x : Bool, QLF.Agency.witnessW x a < ∑ x : Bool, QLF.Agency.best QLF.Agency.witnessW x :=
  fun a => by
    obtain ⟨h3, h4⟩ := QLF.Agency.fixed_operation_suboptimal
    rw [h3 a, h4]; norm_num

end QLF.SocialPrinciples
