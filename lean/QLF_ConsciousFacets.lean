import QLF_Abstraction
import QLF_CooperativeClosure
import QLF_Manifestation
import QLF_Consciousness

/-!
# Consciousness facets: what the rung after intelligence can prove

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF.

Companion: [`Principle_Ladder.md`](../Principle_Ladder.md) rung 11, *Consciousness: a taxonomy of
facets*. Each section proves one facet's structural core and, where one exists, its exception.
None of it is a theorem about experience: phenomenal consciousness and qualia stay the hypothesis
of [`Consciousness.md`](../Consciousness.md) §6.

1. **Self-modeling is abstraction of dynamics (C22, extends P26 to dynamics).** A record
   `D : S → M` carries an update `U` with `D ∘ T = U ∘ D` exactly when it is invariant under the
   distinctions it forgets (`abstract_dynamics_iff`, `faithful_iff_descends`), and then it tracks
   every finite run (`self_model_preserves_continuations`). For a deterministic system the
   listener equivalence of [`Listener_Equivalence_QLF.md`](../Listener_Equivalence_QLF.md) is the
   greatest bisimulation (`listenerEq_isBisim`, `bisim_le_listenerEq`) and every faithful
   self-model that keeps the observation refines it (`faithful_model_refines_listener`): the
   general form of gates L1, L2 and L5 for deterministic systems.
2. **An embedded model has consequences exactly when a world-only abstraction cannot track the
   system** (`world_abstraction_faithful_iff`, `effective_model_not_forgettable`); the toy
   `perceive_act` is a witness.
3. **Integration (CC2/CC6 read as binding).** Beyond `parity_irreducible`: every proper part is
   *uninformative*, each value of the whole equally often under any fixing of the part
   (`proper_part_uninformative`), the counting form of `I(Q; part) = 0` for independent uniform
   bits.
4. **Binding frequency.** `bind = min` ([`QLF_Consciousness`](QLF_Consciousness.lean)) is the rate
   of an OR binding only as a lower bound at every horizon (`or_binding_ge_bind`), exact when one
   period divides the other (`or_binding_exact_of_dvd`, a sufficient condition only) and strict for
   periods 2 and 3 over the full cycle (`two_three_or`). An AND binding (coincidence) closes at
   `lcm` (`and_binding_count`) and never more often than either constituent
   (`and_binding_le_left`; strictly less for periods 2 and 3, `two_three_and`, equal for equal
   periods).
   Sections 4 and 5 use count balance only: not the no-reversal successor rule of #364, and not
   phase-sensitive continuations.
5. **Thoughts.** A thought's record closes whatever its content (`thought_closure_not_content_closure`);
   a closed thought is invisible to which continuations close (`closed_thought_invisible`), and a
   thought changes them exactly when it is open (`thought_changes_continuations_iff_open`).
6. **Feeling beyond words (C33).** Two histories with one binary record have different numbers of
   closing completions (`words_forget_completions`), so the completion count does not descend to
   the words (`feeling_not_reconstructible_from_words`).
7. **Identity survives renewal.** An invariant of every step is an invariant of every run
   (`invariant_survives_renewals`); the ledger is such an invariant for renewal by closures
   (`ledger_renewal`, `self_survives_renewal`), and renewal forgets the history
   (`renewal_forgets_history`). CE4 (`tradition_survives_turnover`) is the same pattern for one
   encoded tradition.

No axioms beyond Lean's and Mathlib's.
-/

namespace QLF.ConsciousFacets

open Function QLF.Abstraction QLF.RecordForgetting

/-! ## 1. Self-modeling is abstraction of dynamics -/

section SelfModel

variable {S M A V : Type*}

/-- A record `D` is **faithful** to a step `T` when it never identifies two states whose
successors it distinguishes. -/
def Faithful (D : S → M) (T : S → S) : Prop := ∀ x y, D x = D y → D (T x) = D (T y)

