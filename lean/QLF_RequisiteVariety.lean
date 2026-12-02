import QLF_ClosureInference

/-!
# QLF_RequisiteVariety — only variety absorbs variety; the ledger is the variety that counts

Registry: [`Principles.md`](../Principles.md) P27 (requisite variety), P28 (sufficient
abstraction), P29 (interrogation bound); ladder rungs 4, 8 and 9
([`Principle_Ladder.md`](../Principle_Ladder.md)); write-up
[`Requisite_Variety.md`](../Requisite_Variety.md). No axiom.

Ashby (1956, *An Introduction to Cybernetics*, ch. 11) states the law of requisite variety: a
regulator can hold the outcome to a set no smaller than the variety of disturbances divided by the
variety of its responses, `|O| ≥ |D| / |R|`. The counting argument is Ashby's; what this module adds
is the closure reading. A disturbance is a twist history `d`; a response is a history `r`; the
regulation succeeds when `d ++ r` closes, which by `query_answer_iff_closure` is `A(r) = −A(d)`:
equal and opposite action, nothing else.

* **§1 Ashby's law, finite form.** If the outcome together with the response determines a variety
  `κ`, then `|κ(D)| ≤ |outcomes| · |responses|` (`variety_bound`); with `κ = id` and each response
  separating disturbances, this is Ashby's `|D| ≤ |O| · |R|` (`ashby_law`), and perfect regulation
  (one outcome) needs `|R| ≥ |D|` (`perfect_regulation_needs_variety`).
* **§2 On closures.** The residual `A(d) + A(r)` and the response determine the ledger `A(d)`, so
  `|ledgers| ≤ |residuals| · |responses|` with no hypothesis at all (`ashby_on_closures`); a
  regulator that closes every disturbance needs at least as many responses as there are ledgers
  (`requisite_variety_from_balance`), and one with exactly that many exists
  (`requisite_variety_tight`). The variety that counts is the **ledger** variety, not the
  disturbance variety: two different disturbances with one ledger take one response
  (`one_response_absorbs_two_disturbances`, the P26 abstraction). Eight primitives regulate every
  ledger by composition, paid for in length: a response is at least as long as the ℓ¹ norm of the
  ledger it absorbs (`response_length_ge`).
* **§3 Sufficient abstraction (information bottleneck, deterministic form).** For a record `D` and a
  predicted observable `O`, the predictive loss `H(D,O) − H(D)` is non-negative
  (`predictive_loss_nonneg`, the data-processing inequality for a deterministic record) and vanishes
  exactly when `O` descends through `D` on the support
  (`abstraction_preserves_predictive_information_iff`). So a record can forget most of a history and
  keep all of what predicts `O`. The signed ledger is such a record for closure: it predicts every
  closure query losslessly (`ledger_sufficient_for_closure`), and on a fully supported family a
  record does so for every query iff it refines the ledger (`ledger_minimal_sufficient`): the ledger
  is the **minimal sufficient statistic** of closure. Without full support only refinement on the
  positive-mass histories follows.
* **§4 Interrogation.** Phase-blind closure queries tell two histories apart exactly when their
  ledgers differ (`closure_queries_see_exactly_ledger`). An adaptive inquiry of depth `k` with
  yes/no answers separates at most `2^k` classes (`inquiry_bound`), so identifying `N` models needs
  depth at least `log₂ N` (`identification_needs_depth`): the variety of answers must match the
  variety of models, Ashby's law read backwards.

**Exceptions and scope.** Words here are unrestricted: the runtime successor rule of
`QLF_Agency` (no twist followed by its conjugate) is not enforced, so `v` absorbs `^` although `^v`
violates that rule. The law counts ledgers, so different disturbances with the same ledger do
not demand variety (§2). Regulation here is count balance; a goal that includes the Pauli phase is
a stronger demand not treated here (P24: the same inventory can fold to opposite phases). Variety of
*primitive* operations can stay at eight because composition supplies the rest, at a cost in length
(§2). §3 is deterministic: the stochastic information bottleneck (`max I(T;Y) − β I(T;X)`) is not
formalized. Phase-sensitive queries see more than the ledger (`phase_is_needed`,
[`QLF_ObservationalEquivalence`](QLF_ObservationalEquivalence.lean)). Readings — that diversity is
necessary for intelligence, that science is the universe interrogating itself — are readings, not
theorems.
-/

