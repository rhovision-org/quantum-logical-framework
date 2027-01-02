import QLF_RecordForgetting
import QLF_ClosureSelection
import QLF_ProductWalk
import QLF_Discoveries2026
import QLF_Handedness

/-!
# QLF_EventEntropy: what an event tells, what it forgets, and what that makes possible

Part of the [Quantum Logical Framework (QLF)](../README.md). Companion:
[`Event_Entropy.md`](../Event_Entropy.md). Registry: P64–P67 (proved here) and C53 (minds and
societies, a conjecture) in [`Principles.md`](../Principles.md).

An event is a value `b` of a record `D` of histories. Many histories give the same event, and the
event does not say which. One number, the logarithm of how many, does three jobs.

1. **Event entropy.** What an event tells and what it forgets add up to the same total for every event
   (`told_add_forgotten`); the odds of two events are `exp` of the difference of their entropies
   (`macro_odds`); further forgetting never lowers it (`event_entropy_grows`); independent events add
   (`independent_events_add`).
2. **Closure.** That a history of `2n` twists closes tells between `log((2n+1)(2n+2)/4)` and
   `4 log(2n+1)` nats out of `2n log 8` (`closure_told_bounds`), a share that tends to zero
   (`closure_share_told_tendsto_zero`). The upper bound is new here (`closure_ways_lower`, by
   Cauchy–Schwarz over the ledgers at half length); the lower one is `walkCount_mul_le`.
3. **The macro level.** Averages over `n` independent events miss their mean by `ε` with weight at most
   `variance/(nε²)` (`macro_law`), so frequencies settle on event weights (`macro_frequency`), and the
   action per step along every axis settles on zero (`macro_balance`). Copies of one event do not average
   (`copied_events_do_not_average`).
4. **Memory that generalizes.** A memory of `K` classes meets an unseen class with chance at most
   `K/(N+1)` after `N` experiences (`unseen_le`), and one learner attains that error for every answer that
   survives the memory (`memory_generalizes`). A memory that forgets nothing recognizes at most `N/M` of
   `M` histories (`rote_unseen_ge`). Merging two events with different answers costs an error no amount of
   experience removes (`overgeneralizes`). Independent experiences pool (`pooled_memory`) and copies do
   not (`copied_memory`).
5. **The ledger.** A memory that keeps only the ledger learns every question the ledger settles, closure
   included, from polynomially many examples (`ledger_generalizes`, `closure_is_ledger_question`), where
   whole histories need exponentially many to be met again (`rote_histories`).

**Scope.** The mathematics of (1), (3) and (4) is standard: Boltzmann's count, Chebyshev's inequality and
the missing-mass bound (Good 1953; Berend & Kontorovich 2012 give the sharper `K/(eN)`). In (3) and (4)
the weights `p` and the independence of events are inputs. Counts are unsigned: nothing here is a
statement about amplitudes. No QLF axioms.
-/

namespace QLF.EventEntropy

open QLF QLF.RecordForgetting QLF.PolyaTransience QLF.ProductWalk QLF.ClosureSelection Finset

/-! ### 1. The entropy of one event -/

section Event

variable {H R V : Type*} [Fintype H] [DecidableEq R] [DecidableEq V]

/-- What the event `b` **tells**: its surprise, `−log` of its share of the ways. -/
noncomputable def told (D : H → R) (b : R) : ℝ := -Real.log (recordProb D b)

/-- What the event `b` **forgets**: the logarithm of the number of ways it can happen. -/
noncomputable def eventEntropy (D : H → R) (b : R) : ℝ := Real.log (fiberCard D b)

/-- A record value that some history has. -/
theorem fiberCard_pos (D : H → R) (x : H) : 0 < fiberCard D (D x) :=
  Finset.card_pos.2 ⟨x, by simp⟩

/-- **Told plus forgotten is the same for every event.** -/
theorem told_add_forgotten (D : H → R) (x : H) :
    told D (D x) + eventEntropy D (D x) = Real.log (Fintype.card H) := by
  have h1 : (fiberCard D (D x) : ℝ) ≠ 0 := by exact_mod_cast (fiberCard_pos D x).ne'
  have h2 : (Fintype.card H : ℝ) ≠ 0 := by
    exact_mod_cast (Fintype.card_pos_iff.2 ⟨x⟩).ne'
  unfold told eventEntropy recordProb
  rw [Real.log_div h1 h2]; ring

/-- **Macro odds are entropy differences.** -/
theorem macro_odds (D : H → R) (x y : H) :
    recordProb D (D x) / recordProb D (D y)
      = Real.exp (eventEntropy D (D x) - eventEntropy D (D y)) := by
  have h1 : (0 : ℝ) < fiberCard D (D x) := by exact_mod_cast fiberCard_pos D x
  have h2 : (0 : ℝ) < fiberCard D (D y) := by exact_mod_cast fiberCard_pos D y
  have h3 : (0 : ℝ) < Fintype.card H := by exact_mod_cast Fintype.card_pos_iff.2 ⟨x⟩
  unfold eventEntropy recordProb
  rw [Real.exp_sub, Real.exp_log h1, Real.exp_log h2]
  field_simp