/-- **Faithful self-modeling through abstraction.** A record carries an abstract update `U` with
`D ∘ T = U ∘ D` exactly when it is faithful. The model need not copy the system: it keeps only
what the step cannot separate. -/
theorem abstract_dynamics_iff (D : S → M) (T : S → S) :
    (∃ U : M → M, ∀ x, D (T x) = U (D x)) ↔ Faithful D T := by
  constructor
  · rintro ⟨U, hU⟩ x y h
    rw [hU, hU, h]
  · intro h
    classical
    refine ⟨fun m => if hm : ∃ x, D x = m then D (T hm.choose) else m, fun x => ?_⟩
    have hx : ∃ y, D y = D x := ⟨x, rfl⟩
    dsimp only
    rw [dif_pos hx]
    exact h _ _ hx.choose_spec.symm

/-- **The same statement as P26b.** Faithfulness is the descent of `D ∘ T` to the abstraction
`D` induces (`invariant_descends_iff`). -/
theorem faithful_iff_descends (D : S → M) (T : S → S) :
    Faithful D T ↔ ∃ Ū : AbstractionSpace D → M, ∀ h, D (T h) = Ū (abstract D h) :=
  (invariant_descends_iff D (fun h => D (T h))).symm

/-- One update per admissible interaction exists exactly when the record is faithful to each. -/
theorem faithful_family_iff (D : S → M) (T : A → S → S) :
    (∃ U : A → M → M, ∀ a x, D (T a x) = U a (D x)) ↔ ∀ a, Faithful D (T a) := by
  constructor
  · rintro ⟨U, hU⟩ a
    exact (abstract_dynamics_iff D (T a)).1 ⟨U a, hU a⟩
  · intro h
    exact ⟨fun a => ((abstract_dynamics_iff D (T a)).2 (h a)).choose,
      fun a => ((abstract_dynamics_iff D (T a)).2 (h a)).choose_spec⟩

/-- Run a finite sequence of interactions, first letter first. -/
def run (T : A → S → S) : List A → S → S
  | [], x => x
  | a :: w, x => run T w (T a x)

/-- **A faithful self-model tracks every finite run.** -/
theorem self_model_preserves_continuations (D : S → M) (T : A → S → S) (U : A → M → M)
    (hU : ∀ a x, D (T a x) = U a (D x)) : ∀ w x, D (run T w x) = run U w (D x)
  | [], _ => rfl
  | a :: w, x => by
    simp only [run]
    rw [self_model_preserves_continuations D T U hU w, hU]

/-- **Self-knowledge predicts.** If an observation descends to the model, the model predicts it
after every finite run, without the microscopic state. -/
theorem self_model_predicts (D : S → M) (T : A → S → S) (U : A → M → M)
    (hU : ∀ a x, D (T a x) = U a (D x)) (O : S → V) (Ō : M → V) (hO : ∀ x, O x = Ō (D x))
    (w : List A) (x : S) : O (run T w x) = Ō (run U w (D x)) := by
  rw [hO, self_model_preserves_continuations D T U hU]

/-- **Listener equivalence** of a deterministic system: no finite continuation separates the
observations. -/
def ListenerEq (O : S → V) (T : A → S → S) (x y : S) : Prop :=
  ∀ w, O (run T w x) = O (run T w y)

/-- A bisimulation of the observed deterministic system: related states look alike and stay
related after every interaction. -/
def IsBisim (O : S → V) (T : A → S → S) (R : S → S → Prop) : Prop :=
  ∀ x y, R x y → O x = O y ∧ ∀ a, R (T a x) (T a y)

theorem listenerEq_equivalence (O : S → V) (T : A → S → S) : Equivalence (ListenerEq O T) :=
  ⟨fun _ _ => rfl, fun h w => (h w).symm, fun h₁ h₂ w => (h₁ w).trans (h₂ w)⟩

/-- **Gate L1, general deterministic form.** Listener equivalence is a right congruence. -/
theorem listenerEq_congr {O : S → V} {T : A → S → S} {x y : S} (h : ListenerEq O T x y) (a : A) :
    ListenerEq O T (T a x) (T a y) :=
  fun w => h (a :: w)

theorem listenerEq_isBisim (O : S → V) (T : A → S → S) : IsBisim O T (ListenerEq O T) :=
  fun _ _ h => ⟨h [], fun a => listenerEq_congr h a⟩