namespace QLF.RequisiteVariety

open QLF QLF.ClosureInference QLF.Abstraction

-- ============================================================================
-- §1  Ashby's law, finite form
-- ============================================================================

section Ashby

variable {Δ O R V : Type*} [DecidableEq O] [DecidableEq R] [DecidableEq V]

/-- **The variety bound.** If the outcome and the response together determine `κ`, then the variety
    of `κ` over the disturbances is at most the variety of outcomes times the variety of responses. -/
theorem variety_bound (D : Finset Δ) (κ : Δ → V) (out : Δ → O) (ρ : Δ → R)
    (ψ : O → R → V) (h : ∀ d ∈ D, ψ (out d) (ρ d) = κ d) :
    (D.image κ).card ≤ (D.image out).card * (D.image ρ).card := by
  have h1 : D.image κ = (D.image (fun d => (out d, ρ d))).image (fun p => ψ p.1 p.2) := by
    rw [Finset.image_image]
    exact Finset.image_congr (fun d hd => (h d hd).symm)
  rw [h1, ← Finset.card_product]
  refine le_trans Finset.card_image_le (Finset.card_le_card ?_)
  intro p hp
  obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 hp
  exact Finset.mem_product.2 ⟨Finset.mem_image_of_mem _ hd, Finset.mem_image_of_mem _ hd⟩

/-- **Ashby's law of requisite variety** (finite form, `|D| ≤ |O| · |R|`). The outcome is produced
    by the disturbance and the response, and for each fixed response different disturbances give
    different outcomes. Then the outcome variety times the response variety bounds the disturbance
    variety, whatever the policy `ρ`. -/