/-- **Likelier events tell less and forget more.** -/
theorem likelier_forgets_more (D : H → R) (x y : H) :
    recordProb D (D x) ≤ recordProb D (D y) ↔
      eventEntropy D (D x) ≤ eventEntropy D (D y) := by
  have h1 : (0 : ℝ) < fiberCard D (D x) := by exact_mod_cast fiberCard_pos D x
  have h2 : (0 : ℝ) < fiberCard D (D y) := by exact_mod_cast fiberCard_pos D y
  have h3 : (0 : ℝ) < Fintype.card H := by exact_mod_cast Fintype.card_pos_iff.2 ⟨x⟩
  unfold eventEntropy recordProb
  rw [Real.log_le_log_iff h1 h2, div_le_div_iff_of_pos_right h3]

/-- **Forgetting never lowers the entropy of an event.** -/
theorem event_entropy_grows (D : H → R) (g : R → V) (x : H) :
    eventEntropy D (D x) ≤ eventEntropy (g ∘ D) (g (D x)) := by
  apply Real.log_le_log (by exact_mod_cast fiberCard_pos D x)
  norm_cast
  apply Finset.card_le_card
  intro y hy
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Function.comp_apply] at hy ⊢
  rw [hy]

/-- **Independent events add their entropies.** -/
theorem independent_events_add {H' R' : Type*} [Fintype H'] [DecidableEq R']
    (D : H → R) (D' : H' → R') (x : H) (y : H') :
    eventEntropy (Prod.map D D') (D x, D' y)
      = eventEntropy D (D x) + eventEntropy D' (D' y) := by
  have h1 : (fiberCard D (D x) : ℝ) ≠ 0 := by exact_mod_cast (fiberCard_pos D x).ne'
  have h2 : (fiberCard D' (D' y) : ℝ) ≠ 0 := by exact_mod_cast (fiberCard_pos D' y).ne'
  have : fiberCard (Prod.map D D') (D x, D' y) = fiberCard D (D x) * fiberCard D' (D' y) := by
    unfold fiberCard
    rw [← Finset.card_product]
    congr 1
    ext ⟨a, b⟩
    simp
  unfold eventEntropy
  rw [this, Nat.cast_mul, Real.log_mul h1 h2]

end Event

/-! ### 2. The closure event tells little and forgets almost everything -/

theorem charge_map_conj (h : List Twist) : charge (h.map Twist.conj) = -charge h := by
  simp only [charge, Discoveries2026.count_map_conj, Twist.conj, Prod.neg_mk]
  refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)) <;> simp

private theorem conj_inj : Function.Injective (List.map Twist.conj) :=
  List.map_injective_iff.2 (by intro a b; cases a <;> cases b <;> simp [Twist.conj])

/-- **Closing has many ways.** At least `64ⁿ/(2n+1)⁴` of the `64ⁿ` histories of length `2n` close. -/
theorem closure_ways_lower (n : ℕ) : 64 ^ n ≤ (2 * n + 1) ^ 4 * walkCount (2 * n) := by
  classical
  set S := words Twist n
  let N : (ℤ × ℤ × ℤ × ℤ) → ℕ := fun c => (S.filter (fun h => charge h = c)).card
  have hsum : ∑ c ∈ box n, N c = 8 ^ n := by
    rw [← Finset.card_eq_sum_card_fiberwise, card_words, card_twist]
    intro h hh
    have := charge_mem_box h
    rwa [(mem_words n h).1 hh] at this
  have hCS := sq_sum_le_card_mul_sum_sq (s := box n) (f := N)
  rw [hsum, box_card] at hCS
  have hW : ∑ c ∈ box n, N c ^ 2 ≤ walkCount (2 * n) := by
    rw [← card_balanced_twist]
    have h1 : ∑ c ∈ box n, N c ^ 2
        = ((box n).sigma (fun c => (S.filter (fun h => charge h = c)) ×ˢ
            (S.filter (fun h => charge h = c)))).card := by
      rw [Finset.card_sigma]
      exact Finset.sum_congr rfl fun c _ => by rw [Finset.card_product, sq]
    rw [h1]
    apply Finset.card_le_card_of_injOn (fun x => x.2.1 ++ x.2.2.map Twist.conj)
    · rintro ⟨c, u, v⟩ hx
      simp only [Finset.coe_sigma, Set.mem_sigma_iff, Finset.mem_coe, Finset.mem_product,
        Finset.mem_filter, S, mem_words] at hx
      simp only [Finset.coe_filter, Set.mem_ofPred_eq, mem_words, decide_eq_true_eq,
        List.length_append, List.length_map, balanced_iff_charge_zero, charge_append,
        charge_map_conj]
      refine ⟨by omega, ?_⟩
      rw [hx.2.1.2, hx.2.2.2, add_neg_cancel]
    · rintro ⟨c, u, v⟩ hx ⟨c', u', v'⟩ hx' he
      simp only [Finset.coe_sigma, Set.mem_sigma_iff, Finset.mem_coe, Finset.mem_product,
        Finset.mem_filter, S, mem_words] at hx hx'
      obtain ⟨e1, e2⟩ := List.append_inj he (by simp only; omega)
      have e3 := conj_inj e2
      simp only at e1 e3
      subst e1; subst e3
      have : c = c' := hx.2.1.2.symm.trans hx'.2.1.2
      subst this; rfl
  calc 64 ^ n = (8 ^ n) ^ 2 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
    _ ≤ _ := hCS
    _ ≤ _ := Nat.mul_le_mul_left _ hW

