import Mathlib

/-!
# Record forgetting: the record partition, noninjectivity and recovery

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF.

[`Entropy.md`](../Entropy.md) §3 and §8 state the entropy synthesis in terms of a *record*: a map
`R : α → β` from histories to what a finite perspective retains. Closure is such a map and it is
many-to-one (Principles P09, `time_reverse_involutive_but_closure_degenerate`). This module proves
the standard facts the synthesis rests on, so the documents can cite theorems instead of prose.

* `forgets_iff_not_injective` — a record loses some distinction iff it is not injective.
* `recoverable_iff_injective` — some decoder reads every history back from the record iff the
  record is injective. So a many-to-one closure is not recoverable from its record.
* `irrecoverable_iff_no_future_distinguishes` — no observable that reads only the record separates
  two histories iff the record identifies them. A distinction is lost to a perspective exactly when
  every continuation that perspective can run agrees on it.
* `joint_record_separates_iff` / `perspective_expansion_recovers` — joining a second record recovers
  exactly the distinctions that some component separates.
* `independent_record_recovers` / `recovers_iff_independent` — a second record recovers some
  forgotten distinction iff it is not a function of the first: redundancy has no reward, another
  way always does.
* `identical_collaborator_useless` / `bisimilar_collaborator_recovers` — a collaborator with our
  record recovers nothing; one that agrees on every declared observable but reaches it another way
  can recover what we forgot.
* `forgotten_stays_forgotten` / `later_forgets_of_earlier` — a later record computed from an earlier
  one cannot recover what the earlier lost, so loss is one-way and already past.
* `redundant_record_adds_nothing` — a record that is a function of the first (a repetition of the
  same belief) recovers nothing: only an independently grounded record can.
* `record_partition` — under the uniform measure, `log |α| = H(R) + L(R)`, where `H(R)` is the record
  entropy and `L(R) = Σ_b p_b log |R⁻¹ b|` is the forgotten complement (the conditional entropy
  `H(history | record)`). This is the Shannon chain rule `H(H) = H(R_B) + L_B` of `Entropy.md` §3
  for a deterministic record and the uniform census measure (Principles A-structural choice).
* `forgotten_pos_iff_not_injective` — the forgotten complement is strictly positive iff the record
  forgets some distinction, and zero iff the record is injective.

All of this is standard finite information theory. It is recorded here because the documents had
used it informally; nothing in it is a new physical law. What it does settle for QLF: the signed
ledger can be conserved (P08) while the route is lost, because conservation of a quantity is a
statement about one function of the history and recovery is a statement about injectivity. The two
are independent, and `Decoherence.md` / `Conservation.md` now say so.

No axioms beyond Lean's and Mathlib's.
-/

namespace QLF.RecordForgetting

open Function

variable {α β γ δ : Type*}

/-! ## 1. Forgetting is noninjectivity -/

/-- A record `R` forgets the distinction between `x` and `y`: they differ, and the record does
not tell them apart. -/
def Forgets (R : α → β) (x y : α) : Prop := x ≠ y ∧ R x = R y

/-- **A record forgets some distinction iff it is not injective.** -/
theorem forgets_iff_not_injective (R : α → β) :
    (∃ x y, Forgets R x y) ↔ ¬ Injective R := by
  constructor
  · rintro ⟨x, y, hne, heq⟩ hinj
    exact hne (hinj heq)
  · intro h
    unfold Injective at h
    push Not at h
    obtain ⟨x, y, heq, hne⟩ := h
    exact ⟨x, y, hne, heq⟩

/-- **A history can be read back from its record iff the record is injective.** -/
theorem recoverable_iff_injective [Nonempty α] (R : α → β) :
    (∃ g : β → α, ∀ x, g (R x) = x) ↔ Injective R := by
  constructor
  · rintro ⟨g, hg⟩ x y h
    rw [← hg x, ← hg y, h]
  · intro h
    exact ⟨invFun R, fun x => leftInverse_invFun h x⟩