/-- **Gate L2, general deterministic form.** Every bisimulation lies inside listener equivalence,
so listener equivalence is the greatest bisimulation: the coarsest lossless listener
compression. -/
theorem bisim_le_listenerEq {O : S → V} {T : A → S → S} {R : S → S → Prop} (hR : IsBisim O T R) :
    ∀ x y, R x y → ListenerEq O T x y := by
  intro x y h w
  induction w generalizing x y with
  | nil => exact (hR x y h).1
  | cons a w ih => exact ih _ _ ((hR x y h).2 a)

/-- **Gate L5, general deterministic form.** A faithful self-model that keeps the observation
identifies only listener-equivalent states: it is a compression of the listener quotient's
refinement, never a coarser one. -/
theorem faithful_model_refines_listener (D : S → M) (T : A → S → S) (U : A → M → M)
    (hU : ∀ a x, D (T a x) = U a (D x)) (O : S → V) (Ō : M → V) (hO : ∀ x, O x = Ō (D x))
    {x y : S} (h : D x = D y) : ListenerEq O T x y := by
  intro w
  rw [self_model_predicts D T U hU O Ō hO, self_model_predicts D T U hU O Ō hO, h]

/-! ### An embedded model with consequences -/

/-- **A world-only abstraction tracks the system exactly when the model never changes what
happens to the world.** For a system whose state is a world and a model, `Prod.fst` is faithful
iff the next world does not depend on the model. -/
theorem world_abstraction_faithful_iff {W N : Type*} (T : W × N → W × N) :
    Faithful Prod.fst T ↔ ∀ w m m', (T (w, m)).1 = (T (w, m')).1 := by
  constructor
  · intro hf w m m'
    exact hf (w, m) (w, m') rfl
  · rintro h ⟨w, m⟩ ⟨w', m'⟩ (hw : w = w')
    subst hw
    exact h w m m'

/-- **An effective model cannot be forgotten.** If the model changes the next world, any
abstraction that keeps only the world loses track of the system. -/
theorem effective_model_not_forgettable {W N : Type*} (T : W × N → W × N)
    (h : ∃ w m m', (T (w, m)).1 ≠ (T (w, m')).1) : ¬ Faithful Prod.fst T := by
  rw [world_abstraction_faithful_iff]
  obtain ⟨w, m, m', hne⟩ := h
  exact fun hf => hne (hf w m m')

/-- A toy perceive-and-act loop: the world becomes what the model says (act), and the model
becomes what the world was (perceive). -/
def perceiveAct (s : Bool × Bool) : Bool × Bool := (s.2, s.1)

/-- **The witness.** In `perceiveAct` the model has consequences for the world, so no world-only
abstraction tracks it. -/
theorem perceive_act : ¬ Faithful Prod.fst perceiveAct :=
  effective_model_not_forgettable perceiveAct ⟨true, true, false, by decide⟩

end SelfModel

/-! ## 2. Integration: every proper part is uninformative -/

section Integration

open QLF.CooperativeClosure

set_option linter.unusedSectionVars false

variable {V : Type*} [Fintype V] [DecidableEq V]

private def flipAt (v : V) (x : V → ZMod 2) : V → ZMod 2 := Function.update x v (x v + 1)

private theorem flipAt_flipAt (v : V) (x : V → ZMod 2) : flipAt v (flipAt v x) = x := by
  unfold flipAt
  rw [Function.update_idem, Function.update_self, add_assoc]
  have h11 : (1 : ZMod 2) + 1 = 0 := by decide
  rw [h11, add_zero, Function.update_eq_self]

private theorem flipAt_agree {S : Finset V} {v : V} (hv : v ∉ S) (x : V → ZMod 2) :
    ∀ w ∈ S, flipAt v x w = x w :=
  fun w hw => Function.update_of_ne (fun h => hv (by rw [← h]; exact hw)) _ _

private theorem zmod2_cases (a : ZMod 2) : a = 0 ∨ a = 1 := by revert a; decide

/-- **Integration: every proper part is uninformative.** Fix the values a proper part `S` sees,
any values: the completions with integrated result `0` and with `1` are equally many. For
independent uniform bits this is `I(Q; part) = 0` while `Q` is one bit of the whole. -/
theorem proper_part_uninformative {S : Finset V} (hS : S ≠ Finset.univ) (y : V → ZMod 2) :
    (Finset.univ.filter (fun x : V → ZMod 2 => (∀ v ∈ S, x v = y v) ∧ parity x = 0)).card =
      (Finset.univ.filter (fun x : V → ZMod 2 => (∀ v ∈ S, x v = y v) ∧ parity x = 1)).card := by
  obtain ⟨v, hv⟩ : ∃ v, v ∉ S := by
    by_contra h
    push_neg at h
    exact hS (Finset.eq_univ_iff_forall.mpr h)
  have hp : ∀ x : V → ZMod 2, parity (flipAt v x) = parity x + 1 := fun x => parity_flip x v
  apply Finset.card_nbij' (flipAt v) (flipAt v)
  · intro x hx
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hx ⊢
    refine ⟨fun w hw => (flipAt_agree hv x w hw).trans (hx.1 w hw), ?_⟩
    rw [hp, hx.2]; rfl
  · intro x hx
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hx ⊢
    refine ⟨fun w hw => (flipAt_agree hv x w hw).trans (hx.1 w hw), ?_⟩
    rw [hp, hx.2]; decide
  · intro x _; exact flipAt_flipAt v x
  · intro x _; exact flipAt_flipAt v x

/-- **Irreducible integration.** The whole resolves the parity, no proper part does, and every
proper part is uninformative about it. -/
theorem irreducible_integration :
    Irreducible (Finset.univ : Finset V) parity ∧
      ∀ S : Finset V, S ≠ Finset.univ → ∀ y : V → ZMod 2,
        (Finset.univ.filter (fun x : V → ZMod 2 => (∀ v ∈ S, x v = y v) ∧ parity x = 0)).card =
          (Finset.univ.filter (fun x : V → ZMod 2 => (∀ v ∈ S, x v = y v) ∧ parity x = 1)).card :=
  ⟨parity_irreducible, fun _ hS y => proper_part_uninformative hS y⟩

end Integration

/-! ## 3. Binding frequency: when binding can promote and when it cannot -/

section Binding

open Finset

/-- The firing times by `H` of a binding that fires when **either** constituent fires. -/
def orTimes (H a b : ℕ) : Finset ℕ := (Ioc 0 H).filter (fun t => a ∣ t ∨ b ∣ t)

/-- The firing times by `H` of a binding that fires only when **both** fire (coincidence). -/
def andTimes (H a b : ℕ) : Finset ℕ := (Ioc 0 H).filter (fun t => a ∣ t ∧ b ∣ t)

/-- **Coincidence closes at the least common multiple.** -/
theorem and_binding_count (H a b : ℕ) : (andTimes H a b).card = H / Nat.lcm a b := by
  have : andTimes H a b = (Ioc 0 H).filter (fun t => Nat.lcm a b ∣ t) := by
    ext t; simp [andTimes, Nat.lcm_dvd_iff]
  rw [this]
  exact Nat.Ioc_filter_dvd_card_eq_div H _

/-- **Coincidence never promotes.** An AND binding fires no more often than either constituent
(equal periods give equality). -/
theorem and_binding_le_left (H a b : ℕ) : (andTimes H a b).card ≤ H / a := by
  rw [← Nat.Ioc_filter_dvd_card_eq_div H a]
  apply card_le_card
  intro t ht
  simp only [andTimes, mem_filter] at ht ⊢
  exact ⟨ht.1, ht.2.1⟩

theorem and_binding_le_right (H a b : ℕ) : (andTimes H a b).card ≤ H / b := by
  rw [← Nat.Ioc_filter_dvd_card_eq_div H b]
  apply card_le_card
  intro t ht
  simp only [andTimes, mem_filter] at ht ⊢
  exact ⟨ht.1, ht.2.2⟩

/-- **Disjunction promotes.** An OR binding fires at least as often as either constituent. -/
theorem or_binding_ge_left (H a b : ℕ) : H / a ≤ (orTimes H a b).card := by
  rw [← Nat.Ioc_filter_dvd_card_eq_div H a]
  apply card_le_card
  intro t ht
  simp only [orTimes, mem_filter] at ht ⊢
  exact ⟨ht.1, Or.inl ht.2⟩

theorem or_binding_ge_right (H a b : ℕ) : H / b ≤ (orTimes H a b).card := by
  rw [← Nat.Ioc_filter_dvd_card_eq_div H b]
  apply card_le_card
  intro t ht
  simp only [orTimes, mem_filter] at ht ⊢
  exact ⟨ht.1, Or.inr ht.2⟩

/-- **The OR and AND counts are inclusion–exclusion.** -/
theorem or_add_and (H a b : ℕ) :
    (orTimes H a b).card + (andTimes H a b).card = H / a + H / b := by
  rw [← Nat.Ioc_filter_dvd_card_eq_div H a, ← Nat.Ioc_filter_dvd_card_eq_div H b]
  unfold orTimes andTimes
  rw [filter_or, filter_and]
  exact card_union_add_card_inter _ _

/-- **`bind = min` is a lower bound on an OR binding's rate.** -/
theorem or_binding_ge_bind (H a b : ℕ) :
    H / QLF.Consciousness.bind a b ≤ (orTimes H a b).card := by
  unfold QLF.Consciousness.bind
  rcases min_choice a b with h | h <;> rw [h]
  · exact or_binding_ge_left H a b
  · exact or_binding_ge_right H a b

/-- **`bind = min` is exact when one period divides the other.** -/
theorem or_binding_exact_of_dvd (H a b : ℕ) (hab : a ∣ b) (hb : 0 < b) :
    (orTimes H a b).card = H / QLF.Consciousness.bind a b := by
  have hmin : QLF.Consciousness.bind a b = a := min_eq_left (Nat.le_of_dvd hb hab)
  have : orTimes H a b = (Ioc 0 H).filter (fun t => a ∣ t) := by
    ext t
    simp only [orTimes, mem_filter]
    constructor
    · rintro ⟨h1, h2 | h2⟩
      · exact ⟨h1, h2⟩
      · exact ⟨h1, dvd_trans hab h2⟩
    · rintro ⟨h1, h2⟩
      exact ⟨h1, Or.inl h2⟩
  rw [hmin, this]
  exact Nat.Ioc_filter_dvd_card_eq_div H a

/-- **The counterexample, OR side.** Periods 2 and 3 bound by OR fire 4 times in 6 steps; the min
rule gives 3. -/
theorem two_three_or : (orTimes 6 2 3).card = 4 ∧ 6 / QLF.Consciousness.bind 2 3 = 3 := by
  decide

/-- **The counterexample, AND side.** Periods 2 and 3 coincide once every 6 steps: coincidence
lowers the frequency below both constituents. -/
theorem two_three_and : Nat.lcm 2 3 = 6 ∧ (andTimes 6 2 3).card = 1 := by
  decide

end Binding

/-! ## 4. Thoughts are things; a thought is not its content -/

section Thought

open QLF

/-- **A thought's closure is not its content's closure.** The record of a query (the query with
its mirror) always closes, whatever the query, and the query `[^]` does not. -/
theorem thought_closure_not_content_closure :
    (∀ q : List Twist, countBalanced (q ++ QLF.Majorana.antiparticle q)) ∧
      ∃ q : List Twist, countBalanced (q ++ QLF.Majorana.antiparticle q) ∧ ¬ countBalanced q :=
  ⟨QLF.Discoveries2026.mirror_closes,
    ⟨[Twist.up], QLF.Discoveries2026.mirror_closes _, by unfold countBalanced; decide⟩⟩

/-- **A closed thought does not change which continuations close**, wherever it sits. Its effect
on the closure is a global Pauli phase (`QLF.Manifestation.closed_insertion_is_phase`). -/
theorem closed_thought_invisible {t : List Twist} (ht : countBalanced t) (h c : List Twist) :
    countBalanced (h ++ t ++ c) ↔ countBalanced (h ++ c) := by
  obtain ⟨h1, h2, h3, h4⟩ := ht
  simp only [countBalanced, List.count_append]
  constructor <;> rintro ⟨a, b, d, e⟩ <;> exact ⟨by omega, by omega, by omega, by omega⟩

/-- **A thought changes the continuations exactly when it is open.** Some continuation closes
with the thought and not without it, or the reverse, iff the thought is not itself a closure: what
it changes is the obligation it leaves outstanding, a query. -/
theorem thought_changes_continuations_iff_open (t : List Twist) :
    (∃ c : List Twist, ¬ (countBalanced (t ++ c) ↔ countBalanced c)) ↔ ¬ countBalanced t := by
  rw [← QLF.Manifestation.isolated_iff_closed]
  push_neg
  rfl

end Thought

/-! ## 5. Feeling beyond words -/

section Feeling

open QLF

/-- The eight twists. -/
def allTwists : List Twist :=
  [Twist.up, Twist.down, Twist.left, Twist.right, Twist.slash, Twist.backslash, Twist.plus,
    Twist.minus]

/-- Count balance as a boolean. -/
def balancedB (ts : List Twist) : Bool :=
  ts.count Twist.up == ts.count Twist.down && ts.count Twist.left == ts.count Twist.right &&
    ts.count Twist.slash == ts.count Twist.backslash && ts.count Twist.plus == ts.count Twist.minus

/-- The number of two-twist continuations that close a history. -/
def completions2 (f : List Twist) : ℕ :=
  ((allTwists.flatMap fun a => allTwists.map fun b => [a, b]).filter
    fun c => balancedB (f ++ c)).length

/-- **Words forget what a feeling does next.** `^v` and `^<` have one binary record `[+,−]`, yet
eight two-twist continuations close the first and two close the second. -/
theorem words_forget_completions :
    binaryProjection [Twist.up, Twist.down] = binaryProjection [Twist.up, Twist.left] ∧
      completions2 [Twist.up, Twist.down] = 8 ∧ completions2 [Twist.up, Twist.left] = 2 := by
  decide

/-- **C33's formal core.** The number of closing continuations does not descend to the binary
record: the words cannot reconstruct what the state does next. -/
theorem feeling_not_reconstructible_from_words :
    ¬ ∃ C : AbstractionSpace binaryProjection → ℕ,
      ∀ f, completions2 f = C (abstract binaryProjection f) := by
  obtain ⟨hD, h1, h2⟩ := words_forget_completions
  exact not_descends_of_witness binaryProjection completions2 hD (by rw [h1, h2]; decide)

end Feeling

/-! ## 6. Identity survives renewal -/

section Renewal

open QLF

variable {S A V : Type*}

/-- **An invariant of every step is an invariant of every run.** -/
theorem invariant_survives_renewals (J : S → V) (T : A → S → S) (hJ : ∀ a x, J (T a x) = J x) :
    ∀ w x, J (run T w x) = J x
  | [], _ => rfl
  | a :: w, x => by
    simp only [run]
    rw [invariant_survives_renewals J T hJ w, hJ]

/-- The ledger: the net count on each axis. -/
def ledger (h : List Twist) : ℤ × ℤ × ℤ × ℤ :=
  ((h.count Twist.up : ℤ) - h.count Twist.down, (h.count Twist.left : ℤ) - h.count Twist.right,
    (h.count Twist.slash : ℤ) - h.count Twist.backslash,
    (h.count Twist.plus : ℤ) - h.count Twist.minus)

/-- Renewal by a closure: append a closed history. -/
def renew (c : {c : List Twist // countBalanced c}) (h : List Twist) : List Twist := h ++ c.1

/-- **The ledger is maintained by renewal**, not stipulated: it is unchanged by every closure
appended. -/
theorem ledger_renewal (c : {c : List Twist // countBalanced c}) (h : List Twist) :
    ledger (renew c h) = ledger h := by
  obtain ⟨c, h1, h2, h3, h4⟩ := c
  simp only [ledger, renew, List.count_append, Nat.cast_add, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

/-- **The self survives the renewal of its events.** Through any finite sequence of renewals by
closures the ledger is the one it started with. -/
theorem self_survives_renewal (w : List {c : List Twist // countBalanced c}) (h : List Twist) :
    ledger (run renew w h) = ledger h :=
  invariant_survives_renewals ledger renew ledger_renewal w h

/-- **The self is not its events.** A nonempty renewal changes the history and keeps the ledger:
the ledger forgets the renewal. -/
theorem renewal_forgets_history (c : {c : List Twist // countBalanced c}) (hc : c.1 ≠ [])
    (h : List Twist) : Forgets ledger h (renew c h) := by
  refine ⟨fun he => hc ?_, (ledger_renewal c h).symm⟩
  have hl := congrArg List.length he
  simp only [renew, List.length_append] at hl
  exact List.length_eq_zero_iff.mp (by omega)

end Renewal

end QLF.ConsciousFacets