/-- What the event "this history of length `L` closes" tells, in nats. -/
noncomputable def closureTold (L : ℕ) : ℝ := Real.log (8 ^ L) - Real.log (walkCount L)

theorem walkCount_even_pos (n : ℕ) : 0 < walkCount (2 * n) := by
  rcases Nat.eq_zero_or_pos (walkCount (2 * n)) with h | h
  · have := closure_ways_lower n
    rw [h, mul_zero] at this
    exact absurd this (Nat.not_le.2 (by positivity))
  · exact h

/-- **Closure tells only a logarithm.** -/
theorem closure_told_bounds (n : ℕ) :
    Real.log ((2 * n + 1) * (2 * n + 2) / 4) ≤ closureTold (2 * n) ∧
      closureTold (2 * n) ≤ 4 * Real.log (2 * n + 1) := by
  have hw : (0 : ℝ) < walkCount (2 * n) := by exact_mod_cast walkCount_even_pos n
  have h8 : (0 : ℝ) < 8 ^ (2 * n) := by positivity
  have hn : (0 : ℝ) < 2 * n + 1 := by positivity
  unfold closureTold
  rw [← Real.log_div h8.ne' hw.ne']
  constructor
  · apply Real.log_le_log (by positivity)
    rw [div_le_div_iff₀ (by norm_num) hw]
    have := walkCount_mul_le (2 * n)
    have h : ((walkCount (2 * n) * ((2 * n + 1) * (2 * n + 1 + 1)) : ℕ) : ℝ)
        ≤ ((4 * 8 ^ (2 * n) : ℕ) : ℝ) := by exact_mod_cast this
    push_cast at h
    nlinarith
  · have h4 : 4 * Real.log (2 * (n : ℝ) + 1) = Real.log ((2 * n + 1) ^ 4) := by
      rw [Real.log_pow]; norm_num
    rw [h4]
    apply Real.log_le_log (by positivity)
    rw [div_le_iff₀ hw]
    have h : ((64 ^ n : ℕ) : ℝ) ≤ (((2 * n + 1) ^ 4 * walkCount (2 * n) : ℕ) : ℝ) := by
      exact_mod_cast closure_ways_lower n
    push_cast at h
    calc (8 : ℝ) ^ (2 * n) = 64 ^ n := by rw [pow_mul]; norm_num
      _ ≤ _ := h

/-- **A long closure keeps a vanishing share of its history.** -/
theorem closure_share_told_tendsto_zero :
    Filter.Tendsto (fun n : ℕ => closureTold (2 * n) / Real.log (8 ^ (2 * n)))
      Filter.atTop (nhds 0) := by
  have hlog : Filter.Tendsto (fun n : ℕ => 4 / Real.log 8 *
      (Real.log (2 * (n : ℝ) + 1) / (2 * (n : ℝ) + 1)) *
        ((2 * (n : ℝ) + 1) / (2 * n))) Filter.atTop (nhds (4 / Real.log 8 * 0 * 1)) := by
    have hlin : Filter.Tendsto (fun n : ℕ => 2 * (n : ℝ) + 1) Filter.atTop Filter.atTop :=
      Filter.tendsto_atTop_add_const_right _ _
        (tendsto_natCast_atTop_atTop.const_mul_atTop (by norm_num))
    refine Filter.Tendsto.mul (Filter.Tendsto.mul tendsto_const_nhds ?_) ?_
    · have h := Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
      exact h.comp hlin
    · have h : Filter.Tendsto (fun n : ℕ => 1 + (1 / 2 : ℝ) * (1 / (n : ℝ))) Filter.atTop
          (nhds (1 + 1 / 2 * 0)) :=
        tendsto_const_nhds.add (tendsto_const_nhds.mul tendsto_one_div_atTop_nhds_zero_nat)
      simp only [mul_zero, add_zero] at h
      apply h.congr'
      filter_upwards [Filter.eventually_gt_atTop 0] with n hn
      have : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
      field_simp
  simp only [mul_zero, zero_mul] at hlog
  have h8 : 0 < Real.log 8 := Real.log_pos (by norm_num)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlog ?_ ?_
  · filter_upwards [Filter.eventually_gt_atTop 0] with n hn
    have h1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    apply div_nonneg
    · refine le_trans (Real.log_nonneg ?_) (closure_told_bounds n).1
      rw [le_div_iff₀ (by norm_num)]; nlinarith
    · exact Real.log_nonneg (one_le_pow₀ (by norm_num))
  · filter_upwards [Filter.eventually_gt_atTop 0] with n hn
    have h1 : (0 : ℝ) < n := by exact_mod_cast hn
    have hp : Real.log ((8 : ℝ) ^ (2 * n)) = 2 * n * Real.log 8 := by
      rw [Real.log_pow]; push_cast; ring
    rw [hp, div_le_iff₀ (by positivity)]
    refine (closure_told_bounds n).2.trans (le_of_eq ?_)
    field_simp

/-! ### 3. Probability at the macro level -/

section Macro

variable {A : Type*} [Fintype A]

/-- The weight of a run of independent events, each drawn with weight `p`. -/
def runWeight {ι : Type*} [Fintype ι] (p : A → ℝ) (w : ι → A) : ℝ := ∏ i, p (w i)

omit [Fintype A] in
theorem runWeight_nonneg {ι : Type*} [Fintype ι] {p : A → ℝ} (hp : ∀ a, 0 ≤ p a) (w : ι → A) :
    0 ≤ runWeight p w := Finset.prod_nonneg fun _ _ => hp _