/-- A record that forgets some distinction admits no decoder. -/
theorem not_recoverable_of_forgets [Nonempty α] (R : α → β) {x y : α} (h : Forgets R x y) :
    ¬ ∃ g : β → α, ∀ a, g (R a) = a := by
  rw [recoverable_iff_injective]
  exact (forgets_iff_not_injective R).mp ⟨x, y, h⟩

/-! ## 2. Irrecoverability relative to a perspective's continuations -/

/-- **No observable reading only the record separates `x` from `y` iff the record identifies
them.** The observables `O : β → γ` are every continuation the perspective can run on its record;
`γ` needs two values so that an observable can say anything at all. -/
theorem irrecoverable_iff_no_future_distinguishes [Nontrivial γ] (R : α → β) (x y : α) :
    (∀ O : β → γ, O (R x) = O (R y)) ↔ R x = R y := by
  classical
  constructor
  · intro h
    by_contra hne
    obtain ⟨c, d, hcd⟩ := exists_pair_ne γ
    have hne' : R y ≠ R x := fun e => hne e.symm
    have key := h (fun b => if b = R x then c else d)
    simp only [hne', ite_true, ite_false] at key
    exact hcd key
  · intro h O
    rw [h]

/-! ## 3. Expanding the perspective -/

/-- The joint record of two perspectives identifies two histories iff both components do. -/
theorem joint_record_separates_iff (R : α → β) (S : α → δ) (x y : α) :
    (R x, S x) = (R y, S y) ↔ R x = R y ∧ S x = S y :=
  Prod.mk.injEq _ _ _ _ ▸ Iff.rfl

/-- **Joining a record that separates a forgotten distinction recovers it.** -/
theorem perspective_expansion_recovers (R : α → β) (S : α → δ) {x y : α}
    (hS : S x ≠ S y) : ¬ Forgets (fun a => (R a, S a)) x y := by
  rintro ⟨_, h⟩
  exact hS (congrArg Prod.snd h)

/-- **A redundant record recovers nothing.** If the second perspective's record is a function of
the first (`S = f ∘ R`: a repetition of the same belief, however many times), the joint record
identifies exactly what the first identifies. Only an independently grounded record, one that is not
a function of `R`, can recover a forgotten distinction. -/
theorem redundant_record_adds_nothing (R : α → β) (f : β → δ) (x y : α) :
    (R x, f (R x)) = (R y, f (R y)) ↔ R x = R y := by
  constructor
  · intro h
    exact congrArg Prod.fst h
  · intro h
    rw [h]

/-- **Another way always recovers something.** If a second record is *not* a function of the
first (it is grounded in another way, not a repetition), then it separates some pair of histories
the first record identifies. With `redundant_record_adds_nothing`: redundancy recovers nothing, and
every independent record recovers at least one forgotten distinction. -/
theorem independent_record_recovers [Nonempty α] (R : α → β) (S : α → δ)
    (hind : ¬ ∃ f : β → δ, ∀ a, S a = f (R a)) :
    ∃ x y, Forgets R x y ∧ S x ≠ S y := by
  classical
  by_contra hno
  push Not at hno
  apply hind
  obtain ⟨a₀⟩ := ‹Nonempty α›
  refine ⟨fun b => if h : ∃ a, R a = b then S h.choose else S a₀, fun a => ?_⟩
  have hex : ∃ a', R a' = R a := ⟨a, rfl⟩
  simp only [dif_pos hex]
  by_cases heq : hex.choose = a
  · rw [heq]
  · exact (hno hex.choose a ⟨heq, hex.choose_spec⟩).symm

/-- **Redundant or independent, exactly.** A second record recovers some forgotten distinction iff
it is not a function of the first. -/
theorem recovers_iff_independent [Nonempty α] (R : α → β) (S : α → δ) :
    (∃ x y, Forgets R x y ∧ S x ≠ S y) ↔ ¬ ∃ f : β → δ, ∀ a, S a = f (R a) := by
  constructor
  · rintro ⟨x, y, ⟨_, hR⟩, hS⟩ ⟨f, hf⟩
    exact hS (by rw [hf x, hf y, hR])
  · exact independent_record_recovers R S

/-- **Identical collaborators are useless.** A collaborator whose record is the same as ours
recovers nothing. -/
theorem identical_collaborator_useless (R : α → β) (x y : α) :
    ¬ (Forgets R x y ∧ R x ≠ R y) := by
  rintro ⟨⟨_, h⟩, hne⟩
  exact hne h

/-- **Bisimilar collaborators work.** Two collaborators can agree on every declared observable
(here: the first bit of a two-bit history, so they are indistinguishable by what is declared) and
still have different records, one carrying the second bit. The second recovers a distinction the
first forgot. Agreement in behaviour is not redundancy; a different way to the same behaviour is
what recovers. -/
theorem bisimilar_collaborator_recovers :
    let R : Bool × Bool → Bool := Prod.fst
    let S : Bool × Bool → Bool × Bool := id
    (∀ h, (S h).1 = R h) ∧ ∃ x y, Forgets R x y ∧ S x ≠ S y := by
  refine ⟨fun _ => rfl, (false, false), (false, true), ⟨by decide, rfl⟩, by decide⟩

/-- **What is forgotten stays forgotten.** A later record computed from an earlier one
(`R' = g ∘ R`, every step after the forgetting) identifies everything the earlier record identified.
So loss is one-way: whatever a record has lost was lost at or before it, and what a present
record still carries is what survived every step since. -/
theorem forgotten_stays_forgotten (R : α → β) (g : β → δ) {x y : α} (h : R x = R y) :
    g (R x) = g (R y) := by
  rw [h]

/-- A later record never separates more than the earlier one it is computed from. -/
theorem later_forgets_of_earlier (R : α → β) (g : β → δ) {x y : α} (h : Forgets R x y) :
    Forgets (g ∘ R) x y :=
  ⟨h.1, forgotten_stays_forgotten R g h.2⟩

/-! ## 4. The record partition under the uniform measure -/

section Partition

variable [Fintype α] [Fintype β] [DecidableEq β]

/-- Number of histories the record sends to `b` (the fiber size). -/
def fiberCard (R : α → β) (b : β) : ℕ :=
  (Finset.univ.filter (fun a => R a = b)).card

/-- Probability of the record value `b` under the uniform measure on histories. -/
noncomputable def recordProb (R : α → β) (b : β) : ℝ :=
  (fiberCard R b : ℝ) / (Fintype.card α : ℝ)

/-- Shannon entropy of the record, in nats. -/
noncomputable def recordEntropy (R : α → β) : ℝ :=
  - ∑ b, recordProb R b * Real.log (recordProb R b)

/-- The forgotten complement `H(history | record)` under the uniform measure, in nats. -/
noncomputable def forgotten (R : α → β) : ℝ :=
  ∑ b, recordProb R b * Real.log (fiberCard R b)

/-- The fibers partition the histories. -/
theorem sum_fiberCard (R : α → β) : ∑ b, fiberCard R b = Fintype.card α := by
  unfold fiberCard
  rw [← Finset.card_univ]
  exact (Finset.card_eq_sum_card_fiberwise (fun x _ => Finset.mem_univ (R x))).symm

theorem sum_recordProb [Nonempty α] (R : α → β) : ∑ b, recordProb R b = 1 := by
  unfold recordProb
  rw [← Finset.sum_div]
  have hN : (Fintype.card α : ℝ) ≠ 0 := by
    have := Fintype.card_pos (α := α)
    positivity
  rw [div_eq_one_iff_eq hN]
  exact_mod_cast sum_fiberCard R

/-- **The record partition.** Under the uniform measure on a finite set of histories, the total
information `log |α|` splits exactly into the record entropy and the forgotten complement:
`H(H) = H(R_B) + L_B` ([`Entropy.md`](../Entropy.md) §3). -/
theorem record_partition [Nonempty α] (R : α → β) :
    Real.log (Fintype.card α) = recordEntropy R + forgotten R := by
  have hNpos : (0 : ℝ) < Fintype.card α := by exact_mod_cast Fintype.card_pos
  have hN : (Fintype.card α : ℝ) ≠ 0 := ne_of_gt hNpos
  have term : ∀ b, recordProb R b * Real.log (fiberCard R b)
      - recordProb R b * Real.log (recordProb R b)
      = recordProb R b * Real.log (Fintype.card α) := by
    intro b
    by_cases hb : fiberCard R b = 0
    · simp [recordProb, hb]
    · have hn : (fiberCard R b : ℝ) ≠ 0 := by exact_mod_cast hb
      unfold recordProb
      rw [Real.log_div hn hN]
      ring
  unfold recordEntropy forgotten
  rw [neg_add_eq_sub, ← Finset.sum_sub_distrib]
  simp only [term]
  rw [← Finset.sum_mul, sum_recordProb, one_mul]

theorem forgotten_nonneg (R : α → β) : 0 ≤ forgotten R := by
  unfold forgotten recordProb
  apply Finset.sum_nonneg
  intro b _
  apply mul_nonneg
  · positivity
  · exact Real.log_natCast_nonneg _

/-- **The forgotten complement is positive iff the record forgets a distinction.** -/
theorem forgotten_pos_iff_not_injective [Nonempty α] (R : α → β) :
    0 < forgotten R ↔ ¬ Injective R := by
  have hNpos : (0 : ℝ) < Fintype.card α := by exact_mod_cast Fintype.card_pos
  constructor
  · intro hpos hinj
    -- every fiber has at most one element, so every term is `p · log 0` or `p · log 1`
    have hzero : forgotten R = 0 := by
      unfold forgotten
      apply Finset.sum_eq_zero
      intro b _
      have hle : fiberCard R b ≤ 1 := by
        unfold fiberCard
        rw [Finset.card_le_one]
        intro a ha a' ha'
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at ha ha'
        exact hinj (ha.trans ha'.symm)
      interval_cases h : fiberCard R b <;> simp
    linarith
  · intro hni
    classical
    obtain ⟨x, y, hne, heq⟩ := (forgets_iff_not_injective R).mpr hni
    have h2 : 2 ≤ fiberCard R (R x) := by
      unfold fiberCard
      have hsub : ({x, y} : Finset α) ⊆ Finset.univ.filter (fun a => R a = R x) := by
        intro a ha
        simp only [Finset.mem_insert, Finset.mem_singleton] at ha
        simp only [Finset.mem_filter, Finset.mem_univ, true_and]
        rcases ha with rfl | rfl
        · rfl
        · exact heq.symm
      have hcard : ({x, y} : Finset α).card = 2 := Finset.card_pair hne
      exact hcard ▸ Finset.card_le_card hsub
    have hterm : 0 < recordProb R (R x) * Real.log (fiberCard R (R x)) := by
      apply mul_pos
      · unfold recordProb
        have : (0 : ℝ) < fiberCard R (R x) := by exact_mod_cast (by omega : 0 < fiberCard R (R x))
        positivity
      · apply Real.log_pos
        exact_mod_cast (by omega : 1 < fiberCard R (R x))
    have hle : recordProb R (R x) * Real.log (fiberCard R (R x)) ≤ forgotten R := by
      unfold forgotten
      apply Finset.single_le_sum (f := fun b => recordProb R b * Real.log (fiberCard R b))
        (fun b _ => mul_nonneg (by unfold recordProb; positivity)
          (Real.log_natCast_nonneg _)) (Finset.mem_univ _)
    linarith

/-- An injective record forgets nothing: the record entropy is the whole `log |α|`. -/
theorem record_entropy_eq_total_of_injective [Nonempty α] (R : α → β) (h : Injective R) :
    recordEntropy R = Real.log (Fintype.card α) := by
  have h0 : forgotten R = 0 :=
    le_antisymm (not_lt.mp (fun hp => (forgotten_pos_iff_not_injective R).mp hp h))
      (forgotten_nonneg R)
  rw [record_partition R, h0, add_zero]

end Partition

end QLF.RecordForgetting
