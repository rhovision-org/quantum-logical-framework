import QLF_LatentPrediction
import QLF_ViableSystem
import QLF_ClosureLeakage

/-!
# QLF_ActiveInference — active inference on closures

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF.

Registry: [`Principles.md`](../Principles.md) P58–P63 and C52; write-up
[`Active_Inference_Neuroscience.md`](../Active_Inference_Neuroscience.md), beside
[`active_inference.md`](../active_inference.md). No axiom.

The computational model used in neuroscience (Friston et al. 2017; Da Costa et al. 2020) has four
parts: a variational free energy minimized by perception, an expected free energy that weights
policies, a Markov blanket that separates an agent from its world, and prediction errors weighted by
precision. Each is written here for finite sets and evaluated on twist histories.

* **§1 Free energy of a closure.** For any finite generative model the variational free energy is at
  least the surprise `−log evidence`, with equality exactly at the Bayesian posterior
  (`freeEnergy_min`). With "the history closes" as the datum, the posterior is the prior conditioned
  on closure and the minimum is `−log p(C)` (`closure_freeEnergy_min`). QLF's `log 2` is this minimum
  when half the prior closes (`half_closes_log_two`): a surprise, not a decrement.
* **§2 Ways to close.** Under the uniform prior on `n` more twists the minimum is
  `n log 8 − log W`, `W` the number of completions (`closureSurprise_eq`, `uniform_freeEnergy_min`).
  Less free energy means more ways to close (`surprise_le_iff`).
* **§3 The next step.** The free energy of a distribution over next twists has one minimizer, the
  share of completions through each twist (`step_posterior_unique`). Followed to the end it visits
  every completion equally often (`pathProb_closed`) and no other history (`pathProb_open`). No
  chooser appears: the distribution is the count. In the language of fitted models this is policy
  precision one (`count_is_precision_one`). A step tells an observer nothing exactly when it is forced
  (`step_information_zero_iff`).
* **§4 Expected free energy.** Risk plus ambiguity is minus information gain minus expected log
  preference (`efe_decomposition`). For a noiseless question the gain is P41's value of inquiry
  (`efe_deterministic`); with no preference the best question is the most informative
  (`flat_preference_asks`). Preference can silence inquiry: a fair bit is not worth asking once the
  preferred answer is more than four times as preferred (`inquiry_silenced_iff`); in general the
  threshold is `exp (2 · information gain)` (`inquiry_threshold`).
* **§5 The blanket.** Given a statistic of one part of a closure, that part and the rest are
  independent iff the statistic refines the ledger (`blanket_iff_refines_ledger`). The ledger is the
  coarsest Markov blanket between the parts of a closure.
* **§6 Together.** Two open histories close jointly in at least as many ways as separately
  (`ways_joint_ge`), so the joint surprise is at most the sum (`joint_surprise_le`), strictly less
  iff some joint completion leaves a part open (`joint_surprise_lt_iff`).
* **§7 Precision.** Any positive precisions agree on when the prediction error vanishes: at closure
  (`precise_error_zero_iff`). A precision of zero hides an open history (`ignored_axis_hides_error`).