theorem runWeight_sum {ι : Type*} [Fintype ι] [DecidableEq ι] {p : A → ℝ} (h1 : ∑ a, p a = 1) :
    ∑ w : ι → A, runWeight p w = 1 := by
  unfold runWeight
  rw [← Fintype.piFinset_univ, ← Finset.prod_univ_sum]
  simp [h1]

private theorem sum_cons {n : ℕ} (F : (Fin (n + 1) → A) → ℝ) :
    ∑ w, F w = ∑ a, ∑ w : Fin n → A, F (Fin.cons a w) := by
  rw [← Fintype.sum_prod_type']
  exact (Fintype.sum_equiv (Fin.consEquiv fun _ => A) _ _ fun _ => rfl).symm

private theorem run_moments {p g : A → ℝ} (h1 : ∑ a, p a = 1) (h0 : ∑ a, p a * g a = 0) (n : ℕ) :
    ∑ w : Fin n → A, runWeight p w * ∑ i, g (w i) = 0 ∧
    ∑ w : Fin n → A, runWeight p w * (∑ i, g (w i)) ^ 2 = n * ∑ a, p a * g a ^ 2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hw : ∑ w : Fin n → A, runWeight p w = 1 := runWeight_sum h1
    have hc : ∀ a (w : Fin n → A), runWeight p (Fin.cons a w : Fin (n + 1) → A)
        = p a * runWeight p w := fun a w => by simp [runWeight, Fin.prod_univ_succ]
    have hs : ∀ a (w : Fin n → A), ∑ i, g ((Fin.cons a w : Fin (n + 1) → A) i)
        = g a + ∑ i, g (w i) := fun a w => by simp [Fin.sum_univ_succ]
    constructor
    · rw [sum_cons]
      have : ∀ a, ∑ w : Fin n → A, runWeight p (Fin.cons a w : Fin (n + 1) → A)
          * ∑ i, g ((Fin.cons a w : Fin (n + 1) → A) i) = p a * g a := by
        intro a
        calc _ = p a * g a * ∑ w : Fin n → A, runWeight p w
              + p a * ∑ w : Fin n → A, runWeight p w * ∑ i, g (w i) := by
                rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
                exact Finset.sum_congr rfl fun w _ => by rw [hc, hs]; ring
          _ = _ := by rw [hw, ih.1]; ring
      simp only [this, h0]
    · rw [sum_cons]
      have : ∀ a, ∑ w : Fin n → A, runWeight p (Fin.cons a w : Fin (n + 1) → A)
          * (∑ i, g ((Fin.cons a w : Fin (n + 1) → A) i)) ^ 2
          = p a * g a ^ 2 + p a * (n * ∑ a, p a * g a ^ 2) := by
        intro a
        calc _ = p a * g a ^ 2 * ∑ w : Fin n → A, runWeight p w
              + 2 * p a * g a * ∑ w : Fin n → A, runWeight p w * ∑ i, g (w i)
              + p a * ∑ w : Fin n → A, runWeight p w * (∑ i, g (w i)) ^ 2 := by
                rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib,
                  ← Finset.sum_add_distrib]
                exact Finset.sum_congr rfl fun w _ => by rw [hc, hs]; ring
          _ = _ := by rw [hw, ih.1, ih.2]; ring
      simp only [this, Finset.sum_add_distrib, ← Finset.sum_mul, h1]
      push_cast; ring

/-- **The macro law.** The runs whose average of `f` misses its mean by `ε` or more weigh at most
    `variance / (n ε²)`. -/
theorem macro_law {p : A → ℝ} (hp : ∀ a, 0 ≤ p a) (h1 : ∑ a, p a = 1) (f : A → ℝ) {m : ℝ}
    (hm : ∑ a, p a * f a = m) {n : ℕ} (hn : 0 < n) {ε : ℝ} (hε : 0 < ε) :
    ∑ w : Fin n → A with ε ≤ |(∑ i, f (w i)) / n - m|, runWeight p w
      ≤ (∑ a, p a * (f a - m) ^ 2) / (n * ε ^ 2) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h0 : ∑ a, p a * (f a - m) = 0 := by
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, h1, hm]; ring
  have hsq := (run_moments (p := p) (g := fun a => f a - m) h1 h0 n).2
  rw [le_div_iff₀ (by positivity), Finset.sum_mul]
  have key : ∑ w : Fin n → A with ε ≤ |(∑ i, f (w i)) / n - m|, runWeight p w * (n * ε)^2
      ≤ n * ∑ a, p a * (f a - m) ^ 2 := by
    rw [← hsq]
    refine le_trans (Finset.sum_le_sum fun w hw => ?_)
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
        fun w _ _ => mul_nonneg (runWeight_nonneg hp w) (sq_nonneg _))
    apply mul_le_mul_of_nonneg_left _ (runWeight_nonneg hp w)
    have h := (Finset.mem_filter.1 hw).2
    have e : ∑ i, (f (w i) - m) = n * ((∑ i, f (w i)) / n - m) := by
      rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
        nsmul_eq_mul]
      field_simp
    rw [e, mul_pow, mul_pow, ← sq_abs ((∑ i, f (w i)) / n - m)]
    gcongr
  have e2 : ∑ w : Fin n → A with ε ≤ |(∑ i, f (w i)) / n - m|, runWeight p w * (n * ε)^2
      = n * ∑ w : Fin n → A with ε ≤ |(∑ i, f (w i)) / n - m|, runWeight p w * (n * ε ^ 2) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun w _ => by ring
  rw [e2] at key
  exact le_of_mul_le_mul_left key hn'