theorem ashby_law [DecidableEq Δ] (D : Finset Δ) (φ : Δ → R → O) (ρ : Δ → R)
    (hinj : ∀ r, ∀ d ∈ D, ∀ d' ∈ D, φ d r = φ d' r → d = d') :
    D.card ≤ (D.image (fun d => φ d (ρ d))).card * (D.image ρ).card := by
  have hcard : D.card = (D.image (fun d => (φ d (ρ d), ρ d))).card := by
    refine (Finset.card_image_of_injOn ?_).symm
    intro d hd d' hd' heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨h1, h2⟩ := heq
    exact hinj (ρ d) d hd d' hd' (by rw [h1, h2])
  rw [hcard, ← Finset.card_product]
  refine Finset.card_le_card ?_
  intro p hp
  obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 hp
  exact Finset.mem_product.2 ⟨Finset.mem_image_of_mem _ hd, Finset.mem_image_of_mem _ hd⟩

/-- **Perfect regulation needs as much variety as the disturbances.** If the regulator holds every
    disturbance to one goal, it uses at least `|D|` distinct responses. -/
theorem perfect_regulation_needs_variety [DecidableEq Δ] (D : Finset Δ) (φ : Δ → R → O)
    (ρ : Δ → R) (goal : O)
    (hinj : ∀ r, ∀ d ∈ D, ∀ d' ∈ D, φ d r = φ d' r → d = d')
    (hgoal : ∀ d ∈ D, φ d (ρ d) = goal) :
    D.card ≤ (D.image ρ).card := by
  have h := ashby_law D φ ρ hinj
  have h1 : (D.image (fun d => φ d (ρ d))).card ≤ 1 := by
    refine Finset.card_le_one.2 ?_
    intro a ha b hb
    obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨d', hd', rfl⟩ := Finset.mem_image.1 hb
    rw [hgoal d hd, hgoal d' hd']
  calc D.card ≤ (D.image (fun d => φ d (ρ d))).card * (D.image ρ).card := h
    _ ≤ 1 * (D.image ρ).card := Nat.mul_le_mul_right _ h1
    _ = (D.image ρ).card := one_mul _

end Ashby

-- ============================================================================
-- §2  Requisite variety from balance
-- ============================================================================

section Closures

instance decCountBalanced : DecidablePred countBalanced := fun ts => by
  unfold countBalanced; infer_instance

/-- **Regulation is closure.** A response `r` absorbs a disturbance `d` iff `d ++ r` closes iff the
    two ledgers sum to zero: equal and opposite action. -/
theorem regulation_iff_closure (d r : List Twist) :
    countBalanced (d ++ r) ↔ netAction d + netAction r = 0 := by
  rw [query_answer_iff_closure, eq_neg_iff_add_eq_zero, add_comm]

/-- **Ashby's law on closures, with no hypothesis.** For any regulator, the number of disturbance
    ledgers is at most the number of residual ledgers times the number of responses used. -/
theorem ashby_on_closures (D : Finset (List Twist)) (ρ : List Twist → List Twist) :
    (D.image netAction).card ≤
      (D.image (fun d => netAction d + netAction (ρ d))).card * (D.image ρ).card :=
  variety_bound D netAction _ ρ (fun o r => o - netAction r) (fun _ _ => add_sub_cancel_right _ _)

/-- **Requisite variety from balance.** A regulator that closes every disturbance in `D` uses at
    least as many distinct responses as `D` has ledgers. -/
theorem requisite_variety_from_balance (D : Finset (List Twist)) (ρ : List Twist → List Twist)
    (h : ∀ d ∈ D, countBalanced (d ++ ρ d)) :
    (D.image netAction).card ≤ (D.image ρ).card := by
  have h0 := ashby_on_closures D ρ
  have h1 : (D.image (fun d => netAction d + netAction (ρ d))).card ≤ 1 := by
    refine Finset.card_le_one.2 ?_
    intro a ha b hb
    obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨d', hd', rfl⟩ := Finset.mem_image.1 hb
    rw [(regulation_iff_closure _ _).1 (h d hd), (regulation_iff_closure _ _).1 (h d' hd')]
  calc (D.image netAction).card
      ≤ (D.image (fun d => netAction d + netAction (ρ d))).card * (D.image ρ).card := h0
    _ ≤ 1 * (D.image ρ).card := Nat.mul_le_mul_right _ h1
    _ = (D.image ρ).card := one_mul _

/-- `n` copies of `a` if `n ≥ 0`, else `|n|` copies of `b`. -/
def rep (n : ℤ) (a b : Twist) : List Twist :=
  if 0 ≤ n then List.replicate n.toNat a else List.replicate (-n).toNat b

/-- A canonical word with a prescribed ledger. -/
def wordOf (v : ℤ × ℤ × ℤ × ℤ) : List Twist :=
  rep v.1 Twist.up Twist.down ++ rep v.2.1 Twist.left Twist.right ++
    rep v.2.2.1 Twist.slash Twist.backslash ++ rep v.2.2.2 Twist.plus Twist.minus

theorem netAction_wordOf (v : ℤ × ℤ × ℤ × ℤ) : netAction (wordOf v) = v := by
  obtain ⟨a, b, c, e⟩ := v
  unfold wordOf netAction rep
  simp only [List.count_append]
  refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)) <;>
    split_ifs <;> simp [List.count_replicate] <;> omega

/-- The ledger regulator `d ↦ wordOf (−A(d))` closes every disturbance. -/
theorem ledger_regulator_closes (d : List Twist) :
    countBalanced (d ++ wordOf (-netAction d)) := by
  rw [query_answer_iff_closure, netAction_wordOf]

/-- **The bound is tight.** For every finite set of disturbances there is a regulator that closes all
    of them with exactly as many responses as there are ledgers. -/