**Scope.** Finite sets; the prior is an input (#318); count balance, no amplitudes. §1 and §4 are
standard results, and §3 is the finite Doob transform, also known as KL control. What is QLF's is the
datum (closure) and the count. That brains do any of this is C52, a conjecture.
-/

namespace QLF.ActiveInference

open QLF QLF.Abstraction QLF.ClosureInference QLF.RequisiteVariety QLF.LatentPrediction
open QLF.ViableSystem Real

/-! ## 1. Variational free energy -/

section FreeEnergy

variable {S : Type*} [Fintype S]

/-- Variational free energy `F(q) = Σ q log (q / J)`, `J s` the joint probability of the hidden state
`s` and the datum. -/
noncomputable def freeEnergy (q J : S → ℝ) : ℝ := kl q J

/-- The probability the model gives to the datum. -/
def evidence (J : S → ℝ) : ℝ := ∑ s, J s

/-- The Bayesian posterior. -/
noncomputable def posterior (J : S → ℝ) (s : S) : ℝ := J s / evidence J

theorem posterior_sum {J : S → ℝ} (he : 0 < evidence J) : ∑ s, posterior J s = 1 := by
  unfold posterior
  rw [← Finset.sum_div]
  exact div_self he.ne'

theorem posterior_nonneg {J : S → ℝ} (hJ : ∀ s, 0 ≤ J s) (he : 0 < evidence J) (s : S) :
    0 ≤ posterior J s := div_nonneg (hJ s) he.le

/-- **Free energy is divergence from the posterior plus surprise.** -/
theorem freeEnergy_eq {q J : S → ℝ} (he : 0 < evidence J) (hq : ∑ s, q s = 1)
    (hs : ∀ s, J s = 0 → q s = 0) :
    freeEnergy q J = kl q (posterior J) - log (evidence J) := by
  have h : ∀ s, q s * log (q s / J s) =
      q s * log (q s / posterior J s) - q s * log (evidence J) := by
    intro s
    by_cases hJ : J s = 0
    · simp [hs s hJ]
    by_cases hqs : q s = 0
    · simp [hqs]
    unfold posterior
    rw [div_div_eq_mul_div, log_div (mul_ne_zero hqs he.ne') hJ, log_mul hqs he.ne', log_div hqs hJ]
    ring
  unfold freeEnergy kl
  rw [Finset.sum_congr rfl fun s _ => h s, Finset.sum_sub_distrib, ← Finset.sum_mul, hq, one_mul]

/-- **Perception.** Free energy is at least the surprise, with equality exactly at the posterior. -/
theorem freeEnergy_min {q J : S → ℝ} (hJ : ∀ s, 0 ≤ J s) (he : 0 < evidence J)
    (hq0 : ∀ s, 0 ≤ q s) (hq : ∑ s, q s = 1) (hs : ∀ s, J s = 0 → q s = 0) :
    -log (evidence J) ≤ freeEnergy q J ∧
      (freeEnergy q J = -log (evidence J) ↔ q = posterior J) := by
  have hpos : ∀ s, 0 < q s → 0 < posterior J s := by
    intro s h
    refine div_pos (lt_of_le_of_ne (hJ s) fun h0 => ?_) he
    exact h.ne' (hs s h0.symm)
  have hp0 := posterior_nonneg hJ he
  have hp1 := posterior_sum he
  rw [freeEnergy_eq he hq hs]
  refine ⟨by linarith [kl_nonneg hq0 hp0 hpos hq hp1.le], ?_⟩
  rw [← kl_eq_zero_iff hq0 hp0 hpos hq hp1]
  constructor <;> intro h <;> linarith

open Classical in
/-- The generative model whose datum is "the candidate lies in `C`". -/
noncomputable def restrict (p : S → ℝ) (C : Finset S) (s : S) : ℝ := if s ∈ C then p s else 0

theorem evidence_restrict (p : S → ℝ) (C : Finset S) : evidence (restrict p C) = mass p C := by
  classical
  unfold evidence restrict mass
  rw [Finset.sum_ite_mem, Finset.univ_inter]

theorem posterior_restrict (p : S → ℝ) (C : Finset S) : posterior (restrict p C) = QLF.ClosureInference.cond p C := by
  funext s
  unfold posterior
  rw [evidence_restrict]
  unfold restrict QLF.ClosureInference.cond
  split_ifs <;> simp

/-- **Closure as the datum.** The least free energy is the surprise of closing, `−log p(C)`, reached
only by the prior conditioned on closure. -/
theorem closure_freeEnergy_min {q p : S → ℝ} {C : Finset S} (hp : ∀ s, 0 ≤ p s)
    (hm : 0 < mass p C) (hq0 : ∀ s, 0 ≤ q s) (hq : ∑ s, q s = 1)
    (hs : ∀ s, restrict p C s = 0 → q s = 0) :
    -log (mass p C) ≤ freeEnergy q (restrict p C) ∧
      (freeEnergy q (restrict p C) = -log (mass p C) ↔ q = QLF.ClosureInference.cond p C) := by
  have hJ : ∀ s, 0 ≤ restrict p C s := by
    intro s; unfold restrict; split_ifs; exacts [hp s, le_rfl]
  have h := freeEnergy_min hJ (by rw [evidence_restrict]; exact hm) hq0 hq hs
  rwa [evidence_restrict, posterior_restrict] at h

omit [Fintype S] in
/-- **Where `log 2` sits.** It is the surprise of closing exactly when half the prior closes. -/
theorem half_closes_log_two {p : S → ℝ} {C : Finset S} (hm : 0 < mass p C) :
    -log (mass p C) = log 2 ↔ mass p C = 1 / 2 := by
  constructor
  · intro h
    have h1 : log (mass p C) = log (1 / 2) := by rw [one_div, log_inv]; linarith
    exact log_injOn_pos (Set.mem_Ioi.2 hm) (Set.mem_Ioi.2 (by norm_num)) h1
  · intro h
    rw [h, one_div, log_inv, neg_neg]

end FreeEnergy

/-! ## 2. Ways to close -/

/-- The words of length `n` that close `h`. -/
def completions (h : List Twist) (n : ℕ) : Finset (List Twist) :=
  (QLF.words Twist n).filter (fun c => netAction h + netAction c = 0)

/-- The number of ways to close `h` in `n` more twists. -/
def ways (h : List Twist) (n : ℕ) : ℕ := (completions h n).card

theorem mem_completions {h c : List Twist} {n : ℕ} :
    c ∈ completions h n ↔ c.length = n ∧ countBalanced (h ++ c) := by
  unfold completions
  rw [Finset.mem_filter, QLF.mem_words, regulation_iff_closure]

/-- **Every completion goes through one next twist.** -/
theorem ways_succ (h : List Twist) (n : ℕ) : ways h (n + 1) = ∑ t, ways (h ++ [t]) n := by
  have e : completions h (n + 1) =
      Finset.univ.biUnion fun t => (completions (h ++ [t]) n).image (List.cons t) := by
    ext c
    simp only [Finset.mem_biUnion, Finset.mem_univ, true_and, Finset.mem_image, mem_completions]
    constructor
    · rintro ⟨hl, hc⟩
      cases c with
      | nil => simp at hl
      | cons t d => exact ⟨t, d, ⟨by simpa using hl, by simpa using hc⟩, rfl⟩
    · rintro ⟨t, d, ⟨hl, hc⟩, rfl⟩
      exact ⟨by simp [hl], by simpa using hc⟩
  unfold ways
  rw [e, Finset.card_biUnion]
  · exact Finset.sum_congr rfl fun t _ =>
      Finset.card_image_of_injective _ (List.cons_injective)
  · intro t _ t' _ hne
    rw [Function.onFun, Finset.disjoint_left]
    intro c hc hc'
    obtain ⟨d, _, rfl⟩ := Finset.mem_image.1 hc
    obtain ⟨d', _, h'⟩ := Finset.mem_image.1 hc'
    exact hne (List.cons.inj h').1.symm

theorem ways_pos_iff {h : List Twist} {n : ℕ} :
    0 < ways h n ↔ ∃ c : List Twist, c.length = n ∧ countBalanced (h ++ c) := by
  unfold ways
  rw [Finset.card_pos]
  exact ⟨fun ⟨c, hc⟩ => ⟨c, mem_completions.1 hc⟩, fun ⟨c, hc⟩ => ⟨c, mem_completions.2 hc⟩⟩

/-- The surprise of closing within `n` more twists, all continuations equally likely. Read it only
where `ways h n` is positive: Lean sets `log 0 = 0`. -/
noncomputable def closureSurprise (h : List Twist) (n : ℕ) : ℝ := -log ((ways h n : ℝ) / 8 ^ n)

theorem closureSurprise_eq {h : List Twist} {n : ℕ} (hw : 0 < ways h n) :
    closureSurprise h n = n * log 8 - log (ways h n) := by
  unfold closureSurprise
  rw [log_div (by exact_mod_cast hw.ne') (by positivity), log_pow]
  ring

/-- **The surprise is a least free energy**: that of the uniform prior on `n`-twist continuations,
given that the history closes. -/
theorem uniform_freeEnergy_min {h : List Twist} {n : ℕ} (hw : 0 < ways h n)
    {q : QLF.words Twist n → ℝ} (hq0 : ∀ s, 0 ≤ q s) (hq : ∑ s, q s = 1)
    (hs : ∀ s, ¬ countBalanced (h ++ s.1) → q s = 0) :
    closureSurprise h n ≤ freeEnergy q (restrict (fun _ => (1 : ℝ) / 8 ^ n)
      (Finset.univ.filter fun s => s.1 ∈ completions h n)) := by
  classical
  have hm : mass (fun _ : QLF.words Twist n => (1 : ℝ) / 8 ^ n)
      (Finset.univ.filter fun s => s.1 ∈ completions h n) = (ways h n : ℝ) / 8 ^ n := by
    unfold mass
    rw [Finset.sum_const, nsmul_eq_mul, mul_one_div]
    congr 2
    unfold ways
    refine Finset.card_bij (fun s _ => s.1) (fun s hs => (Finset.mem_filter.1 hs).2)
      (fun _ _ _ _ h => Subtype.ext h) fun c hc => ?_
    exact ⟨⟨c, (Finset.mem_filter.1 hc).1⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, hc⟩, rfl⟩
  have hpos : (0 : ℝ) < (ways h n : ℝ) / 8 ^ n := by
    have : (0 : ℝ) < ways h n := by exact_mod_cast hw
    positivity
  have := (closure_freeEnergy_min (q := q)
    (p := fun _ : QLF.words Twist n => (1 : ℝ) / 8 ^ n) (fun _ => by positivity) (by rw [hm]; exact hpos) hq0 hq
    (by
      intro s h0
      apply hs
      intro hc
      have hmem : s ∈ Finset.univ.filter fun s : QLF.words Twist n =>
          s.1 ∈ completions h n :=
        Finset.mem_filter.2 ⟨Finset.mem_univ _,
          mem_completions.2 ⟨(QLF.mem_words n s.1).1 s.2, hc⟩⟩
      unfold restrict at h0
      rw [ite_eq_left hmem] at h0
      have : (0 : ℝ) < 1 / 8 ^ n := by positivity
      exact this.ne' h0)).1
  rwa [hm] at this

/-- **Less surprise is more ways.** -/
theorem surprise_le_iff {h h' : List Twist} {n : ℕ} (hw : 0 < ways h n) (hw' : 0 < ways h' n) :
    closureSurprise h n ≤ closureSurprise h' n ↔ ways h' n ≤ ways h n := by
  have a : (0 : ℝ) < ways h n := by exact_mod_cast hw
  have b : (0 : ℝ) < ways h' n := by exact_mod_cast hw'
  rw [closureSurprise_eq hw, closureSurprise_eq hw', sub_le_sub_iff_left, log_le_log_iff b a,
    Nat.cast_le]

/-! ## 3. The next step -/

/-- The joint weight of stepping `t` and closing in `n` more: uniform prior over the eight twists. -/
noncomputable def stepModel (h : List Twist) (n : ℕ) (t : Twist) : ℝ :=
  1 / 8 * ((ways (h ++ [t]) n : ℝ) / 8 ^ n)

/-- The share of completions whose next twist is `t`. -/
noncomputable def stepShare (h : List Twist) (n : ℕ) (t : Twist) : ℝ :=
  (ways (h ++ [t]) n : ℝ) / ways h (n + 1)

theorem evidence_stepModel (h : List Twist) (n : ℕ) :
    evidence (stepModel h n) = (ways h (n + 1) : ℝ) / 8 ^ (n + 1) := by
  unfold evidence stepModel
  rw [← Finset.mul_sum, ← Finset.sum_div, ways_succ]
  push_cast
  rw [pow_succ]
  field_simp

theorem posterior_stepModel {h : List Twist} {n : ℕ} (hw : 0 < ways h (n + 1)) :
    posterior (stepModel h n) = stepShare h n := by
  funext t
  have : (0 : ℝ) < ways h (n + 1) := by exact_mod_cast hw
  unfold posterior
  rw [evidence_stepModel]
  unfold stepModel stepShare
  rw [pow_succ]
  field_simp

/-- **The step distribution.** Among distributions over live next twists, free energy has the single
minimizer `W(h t, n) / W(h, n+1)`, and its value there is the surprise of the open history. -/
theorem step_posterior_unique {h : List Twist} {n : ℕ} (hw : 0 < ways h (n + 1))
    {q : Twist → ℝ} (hq0 : ∀ t, 0 ≤ q t) (hq : ∑ t, q t = 1)
    (hs : ∀ t, ways (h ++ [t]) n = 0 → q t = 0) :
    closureSurprise h (n + 1) ≤ freeEnergy q (stepModel h n) ∧
      (freeEnergy q (stepModel h n) = closureSurprise h (n + 1) ↔ q = stepShare h n) := by
  have hw' : (0 : ℝ) < ways h (n + 1) := by exact_mod_cast hw
  have he : 0 < evidence (stepModel h n) := by rw [evidence_stepModel]; positivity
  have h0 : ∀ t, 0 ≤ stepModel h n t := fun t => by unfold stepModel; positivity
  have := freeEnergy_min h0 he hq0 hq (fun t ht => hs t (by
    unfold stepModel at ht
    have h8 : (8 : ℝ) ^ n ≠ 0 := by positivity
    have : (ways (h ++ [t]) n : ℝ) = 0 := by
      rcases mul_eq_zero.1 ht with h1 | h1
      · norm_num at h1
      · exact (div_eq_zero_iff.1 h1).resolve_right h8
    exact_mod_cast this))
  rw [evidence_stepModel, posterior_stepModel hw] at this
  exact this

theorem stepShare_nonneg (h : List Twist) (n : ℕ) (t : Twist) : 0 ≤ stepShare h n t := by
  unfold stepShare; positivity

theorem stepShare_sum {h : List Twist} {n : ℕ} (hw : 0 < ways h (n + 1)) :
    ∑ t, stepShare h n t = 1 := by
  have hw' : (0 : ℝ) < ways h (n + 1) := by exact_mod_cast hw
  unfold stepShare
  rw [← Finset.sum_div, div_eq_one_iff_eq hw'.ne', ways_succ]
  push_cast
  rfl

/-- The probability of the word `c` after `h` when every step follows `stepShare`. -/
noncomputable def pathProb (h : List Twist) : List Twist → ℝ
  | [] => 1
  | t :: c => stepShare h c.length t * pathProb (h ++ [t]) c

theorem pathProb_mul (h c : List Twist) :
    pathProb h c * ways h c.length = ways (h ++ c) 0 := by
  induction c generalizing h with
  | nil => simp [pathProb]
  | cons t c ih =>
    have e : h ++ t :: c = (h ++ [t]) ++ c := by simp
    rw [e, ← ih (h ++ [t])]
    rw [show pathProb h (t :: c) = stepShare h c.length t * pathProb (h ++ [t]) c from rfl,
      List.length_cons]
    unfold stepShare
    by_cases h0 : ways h (c.length + 1) = 0
    · have : ways (h ++ [t]) c.length = 0 := by
        rw [ways_succ] at h0
        exact (Finset.sum_eq_zero_iff.1 h0) t (Finset.mem_univ t)
      simp [h0, this]
    · have : (ways h (c.length + 1) : ℝ) ≠ 0 := by exact_mod_cast h0
      field_simp

theorem ways_zero (h : List Twist) [Decidable (countBalanced h)] :
    ways h 0 = if countBalanced h then 1 else 0 := by
  split_ifs with hc
  · unfold ways
    rw [Finset.card_eq_one]
    refine ⟨[], Finset.ext fun c => ?_⟩
    rw [mem_completions, Finset.mem_singleton, List.length_eq_zero_iff]
    exact ⟨fun h => h.1, fun h => ⟨h, by subst h; simpa using hc⟩⟩
  · by_contra h0
    obtain ⟨c, hl, h1⟩ := ways_pos_iff.1 (Nat.pos_of_ne_zero h0)
    rw [List.length_eq_zero_iff] at hl
    subst hl
    exact hc (by simpa using h1)

/-- **Every completion is equally likely.** -/
theorem pathProb_closed {h c : List Twist} (hc : countBalanced (h ++ c)) :
    pathProb h c = 1 / ways h c.length := by
  classical
  have hw : 0 < ways h c.length := ways_pos_iff.2 ⟨c, rfl, hc⟩
  have hw' : (ways h c.length : ℝ) ≠ 0 := by exact_mod_cast hw.ne'
  have := pathProb_mul h c
  rw [ways_zero, ite_eq_left hc, Nat.cast_one] at this
  exact eq_one_div_of_mul_eq_one_left this

/-- **Nothing else happens**: if a closure is in reach, a word that does not close has probability
zero. -/
theorem pathProb_open {h c : List Twist} (hw : 0 < ways h c.length)
    (hc : ¬ countBalanced (h ++ c)) : pathProb h c = 0 := by
  classical
  have hw' : (ways h c.length : ℝ) ≠ 0 := by exact_mod_cast hw.ne'
  have := pathProb_mul h c
  rw [ways_zero, ite_eq_right hc, Nat.cast_zero] at this
  exact (mul_eq_zero.1 this).resolve_right hw'

/-- **A forced step informs no one.** Seeing the next twist is worth nothing iff at most one twist
can still close. -/
theorem step_information_zero_iff {h : List Twist} {n : ℕ} (hw : 0 < ways h (n + 1)) :
    inquiryValue (stepShare h n) (id : Twist → Twist) = 0 ↔
      ∀ t t', 0 < ways (h ++ [t]) n → 0 < ways (h ++ [t']) n → t = t' := by
  have hw' : (0 : ℝ) < ways h (n + 1) := by exact_mod_cast hw
  have hp : ∀ t, 0 < stepShare h n t ↔ 0 < ways (h ++ [t]) n := by
    intro t
    unfold stepShare
    rw [div_pos_iff_of_pos_right hw', Nat.cast_pos]
  rw [inquiryValue_zero_iff (stepShare_nonneg h n) (stepShare_sum hw)]
  simp only [hp, id]

/-- After `^` with one twist left, `v` is forced. -/
theorem last_step_forced (t : Twist) : 0 < ways ([Twist.up] ++ [t]) 0 ↔ t = Twist.down := by
  classical
  rw [ways_zero]
  cases t <;> decide

/-- Odds between two live next twists at precision `γ` (`1/β` for the decision uncertainty `β` fitted
to behaviour): the count odds raised to `γ`. -/
noncomputable def oddsAt (γ : ℝ) (h : List Twist) (n : ℕ) (t t' : Twist) : ℝ :=
  ((ways (h ++ [t]) n : ℝ) / ways (h ++ [t']) n) ^ γ

/-- The odds are those of a softmax over minus the surprise, at precision `γ`. -/
theorem oddsAt_eq_exp {γ : ℝ} {h : List Twist} {n : ℕ} {t t' : Twist}
    (ht : 0 < ways (h ++ [t]) n) (ht' : 0 < ways (h ++ [t']) n) :
    oddsAt γ h n t t' =
      exp (-γ * closureSurprise (h ++ [t]) n) / exp (-γ * closureSurprise (h ++ [t']) n) := by
  have a : (0 : ℝ) < ways (h ++ [t]) n := by exact_mod_cast ht
  have b : (0 : ℝ) < ways (h ++ [t']) n := by exact_mod_cast ht'
  unfold oddsAt
  rw [rpow_def_of_pos (div_pos a b), log_div a.ne' b.ne', ← exp_sub, closureSurprise_eq ht,
    closureSurprise_eq ht']
  congr 1
  ring

/-- **Counting is precision one.** Where two live twists differ in their ways to close, only `γ = 1`
gives the odds of the count. -/
theorem count_is_precision_one {γ : ℝ} {h : List Twist} {n : ℕ} {t t' : Twist}
    (ht : 0 < ways (h ++ [t]) n) (ht' : 0 < ways (h ++ [t']) n)
    (hne : ways (h ++ [t]) n ≠ ways (h ++ [t']) n) :
    oddsAt γ h n t t' = (ways (h ++ [t]) n : ℝ) / ways (h ++ [t']) n ↔ γ = 1 := by
  have a : (0 : ℝ) < ways (h ++ [t]) n := by exact_mod_cast ht
  have b : (0 : ℝ) < ways (h ++ [t']) n := by exact_mod_cast ht'
  have hx := div_pos a b
  have hx1 : (ways (h ++ [t]) n : ℝ) / ways (h ++ [t']) n ≠ 1 := by
    rw [Ne, div_eq_one_iff_eq b.ne', Nat.cast_inj]; exact hne
  unfold oddsAt
  constructor
  · intro h1
    have h2 := congrArg log h1
    rw [log_rpow hx] at h2
    have hl : log ((ways (h ++ [t]) n : ℝ) / ways (h ++ [t']) n) ≠ 0 :=
      log_ne_zero_of_pos_of_ne_one hx hx1
    exact mul_right_cancel₀ hl (by rw [h2, one_mul])
  · rintro rfl
    exact rpow_one _

/-! ## 4. Expected free energy -/

section Expected

variable {S O : Type*} [Fintype S] [Fintype O]

/-- Predicted observations: hidden states `p`, likelihood `A s o`. -/
def predicted (p : S → ℝ) (A : S → O → ℝ) (o : O) : ℝ := ∑ s, p s * A s o

/-- The expected entropy of what will be seen, the state given. -/
noncomputable def ambiguity (p : S → ℝ) (A : S → O → ℝ) : ℝ := ∑ s, p s * entropy (A s)

/-- Expected free energy, risk plus ambiguity; `C` is the preferred distribution of observations. -/
noncomputable def expectedFreeEnergy (p : S → ℝ) (A : S → O → ℝ) (C : O → ℝ) : ℝ :=
  kl (predicted p A) C + ambiguity p A

/-- Expected information gain: entropy of the observation less its ambiguity. -/
noncomputable def informationGain (p : S → ℝ) (A : S → O → ℝ) : ℝ :=
  entropy (predicted p A) - ambiguity p A

theorem kl_eq_neg_entropy_sub {q C : O → ℝ} (hC : ∀ o, 0 < C o) :
    kl q C = -entropy q - ∑ o, q o * log (C o) := by
  unfold kl entropy
  rw [← Finset.sum_neg_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun o _ => ?_
  by_cases h : q o = 0
  · simp [h]
  · rw [log_div h (hC o).ne', negMulLog]; ring

/-- **Two drives.** Expected free energy is minus information gain minus expected log preference. -/
theorem efe_decomposition (p : S → ℝ) (A : S → O → ℝ) {C : O → ℝ} (hC : ∀ o, 0 < C o) :
    expectedFreeEnergy p A C =
      -informationGain p A - ∑ o, predicted p A o * log (C o) := by
  unfold expectedFreeEnergy informationGain
  rw [kl_eq_neg_entropy_sub hC]
  ring

variable [DecidableEq O]

/-- A noiseless question: each state gives one answer. -/
def answerLikelihood (a : S → O) (s : S) (o : O) : ℝ := if a s = o then 1 else 0

omit [Fintype O] in
theorem predicted_answer (p : S → ℝ) (a : S → O) :
    predicted p (answerLikelihood a) = pushforward a p := by
  funext o
  unfold predicted answerLikelihood pushforward
  simp [Finset.sum_filter]

theorem ambiguity_answer (p : S → ℝ) (a : S → O) : ambiguity p (answerLikelihood a) = 0 := by
  unfold ambiguity
  refine Finset.sum_eq_zero fun s _ => ?_
  have : entropy (answerLikelihood a s) = 0 := by
    unfold entropy answerLikelihood
    refine Finset.sum_eq_zero fun o _ => ?_
    split_ifs <;> simp
  rw [this, mul_zero]

/-- **The epistemic part is the value of inquiry (P41).** -/
theorem efe_deterministic {p : S → ℝ} (hp : ∀ s, 0 ≤ p s) (a : S → O) {C : O → ℝ}
    (hC : ∀ o, 0 < C o) :
    expectedFreeEnergy p (answerLikelihood a) C =
      -inquiryValue p a - ∑ o, pushforward a p o * log (C o) := by
  rw [efe_decomposition p _ hC]
  unfold informationGain
  rw [ambiguity_answer, predicted_answer, inquiryValue_eq hp, sub_zero]

/-- **With no preference, the least expected free energy is the most informative question.** -/
theorem flat_preference_asks [Nonempty O] {p : S → ℝ} (hp : ∀ s, 0 ≤ p s) (hs : ∑ s, p s = 1)
    (a b : S → O) :
    expectedFreeEnergy p (answerLikelihood a) (fun _ => 1 / (Fintype.card O : ℝ)) ≤
        expectedFreeEnergy p (answerLikelihood b) (fun _ => 1 / (Fintype.card O : ℝ)) ↔
      inquiryValue p b ≤ inquiryValue p a := by
  have hC : ∀ _ : O, (0 : ℝ) < 1 / (Fintype.card O : ℝ) := fun _ => by
    have : (0 : ℝ) < Fintype.card O := by exact_mod_cast Fintype.card_pos
    positivity
  have hsum : ∀ c : S → O, ∑ o, pushforward c p o = 1 := fun c => by
    rw [← hs]; exact Finset.sum_fiberwise Finset.univ c p
  rw [efe_deterministic hp a hC, efe_deterministic hp b hC, ← Finset.sum_mul, ← Finset.sum_mul,
    hsum, hsum]
  constructor <;> intro h <;> linarith

end Expected

/-- A fair hidden bit. -/
noncomputable def fairBit : Bool → ℝ := fun _ => 1 / 2

/-- Preference `c` for `true`, `1 − c` for `false`. -/
def prefer (c : ℝ) : Bool → ℝ := fun b => if b then c else 1 - c

/-- **Preference can silence inquiry.** Reading a fair bit has more expected free energy than staying
with the preferred sight iff that sight is more than four times as preferred as the other. -/
theorem inquiry_silenced_iff {c : ℝ} (h0 : 0 < c) (h1 : c < 1) :
    expectedFreeEnergy fairBit (answerLikelihood fun _ => true) (prefer c) <
        expectedFreeEnergy fairBit (answerLikelihood id) (prefer c) ↔ 4 * (1 - c) < c := by
  have hc' : 0 < 1 - c := by linarith
  have hh : log (1 / 2) = -log 2 := by rw [one_div, log_inv]
  have e1 : expectedFreeEnergy fairBit (answerLikelihood fun _ => true) (prefer c) = -log c := by
    unfold expectedFreeEnergy
    rw [ambiguity_answer, predicted_answer]
    simp [kl, pushforward, fairBit, prefer]
  have e2 : expectedFreeEnergy fairBit (answerLikelihood id) (prefer c) =
      -log 2 - 1 / 2 * (log c + log (1 - c)) := by
    unfold expectedFreeEnergy
    rw [ambiguity_answer, predicted_answer]
    simp only [kl, pushforward, fairBit, prefer, Finset.sum_filter, Fintype.sum_bool, id]
    norm_num
    rw [log_div (by norm_num) h0.ne', log_div (by norm_num) hc'.ne', hh]
    ring
  rw [e1, e2, ← log_lt_log_iff (by positivity) h0, log_mul (by norm_num) hc'.ne',
    show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow]
  push_cast
  constructor <;> intro h <;> linarith

/-- **The price of a question.** For any binary observation that is even beforehand, looking has more
expected free energy than staying with the preferred sight iff the odds of the preference exceed
`exp (2 · information gain)`. A noiseless fair bit gives `4`. -/
theorem inquiry_threshold {S : Type*} [Fintype S] {p : S → ℝ} {A : S → Bool → ℝ} {c : ℝ}
    (h0 : 0 < c) (h1 : c < 1) (heven : ∀ b, predicted p A b = 1 / 2) :
    -log c < expectedFreeEnergy p A (prefer c) ↔ exp (2 * informationGain p A) * (1 - c) < c := by
  have hc' : 0 < 1 - c := by linarith
  have hC : ∀ b, 0 < prefer c b := by
    intro b; cases b
    · simpa [prefer] using hc'
    · simpa [prefer] using h0
  rw [efe_decomposition p A hC, ← log_lt_log_iff (by positivity) h0,
    log_mul (exp_pos _).ne' hc'.ne', log_exp]
  simp only [Fintype.sum_bool, heven, prefer, ite_true, Bool.false_eq_true, ite_false]
  constructor <;> intro h <;> linarith

/-! ## 5. The ledger is the blanket -/

section Blanket

variable {I E R : Type*} [Fintype I] [Fintype E] [DecidableEq R]

open Classical in
/-- Joint weight of an inside part `e i` and an outside part `f x`, given that together they close. -/
noncomputable def joint (e : I → List Twist) (f : E → List Twist) (p : I → ℝ) (r : E → ℝ)
    (i : I) (x : E) : ℝ :=
  if countBalanced (e i ++ f x) then p i * r x else 0

/-- `D` screens the inside from the outside: in each class of `D` the joint weight is the product of
its margins over the class total, `P(i,x | D) = P(i | D) P(x | D)` with denominators cleared. -/
def Screens (J : I → E → ℝ) (D : I → R) : Prop :=
  ∀ i x, J i x * (∑ i' ∈ Finset.univ.filter (fun i' => D i' = D i), ∑ x', J i' x') =
    (∑ x', J i x') * ∑ i' ∈ Finset.univ.filter (fun i' => D i' = D i), J i' x

/-- **A statistic is a Markov blanket between the parts of a closure iff it refines the ledger.**
Every inside part is assumed possible and completed by some outside part. -/
theorem blanket_iff_refines_ledger (e : I → List Twist) (f : E → List Twist) {p : I → ℝ} {r : E → ℝ}
    (hp : ∀ i, 0 < p i) (hr : ∀ x, 0 < r x) (hc : ∀ i, ∃ x, countBalanced (e i ++ f x))
    (D : I → R) :
    Screens (joint e f p r) D ↔ ∀ i i', D i = D i' → netAction (e i) = netAction (e i') := by
  classical
  have hJ0 : ∀ i x, 0 ≤ joint e f p r i x := by
    intro i x; unfold joint; split_ifs
    exacts [mul_nonneg (hp i).le (hr x).le, le_rfl]
  have hJpos : ∀ {i x}, countBalanced (e i ++ f x) → 0 < joint e f p r i x := by
    intro i x h; unfold joint; rw [ite_eq_left h]; exact mul_pos (hp i) (hr x)
  constructor
  · intro hS i i' hD
    by_contra hne
    obtain ⟨x, hx⟩ := hc i
    obtain ⟨x', hx'⟩ := hc i'
    have hnot : ¬ countBalanced (e i' ++ f x) := by
      intro h
      rw [regulation_iff_closure] at hx h
      exact hne (add_right_cancel (hx.trans h.symm))
    have h1 := hS i' x
    have hz : joint e f p r i' x = 0 := by unfold joint; rw [ite_eq_right hnot]
    rw [hz, zero_mul] at h1
    have hrow : 0 < ∑ x', joint e f p r i' x' :=
      (hJpos hx').trans_le (Finset.single_le_sum (fun y _ => hJ0 i' y) (Finset.mem_univ x'))
    have hcol : 0 < ∑ j ∈ Finset.univ.filter (fun j => D j = D i'), joint e f p r j x :=
      (hJpos hx).trans_le (Finset.single_le_sum (f := fun j => joint e f p r j x)
        (fun j _ => hJ0 j x) (Finset.mem_filter.2 ⟨Finset.mem_univ i, hD⟩))
    exact (mul_pos hrow hcol).ne h1
  · intro hD i x
    set g : E → ℝ := fun y => if countBalanced (e i ++ f y) then r y else 0 with hg
    have hJ : ∀ j, D j = D i → ∀ y, joint e f p r j y = p j * g y := by
      intro j hj y
      have : countBalanced (e j ++ f y) ↔ countBalanced (e i ++ f y) := by
        rw [regulation_iff_closure, regulation_iff_closure, hD j i hj]
      unfold joint
      simp only [hg, this]
      split_ifs <;> simp
    have h1 : ∑ i' ∈ Finset.univ.filter (fun i' => D i' = D i), ∑ x', joint e f p r i' x' =
        (∑ i' ∈ Finset.univ.filter (fun i' => D i' = D i), p i') * ∑ y, g y := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun j hj => ?_
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun y _ => hJ j (Finset.mem_filter.1 hj).2 y
    have h2 : ∑ i' ∈ Finset.univ.filter (fun i' => D i' = D i), joint e f p r i' x =
        (∑ i' ∈ Finset.univ.filter (fun i' => D i' = D i), p i') * g x := by
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun j hj => hJ j (Finset.mem_filter.1 hj).2 x
    have h3 : ∑ x', joint e f p r i x' = p i * ∑ y, g y := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun y _ => hJ i rfl y
    rw [h1, h2, h3, hJ i rfl x]
    ring

end Blanket

/-! ## 6. Together -/

private theorem split_closes {h h' c c' : List Twist} (hc : countBalanced (h ++ c)) :
    countBalanced ((h ++ h') ++ (c ++ c')) ↔ countBalanced (h' ++ c') := by
  rw [regulation_iff_closure] at hc ⊢
  rw [regulation_iff_closure, netAction_append, netAction_append]
  have : netAction h + netAction h' + (netAction c + netAction c') =
      (netAction h + netAction c) + (netAction h' + netAction c') := by abel
  rw [this, hc, zero_add]

private theorem concat_injOn (h h' : List Twist) (n m : ℕ) :
    Set.InjOn (fun x : List Twist × List Twist => x.1 ++ x.2)
      (completions h n ×ˢ completions h' m : Finset _) := by
  rintro ⟨a, b⟩ hab ⟨a', b'⟩ hab' heq
  rw [Finset.mem_coe, Finset.mem_product, mem_completions, mem_completions] at hab hab'
  have := List.append_inj heq (hab.1.1.trans hab'.1.1.symm)
  exact Prod.ext this.1 this.2

private theorem concat_subset (h h' : List Twist) (n m : ℕ) :
    (completions h n ×ˢ completions h' m).image (fun x => x.1 ++ x.2) ⊆
      completions (h ++ h') (n + m) := by
  intro w hw
  obtain ⟨⟨a, b⟩, hab, rfl⟩ := Finset.mem_image.1 hw
  rw [Finset.mem_product, mem_completions, mem_completions] at hab
  rw [mem_completions]
  exact ⟨by simp [hab.1.1, hab.2.1], (split_closes hab.1.2).2 hab.2.2⟩

/-- **Together there are at least as many ways.** -/
theorem ways_joint_ge (h h' : List Twist) (n m : ℕ) :
    ways h n * ways h' m ≤ ways (h ++ h') (n + m) := by
  unfold ways
  rw [← Finset.card_product, ← Finset.card_image_of_injOn (concat_injOn h h' n m)]
  exact Finset.card_le_card (concat_subset h h' n m)

/-- **Strictly more iff some joint completion leaves a part open.** -/
theorem ways_joint_gt_iff (h h' : List Twist) (n m : ℕ) :
    ways h n * ways h' m < ways (h ++ h') (n + m) ↔
      ∃ c c' : List Twist, c.length = n ∧ c'.length = m ∧
        countBalanced ((h ++ h') ++ (c ++ c')) ∧ ¬ countBalanced (h ++ c) := by
  constructor
  · intro hlt
    by_contra hno
    push Not at hno
    refine absurd hlt (not_lt.2 ?_)
    unfold ways
    rw [← Finset.card_product, ← Finset.card_image_of_injOn (concat_injOn h h' n m)]
    refine Finset.card_le_card fun w hw => ?_
    rw [mem_completions] at hw
    have h1 : (w.take n).length = n := by rw [List.length_take]; omega
    have h2 : (w.drop n).length = m := by rw [List.length_drop]; omega
    have hw2 : countBalanced ((h ++ h') ++ (w.take n ++ w.drop n)) := by
      rw [List.take_append_drop]; exact hw.2
    have hc := hno _ _ h1 h2 hw2
    refine Finset.mem_image.2 ⟨(w.take n, w.drop n), ?_, List.take_append_drop n w⟩
    rw [Finset.mem_product, mem_completions, mem_completions]
    exact ⟨⟨h1, hc⟩, h2, (split_closes hc).1 hw2⟩
  · rintro ⟨c, c', hl, hl', hj, hc⟩
    unfold ways
    rw [← Finset.card_product, ← Finset.card_image_of_injOn (concat_injOn h h' n m)]
    refine Finset.card_lt_card ⟨concat_subset h h' n m, fun hsub => ?_⟩
    have hmem : c ++ c' ∈ completions (h ++ h') (n + m) :=
      mem_completions.2 ⟨by simp [hl, hl'], hj⟩
    obtain ⟨⟨a, b⟩, hab, heq⟩ := Finset.mem_image.1 (hsub hmem)
    rw [Finset.mem_product, mem_completions, mem_completions] at hab
    have := (List.append_inj heq (hab.1.1.trans hl.symm)).1
    exact hc (this ▸ hab.1.2)

private theorem surprise_sum {h h' : List Twist} {n m : ℕ} (hw : 0 < ways h n)
    (hw' : 0 < ways h' m) : closureSurprise h n + closureSurprise h' m =
      ((n + m : ℕ) : ℝ) * log 8 - log ((ways h n * ways h' m : ℕ) : ℝ) := by
  rw [closureSurprise_eq hw, closureSurprise_eq hw']
  push_cast
  rw [log_mul (by exact_mod_cast hw.ne') (by exact_mod_cast hw'.ne')]
  ring

/-- **The joint surprise is at most the sum of the separate ones.** -/
theorem joint_surprise_le {h h' : List Twist} {n m : ℕ} (hw : 0 < ways h n) (hw' : 0 < ways h' m) :
    closureSurprise (h ++ h') (n + m) ≤ closureSurprise h n + closureSurprise h' m := by
  have hp := Nat.mul_pos hw hw'
  have hge := ways_joint_ge h h' n m
  rw [surprise_sum hw hw', closureSurprise_eq (hp.trans_le hge), sub_le_sub_iff_left]
  exact log_le_log (by exact_mod_cast hp) (by exact_mod_cast hge)

/-- **Strictly less iff some joint completion leaves a part open.** -/
theorem joint_surprise_lt_iff {h h' : List Twist} {n m : ℕ} (hw : 0 < ways h n)
    (hw' : 0 < ways h' m) :
    closureSurprise (h ++ h') (n + m) < closureSurprise h n + closureSurprise h' m ↔
      ∃ c c' : List Twist, c.length = n ∧ c'.length = m ∧
        countBalanced ((h ++ h') ++ (c ++ c')) ∧ ¬ countBalanced (h ++ c) := by
  have hp := Nat.mul_pos hw hw'
  have hj := hp.trans_le (ways_joint_ge h h' n m)
  rw [surprise_sum hw hw', closureSurprise_eq hj, sub_lt_sub_iff_left,
    log_lt_log_iff (by exact_mod_cast hp) (by exact_mod_cast hj), Nat.cast_lt, ways_joint_gt_iff]

/-- **Closable only together.** With no twist left, `^` and `v` are each stuck and the pair is
closed. -/
theorem closable_only_together :
    ways [Twist.up] 0 = 0 ∧ ways [Twist.down] 0 = 0 ∧ ways ([Twist.up] ++ [Twist.down]) 0 = 1 := by
  decide

/-! ## 7. Precision -/

/-- Precision-weighted squared prediction error: a context `h` predicts the ledger `−A(h)` and the
continuation `c` supplies `A(c)`. -/
def preciseError (w : Fin 4 → ℝ) (h c : List Twist) : ℝ :=
  let e := netAction h + netAction c
  w 0 * (e.1 : ℝ) ^ 2 + w 1 * (e.2.1 : ℝ) ^ 2 + w 2 * (e.2.2.1 : ℝ) ^ 2 + w 3 * (e.2.2.2 : ℝ) ^ 2

/-- **All positive precisions agree on closure.** -/
theorem precise_error_zero_iff {w : Fin 4 → ℝ} (hw : ∀ a, 0 < w a) (h c : List Twist) :
    preciseError w h c = 0 ↔ countBalanced (h ++ c) := by
  rw [regulation_iff_closure]
  unfold preciseError
  generalize netAction h + netAction c = e
  obtain ⟨a, b, d, g⟩ := e
  have ha := mul_nonneg (hw 0).le (sq_nonneg (a : ℝ))
  have hb := mul_nonneg (hw 1).le (sq_nonneg (b : ℝ))
  have hd := mul_nonneg (hw 2).le (sq_nonneg (d : ℝ))
  have hg := mul_nonneg (hw 3).le (sq_nonneg (g : ℝ))
  constructor
  · intro h0
    dsimp only at h0
    have z : ∀ {u : ℝ} {k : ℤ}, 0 < u → u * (k : ℝ) ^ 2 = 0 → k = 0 := by
      intro u k hu hk
      exact_mod_cast pow_eq_zero_iff (two_ne_zero) |>.1 ((mul_eq_zero.1 hk).resolve_left hu.ne')
    rw [z (hw 0) (by linarith : w 0 * (a : ℝ) ^ 2 = 0), z (hw 1) (by linarith : w 1 * (b : ℝ) ^ 2 = 0),
      z (hw 2) (by linarith : w 2 * (d : ℝ) ^ 2 = 0), z (hw 3) (by linarith : w 3 * (g : ℝ) ^ 2 = 0)]
    rfl
  · intro h0
    simp only [Prod.ext_iff, Prod.fst_zero, Prod.snd_zero] at h0
    obtain ⟨rfl, rfl, rfl, rfl⟩ := h0
    simp

/-- **Zero precision hides an open history.** With no weight on the first axis, `^` alone has no
error and does not close. -/
theorem ignored_axis_hides_error :
    preciseError (fun a => if a = 0 then 0 else 1) [Twist.up] [] = 0 ∧
      ¬ countBalanced ([Twist.up] ++ []) := by
  refine ⟨?_, by decide⟩
  have : netAction [Twist.up] + netAction [] = (1, 0, 0, 0) := by decide
  unfold preciseError
  rw [this]
  simp

end QLF.ActiveInference
