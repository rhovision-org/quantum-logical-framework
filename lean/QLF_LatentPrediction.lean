import QLF_RequisiteVariety

/-!
# QLF_LatentPrediction — what a latent predictor can predict, what it can check, what it must ask

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF.

Registry: [`Principles.md`](../Principles.md) P40 (the exactly predictable, checkable latent is the
ledger), P41 (the value of a question) and C47 (the intelligence, cooperation, inquiry reading);
write-up [`JEPA_QLF.md`](../JEPA_QLF.md). No axiom.

A joint-embedding predictive architecture (JEPA; LeCun 2022) hides part of an input and predicts the
*embedding* of the hidden part from the visible part, not the hidden part itself. Here the input is a
closed twist history `c ++ m`, `c` is the visible context, `m` the masked part, `E` the target
embedding and `P` the predictor. This is the exact, noiseless case; it is not a model of training.

* **§1 Collapse.** A constant embedding is predicted perfectly whatever the data
  (`collapse_predicts`). If any mask can follow any context, *only* a constant embedding is predicted
  exactly (`unconstrained_only_collapse`). So zero prediction error is not evidence of a world model,
  and a non-constant exact prediction needs a constraint in the world. Closure is such a constraint.
* **§2 What closure makes predictable.** `E` is exactly predictable from the context iff it depends
  on the mask only through its ledger (`latent_predictable_iff`). The ledger itself is predicted by
  negation (`ledger_predicts`). The mask is not predictable, and neither is its fold phase
  (`mask_not_predictable`, `phase_not_predictable`): the witness is `^>` against `>^`.
* **§3 What a latent can check.** A test on the two embeddings decides closure iff the embedding
  refines the ledger (`gate_iff_refines_ledger`). A collapsed one decides nothing
  (`collapsed_cannot_gate`). Predictable *and* checkable therefore holds exactly for the embeddings
  with the same classes as the ledger (`predictable_and_checkable_iff_ledger`). Passing the ledger
  test gives the whole ZFA condition, Pauli closure included (`latent_gate_sound`).
* **§4 Inquiry.** For a deterministic answer `a` the information a question is expected to give is
  `H(X) − H(X | a X)`, which equals the entropy of the answer (`inquiryValue_eq`). It is never
  negative (`inquiryValue_nonneg`), and vanishes iff the answer is already settled
  (`inquiryValue_zero_iff`). A settled question has zero prediction error, so an agent that only
  minimizes prediction error has no reason to prefer an informative one (`settled_question_least`).
* **§5 Asking together.** Another's answer never lowers the value (`joint_inquiry_ge`), and a copy of
  one's own answer adds nothing (`copied_answer_adds_nothing`). There are targets about which each
  answer alone is worth nothing and the two together a full bit (`inquiry_needs_cooperation`).

**Scope.** §1–§3 are elementary once the ledger facts of
[`QLF_ClosureInference`](QLF_ClosureInference.lean) and
[`QLF_RequisiteVariety`](QLF_RequisiteVariety.lean) are in hand; `ledger_minimal_sufficient` there is
the measure form of the same idea. §4–§5 are finite Shannon theory. The entropy of the answer is the
finite, deterministic counterpart of the state-epistemic value `h(Z | π) − C` in Arnez & Gomez-Villa
(arXiv:2607.13612, Prop. 6); no identity between the two is proved. The prior is an input.
-/

namespace QLF.LatentPrediction

open QLF QLF.Abstraction QLF.ClosureInference QLF.RequisiteVariety

/-! ## 1. Collapse -/

/-- `P` predicts the embedding `E` of the masked part exactly, on every pair the world `J` allows. -/
def Predicts {C M V : Type*} (J : C → M → Prop) (E : M → V) (P : C → V) : Prop :=
  ∀ c m, J c m → P c = E m

/-- **Collapse.** A constant embedding is predicted perfectly in every world. -/
theorem collapse_predicts {C M V : Type*} (J : C → M → Prop) (v : V) :
    Predicts J (fun _ : M => v) (fun _ : C => v) :=
  fun _ _ _ => rfl

