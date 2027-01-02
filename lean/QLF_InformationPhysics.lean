import QLF_ViableSystem
import QLF_ClosureRenewal
import QLF_VacuumCorrelation
import QLF_KraftMeasure

/-!
# QLF_InformationPhysics — the channel from a history to its future, derived from closure

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF.

Registry: [`Principles.md`](../Principles.md) P58 (the closure channel) and C52 (information theory
is information physics); ladder rung 4a ([`Principle_Ladder.md`](../Principle_Ladder.md)); write-up
[`Information_Physics.md`](../Information_Physics.md) §0b. No axiom.

Shannon's theory takes the channel as given. Here it is computed. The input is a history `h`. What a
later part of the same strand can register of `h` is its **response**: for every continuation `c`,
whether `h ++ c` closes and what it folds to. Nothing else enters.

* **§1 The channel.** Two histories have the same response iff they have the same ledger and the same
  fold (`response_eq_iff`), and at a fixed ledger there are at most two responses, opposite in sign
  (`same_ledger_fold`).
* **§2 Its information.** `channelInfo e p` is the Shannon entropy of the response when history `e x`
  occurs with probability `p x`. The channel is deterministic, so this is the mutual information
  between the history and the response. It is at least the ledger's entropy and at most one bit more
  (`ledger_le_channel`, `channel_le_ledger_add_bit`).
* **§3 After closure.** The ledger is zero, so at most one bit gets through
  (`closed_channel_le_one_bit`), and one bit is attained at a fixed inventory: the capacity of the
  closed channel is exactly `log 2` (`closed_channel_capacity`). Closures in series on one strand
  still carry at most one bit (`series_still_one_bit`). Of `N` equally likely closed ways at least
  `log N − log 2` is forgotten (`closure_forgets_ways`), and nothing is forgotten iff no two live
  ways share a response (`lossless_iff`).
* **§4 Exceptions.** An open strand carries more: one twist carries three bits
  (`open_twist_three_bits`). A closure need not carry any information: all eight two-twist closures
  have one response (`two_twist_closures_carry_nothing`). A bit need not involve an entangled pair:
  two gauge-only closures carry one (`gauge_bit`). A bit of pure order does need two twists that do
  not commute (`order_bit_needs_noncommuting`). Counting the ways does not fix the information; a
  measure is needed (`information_needs_measure`).

**Scope.** One strand, continuations appended after the history, unlimited capacity, noiseless. A
listener of finite capacity, or one that interleaves with the history, can register depth and order
that this response does not contain. `p` is an input. No energy, temperature or Born weight appears.
-/

namespace QLF.InformationPhysics

open QLF QLF.Abstraction QLF.ClosureInference QLF.RequisiteVariety QLF.ViableSystem
open QLF.ClosureRenewal QLF.EdgeSign

/-! ## 1. The channel -/

/-- What a history does to its future: for every continuation, whether the whole closes and what it
    folds to. -/
noncomputable def response (h : List Twist) : List Twist → Prop × M :=
  fun c => (countBalanced (h ++ c), twistMatrixFold (h ++ c))

/-- **The channel is the ledger and the fold.** Two histories are told apart by some continuation iff
    they differ in ledger or in fold. -/