/-- The share of a run in which the record reads `b`. -/
noncomputable def frequency {R : Type*} [DecidableEq R] (D : A → R) (b : R) {n : ℕ}
    (w : Fin n → A) : ℝ := (∑ i, if D (w i) = b then (1 : ℝ) else 0) / n

/-- The weight of the event `b`. -/
def eventWeight {R : Type*} [DecidableEq R] (p : A → ℝ) (D : A → R) (b : R) : ℝ :=
  ∑ a, if D a = b then p a else 0

/-- **Macro frequencies settle on the event's weight.** -/
theorem macro_frequency {R : Type*} [DecidableEq R] {p : A → ℝ} (hp : ∀ a, 0 ≤ p a)
    (h1 : ∑ a, p a = 1) (D : A → R) (b : R) {n : ℕ} (hn : 0 < n) {ε : ℝ} (hε : 0 < ε) :
    ∑ w : Fin n → A with ε ≤ |frequency D b w - eventWeight p D b|, runWeight p w
      ≤ 1 / (4 * n * ε ^ 2) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  set q := eventWeight p D b with hq
  have hm : ∑ a, p a * (if D a = b then (1 : ℝ) else 0) = q := by
    simp [hq, eventWeight]
  refine (macro_law hp h1 (fun a => if D a = b then (1 : ℝ) else 0) hm hn hε).trans ?_
  have hv : ∑ a, p a * ((if D a = b then (1 : ℝ) else 0) - q) ^ 2 = q * (1 - q) := by
    have : ∀ a, p a * ((if D a = b then (1 : ℝ) else 0) - q) ^ 2
        = (1 - 2 * q) * (p a * (if D a = b then (1 : ℝ) else 0)) + q ^ 2 * p a := by
      intro a; split_ifs <;> ring
    simp only [this, Finset.sum_add_distrib, ← Finset.mul_sum, hm, h1]; ring
  rw [hv, div_le_div_iff₀ (by positivity) (by positivity)]
  have : q * (1 - q) ≤ 1 / 4 := by nlinarith [sq_nonneg (q - 1 / 2)]
  have h2 : 0 < (n : ℝ) * ε ^ 2 := by positivity
  nlinarith

omit [Fintype A] in
/-- **Copied events do not average.** If every member repeats one event, the frequency is `0` or
    `1` at any size. -/