/-- **Without a constraint only collapse is predictable.** If every mask can follow every context,
an exactly predicted embedding is constant. -/
theorem unconstrained_only_collapse {C M V : Type*} [Nonempty C] {E : M → V} {P : C → V}
    (h : Predicts (fun _ _ => True) E P) (m m' : M) : E m = E m' := by
  obtain ⟨c⟩ := ‹Nonempty C›
  rw [← h c m trivial, ← h c m' trivial]

/-! ## 2. What closure makes predictable -/

/-- The world of closed histories: `m` can complete `c`. -/
def Closes (c m : List Twist) : Prop := countBalanced (c ++ m)

/-- Every ledger class is completed from some context. -/
theorem closes_wordOf (m : List Twist) : Closes (wordOf (-netAction m)) m := by
  unfold Closes
  rw [query_answer_iff_closure, netAction_wordOf, neg_neg]

/-- **The predictable latents.** An embedding of the masked part is exactly predictable from the
context iff it depends on the mask only through the ledger. -/
theorem latent_predictable_iff {V : Type*} (E : List Twist → V) :
    (∃ P, Predicts Closes E P) ↔ ∀ m m', netAction m = netAction m' → E m = E m' := by
  constructor
  · rintro ⟨P, hP⟩ m m' h
    have h' : Closes (wordOf (-netAction m)) m' := by rw [h]; exact closes_wordOf m'
    rw [← hP _ m (closes_wordOf m), hP _ m' h']
  · intro hE
    refine ⟨fun c => E (wordOf (-netAction c)), fun c m h => hE _ _ ?_⟩
    rw [netAction_wordOf]
    exact ((query_answer_iff_closure c m).1 h).symm

/-- **The ledger is predicted by negation.** The predictor needs only the context's own ledger. -/
theorem ledger_predicts : Predicts Closes netAction (fun c => -netAction c) :=
  fun c m h => ((query_answer_iff_closure c m).1 h).symm

private theorem swap_ledger :
    netAction [Twist.up, Twist.right] = netAction [Twist.right, Twist.up] := by decide

/-- **The masked part itself is not predictable**: `^>` and `>^` complete the same contexts. -/
theorem mask_not_predictable : ¬ ∃ P, Predicts Closes (fun m => m) P := by
  rw [latent_predictable_iff]
  intro h
  exact absurd (h _ _ swap_ledger) (by decide)

/-- **The phase is not predictable.** `^>` and `>^` have one ledger and opposite folds, so the fold of
the masked part is not a function of the context. -/
theorem phase_not_predictable : ¬ ∃ P, Predicts Closes twistMatrixFold P := by
  rw [latent_predictable_iff]
  intro h
  have h0 := congrFun (congrFun (h _ _ swap_ledger) 0) 0
  simp [twistMatrixFold, Twist.toMatrix, σx, σy, Matrix.mul_apply, Fin.sum_univ_two] at h0
  have := congrArg Complex.im h0
  norm_num at this

/-! ## 3. What a latent can check -/

/-- The relation `g` on the embeddings of context and proposal holds exactly when they close. `g` is any
relation: its existence is not a decision procedure. The integer comparison of `latent_gate_sound` is the
executable instance. -/
def Gates {V : Type*} (E : List Twist → V) (g : V → V → Prop) : Prop :=
  ∀ c m, g (E c) (E m) ↔ Closes c m

/-- **A latent can check closure iff it refines the ledger.** -/
theorem gate_iff_refines_ledger {V : Type*} (E : List Twist → V) :
    (∃ g, Gates E g) ↔ ∀ m m', E m = E m' → netAction m = netAction m' := by
  constructor
  · rintro ⟨g, hg⟩ m m' h
    have h1 := (hg (wordOf (-netAction m)) m).2 (closes_wordOf m)
    rw [h] at h1
    have h2 := (query_answer_iff_closure _ _).1 ((hg _ _).1 h1)
    rw [netAction_wordOf, neg_neg] at h2
    exact h2.symm
  · intro hE
    refine ⟨fun u v => ∃ c m, E c = u ∧ E m = v ∧ Closes c m, fun c m => ⟨?_, fun h => ⟨c, m, rfl, rfl, h⟩⟩⟩
    rintro ⟨c', m', hc, hm, h⟩
    unfold Closes at *
    rw [query_answer_iff_closure] at *
    rw [← hE _ _ hc, ← hE _ _ hm, h]

/-- **A collapsed latent checks nothing.** -/
theorem collapsed_cannot_gate {V : Type*} (v : V) : ¬ ∃ g, Gates (fun _ => v) g := by
  rw [gate_iff_refines_ledger]
  intro h
  exact absurd (h [] [Twist.up] rfl) (by decide)

/-- **Predictable and checkable means the ledger.** An embedding is both exactly predictable from the
context and able to check a proposed completion iff it has exactly the ledger's classes. -/
theorem predictable_and_checkable_iff_ledger {V : Type*} (E : List Twist → V) :
    ((∃ P, Predicts Closes E P) ∧ ∃ g, Gates E g) ↔
      ∀ m m', E m = E m' ↔ netAction m = netAction m' := by
  rw [latent_predictable_iff, gate_iff_refines_ledger]
  exact ⟨fun h m m' => ⟨h.2 m m', h.1 m m'⟩, fun h => ⟨fun m m' => (h m m').2, fun m m' => (h m m').1⟩⟩

/-- **The ledger check is the whole ZFA check.** A proposal whose ledger is the negative of the
context's closes, in count balance and in Pauli closure. -/
theorem latent_gate_sound {c m : List Twist} (h : netAction m = -netAction c) :
    countBalanced (c ++ m) ∧ ∃ p : PauliScalar, twistMatrixFold (c ++ m) = pauliScalarToMatrix p :=
  have hc := (query_answer_iff_closure c m).2 h
  ⟨hc, count_balanced_pauli_closed hc⟩

/-! ## 4. Inquiry -/

section Inquiry

variable {H A B T : Type*} [Fintype H] [Fintype A] [Fintype B] [Fintype T]
  [DecidableEq A] [DecidableEq B] [DecidableEq T]

/-- The expected information a question gives: prior uncertainty less what is left after the
answer. -/
noncomputable def inquiryValue (p : H → ℝ) (a : H → A) : ℝ := entropy p - condEntropy a p

/-- **The value of a question is the entropy of its answer.** -/
theorem inquiryValue_eq {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (a : H → A) :
    inquiryValue p a = entropy (pushforward a p) := by
  unfold inquiryValue
  rw [chain_rule a p hp]
  ring

private theorem pushforward_sum (p : H → ℝ) (a : H → A) :
    ∑ b, pushforward a p b = ∑ h, p h :=
  Finset.sum_fiberwise Finset.univ a p

private theorem pushforward_le_one {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (hs : ∑ h, p h = 1) (a : H → A)
    (b : A) : pushforward a p b ≤ 1 := by
  rw [← hs, ← pushforward_sum p a]
  exact Finset.single_le_sum (fun b _ => pushforward_nonneg a hp b) (Finset.mem_univ b)

theorem inquiryValue_nonneg {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (hs : ∑ h, p h = 1) (a : H → A) :
    0 ≤ inquiryValue p a := by
  rw [inquiryValue_eq hp]
  exact Finset.sum_nonneg fun b _ =>
    Real.negMulLog_nonneg (pushforward_nonneg a hp b) (pushforward_le_one hp hs a b)

/-- **A question is worth nothing iff its answer is already settled**: every live possibility gives
the same answer. -/
theorem inquiryValue_zero_iff {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (hs : ∑ h, p h = 1) (a : H → A) :
    inquiryValue p a = 0 ↔ ∀ x y, 0 < p x → 0 < p y → a x = a y := by
  rw [inquiryValue_eq hp]
  constructor
  · intro h x y hx hy
    by_contra hne
    have hqx : 0 < pushforward a p (a x) := (pushforward_pos_iff a hp _).2 ⟨x, rfl, hx⟩
    have hqy : 0 < pushforward a p (a y) := (pushforward_pos_iff a hp _).2 ⟨y, rfl, hy⟩
    have hsum : pushforward a p (a x) + pushforward a p (a y) ≤ 1 := by
      rw [← hs, ← pushforward_sum p a, ← Finset.sum_pair hne]
      exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
        (fun b _ _ => pushforward_nonneg a hp b)
    have hpos := negMulLog_pos_of hqx (by linarith)
    have hle : Real.negMulLog (pushforward a p (a x)) ≤ entropy (pushforward a p) :=
      Finset.single_le_sum (f := fun b => Real.negMulLog (pushforward a p b))
        (fun b _ => Real.negMulLog_nonneg (pushforward_nonneg a hp b)
          (pushforward_le_one hp hs a b)) (Finset.mem_univ (a x))
    linarith
  · intro h
    unfold entropy
    apply Finset.sum_eq_zero
    intro b _
    rcases eq_or_lt_of_le (pushforward_nonneg a hp b) with h0 | hpos
    · rw [← h0, Real.negMulLog_zero]
    · obtain ⟨x, hx, hpx⟩ := (pushforward_pos_iff a hp b).1 hpos
      have : pushforward a p b = 1 := by
        rw [← hs]
        unfold pushforward
        apply Finset.sum_subset (Finset.subset_univ _)
        intro y _ hy
        rcases eq_or_lt_of_le (hp y) with h0 | hpy
        · exact h0.symm
        · exact absurd (Finset.mem_filter.2 ⟨Finset.mem_univ y, (h y x hpy hpx).trans hx⟩) hy
      rw [this, Real.negMulLog_one]

/-- **Prediction error alone does not ask.** A question whose answer is settled is predicted without
error, and no question is worth less. -/
theorem settled_question_least {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (hs : ∑ h, p h = 1)
    {a : H → A} {v : A} (ha : ∀ x, 0 < p x → a x = v) (b : H → B) :
    Predicts (fun (_ : Unit) x => 0 < p x) a (fun _ => v) ∧ inquiryValue p a ≤ inquiryValue p b := by
  refine ⟨fun _ x hx => (ha x hx).symm, ?_⟩
  rw [(inquiryValue_zero_iff hp hs a).2 fun x y hx hy => (ha x hx).trans (ha y hy).symm]
  exact inquiryValue_nonneg hp hs b

/-! ## 5. Asking together -/

/-- **Another's answer never lowers the value.** -/
theorem joint_inquiry_ge {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (a : H → A) (b : H → B) :
    inquiryValue p a ≤ inquiryValue p (fun x => (a x, b x)) := by
  rw [inquiryValue_eq hp, inquiryValue_eq hp]
  have := predictive_loss_nonneg a b hp
  unfold predictiveLoss at this
  linarith

/-- **A copy adds nothing.** An answer computed from mine tells us no more than mine. -/
theorem copied_answer_adds_nothing {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (a : H → A) (f : A → B) :
    inquiryValue p (fun x => (a x, f (a x))) = inquiryValue p a := by
  rw [inquiryValue_eq hp, inquiryValue_eq hp]
  have hinj : Function.Injective fun u : A => (u, f u) := fun _ _ h => congrArg Prod.fst h
  rw [← entropy_pushforward_injective hinj (pushforward a p), pushforward_comp]
  rfl

/-- What an answer `a` tells about a target `t`: `H(t) − H(t | a)`. -/
noncomputable def worthAbout (p : H → ℝ) (t : H → T) (a : H → A) : ℝ :=
  entropy (pushforward t p) - predictiveLoss a t p

end Inquiry

/-- Two equally likely bits. -/
noncomputable def twoBits : Bool × Bool → ℝ := fun _ => 1 / 4

/-- **Inquiry needs cooperation.** About the parity of two bits, either bit alone is worth nothing;
both together are worth exactly `log 2`. -/
theorem inquiry_needs_cooperation :
    worthAbout twoBits (fun x => xor x.1 x.2) Prod.fst = 0 ∧
      worthAbout twoBits (fun x => xor x.1 x.2) Prod.snd = 0 ∧
      worthAbout twoBits (fun x => xor x.1 x.2) id = Real.log 2 := by
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
  have hh : Real.log (1 / 2) = -Real.log 2 := by rw [one_div, Real.log_inv]
  have hq : Real.log (1 / 4) = -(2 * Real.log 2) := by rw [one_div, Real.log_inv, h4]
  refine ⟨?_, ?_, ?_⟩ <;>
  · simp only [worthAbout, predictiveLoss, entropy, pushforward, twoBits, Real.negMulLog,
      Finset.sum_filter, Fintype.sum_prod_type, Fintype.sum_bool]
    norm_num
    rw [hh]
    try rw [hq]
    ring

end QLF.LatentPrediction