theorem requisite_variety_tight (D : Finset (List Twist)) :
    ∃ ρ : List Twist → List Twist, (∀ d ∈ D, countBalanced (d ++ ρ d)) ∧
      (D.image ρ).card = (D.image netAction).card := by
  refine ⟨fun d => wordOf (-netAction d), fun d _ => ledger_regulator_closes d, ?_⟩
  have hinj : Function.Injective (fun v : ℤ × ℤ × ℤ × ℤ => wordOf (-v)) := by
    intro v w hvw
    have := congrArg netAction hvw
    simp only [netAction_wordOf, neg_inj] at this
    exact this
  have himg : D.image (fun d => wordOf (-netAction d)) =
      (D.image netAction).image (fun v => wordOf (-v)) := by
    rw [Finset.image_image]; rfl
  rw [himg, Finset.card_image_of_injective _ hinj]

/-- **The variety that counts is the ledger.** Two different disturbances with one ledger are
    absorbed by one response: abstraction (P26) lowers the requisite variety. -/
theorem one_response_absorbs_two_disturbances :
    [Twist.up, Twist.right] ≠ [Twist.right, Twist.up] ∧
    countBalanced ([Twist.up, Twist.right] ++ [Twist.down, Twist.left]) ∧
    countBalanced ([Twist.right, Twist.up] ++ [Twist.down, Twist.left]) := by
  decide

/-- The ℓ¹ norm of a ledger. -/
def l1 (v : ℤ × ℤ × ℤ × ℤ) : ℕ :=
  v.1.natAbs + v.2.1.natAbs + v.2.2.1.natAbs + v.2.2.2.natAbs

theorem l1_netAction_le_length (r : List Twist) : l1 (netAction r) ≤ r.length := by
  induction r with
  | nil => simp [l1, netAction]
  | cons t r ih =>
    unfold l1 netAction at *
    cases t <;> simp at ih ⊢ <;> omega

/-- **Variety is paid for in length.** Eight primitives absorb every ledger by composition
    (`ledger_regulator_closes`), but a response that absorbs `d` is at least as long as the ℓ¹ norm
    of `d`'s ledger: requisite variety becomes requisite capacity. -/
theorem response_length_ge {d r : List Twist} (h : countBalanced (d ++ r)) :
    l1 (netAction d) ≤ r.length := by
  have hr : netAction r = -netAction d := (query_answer_iff_closure d r).1 h
  have := l1_netAction_le_length r
  rw [hr] at this
  simpa [l1, Int.natAbs_neg] using this

end Closures

-- ============================================================================
-- §3  Sufficient abstraction
-- ============================================================================

section Sufficiency

variable {H R V : Type*} [Fintype H] [Fintype R] [Fintype V] [DecidableEq R] [DecidableEq V]