theorem copied_events_do_not_average {R : Type*} [DecidableEq R] (D : A → R) (b : R) {n : ℕ}
    (hn : 0 < n) (a : A) :
    frequency D b (fun _ : Fin n => a) = 0 ∨ frequency D b (fun _ : Fin n => a) = 1 := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  unfold frequency
  by_cases h : D a = b
  · right; simp [h, hn']
  · left; simp [h]

/-- The signed step of one twist along axis `a`. -/
def step (a : Axis) (t : Twist) : ℝ := handednessOn a [t]

theorem handedness_eq_sum_step (a : Axis) {n : ℕ} (w : Fin n → Twist) :
    (handednessOn a (List.ofFn w) : ℝ) = ∑ i, step a (w i) := by
  induction n with
  | zero => simp [handednessOn_nil]
  | succ n ih =>
    have hc : ∀ (t : Twist) ts, handednessOn a (t :: ts) = handednessOn a [t] + handednessOn a ts := by
      intro t ts
      simp only [handednessOn, List.count_cons, List.count_nil]; push_cast; ring
    rw [List.ofFn_succ, hc, Fin.sum_univ_succ, Int.cast_add, ih]; rfl

/-- **Equal and opposite action is the macro norm.** With every twist equally likely, the long
    histories whose action per step along an axis is `ε` or more weigh at most `1/(4nε²)`. -/
theorem macro_balance (a : Axis) {n : ℕ} (hn : 0 < n) {ε : ℝ} (hε : 0 < ε) :
    ∑ w : Fin n → Twist with ε ≤ |(handednessOn a (List.ofFn w) : ℝ) / n|,
      runWeight (fun _ => (1 : ℝ) / 8) w ≤ 1 / (4 * n * ε ^ 2) := by
  have hz : ∑ t, step a t = 0 := by
    have : ∑ t, handednessOn a [t] = 0 := by cases a <;> decide
    unfold step; exact_mod_cast this
  have hz2 : ∑ t, step a t ^ 2 = 2 := by
    have : ∑ t, handednessOn a [t] ^ 2 = 2 := by cases a <;> decide
    unfold step; exact_mod_cast this
  have h := macro_law (p := fun _ : Twist => (1 : ℝ) / 8) (fun _ => by norm_num)
    (by rw [Finset.sum_const, Finset.card_univ, card_twist]; norm_num) (step a) (m := 0)
    (by rw [← Finset.mul_sum, hz, mul_zero]) hn hε
  have hv : ∑ t : Twist, (1 : ℝ) / 8 * (step a t - 0) ^ 2 = 1 / 4 := by
    simp only [sub_zero]; rw [← Finset.mul_sum, hz2]; norm_num
  rw [hv] at h
  simp only [sub_zero, ← handedness_eq_sum_step] at h
  refine h.trans (le_of_eq ?_)
  have : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  field_simp

end Macro

/-! ### 4. Memory that generalizes -/

section Memory

variable {H R V : Type*} [Fintype H] [DecidableEq R]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The chance that a new event falls in a class the memory has not met, after one experience per
    index `i : ι`. -/
noncomputable def unseen (ι : Type*) [Fintype ι] [DecidableEq ι] (D : H → R) (p : H → ℝ) : ℝ :=
  ∑ s : ι → H, runWeight p s * ∑ x, if ∀ i, D (s i) ≠ D x then p x else 0

theorem eventWeight_nonneg {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (D : H → R) (b : R) :
    0 ≤ eventWeight p D b := Finset.sum_nonneg fun a _ => by split_ifs <;> simp [hp a]

theorem eventWeight_le_one {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (h1 : ∑ h, p h = 1) (D : H → R) (b : R) :
    eventWeight p D b ≤ 1 := by
  rw [← h1]; exact Finset.sum_le_sum fun a _ => by split_ifs <;> simp [hp a]

/-- The unseen weight, class by class. -/
theorem unseen_eq {p : H → ℝ} (h1 : ∑ h, p h = 1) (D : H → R) :
    unseen ι D p = ∑ x, p x * (1 - eventWeight p D (D x)) ^ Fintype.card ι := by
  unfold unseen
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x _
  have h2 : 1 - eventWeight p D (D x) = ∑ a, if D a ≠ D x then p a else 0 := by
    rw [← h1, eventWeight, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun a _ => by by_cases h : D a = D x <;> simp [h]
  rw [h2, ← Finset.card_univ, ← Finset.prod_const, Finset.prod_univ_sum, Fintype.piFinset_univ,
    Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  by_cases h : ∀ i, D (s i) ≠ D x
  · simp [h, runWeight, mul_comm]
  · rw [ite_eq_right h, mul_zero]
    push Not at h
    obtain ⟨i, hi⟩ := h
    rw [Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi]), mul_zero]

private theorem one_term {q : ℝ} (h0 : 0 ≤ q) (h1 : q ≤ 1) (N : ℕ) :
    q * (1 - q) ^ N ≤ 1 / (N + 1) := by
  rw [le_div_iff₀ (by positivity)]
  have h := Finset.single_le_sum
    (f := fun m => q ^ m * (1 - q) ^ (N + 1 - m) * ((N + 1).choose m : ℝ))
    (s := Finset.range (N + 1 + 1))
    (fun m _ => mul_nonneg (mul_nonneg (pow_nonneg h0 _) (pow_nonneg (by linarith) _))
      (Nat.cast_nonneg _)) (Finset.mem_range.2 (by omega : 1 < N + 1 + 1))
  rw [← add_pow] at h
  simp only [add_sub_cancel, one_pow, pow_one, Nat.add_sub_cancel, Nat.choose_one_right] at h
  push_cast at h
  linarith

/-- **A memory with few classes meets little that is new.** After `N` independent experiences the
    chance of an unseen class is at most `K/(N+1)`, for any weights on histories. -/
theorem unseen_le {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (h1 : ∑ h, p h = 1) (D : H → R) :
    unseen ι D p ≤ (Finset.univ.image D).card / (Fintype.card ι + 1) := by
  rw [unseen_eq h1, ← Finset.sum_fiberwise_of_maps_to (t := Finset.univ.image D) (g := D)
    (fun x _ => Finset.mem_image_of_mem D (Finset.mem_univ x))]
  have : ∀ b ∈ Finset.univ.image D, ∑ x with D x = b,
      p x * (1 - eventWeight p D (D x)) ^ Fintype.card ι ≤ 1 / (Fintype.card ι + 1) := by
    intro b _
    have e : ∑ x with D x = b, p x * (1 - eventWeight p D (D x)) ^ Fintype.card ι
        = eventWeight p D b * (1 - eventWeight p D b) ^ Fintype.card ι := by
      rw [eventWeight, ← Finset.sum_filter, Finset.sum_mul]
      exact Finset.sum_congr rfl fun x hx => by
        rw [(Finset.mem_filter.1 hx).2, eventWeight, ← Finset.sum_filter]
    rw [e]
    exact one_term (eventWeight_nonneg hp D b) (eventWeight_le_one hp h1 D b) _
  refine (Finset.sum_le_sum this).trans (le_of_eq ?_)
  rw [Finset.sum_const, nsmul_eq_mul]; ring

/-- **Perfect memory recognizes almost nothing new.** With `M` equally likely histories and nothing
    forgotten, the unseen chance is at least `1 − N/M`. -/
theorem rote_unseen_ge [Nonempty H] (D : H → R) (hD : Function.Injective D) :
    1 - (Fintype.card ι : ℝ) / Fintype.card H
      ≤ unseen ι D (fun _ => 1 / (Fintype.card H : ℝ)) := by
  have hM : (1 : ℝ) ≤ Fintype.card H := by exact_mod_cast Fintype.card_pos
  have hM0 : (Fintype.card H : ℝ) ≠ 0 := by linarith
  have h1 : ∑ _h : H, 1 / (Fintype.card H : ℝ) = 1 := by simp [hM0]
  rw [unseen_eq h1]
  have hq : ∀ x, eventWeight (fun _ => 1 / (Fintype.card H : ℝ)) D (D x) = 1 / Fintype.card H := by
    classical
    intro x; unfold eventWeight; simp only [hD.eq_iff]; rw [Finset.sum_ite_eq' Finset.univ x]; simp
  simp only [hq, ← Finset.sum_mul, h1, one_mul]
  have hle : 1 / (Fintype.card H : ℝ) ≤ 1 := by rw [div_le_one (by linarith)]; exact hM
  have := one_add_mul_le_pow (a := -(1 / (Fintype.card H : ℝ))) (by linarith) (Fintype.card ι)
  calc _ = 1 + (Fintype.card ι : ℝ) * -(1 / (Fintype.card H : ℝ)) := by ring
    _ ≤ _ := this
    _ = _ := by rw [← sub_eq_add_neg]

/-- **Event entropy is the gain.** If every class holds the same number of ways, a memory of the
    classes meets an unseen class with chance at most `M e^{−S}/(N+1)`, with `S` the event entropy. -/
theorem unseen_le_entropy {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (h1 : ∑ h, p h = 1) (D : H → R) {S : ℝ}
    (hS : ∀ x, eventEntropy D (D x) = S) :
    unseen ι D p ≤ Fintype.card H * Real.exp (-S) / (Fintype.card ι + 1) := by
  refine (unseen_le hp h1 D).trans (le_of_eq ?_)
  congr 1
  have hc : (Fintype.card H : ℝ) = (Finset.univ.image D).card * Real.exp S := by
    have h := Finset.card_eq_sum_card_fiberwise (s := (Finset.univ : Finset H))
      (t := Finset.univ.image D) (f := D) (fun x _ => by simp)
    rw [← Finset.card_univ, h]
    push_cast
    rw [Finset.sum_congr rfl (g := fun _ => Real.exp S), Finset.sum_const, nsmul_eq_mul]
    intro b hb
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.1 hb
    rw [← hS x, eventEntropy, Real.exp_log (by exact_mod_cast fiberCard_pos D x)]
    rfl
  rw [hc, mul_assoc, ← Real.exp_add]; simp

/-- The expected error of a learner that sees only classes: `f` gets the classes and answers of its
    experiences and the class of the new event. -/
noncomputable def learnerError [DecidableEq V] (D : H → R) (O : H → V) (p : H → ℝ)
    (f : (ι → R × V) → R → V) : ℝ :=
  ∑ s : ι → H, runWeight p s * ∑ x, if f (fun i => (D (s i), O (s i))) (D x) ≠ O x then p x else 0

open Classical in
/-- Answer as the matching memory did; with no match, give the default answer. -/
noncomputable def recallMatch (v₀ : V) (m : ι → R × V) (b : R) : V :=
  if h : ∃ i, (m i).1 = b then (m h.choose).2 else v₀

/-- **Forgetting what does not matter generalizes.** If the answer survives the memory (`O` depends
    only on `D`), one learner, `recallMatch`, errs on a new event with chance at most `K/(N+1)`. It needs
    no knowledge of `O` or of the weights. -/
theorem memory_generalizes [DecidableEq V] {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (h1 : ∑ h, p h = 1)
    (D : H → R) (O : H → V) (hO : ∀ x y, D x = D y → O x = O y) (v₀ : V) :
    learnerError (ι := ι) D O p (recallMatch v₀)
      ≤ (Finset.univ.image D).card / (Fintype.card ι + 1) := by
  refine le_trans (Finset.sum_le_sum fun s _ => mul_le_mul_of_nonneg_left
    (Finset.sum_le_sum fun x _ => ?_) (runWeight_nonneg hp s)) (unseen_le (ι := ι) hp h1 D)
  by_cases h : ∀ i, D (s i) ≠ D x
  · rw [ite_eq_left h]; split_ifs <;> simp [hp x]
  · rw [ite_eq_right h, ite_eq_right]
    push Not at h ⊢
    have h' : ∃ i, ((fun i => (D (s i), O (s i))) i).1 = D x := h
    unfold recallMatch
    rw [dite_eq_left h']
    exact hO _ _ h'.choose_spec

omit [Fintype H] [Fintype ι] [DecidableEq ι] in
/-- **An unseen class is undetermined.** Whatever a learner answers on a class it has not met, some
    rule on classes agrees with all its experience and makes that answer wrong. -/
theorem unseen_undetermined [Nontrivial V] (D : H → R) (o : R → V) (f : (ι → R × V) → R → V)
    (s : ι → H) (x : H) (h : ∀ i, D (s i) ≠ D x) :
    ∃ o' : R → V, (∀ i, o' (D (s i)) = o (D (s i))) ∧
      f (fun i => (D (s i), o' (D (s i)))) (D x) ≠ o' (D x) := by
  obtain ⟨v, hv⟩ := exists_ne (f (fun i => (D (s i), o (D (s i)))) (D x))
  refine ⟨Function.update o (D x) v, fun i => Function.update_of_ne (h i) _ _, ?_⟩
  have : (fun i => (D (s i), Function.update o (D x) v (D (s i)))) =
      fun i => (D (s i), o (D (s i))) := funext fun i => by rw [Function.update_of_ne (h i)]
  rw [this, Function.update_self]
  exact hv.symm

omit [DecidableEq R] in
/-- **Forgetting what does matter overgeneralizes.** If the memory merges two events with different
    answers, every learner errs with at least the smaller of their weights, however long it learns. -/
theorem overgeneralizes [DecidableEq V] {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (h1 : ∑ h, p h = 1)
    (D : H → R) (O : H → V) {x y : H} (hD : D x = D y) (hO : O x ≠ O y)
    (f : (ι → R × V) → R → V) :
    min (p x) (p y) ≤ learnerError D O p f := by
  have hs : ∀ s : ι → H, min (p x) (p y)
      ≤ ∑ z, if f (fun i => (D (s i), O (s i))) (D z) ≠ O z then p z else 0 := by
    intro s
    have hnn : ∀ z ∈ (Finset.univ : Finset H),
        0 ≤ if f (fun i => (D (s i), O (s i))) (D z) ≠ O z then p z else 0 :=
      fun z _ => by split_ifs <;> simp [hp z]
    by_cases hx : f (fun i => (D (s i), O (s i))) (D x) = O x
    · have hy : f (fun i => (D (s i), O (s i))) (D y) ≠ O y := by rw [← hD, hx]; exact hO
      refine (min_le_right _ _).trans ?_
      have := Finset.single_le_sum hnn (Finset.mem_univ y)
      rwa [ite_eq_left hy] at this
    · refine (min_le_left _ _).trans ?_
      have := Finset.single_le_sum hnn (Finset.mem_univ x)
      rwa [ite_eq_left hx] at this
  calc min (p x) (p y) = ∑ s : ι → H, runWeight p s * min (p x) (p y) := by
        rw [← Finset.sum_mul, runWeight_sum h1, one_mul]
    _ ≤ _ := Finset.sum_le_sum fun s _ => mul_le_mul_of_nonneg_left (hs s) (runWeight_nonneg hp s)

/-- **Pooled memories.** A group of `m` members with `N` independent experiences each, kept in one
    common abstraction and shared, meets an unseen class with chance at most `K/(mN+1)`. -/
theorem pooled_memory (m N : ℕ) {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) (h1 : ∑ h, p h = 1) (D : H → R) :
    unseen (Fin m × Fin N) D p ≤ (Finset.univ.image D).card / (m * N + 1) := by
  simpa using unseen_le (ι := Fin m × Fin N) hp h1 D

omit [Fintype H] [DecidableEq R] [Fintype ι] [DecidableEq ι] in
/-- **Copies pool nothing.** If every member holds the same experiences, the group has met exactly
    the classes one member has. -/
theorem copied_memory {m : ℕ} [NeZero m] (D : H → R) (s : ι → H) (x : H) :
    (∀ k : Fin m × ι, D (s k.2) ≠ D x) ↔ ∀ i, D (s i) ≠ D x :=
  ⟨fun h i => h (0, i), fun h k => h k.2⟩

end Memory

/-! ### 5. The ledger as the memory -/

/-- The ledger of a history of length `L`. -/
def ledger {L : ℕ} (w : Fin L → Twist) : ℤ × ℤ × ℤ × ℤ := charge (List.ofFn w)

theorem ledger_classes (L : ℕ) :
    (Finset.univ.image (ledger (L := L))).card ≤ (2 * L + 1) ^ 4 := by
  rw [← box_card]
  apply Finset.card_le_card
  intro c hc
  obtain ⟨w, _, rfl⟩ := Finset.mem_image.1 hc
  have := charge_mem_box (List.ofFn w)
  rwa [List.length_ofFn] at this

/-- **Remembering only the ledger learns closure.** For any weights on histories of length `L`, any
    question the ledger settles is answered from `N` examples with error at most
    `(2L+1)⁴/(N+1)`. -/
theorem ledger_generalizes {V : Type*} [DecidableEq V] {L : ℕ} (N : ℕ) {p : (Fin L → Twist) → ℝ}
    (hp : ∀ h, 0 ≤ p h) (h1 : ∑ h, p h = 1) (O : (Fin L → Twist) → V)
    (hO : ∀ x y, ledger x = ledger y → O x = O y) (v₀ : V) :
    learnerError (ι := Fin N) ledger O p (recallMatch v₀) ≤ (2 * L + 1) ^ 4 / (N + 1) := by
  refine (memory_generalizes (ι := Fin N) hp h1 ledger O hO v₀).trans ?_
  rw [Fintype.card_fin]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast ledger_classes L

/-- Whether the history can be closed by a given later history is such a question. -/
theorem closure_is_ledger_question {L : ℕ} (c : List Twist) (x y : Fin L → Twist)
    (h : ledger x = ledger y) :
    countBalanced (List.ofFn x ++ c) ↔ countBalanced (List.ofFn y ++ c) := by
  unfold ledger at h
  rw [balanced_iff_charge_zero, balanced_iff_charge_zero, charge_append, charge_append, h]

/-- **Remembering every history whole does not.** With all `8^L` histories equally likely, after `N`
    examples a new history has been met before with chance at most `N/8^L`. -/
theorem rote_histories (L N : ℕ) :
    1 - (N : ℝ) / 8 ^ L
      ≤ unseen (Fin N) (fun w : Fin L → Twist => w) (fun _ => 1 / (8 : ℝ) ^ L) := by
  have : Nonempty (Fin L → Twist) := ⟨fun _ => Twist.up⟩
  have h := rote_unseen_ge (ι := Fin N) (fun w : Fin L → Twist => w) Function.injective_id
  simpa [card_twist] using h

end QLF.EventEntropy