theorem response_eq_iff (h h' : List Twist) :
    response h = response h' ↔
      netAction h = netAction h' ∧ twistMatrixFold h = twistMatrixFold h' := by
  constructor
  · intro heq
    have hnil := congrArg Prod.snd (congrFun heq [])
    have hw := congrArg Prod.fst (congrFun heq (wordOf (-netAction h)))
    simp only [response, List.append_nil] at hnil hw
    have hb : countBalanced (h' ++ wordOf (-netAction h)) := hw ▸ ledger_regulator_closes h
    rw [query_answer_iff_closure, netAction_wordOf, neg_inj] at hb
    exact ⟨hb, hnil⟩
  · rintro ⟨hn, hf⟩
    funext c
    refine Prod.ext (propext ?_) ?_
    · change countBalanced (h ++ c) ↔ countBalanced (h' ++ c)
      rw [regulation_iff_closure, regulation_iff_closure, hn]
    · change twistMatrixFold (h ++ c) = twistMatrixFold (h' ++ c)
      rw [fold_append, fold_append, hf]

private lemma unsign {A X : M} {s : ℤ} (hs : s = 1 ∨ s = -1)
    (h : A * X = ((s : ℤ) : ℂ) • (1 : M)) : A * X = 1 ∨ (-A) * X = 1 := by
  rcases hs with rfl | rfl
  · left; rw [h]; simp
  · right; rw [neg_mul, h]; simp

private lemma left_inv_unique {A B X : M} (hA : A * X = 1) (hB : B * X = 1) : B = A := by
  have hA' : X * A = 1 := mul_eq_one_comm.1 hA
  calc B = B * (X * A) := by rw [hA', mul_one]
    _ = (B * X) * A := by rw [mul_assoc]
    _ = A := by rw [hB, one_mul]

/-- **One sign beyond the ledger.** Histories with the same ledger have equal or opposite folds. -/
theorem same_ledger_fold {h h' : List Twist} (hn : netAction h = netAction h') :
    twistMatrixFold h' = twistMatrixFold h ∨ twistMatrixFold h' = -twistMatrixFold h := by
  have hb := ledger_regulator_closes h
  have hb' : countBalanced (h' ++ wordOf (-netAction h)) := hn ▸ ledger_regulator_closes h'
  have e := fold_eq_connectionPhase hb
  have e' := fold_eq_connectionPhase hb'
  rw [fold_append] at e e'
  rcases unsign (connectionPhase_sign _) e with h1 | h1 <;>
    rcases unsign (connectionPhase_sign _) e' with h2 | h2
  · exact Or.inl (left_inv_unique h1 h2)
  · exact Or.inr (by rw [← left_inv_unique h1 h2, neg_neg])
  · exact Or.inr (left_inv_unique h1 h2)
  · exact Or.inl (neg_injective (left_inv_unique h1 h2))

/-! ## 2. Information of a finite ensemble -/

section Entropy

variable {H R : Type*}

/-- The entropy of `n` outcomes is at most `log n` (Gibbs). -/
theorem sum_negMulLog_le_log_card (S : Finset H) (r : H → ℝ) (hr : ∀ a ∈ S, 0 ≤ r a)
    (h1 : ∑ a ∈ S, r a = 1) : ∑ a ∈ S, Real.negMulLog (r a) ≤ Real.log S.card := by
  have hne : S.Nonempty := by
    rcases S.eq_empty_or_nonempty with h | h
    · subst h; simp at h1
    · exact h
  have hn : (0 : ℝ) < S.card := by exact_mod_cast hne.card_pos
  have hterm : ∀ a ∈ S, Real.negMulLog (r a) ≤
      r a * Real.log S.card + ((S.card : ℝ)⁻¹ - r a) := by
    intro a ha
    rcases eq_or_lt_of_le (hr a ha) with h0 | hpos
    · rw [← h0]; simp
    · have hl := Real.log_le_sub_one_of_pos (inv_pos.2 (mul_pos hn hpos))
      rw [Real.log_inv, Real.log_mul hn.ne' hpos.ne'] at hl
      have := mul_le_mul_of_nonneg_left hl hpos.le
      have hx : r a * ((S.card * r a)⁻¹ - 1) = (S.card : ℝ)⁻¹ - r a := by
        field_simp
      rw [hx] at this
      unfold Real.negMulLog
      linarith
  calc ∑ a ∈ S, Real.negMulLog (r a)
      ≤ ∑ a ∈ S, (r a * Real.log S.card + ((S.card : ℝ)⁻¹ - r a)) := Finset.sum_le_sum hterm
    _ = Real.log S.card := by
      rw [Finset.sum_add_distrib, ← Finset.sum_mul, h1, Finset.sum_sub_distrib, h1,
        Finset.sum_const, nsmul_eq_mul, mul_inv_cancel₀ hn.ne']
      ring

variable [Fintype H] [Fintype R] [DecidableEq R]

theorem sum_pushforward (D : H → R) (p : H → ℝ) : ∑ b, pushforward D p b = ∑ h, p h :=
  Finset.sum_fiberwise Finset.univ D p

/-- If a record merges at most `k` histories into each value, it forgets at most `log k`. -/
theorem condEntropy_le_log (D : H → R) {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (h1 : ∑ h, p h = 1)
    {k : ℕ} (hk : ∀ b, (Finset.univ.filter (fun h => D h = b)).card ≤ k) :
    condEntropy D p ≤ Real.log k := by
  unfold condEntropy
  calc _ ≤ ∑ b, pushforward D p b * Real.log k := by
        refine Finset.sum_le_sum fun b _ => ?_
        rcases eq_or_lt_of_le (pushforward_nonneg D hp b) with h0 | hpos
        · rw [← h0]; simp
        · refine mul_le_mul_of_nonneg_left ?_ hpos.le
          have hs : ∑ h ∈ Finset.univ.filter (fun h => D h = b), p h / pushforward D p b = 1 := by
            rw [← Finset.sum_div]; exact div_self hpos.ne'
          refine (sum_negMulLog_le_log_card _ _ (fun a _ => div_nonneg (hp a) hpos.le) hs).trans ?_
          have hc : 0 < (Finset.univ.filter (fun h => D h = b)).card := by
            rw [Finset.card_pos]
            by_contra hemp
            rw [Finset.not_nonempty_iff_eq_empty] at hemp
            rw [hemp] at hs; simp at hs
          exact Real.log_le_log (by exact_mod_cast hc) (by exact_mod_cast hk b)
    _ = Real.log k := by rw [← Finset.sum_mul, sum_pushforward, h1, one_mul]

/-- A record that never varies carries no information. -/
theorem entropy_of_constant (D : H → R) {p : H → ℝ} (h1 : ∑ h, p h = 1)
    (hc : ∀ x y, D x = D y) : entropy (pushforward D p) = 0 := by
  unfold entropy
  refine Finset.sum_eq_zero fun b _ => ?_
  by_cases hb : ∃ x, D x = b
  · obtain ⟨x, rfl⟩ := hb
    have : pushforward D p (D x) = 1 := by
      unfold pushforward
      rw [Finset.filter_true_of_mem (fun y _ => hc y x), h1]
    rw [this, Real.negMulLog_one]
  · have : pushforward D p b = 0 := by
      unfold pushforward
      rw [Finset.filter_false_of_mem (fun y _ hy => hb ⟨y, hy⟩), Finset.sum_empty]
    rw [this, Real.negMulLog_zero]

omit [Fintype R] [DecidableEq R] in
theorem entropy_uniform [Nonempty H] :
    entropy (fun _ : H => (Fintype.card H : ℝ)⁻¹) = Real.log (Fintype.card H) := by
  have hc : (Fintype.card H : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp [entropy, Real.negMulLog, hc]

end Entropy

section Channel

open Classical

variable {H R : Type*} [Fintype H]

noncomputable instance (D : H → R) : Fintype (AbstractionSpace D) := Fintype.ofFinite _

/-- Entropy, in nats, of the response to history `e x` drawn with probability `p x`. The channel is
    deterministic, so this is the mutual information between the history and its response. -/
noncomputable def channelInfo (e : H → List Twist) (p : H → ℝ) : ℝ :=
  entropy (pushforward (abstract fun x => response (e x)) p)

/-- Entropy of the ledger of the same ensemble. -/
noncomputable def ledgerInfo (e : H → List Twist) (p : H → ℝ) : ℝ :=
  entropy (pushforward (abstract fun x => netAction (e x)) p)

/-- The response determines the ledger. -/
noncomputable def toLedger (e : H → List Twist) :
    AbstractionSpace (fun x => response (e x)) → AbstractionSpace (fun x => netAction (e x)) :=
  Quotient.lift (abstract fun x => netAction (e x)) fun x y hxy =>
    (abstraction_iff _ x y).2 ((response_eq_iff (e x) (e y)).1 hxy).1

private lemma toLedger_split (e : H → List Twist) {p : H → ℝ} (hp : ∀ x, 0 ≤ p x) :
    channelInfo e p = ledgerInfo e p +
      condEntropy (toLedger e) (pushforward (abstract fun x => response (e x)) p) := by
  unfold channelInfo ledgerInfo
  rw [chain_rule (toLedger e) _ (pushforward_nonneg _ hp), pushforward_comp]
  rfl

private lemma toLedger_fiber (e : H → List Twist) (b) :
    (Finset.univ.filter (fun a => toLedger e a = b)).card ≤ 2 := by
  by_contra hlt
  rw [not_le, Finset.two_lt_card] at hlt
  obtain ⟨a₁, h₁, a₂, h₂, a₃, h₃, h12, h13, h23⟩ := hlt
  obtain ⟨x, rfl⟩ := abstract_surjective _ a₁
  obtain ⟨y, rfl⟩ := abstract_surjective _ a₂
  obtain ⟨z, rfl⟩ := abstract_surjective _ a₃
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at h₁ h₂ h₃
  have hxy : netAction (e x) = netAction (e y) := (abstraction_iff _ x y).1 (h₁.trans h₂.symm)
  have hxz : netAction (e x) = netAction (e z) := (abstraction_iff _ x z).1 (h₁.trans h₃.symm)
  have key : ∀ u v, netAction (e u) = netAction (e v) →
      twistMatrixFold (e u) = twistMatrixFold (e v) →
      abstract (fun x => response (e x)) u = abstract (fun x => response (e x)) v :=
    fun u v hn hf => (abstraction_iff _ u v).2 ((response_eq_iff _ _).2 ⟨hn, hf⟩)
  rcases same_ledger_fold hxy with hy | hy
  · exact h12 (key x y hxy hy.symm)
  · rcases same_ledger_fold hxz with hz | hz
    · exact h13 (key x z hxz hz.symm)
    · exact h23 (key y z (hxy.symm.trans hxz) (hy.trans hz.symm))

/-- The channel carries the whole ledger. -/
theorem ledger_le_channel (e : H → List Twist) {p : H → ℝ} (hp : ∀ x, 0 ≤ p x) :
    ledgerInfo e p ≤ channelInfo e p := by
  rw [toLedger_split e hp]
  linarith [condEntropy_nonneg (toLedger e) _
    (pushforward_nonneg (abstract fun x => response (e x)) hp)]

/-- **Ledger plus one bit.** Whatever the ensemble of histories, a future learns their ledger and at
    most one bit more. -/
theorem channel_le_ledger_add_bit (e : H → List Twist) {p : H → ℝ} (hp : ∀ x, 0 ≤ p x)
    (h1 : ∑ x, p x = 1) : channelInfo e p ≤ ledgerInfo e p + Real.log 2 := by
  rw [toLedger_split e hp]
  have := condEntropy_le_log (toLedger e)
    (pushforward_nonneg (abstract fun x => response (e x)) hp)
    ((sum_pushforward _ p).trans h1) (k := 2) (toLedger_fiber e)
  push_cast at this
  linarith

theorem channelInfo_of_injective (e : H → List Twist) (p : H → ℝ)
    (h : ∀ x y, response (e x) = response (e y) → x = y) : channelInfo e p = entropy p :=
  entropy_pushforward_injective ((abstract_injective_iff _).2 fun x y => h x y) p

theorem channelInfo_of_constant (e : H → List Twist) {p : H → ℝ} (h1 : ∑ x, p x = 1)
    (h : ∀ x y, response (e x) = response (e y)) : channelInfo e p = 0 :=
  entropy_of_constant _ h1 fun x y => (abstraction_iff _ x y).2 (h x y)

/-! ## 3. After closure -/

/-- **A closure passes at most one bit forward.** -/
theorem closed_channel_le_one_bit (e : H → List Twist) (hc : ∀ x, countBalanced (e x))
    {p : H → ℝ} (hp : ∀ x, 0 ≤ p x) (h1 : ∑ x, p x = 1) : channelInfo e p ≤ Real.log 2 := by
  have h0 : ledgerInfo e p = 0 := entropy_of_constant _ h1 fun x y =>
    (abstraction_iff _ x y).2 (((closes_iff _).1 (hc x)).trans ((closes_iff _).1 (hc y)).symm)
  have := channel_le_ledger_add_bit e hp h1
  rwa [h0, zero_add] at this

/-- **Closures in series still pass one bit.** However many closures follow one another on one
    strand, a later part of the strand registers at most one bit of all of them. -/
theorem series_still_one_bit (e : H → List (List Twist)) (hc : ∀ x, ∀ w ∈ e x, countBalanced w)
    {p : H → ℝ} (hp : ∀ x, 0 ≤ p x) (h1 : ∑ x, p x = 1) :
    channelInfo (fun x => (e x).flatten) p ≤ Real.log 2 := by
  refine closed_channel_le_one_bit _ (fun x => ?_) hp h1
  rw [closes_iff, netAction_flatten]
  refine List.sum_eq_zero fun v hv => ?_
  obtain ⟨w, hw, rfl⟩ := List.mem_map.1 hv
  exact (closes_iff w).1 (hc x w hw)

/-- **What closure forgets is the count of ways.** Of `N` equally likely closed ways, at least
    `log N − log 2` nats never reach the future. -/
theorem closure_forgets_ways [Nonempty H] (e : H → List Twist) (hc : ∀ x, countBalanced (e x)) :
    Real.log (Fintype.card H) - Real.log 2 ≤
      condEntropy (abstract fun x => response (e x)) (fun _ => (Fintype.card H : ℝ)⁻¹) := by
  have hp : ∀ _ : H, (0 : ℝ) ≤ (Fintype.card H : ℝ)⁻¹ := fun _ => by positivity
  have h1 : ∑ _ : H, (Fintype.card H : ℝ)⁻¹ = 1 := by simp
  have hle := closed_channel_le_one_bit e hc hp h1
  have hcr := chain_rule (abstract fun x => response (e x)) _ hp
  rw [entropy_uniform] at hcr
  unfold channelInfo at hle
  linarith

/-- **Nothing is forgotten iff no two live histories share a response.** -/
theorem lossless_iff (e : H → List Twist) {p : H → ℝ} (hp : ∀ x, 0 ≤ p x) :
    condEntropy (abstract fun x => response (e x)) p = 0 ↔
      ∀ x y, 0 < p x → 0 < p y → response (e x) = response (e y) → x = y := by
  rw [condEntropy_eq_zero_iff _ hp]
  simp only [abstraction_iff]

end Channel

/-! ## 4. Attained, and the exceptions -/

private lemma one_ne_neg_one : (1 : M) ≠ -1 := by
  intro h
  have := congrFun (congrFun h 0) 0
  norm_num [Matrix.one_apply] at this

private lemma two_signs_bit {a b : List Twist} (ha : twistMatrixFold a = 1)
    (hb : twistMatrixFold b = -1) : ∀ x y : Fin 2,
      response (![a, b] x) = response (![a, b] y) → x = y := by
  have hne : response a ≠ response b := fun h => one_ne_neg_one (by
    have := ((response_eq_iff _ _).1 h).2
    rwa [ha, hb] at this)
  intro x y hxy
  fin_cases x <;> fin_cases y
  · rfl
  · exact absurd hxy hne
  · exact absurd hxy.symm hne
  · rfl

private lemma entropy_fair : entropy (fun _ : Fin 2 => (1 / 2 : ℝ)) = Real.log 2 := by
  have := entropy_uniform (H := Fin 2)
  simpa using this

/-- One inventory, two orders, one full bit: `^v><` against `^>v<`. -/
theorem same_inventory_bit :
    channelInfo ![VacuumCorrelation.independent, VacuumCorrelation.interleaved]
      (fun _ => 1 / 2) = Real.log 2 := by
  obtain ⟨-, -, -, -, -, -, -, h1, h2⟩ := VacuumCorrelation.same_inventory_opposite_phase
  rw [channelInfo_of_injective _ _ (two_signs_bit h1 h2), entropy_fair]

/-- **The capacity of the closed channel is exactly one bit.** -/
theorem closed_channel_capacity :
    IsGreatest {I : ℝ | ∃ (n : ℕ) (e : Fin n → List Twist) (p : Fin n → ℝ),
      (∀ x, countBalanced (e x)) ∧ (∀ x, 0 ≤ p x) ∧ ∑ x, p x = 1 ∧ I = channelInfo e p}
      (Real.log 2) := by
  obtain ⟨-, hb1, hb2, -⟩ := VacuumCorrelation.same_inventory_opposite_phase
  refine ⟨⟨2, _, _, ?_, fun _ => by norm_num, by norm_num, same_inventory_bit.symm⟩, ?_⟩
  · intro x; fin_cases x
    · exact hb1
    · exact hb2
  · rintro I ⟨n, e, p, hc, hp, h1, rfl⟩
    exact closed_channel_le_one_bit e hc hp h1

/-- **An open strand carries more.** One twist, all eight equally likely, passes three bits. -/
theorem open_twist_three_bits :
    channelInfo (fun t : Twist => [t]) (fun _ => (Fintype.card Twist : ℝ)⁻¹) =
      3 * Real.log 2 := by
  have hinj : ∀ t u : Twist, netAction [t] = netAction [u] → t = u := by decide
  rw [channelInfo_of_injective _ _ fun t u h => hinj t u ((response_eq_iff _ _).1 h).1]
  have : Nonempty Twist := ⟨Twist.up⟩
  rw [entropy_uniform]
  have h8 : Fintype.card Twist = 8 := by decide
  rw [h8, show ((8 : ℕ) : ℝ) = 2 ^ 3 by norm_num, Real.log_pow]
  norm_num

/-- **A closure need not inform.** The eight two-twist closures have one response, so which of them
    happened is lost entirely. -/
theorem two_twist_closures_carry_nothing {p : Twist → ℝ} (h1 : ∑ t, p t = 1) :
    channelInfo (fun t : Twist => [t, t.conj]) p = 0 := by
  have hf : ∀ t : Twist, twistMatrixFold [t, t.conj] = -1 := by
    intro t
    cases t <;> exact VacuumCorrelation.fold_of_nfFold (p := PauliScalar.negOne) (by decide)
  have hn : ∀ t : Twist, netAction [t, t.conj] = 0 := by decide
  exact channelInfo_of_constant _ h1 fun t u =>
    (response_eq_iff _ _).2 ⟨(hn t).trans (hn u).symm, (hf t).trans (hf u).symm⟩

/-- **A bit without an entangled pair.** `+−+−` and `+−` use gauge twists only, whose pair is a
    product (`EntanglementPrimacy.stronglyEntangled_iff_spatial`), and still carry one bit. -/
theorem gauge_bit :
    channelInfo ![[Twist.plus, Twist.minus, Twist.plus, Twist.minus], [Twist.plus, Twist.minus]]
      (fun _ => 1 / 2) = Real.log 2 := by
  rw [channelInfo_of_injective _ _ (two_signs_bit
    (VacuumCorrelation.fold_of_nfFold (p := PauliScalar.one) (by decide))
    (VacuumCorrelation.fold_of_nfFold (p := PauliScalar.negOne) (by decide))), entropy_fair]

private lemma fold_eq_prod (h : List Twist) :
    twistMatrixFold h = (h.map Twist.toMatrix).prod := by
  induction h with
  | nil => rfl
  | cons t r ih =>
    rw [List.map_cons, List.prod_cons, ← ih]; rfl

/-- **A bit of pure order needs two twists that do not commute.** If rearranging a history changes
    its fold, the history holds a non-commuting pair. -/
theorem order_bit_needs_noncommuting {h h' : List Twist} (hp : h.Perm h')
    (hne : twistMatrixFold h ≠ twistMatrixFold h') :
    ∃ t ∈ h, ∃ u ∈ h, ¬ Commute t.toMatrix u.toMatrix := by
  by_contra hcon
  push Not at hcon
  refine hne ?_
  rw [fold_eq_prod, fold_eq_prod]
  refine (hp.map _).prod_eq' ?_
  refine List.Pairwise.map _ (fun _ _ h => h) (List.pairwise_of_forall_mem_list ?_)
  exact fun t ht u hu => hcon t ht u hu

/-- **Counting ways does not fix the information.** The same two closures pass one bit when equally
    likely and none when one is certain: the measure is a separate input. -/
theorem information_needs_measure :
    ∃ (e : Fin 2 → List Twist) (p q : Fin 2 → ℝ), (∀ x, countBalanced (e x)) ∧
      (∀ x, 0 ≤ p x) ∧ ∑ x, p x = 1 ∧ (∀ x, 0 ≤ q x) ∧ ∑ x, q x = 1 ∧
      channelInfo e p = Real.log 2 ∧ channelInfo e q = 0 := by
  obtain ⟨-, hb1, hb2, -, -, -, -, h1, h2⟩ := VacuumCorrelation.same_inventory_opposite_phase
  refine ⟨![VacuumCorrelation.independent, VacuumCorrelation.interleaved], fun _ => 1 / 2, ![1, 0],
    ?_, fun _ => by norm_num, by norm_num, ?_, by simp, same_inventory_bit, ?_⟩
  · intro x; fin_cases x
    · exact hb1
    · exact hb2
  · intro x; fin_cases x <;> simp
  · rw [channelInfo_of_injective _ _ (two_signs_bit h1 h2)]
    simp [entropy]

end QLF.InformationPhysics