omit [Fintype R] in
theorem pushforward_nonneg (f : H → R) {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (b : R) :
    0 ≤ pushforward f p b :=
  Finset.sum_nonneg (fun h _ => hp h)

omit [Fintype R] in
theorem pushforward_pos_iff (f : H → R) {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (b : R) :
    0 < pushforward f p b ↔ ∃ x, f x = b ∧ 0 < p x := by
  unfold pushforward
  rw [Finset.sum_pos_iff_of_nonneg (fun h _ => hp h)]
  simp

omit [Fintype V] in
theorem pushforward_comp (f : H → R) (g : R → V) (p : H → ℝ) :
    pushforward g (pushforward f p) = pushforward (g ∘ f) p := by
  funext v
  unfold pushforward
  symm
  rw [← Finset.sum_fiberwise_of_maps_to (s := Finset.univ.filter (fun h => (g ∘ f) h = v))
    (t := Finset.univ.filter (fun b => g b = v)) (g := f)
    (fun h hh => by simpa using hh)]
  apply Finset.sum_congr rfl
  intro b hb
  have hb' : g b = v := (Finset.mem_filter.1 hb).2
  apply Finset.sum_congr _ (fun _ _ => rfl)
  ext h
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Function.comp]
  constructor
  · intro hh; exact hh.2
  · intro hh; exact ⟨hh ▸ hb', hh⟩

theorem negMulLog_pos_of {t : ℝ} (h0 : 0 < t) (h1 : t < 1) : 0 < Real.negMulLog t := by
  have := Real.log_neg h0 h1
  unfold Real.negMulLog
  nlinarith

/-- **Conditional entropy vanishes iff each class has at most one live history.** -/
theorem condEntropy_eq_zero_iff (D : H → R) {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) :
    condEntropy D p = 0 ↔ ∀ x y, 0 < p x → 0 < p y → D x = D y → x = y := by
  classical
  constructor
  · intro h0 x y hx hy hxy
    by_contra hne
    set b := D x with hbdef
    set q := pushforward D p b with hq
    have hmem : ∀ z, D z = b → z ∈ Finset.univ.filter (fun h => D h = b) := fun z hz =>
      Finset.mem_filter.2 ⟨Finset.mem_univ _, hz⟩
    have hsum : p x + p y ≤ q := by
      rw [hq]; unfold pushforward
      rw [← Finset.sum_pair hne]
      exact Finset.sum_le_sum_of_subset_of_nonneg
        (by intro z hz; simp only [Finset.mem_insert, Finset.mem_singleton] at hz
            rcases hz with rfl | rfl
            · exact hmem _ rfl
            · exact hmem _ hxy.symm)
        (fun i _ _ => hp i)
    have hqpos : 0 < q := by linarith
    have hratio : 0 < Real.negMulLog (p x / q) :=
      negMulLog_pos_of (div_pos hx hqpos) ((div_lt_one hqpos).2 (by linarith))
    -- every term of the conditional entropy is non-negative
    have hterm_nonneg : ∀ b' (z : H), D z = b' →
        0 ≤ Real.negMulLog (p z / pushforward D p b') := by
      intro b' z hz
      have hle : p z ≤ pushforward D p b' := by
        unfold pushforward
        exact Finset.single_le_sum (f := p) (fun i _ => hp i) (Finset.mem_filter.2 ⟨Finset.mem_univ _, hz⟩)
      apply Real.negMulLog_nonneg (div_nonneg (hp z) (le_trans (hp z) hle))
      rcases eq_or_lt_of_le (le_trans (hp z) hle) with h0 | hq'
      · rw [← h0, div_zero]; exact zero_le_one
      · exact (div_le_one hq').2 hle
    have hinner : Real.negMulLog (p x / q) ≤
        ∑ h ∈ Finset.univ.filter (fun h => D h = b), Real.negMulLog (p h / q) :=
      Finset.single_le_sum (f := fun h => Real.negMulLog (p h / q))
        (fun z hz => hterm_nonneg b z (Finset.mem_filter.1 hz).2) (hmem x rfl)
    have hb_pos : 0 < q * ∑ h ∈ Finset.univ.filter (fun h => D h = b),
        Real.negMulLog (p h / q) := mul_pos hqpos (lt_of_lt_of_le hratio hinner)
    have hle : q * ∑ h ∈ Finset.univ.filter (fun h => D h = b), Real.negMulLog (p h / q)
        ≤ condEntropy D p := by
      unfold condEntropy
      refine Finset.single_le_sum (f := fun b' => pushforward D p b' *
        ∑ h ∈ Finset.univ.filter (fun h => D h = b'), Real.negMulLog (p h / pushforward D p b'))
        ?_ (Finset.mem_univ b)
      intro b' _
      exact mul_nonneg (pushforward_nonneg D hp b')
        (Finset.sum_nonneg (fun z hz => hterm_nonneg b' z (Finset.mem_filter.1 hz).2))
    linarith
  · intro huniq
    unfold condEntropy
    apply Finset.sum_eq_zero
    intro b _
    apply mul_eq_zero_of_right
    apply Finset.sum_eq_zero
    intro z hz
    have hzb : D z = b := (Finset.mem_filter.1 hz).2
    rcases eq_or_lt_of_le (hp z) with h0 | hpos
    · rw [← h0, zero_div, Real.negMulLog_zero]
    · have hq : pushforward D p b = p z := by
        unfold pushforward
        refine Finset.sum_eq_single_of_mem z hz ?_
        intro w hw hwz
        rcases eq_or_lt_of_le (hp w) with h0 | hwpos
        · exact h0.symm
        · exact absurd (huniq w z hwpos hpos ((Finset.mem_filter.1 hw).2.trans hzb.symm)) hwz
      rw [hq, div_self (ne_of_gt hpos), Real.negMulLog_one]

/-- Relabeling by an injective map does not change entropy. -/
theorem entropy_pushforward_injective {g : H → R} (hg : Function.Injective g) (q : H → ℝ) :
    entropy (pushforward g q) = entropy q := by
  unfold entropy
  have hfib : ∀ b, Real.negMulLog (pushforward g q b) =
      ∑ h ∈ Finset.univ.filter (fun h => g h = b), Real.negMulLog (q h) := by
    intro b
    unfold pushforward
    rcases Finset.eq_empty_or_nonempty (Finset.univ.filter (fun h => g h = b)) with he | ⟨h0, hh0⟩
    · rw [he]; simp
    · have hs : Finset.univ.filter (fun h => g h = b) = {h0} := by
        ext h
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
        constructor
        · intro hb; exact hg (hb.trans (Finset.mem_filter.1 hh0).2.symm)
        · rintro rfl; exact (Finset.mem_filter.1 hh0).2
      rw [hs]; simp
  rw [Finset.sum_congr rfl (fun b _ => hfib b)]
  exact Finset.sum_fiberwise Finset.univ g (fun h => Real.negMulLog (q h))

/-- The predictive loss of a record `D` about an observable `O`: `H(D, O) − H(D) = H(O | D)`. -/
noncomputable def predictiveLoss (D : H → R) (O : H → V) (p : H → ℝ) : ℝ :=
  entropy (pushforward (fun x => (D x, O x)) p) - entropy (pushforward D p)

theorem predictiveLoss_eq_condEntropy (D : H → R) (O : H → V) {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) :
    predictiveLoss D O p =
      condEntropy Prod.fst (pushforward (fun x => (D x, O x)) p) := by
  unfold predictiveLoss
  have hc := chain_rule (Prod.fst : R × V → R) (pushforward (fun x => (D x, O x)) p)
    (pushforward_nonneg _ hp)
  rw [pushforward_comp] at hc
  have : (Prod.fst ∘ fun x => (D x, O x)) = D := rfl
  rw [this] at hc
  linarith

/-- **Data processing for a deterministic record.** The record never predicts `O` better than the
    history it abstracts: the loss is non-negative. -/
theorem predictive_loss_nonneg (D : H → R) (O : H → V) {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) :
    0 ≤ predictiveLoss D O p := by
  rw [predictiveLoss_eq_condEntropy D O hp]
  exact condEntropy_nonneg _ _ (pushforward_nonneg _ hp)

/-- **An abstraction keeps all predictive information iff the predicted observable descends through
    it on the support.** The record may forget everything else. -/
theorem abstraction_preserves_predictive_information_iff (D : H → R) (O : H → V) {p : H → ℝ}
    (hp : ∀ h, 0 ≤ p h) :
    predictiveLoss D O p = 0 ↔ ∀ x y, 0 < p x → 0 < p y → D x = D y → O x = O y := by
  rw [predictiveLoss_eq_condEntropy D O hp,
    condEntropy_eq_zero_iff _ (pushforward_nonneg _ hp)]
  constructor
  · intro h x y hx hy hxy
    have hpx : 0 < pushforward (fun x => (D x, O x)) p (D x, O x) :=
      (pushforward_pos_iff _ hp _).2 ⟨x, rfl, hx⟩
    have hpy : 0 < pushforward (fun x => (D x, O x)) p (D y, O y) :=
      (pushforward_pos_iff _ hp _).2 ⟨y, rfl, hy⟩
    exact congrArg Prod.snd (h _ _ hpx hpy hxy)
  · rintro h ⟨b, v⟩ ⟨b', v'⟩ hpos hpos' hbb
    obtain ⟨x, hx, hpx⟩ := (pushforward_pos_iff _ hp _).1 hpos
    obtain ⟨y, hy, hpy⟩ := (pushforward_pos_iff _ hp _).1 hpos'
    simp only [Prod.mk.injEq] at hx hy
    simp only at hbb
    have hD : D x = D y := by rw [hx.1, hy.1, hbb]
    rw [← hx.1, ← hx.2, ← hy.1, ← hy.2, h x y hpx hpy hD, hD]

/-- An invariant of the record loses nothing, under every measure. -/
theorem invariant_preserves_predictive_information (D : H → R) (O : H → V) {p : H → ℝ}
    (hp : ∀ h, 0 ≤ p h) (hO : ∀ x y, D x = D y → O x = O y) :
    predictiveLoss D O p = 0 :=
  (abstraction_preserves_predictive_information_iff D O hp).2 (fun x y _ _ h => hO x y h)

/-- **Forgetting a relevant distinction costs.** If two live histories share a record and differ
    in `O`, the loss is strictly positive. -/
theorem forgetting_relevant_distinction_costs (D : H → R) (O : H → V) {p : H → ℝ}
    (hp : ∀ h, 0 ≤ p h) {x y : H} (hx : 0 < p x) (hy : 0 < p y) (hxy : D x = D y)
    (hO : O x ≠ O y) : 0 < predictiveLoss D O p := by
  rcases eq_or_lt_of_le (predictive_loss_nonneg D O hp) with h0 | hpos
  · exact absurd ((abstraction_preserves_predictive_information_iff D O hp).1 h0.symm x y hx hy hxy) hO
  · exact hpos

/-- Whether `r` answers the query `q`. -/
def answers (q r : List Twist) : Bool := decide (countBalanced (q ++ r))

/-- **Phase-blind closure queries see exactly the ledger.** Two histories answer the same queries
    iff their ledgers agree: the route is invisible to them. -/
theorem closure_queries_see_exactly_ledger (x y : List Twist) :
    (∀ q, countBalanced (q ++ x) ↔ countBalanced (q ++ y)) ↔ netAction x = netAction y := by
  constructor
  · intro h
    have hx : countBalanced (wordOf (-netAction x) ++ x) := by
      rw [query_answer_iff_closure, netAction_wordOf, neg_neg]
    have hy := (h _).1 hx
    rw [query_answer_iff_closure, netAction_wordOf, neg_neg] at hy
    exact hy.symm
  · intro h q
    rw [query_answer_iff_closure, query_answer_iff_closure, h]

/-- The ledger as a record with values in its (finite) range on a finite family. -/
def ledgerRecord (e : H → List Twist) (x : H) : Set.range (fun y => netAction (e y)) :=
  ⟨netAction (e x), x, rfl⟩

/-- **The ledger is sufficient for closure.** Under any measure on any finite family of histories,
    the signed ledger predicts the answer to any closure query with no loss, although it forgets the
    route. -/
theorem ledger_sufficient_for_closure (e : H → List Twist) (q : List Twist) {p : H → ℝ}
    (hp : ∀ h, 0 ≤ p h) :
    predictiveLoss (ledgerRecord e) (fun x => answers q (e x)) p = 0 := by
  apply invariant_preserves_predictive_information _ _ hp
  intro x y hxy
  unfold answers
  rw [decide_eq_decide]
  exact (closure_queries_see_exactly_ledger (e x) (e y)).2 (Subtype.ext_iff.1 hxy) q

/-- **The ledger is the minimal sufficient record.** On a fully supported family, a record predicts
    every closure query without loss iff it refines the ledger. -/
theorem ledger_minimal_sufficient (e : H → List Twist) (D : H → R) {p : H → ℝ}
    (hp : ∀ h, 0 < p h) :
    (∀ q, predictiveLoss D (fun x => answers q (e x)) p = 0) ↔
      ∀ x y, D x = D y → netAction (e x) = netAction (e y) := by
  have hp0 : ∀ h, 0 ≤ p h := fun h => le_of_lt (hp h)
  constructor
  · intro h x y hxy
    refine (closure_queries_see_exactly_ledger (e x) (e y)).1 (fun q => ?_)
    have := (abstraction_preserves_predictive_information_iff D _ hp0).1 (h q) x y
      (hp x) (hp y) hxy
    unfold answers at this
    exact decide_eq_decide.1 this
  · intro h q
    apply invariant_preserves_predictive_information _ _ hp0
    intro x y hxy
    unfold answers
    rw [decide_eq_decide]
    exact (closure_queries_see_exactly_ledger (e x) (e y)).2 (h x y hxy) q

end Sufficiency

-- ============================================================================
-- §4  Interrogation
-- ============================================================================

/-- An adaptive inquiry: ask a yes/no question, then continue on the answer; stop with a verdict. -/
inductive Inquiry (H α : Type*) where
  | verdict (a : α)
  | ask (q : H → Bool) (yes no : Inquiry H α)

namespace Inquiry

variable {H α : Type*}

/-- The verdict an inquiry reaches on a model. -/
def run : Inquiry H α → H → α
  | verdict a, _ => a
  | ask q yes no, x => if q x then run yes x else run no x

/-- The number of questions on the longest branch. -/
def depth : Inquiry H α → ℕ
  | verdict _ => 0
  | ask _ yes no => max (depth yes) (depth no) + 1

/-- **An inquiry of depth `k` separates at most `2^k` classes**, however adaptive. -/
theorem inquiry_bound [DecidableEq α] (t : Inquiry H α) (S : Finset H) :
    (S.image (run t)).card ≤ 2 ^ depth t := by
  classical
  induction t generalizing S with
  | verdict a =>
    simp only [run, depth, pow_zero]
    exact Finset.card_le_one.2 (fun a₁ h₁ a₂ h₂ => by
      obtain ⟨_, _, rfl⟩ := Finset.mem_image.1 h₁
      obtain ⟨_, _, rfl⟩ := Finset.mem_image.1 h₂
      rfl)
  | ask q yes no ihy ihn =>
    have hsub : S.image (run (ask q yes no)) ⊆
        (S.filter (fun x => q x = true)).image (run yes) ∪
          (S.filter (fun x => q x = false)).image (run no) := by
      intro a ha
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 ha
      cases hq : q x
      · exact Finset.mem_union_right _ (Finset.mem_image.2
          ⟨x, Finset.mem_filter.2 ⟨hx, hq⟩, by simp [run, hq]⟩)
      · exact Finset.mem_union_left _ (Finset.mem_image.2
          ⟨x, Finset.mem_filter.2 ⟨hx, hq⟩, by simp [run, hq]⟩)
    have h1 := ihy (S.filter (fun x => q x = true))
    have h2 := ihn (S.filter (fun x => q x = false))
    have hy : 2 ^ depth yes ≤ 2 ^ max (depth yes) (depth no) :=
      Nat.pow_le_pow_right (by norm_num) (le_max_left _ _)
    have hn : 2 ^ depth no ≤ 2 ^ max (depth yes) (depth no) :=
      Nat.pow_le_pow_right (by norm_num) (le_max_right _ _)
    calc (S.image (run (ask q yes no))).card
        ≤ ((S.filter (fun x => q x = true)).image (run yes) ∪
            (S.filter (fun x => q x = false)).image (run no)).card := Finset.card_le_card hsub
      _ ≤ _ := Finset.card_union_le _ _
      _ ≤ 2 ^ depth yes + 2 ^ depth no := Nat.add_le_add h1 h2
      _ ≤ 2 ^ depth (ask q yes no) := by
        simp only [depth, pow_succ]; omega

/-- **Identification needs depth `log₂ N`.** An inquiry that gives different verdicts to all the
    models in `S` has `|S| ≤ 2^depth`: the variety of answers must match the variety of models. -/
theorem identification_needs_depth [DecidableEq α] (t : Inquiry H α) (S : Finset H)
    (hid : Set.InjOn (run t) S) : S.card ≤ 2 ^ depth t := by
  rw [← Finset.card_image_of_injOn hid]
  exact inquiry_bound t S

end Inquiry

end QLF.RequisiteVariety
