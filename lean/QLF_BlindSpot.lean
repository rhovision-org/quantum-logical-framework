import QLF_ClosureInference
import QLF_ForgettingMerge

/-!
# Blind spots: a belief kept because it makes other closures easier reinforces itself

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF.

Registry: [`Principles.md`](../Principles.md) P32 (proved, in the model) and C46 (minds and AI,
conjecture); write-up [`Blind_Spots.md`](../Blind_Spots.md). No axioms.

Jim (2026-12-24): *"wanting to believe things just because it makes other things easier in spite of
having information to the contrary, blind spots actively reinforced? I am wondering how can that
happen in the quantum brain or AI."* And: *"I relate it to memory loss and hallucination,
indistinguishable from real memory."*

**The model.** A mind holds a distribution `p` on finitely many possibilities and a belief `B`, a set
of them. A record is a set `C` of possibilities it is compatible with. Taking the record in is the
minimum-relative-entropy revision `cond p C`, whose cost is `−log p(C)`
(`closure_conditioning_minimizes_kl`, [`QLF_ClosureInference`](QLF_ClosureInference.lean)). The mind
has a finite budget `K` for one revision (`Accepts`); a record that costs more is not taken in
(`step`).

* §1 **Ease is reinforcement.** `B` makes the closure `C` cheaper exactly when counting `C` as closed
  strengthens `B` (`ease_iff_reinforces`), and exactly when `C` is likelier under `B` than under its
  rivals (`ease_iff_likelier`).
* §2 **A completion cannot be marked.** A rule that sees only the retained abstraction gives a
  completion the weight it gives the memory (`replay_weighs_as_record`), at ZFA closure in
  particular (`closure_cannot_mark_replay`). A record still identified as the *same* record counts
  once (`same_record_counts_once`).
* §3 **The reinforcement step.** If each replay is counted as a fresh record favouring `B` by a
  factor `r`, then `n` replays multiply its odds by `rⁿ` (`replays_mass`). For `r > 1` belief tends to
  certainty (`replay_tendsto_one`), so every budget is overrun after finitely many replays, however
  weakly `B` was first held (`replay_makes_blind_spot`). With §1: a belief that makes some closure
  easier becomes a blind spot by replaying that closure (`ease_makes_blind_spot`), provided `B`, its
  complement, and the part of `C` in each have positive mass, so that the factor is finite. If `C`
  leaves the rivals no mass, taking `C` in once makes `B` certain (`perfect_fit_certain`).
* §4 **The blind spot.** Contrary records cost at least `−log (1 − p(B))`
  (`contrary_cost_ge`). Once `1 − p(B) < e^{−K}` (`IsBlindSpot`) every contrary record is refused
  (`blind_spot_refuses`), all of them leave the modeled distribution the same (`refusal_forgets`), and no
  sequence of records that confirm or contradict `B` as a whole ever lowers it
  (`blind_spot_permanent`). For a belief in one definite story that is *every* sequence
  (`single_story_permanent`).
* §5 **Exceptions.** These use the likelihood-factor update of §3, not the budget-gated `step`,
  except the last. Replay with a source mark is neutral (`marked_replay_neutral`). Steady weak
  contrary evidence wins when it outweighs the replay (`erosion_tendsto_zero`), and at exact balance
  nothing moves (`round_factor`). Replays that fade, so that their total factor stays bounded, never
  reach certainty, and a large enough budget is never overrun (`fading_replay_bounded`). A belief with parts can be dismantled in affordable steps although the direct
  contradiction is refused (`dismantled_in_steps`).
* §6 **Another perspective.** Pooling `n` minds costs at most `log n` more than the most open member
  would pay (`pooled_cost_le`), so a pool can accept what a member refuses
  (`pool_sees_blind_spot`); a pool of clones is the clone (`clones_share_blind_spot`).

**Assumed, not derived:** the finite budget `K`, and the update of §3, in which replays are counted as
independent records. §2 proves indistinguishability under a retained abstraction, which is not
statistical independence; it shows that such a mind has no mark by which to discount a replay, not
that it counts one as independent. **Scope.** This is finite probability. No amplitudes are used, so nothing here is special to
a *quantum* brain. That human minds and trained models satisfy the model is C46. A blind spot is not
an error by definition: a true belief can be held this way too; what is lost is the ability to find
out.
-/

namespace QLF.BlindSpot

open QLF Real QLF.ClosureInference Filter Topology

variable {Ω : Type*}

/-! ## 1. Ease is reinforcement -/

section Ease

variable [DecidableEq Ω]

/-- The prior mass of `B ∩ C` after conditioning on `C`. -/
theorem mass_cond (p : Ω → ℝ) (B C : Finset Ω) :
    mass (cond p C) B = mass p (B ∩ C) / mass p C := by
  have e : mass (cond p C) B = ∑ k ∈ B, if k ∈ C then p k / mass p C else 0 := by
    unfold mass QLF.ClosureInference.cond
    exact Finset.sum_congr rfl fun k _ => by split_ifs <;> rfl
  rw [e, ← Finset.sum_filter, ← Finset.sum_div, Finset.filter_mem_eq_inter]
  rfl

/-- `B` makes the closure `C` **easier**: revising to `C` costs less for a mind that already holds
`B`. -/
def Eases (p : Ω → ℝ) (B C : Finset Ω) : Prop :=
  -log (mass (cond p B) C) < -log (mass p C)

private theorem eases_iff_mul {p : Ω → ℝ} {B C : Finset Ω} (hB : 0 < mass p B)
    (hBC : 0 < mass p (B ∩ C)) (hC : 0 < mass p C) :
    Eases p B C ↔ mass p B * mass p C < mass p (B ∩ C) := by
  unfold Eases
  rw [mass_cond, Finset.inter_comm C B, neg_lt_neg_iff, log_lt_log_iff hC (div_pos hBC hB),
    lt_div_iff₀ hB, mul_comm]

/-- **Ease is reinforcement.** A belief makes a closure cheaper exactly when counting that closure as
closed strengthens the belief. -/
theorem ease_iff_reinforces {p : Ω → ℝ} {B C : Finset Ω} (hB : 0 < mass p B)
    (hBC : 0 < mass p (B ∩ C)) (hC : 0 < mass p C) :
    Eases p B C ↔ mass p B < mass (cond p C) B := by
  rw [eases_iff_mul hB hBC hC, mass_cond, lt_div_iff₀ hC]

/-- How much likelier `C` is under `B` than under its rivals. -/
noncomputable def favour [Fintype Ω] (p : Ω → ℝ) (B C : Finset Ω) : ℝ :=
  (mass p (B ∩ C) / mass p B) / (mass p (Bᶜ ∩ C) / mass p Bᶜ)

theorem mass_add_compl [Fintype Ω] (p : Ω → ℝ) (B : Finset Ω) :
    mass p B + mass p Bᶜ = ∑ k, p k := Finset.sum_add_sum_compl B p

/-- **Ease is a favourable likelihood ratio.** -/
theorem ease_iff_likelier [Fintype Ω] {p : Ω → ℝ} {B C : Finset Ω} (hs : ∑ k, p k = 1)
    (hB : 0 < mass p B) (hB' : 0 < mass p Bᶜ) (hBC : 0 < mass p (B ∩ C))
    (hBC' : 0 < mass p (Bᶜ ∩ C)) : Eases p B C ↔ 1 < favour p B C := by
  have hsplit : mass p C = mass p (B ∩ C) + mass p (Bᶜ ∩ C) := by
    unfold mass
    rw [← Finset.sum_union]
    · congr 1; ext k; by_cases hk : k ∈ B <;> simp [hk]
    · rw [Finset.disjoint_left]; intro k h1 h2
      exact (Finset.mem_compl.1 (Finset.mem_inter.1 h2).1) (Finset.mem_inter.1 h1).1
  have hone := mass_add_compl p B
  rw [hs] at hone
  rw [eases_iff_mul hB hBC (by linarith), favour, one_lt_div (div_pos hBC' hB'),
    div_lt_div_iff₀ hB' hB, hsplit]
  have h' : mass p Bᶜ = 1 - mass p B := by linarith
  rw [h']
  constructor <;> intro h <;> nlinarith

end Ease

/-! ## 2. A completion cannot be marked -/

/-- **A replayed completion weighs what the record weighs.** Any rule that reads only the retained
abstraction `E` gives a completion the weight of the memory. -/
theorem replay_weighs_as_record {H R : Type*} (E : H → R) (w : R → ℝ) {x y : H}
    (h : y ∈ QLF.ForgettingMerge.Completions E x) : w (E y) = w (E x) := congrArg w h

/-- **ZFA closure cannot mark a replay.** The routes `[+,−]` and `[−,+]` are distinct, and every rule
that reads only the closed abstraction weighs them alike. -/
theorem closure_cannot_mark_replay (w : TopoString → ℝ) :
    QLF.ForgettingMerge.routePN ≠ QLF.ForgettingMerge.routeNP ∧
      w (full_zeno_prune QLF.ForgettingMerge.routePN) =
        w (full_zeno_prune QLF.ForgettingMerge.routeNP) :=
  ⟨QLF.ForgettingMerge.routes_merge_at_closure.1,
    congrArg w QLF.ForgettingMerge.routes_merge_at_closure.2⟩

/-- **A record known to be the same record counts once.** Recalling it adds nothing. -/
theorem same_record_counts_once {p : Ω → ℝ} {C : Finset Ω} (hC : 0 < mass p C) :
    cond (cond p C) C = cond p C := by
  classical
  have h := inference_composes (p := p) (C := C) (D := C) hC (by simpa using hC)
  simpa using h

/-! ## 3. The reinforcement step -/

section Replay

variable [Fintype Ω] [DecidableEq Ω]

/-- Count one item as a fresh record that favours `B` over its rivals by the factor `r`. -/
noncomputable def replay (B : Finset Ω) (r : ℝ) (p : Ω → ℝ) (k : Ω) : ℝ :=
  (if k ∈ B then r * p k else p k) / (r * mass p B + mass p Bᶜ)

theorem replay_mass (B : Finset Ω) (r : ℝ) (p : Ω → ℝ) :
    mass (replay B r p) B = r * mass p B / (r * mass p B + mass p Bᶜ) := by
  have : mass (replay B r p) B = ∑ k ∈ B, r * p k / (r * mass p B + mass p Bᶜ) :=
    Finset.sum_congr rfl fun k hk => by simp [replay, hk]
  rw [this, ← Finset.sum_div, ← Finset.mul_sum]
  rfl

theorem replay_mass_compl (B : Finset Ω) (r : ℝ) (p : Ω → ℝ) :
    mass (replay B r p) Bᶜ = mass p Bᶜ / (r * mass p B + mass p Bᶜ) := by
  have : mass (replay B r p) Bᶜ = ∑ k ∈ Bᶜ, p k / (r * mass p B + mass p Bᶜ) :=
    Finset.sum_congr rfl fun k hk => by simp [replay, Finset.mem_compl.1 hk]
  rw [this, ← Finset.sum_div]
  rfl

/-- **The reinforcement step, `n` times.** After `n` replays the odds of `B` are multiplied by
`rⁿ`. -/
theorem replays_mass {B : Finset Ω} {r : ℝ} {p : Ω → ℝ} (hr : 0 < r) (hs : ∑ k, p k = 1)
    (hB : 0 < mass p B) (hB1 : 0 ≤ mass p Bᶜ) (n : ℕ) :
    mass ((replay B r)^[n] p) B = r ^ n * mass p B / (r ^ n * mass p B + mass p Bᶜ) ∧
    mass ((replay B r)^[n] p) Bᶜ = mass p Bᶜ / (r ^ n * mass p B + mass p Bᶜ) := by
  induction n with
  | zero =>
    have h := mass_add_compl p B
    rw [hs] at h
    simp [h]
  | succ n ih =>
    have hn : 0 < r ^ n * mass p B + mass p Bᶜ := by positivity
    have hn1 : 0 < r ^ (n + 1) * mass p B + mass p Bᶜ := by positivity
    have hd : r * (r ^ n * mass p B / (r ^ n * mass p B + mass p Bᶜ)) +
        mass p Bᶜ / (r ^ n * mass p B + mass p Bᶜ) =
        (r ^ (n + 1) * mass p B + mass p Bᶜ) / (r ^ n * mass p B + mass p Bᶜ) := by
      rw [pow_succ]; ring
    rw [Function.iterate_succ_apply', replay_mass, replay_mass_compl, ih.1, ih.2, hd]
    constructor
    · rw [pow_succ]; field_simp
    · field_simp

/-- **Replay drives belief to certainty.** -/
theorem replay_tendsto_one {B : Finset Ω} {r : ℝ} {p : Ω → ℝ} (hr : 1 < r) (hs : ∑ k, p k = 1)
    (hB : 0 < mass p B) (hB1 : 0 ≤ mass p Bᶜ) :
    Tendsto (fun n => 1 - mass ((replay B r)^[n] p) B) atTop (𝓝 0) := by
  have h0 : 0 < r := by linarith
  have hform : (fun n => 1 - mass ((replay B r)^[n] p) B) =
      fun n => mass p Bᶜ / (r ^ n * mass p B + mass p Bᶜ) := by
    funext n
    have hn : 0 < r ^ n * mass p B + mass p Bᶜ := by positivity
    rw [(replays_mass h0 hs hB hB1 n).1]
    field_simp
    ring
  rw [hform]
  exact Tendsto.div_atTop tendsto_const_nhds
    (tendsto_atTop_add_const_right _ _
      ((tendsto_pow_atTop_atTop_of_one_lt hr).atTop_mul_const hB))

/-- A **blind spot** at budget `K`: too little mass is left outside `B` for any contradiction to be
affordable. -/
def IsBlindSpot (K : ℝ) (p : Ω → ℝ) (B : Finset Ω) : Prop := 1 - mass p B < exp (-K)

/-- **Replay makes a blind spot at every budget.** However weakly `B` was first held and however
large the budget, finitely many replays suffice, and it stays one under further replay. -/
theorem replay_makes_blind_spot {B : Finset Ω} {r : ℝ} {p : Ω → ℝ} (hr : 1 < r)
    (hs : ∑ k, p k = 1) (hB : 0 < mass p B) (hB1 : 0 ≤ mass p Bᶜ) (K : ℝ) :
    ∃ N, ∀ n ≥ N, IsBlindSpot K ((replay B r)^[n] p) B :=
  eventually_atTop.1 ((replay_tendsto_one hr hs hB hB1).eventually (gt_mem_nhds (exp_pos (-K))))

omit [Fintype Ω] in
/-- **Perfect fit, the degenerate case.** If the rivals of `B` have no mass in `C`, the likelihood
ratio is infinite, and taking `C` in once makes `B` certain. -/
theorem perfect_fit_certain {p : Ω → ℝ} {B C : Finset Ω} (hC : 0 < mass p C)
    (h0 : mass p (C \ B) = 0) : mass (cond p C) B = 1 := by
  have hsplit : mass p C = mass p (B ∩ C) + mass p (C \ B) := by
    unfold mass
    rw [Finset.inter_comm, Finset.sum_inter_add_sum_sdiff]
  rw [mass_cond, ← add_zero (mass p (B ∩ C)), ← h0, ← hsplit, div_self hC.ne']

/-- **A belief kept for its ease becomes a blind spot.** If `B` makes some closure `C` easier, with
positive mass for `B`, its complement, and the part of `C` in each, then replaying `C` as if it were
a fresh record each time makes `B` a blind spot at every budget. -/
theorem ease_makes_blind_spot {p : Ω → ℝ} {B C : Finset Ω} (hs : ∑ k, p k = 1)
    (hB : 0 < mass p B) (hB' : 0 < mass p Bᶜ) (hBC : 0 < mass p (B ∩ C))
    (hBC' : 0 < mass p (Bᶜ ∩ C)) (hE : Eases p B C) (K : ℝ) :
    ∃ N, ∀ n ≥ N, IsBlindSpot K ((replay B (favour p B C))^[n] p) B :=
  replay_makes_blind_spot ((ease_iff_likelier hs hB hB' hBC hBC').1 hE) hs hB hB'.le K

end Replay

/-! ## 4. The blind spot -/

section Blind

variable [Fintype Ω] [DecidableEq Ω]

/-- The budget `K` affords the revision to `C`. -/
def Accepts (K : ℝ) (p : Ω → ℝ) (C : Finset Ω) : Prop := exp (-K) ≤ mass p C

omit [Fintype Ω] [DecidableEq Ω] in
/-- Affordable means the minimum-relative-entropy cost is within the budget. -/
theorem accepts_iff_cost {K : ℝ} {p : Ω → ℝ} {C : Finset Ω} (hC : 0 < mass p C) :
    Accepts K p C ↔ -log (mass p C) ≤ K := by
  unfold Accepts
  rw [← le_log_iff_exp_le hC, neg_le]

open Classical in
/-- Take a record in if it is affordable, otherwise stay as one is. -/
noncomputable def step (K : ℝ) (p : Ω → ℝ) (C : Finset Ω) : Ω → ℝ :=
  if Accepts K p C then cond p C else p

omit [DecidableEq Ω] in
/-- A contrary record has at most the mass outside `B`. -/
theorem contrary_mass_le {p : Ω → ℝ} {B D : Finset Ω} (hp : ∀ k, 0 ≤ p k) (hs : ∑ k, p k = 1)
    (hD : Disjoint B D) : mass p D ≤ 1 - mass p B := by
  classical
  have h : mass p B + mass p D ≤ ∑ k, p k := by
    unfold mass
    rw [← Finset.sum_union hD]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun k _ _ => hp k
  linarith

omit [DecidableEq Ω] in
/-- **The stronger the belief, the dearer the contradiction.** -/
theorem contrary_cost_ge {p : Ω → ℝ} {B D : Finset Ω} (hp : ∀ k, 0 ≤ p k) (hs : ∑ k, p k = 1)
    (hD : Disjoint B D) (hD0 : 0 < mass p D) : -log (1 - mass p B) ≤ -log (mass p D) :=
  neg_le_neg (log_le_log hD0 (contrary_mass_le hp hs hD))

omit [DecidableEq Ω] in
/-- **A blind spot refuses every contradiction.** -/
theorem blind_spot_refuses {K : ℝ} {p : Ω → ℝ} {B D : Finset Ω} (hp : ∀ k, 0 ≤ p k)
    (hs : ∑ k, p k = 1) (hb : IsBlindSpot K p B) (hD : Disjoint B D) :
    ¬ Accepts K p D ∧ step K p D = p := by
  have h : ¬ Accepts K p D := fun ha =>
    absurd (lt_of_le_of_lt (contrary_mass_le hp hs hD) hb) (not_lt.2 ha)
  exact ⟨h, ite_eq_right h⟩

omit [DecidableEq Ω] in
/-- **Refusal forgets.** All contradictions leave the same distribution, so it holds no distinction
between them. `step` leaves the distribution unchanged on refusal by definition; the theorem says
nothing about a separate record of the refused observation, which could survive elsewhere. -/
theorem refusal_forgets {K : ℝ} {p : Ω → ℝ} {B D D' : Finset Ω} (hp : ∀ k, 0 ≤ p k)
    (hs : ∑ k, p k = 1) (hb : IsBlindSpot K p B) (hD : Disjoint B D) (hD' : Disjoint B D')
    (hne : D ≠ D') : QLF.RecordForgetting.Forgets (step K p) D D' :=
  ⟨hne, by rw [(blind_spot_refuses hp hs hb hD).2, (blind_spot_refuses hp hs hb hD').2]⟩

omit [Fintype Ω] [DecidableEq Ω] in
theorem step_nonneg {K : ℝ} {p : Ω → ℝ} (hp : ∀ k, 0 ≤ p k) (C : Finset Ω) (k : Ω) :
    0 ≤ step K p C k := by
  unfold step; split_ifs with h
  · exact cond_nonneg hp (lt_of_lt_of_le (exp_pos _) h) k
  · exact hp k

omit [DecidableEq Ω] in
theorem step_sum {K : ℝ} {p : Ω → ℝ} (hs : ∑ k, p k = 1) (C : Finset Ω) :
    ∑ k, step K p C k = 1 := by
  unfold step; split_ifs with h
  · exact sum_cond (lt_of_lt_of_le (exp_pos _) h)
  · exact hs

/-- One record that confirms or contradicts `B` as a whole never lowers a blind spot. -/
theorem blind_spot_step {K : ℝ} {p : Ω → ℝ} {B C : Finset Ω} (hp : ∀ k, 0 ≤ p k)
    (hs : ∑ k, p k = 1) (hb : IsBlindSpot K p B) (hC : B ⊆ C ∨ Disjoint B C) :
    mass p B ≤ mass (step K p C) B := by
  rcases hC with hC | hC
  · unfold step; split_ifs with h
    · have h0 : 0 < mass p C := lt_of_lt_of_le (exp_pos _) h
      have h1 : mass p C ≤ 1 := by
        rw [← hs]
        exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun k _ _ => hp k
      have hB : 0 ≤ mass p B := Finset.sum_nonneg fun k _ => hp k
      rw [mass_cond, Finset.inter_eq_left.2 hC, le_div_iff₀ h0]
      nlinarith
    · exact le_rfl
  · rw [(blind_spot_refuses hp hs hb hC).2]

/-- **A blind spot is permanent.** Under any finite sequence of records, each confirming or
contradicting `B` as a whole, the belief never falls and the blind spot stays. -/
theorem blind_spot_permanent {K : ℝ} {B : Finset Ω} (Cs : List (Finset Ω))
    (hCs : ∀ C ∈ Cs, B ⊆ C ∨ Disjoint B C) :
    ∀ {p : Ω → ℝ}, (∀ k, 0 ≤ p k) → ∑ k, p k = 1 → IsBlindSpot K p B →
      mass p B ≤ mass (Cs.foldl (step K) p) B ∧ IsBlindSpot K (Cs.foldl (step K) p) B := by
  induction Cs with
  | nil => intro p _ _ hb; exact ⟨le_rfl, hb⟩
  | cons C Cs ih =>
    intro p hp hs hb
    have h1 := blind_spot_step hp hs hb (hCs C (by simp))
    have hb' : IsBlindSpot K (step K p C) B := by unfold IsBlindSpot at *; linarith
    have h2 := ih (fun D hD => hCs D (by simp [hD])) (step_nonneg hp C) (step_sum hs C) hb'
    exact ⟨h1.trans h2.1, h2.2⟩

/-- **One definite story cannot be shaken at all.** When `B` is a single possibility every record
confirms or contradicts it, so no sequence of records whatever lowers the blind spot. -/
theorem single_story_permanent {K : ℝ} {p : Ω → ℝ} {b : Ω} (hp : ∀ k, 0 ≤ p k)
    (hs : ∑ k, p k = 1) (hb : IsBlindSpot K p {b}) (Cs : List (Finset Ω)) :
    mass p {b} ≤ mass (Cs.foldl (step K) p) {b} ∧ IsBlindSpot K (Cs.foldl (step K) p) {b} :=
  blind_spot_permanent Cs (fun C _ => by
    by_cases h : b ∈ C
    · exact Or.inl (Finset.singleton_subset_iff.2 h)
    · exact Or.inr (Finset.disjoint_singleton_left.2 h)) hp hs hb

end Blind

/-! ## 5. Exceptions -/

section Exceptions

variable [Fintype Ω] [DecidableEq Ω]

/-- **A marked replay is neutral.** Counted at factor `1`, as an item known to be one's own, a replay
changes nothing; so does replay exactly balanced by contrary evidence. -/
theorem marked_replay_neutral (B : Finset Ω) {p : Ω → ℝ} (hs : ∑ k, p k = 1) :
    replay B 1 p = p := by
  have h := mass_add_compl p B
  rw [hs] at h
  funext k
  simp [replay, h]

/-- **Erosion.** When steady weak contrary evidence outweighs the replay, so that a round multiplies
the odds by `r < 1`, belief tends to zero. -/
theorem erosion_tendsto_zero {B : Finset Ω} {r : ℝ} {p : Ω → ℝ} (h0 : 0 < r) (hr : r < 1)
    (hs : ∑ k, p k = 1) (hB : 0 < mass p B) (hB1 : 0 < mass p Bᶜ) :
    Tendsto (fun n => mass ((replay B r)^[n] p) B) atTop (𝓝 0) := by
  have hform : (fun n => mass ((replay B r)^[n] p) B) =
      fun n => r ^ n * mass p B / (r ^ n * mass p B + mass p Bᶜ) :=
    funext fun n => (replays_mass h0 hs hB hB1.le n).1
  rw [hform]
  have hp : Tendsto (fun n => r ^ n * mass p B) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one h0.le hr).mul_const (mass p B)
  have hq := hp.div (hp.add_const (mass p Bᶜ)) (by simpa using hB1.ne')
  rw [zero_div] at hq
  exact hq

/-- A round of one replay (factor `r`) and one weak contrary record (factor `c`) is one replay at
factor `c·r`: reinforcement or erosion is decided by whether `c·r` exceeds one. -/
theorem round_factor {B : Finset Ω} {r c : ℝ} {p : Ω → ℝ} (hr : 0 < r) (hc : 0 < c)
    (hB : 0 < mass p B) (hB1 : 0 ≤ mass p Bᶜ) :
    replay B c (replay B r p) = replay B (c * r) p := by
  have h1 : 0 < r * mass p B + mass p Bᶜ := by positivity
  have h2 : 0 < c * r * mass p B + mass p Bᶜ := by positivity
  have hd : c * (r * mass p B / (r * mass p B + mass p Bᶜ)) +
      mass p Bᶜ / (r * mass p B + mass p Bᶜ) =
      (c * r * mass p B + mass p Bᶜ) / (r * mass p B + mass p Bᶜ) := by ring
  funext k
  have e : replay B c (replay B r p) k =
      (if k ∈ B then c * replay B r p k else replay B r p k) /
        (c * mass (replay B r p) B + mass (replay B r p) Bᶜ) := rfl
  rw [e, replay_mass, replay_mass_compl, hd]
  by_cases hk : k ∈ B <;> simp only [replay, hk, ite_true, ite_false] <;> field_simp

/-- **Replays of varying strength** act as one replay whose factor is their product. -/
theorem replays_vary {B : Finset Ω} (rs : List ℝ) (hrs : ∀ r ∈ rs, 0 < r) :
    ∀ {p : Ω → ℝ}, ∑ k, p k = 1 → 0 < mass p B → 0 < mass p Bᶜ →
      rs.foldl (fun q r => replay B r q) p = replay B rs.prod p := by
  induction rs with
  | nil => intro p hs _ _; simp [marked_replay_neutral B hs]
  | cons r rs ih =>
    intro p hs hB hB1
    have hr := hrs r (by simp)
    have hprod : 0 < rs.prod := List.prod_pos fun a ha => hrs a (by simp [ha])
    have hd : 0 < r * mass p B + mass p Bᶜ := by positivity
    have e1 := replay_mass B r p
    have e2 := replay_mass_compl B r p
    have h1 : 0 < mass (replay B r p) B := by rw [e1]; positivity
    have h2 : 0 < mass (replay B r p) Bᶜ := by rw [e2]; positivity
    have h3 : ∑ k, replay B r p k = 1 := by
      rw [← mass_add_compl _ B, e1, e2, ← add_div, div_self hd.ne']
    rw [List.foldl_cons, ih (fun a ha => hrs a (by simp [ha])) h3 h1 h2,
      round_factor hr hprod hB hB1.le, List.prod_cons, mul_comm]

/-- **Fading replay need not blind.** If the replays fade so that their total factor never exceeds
`M`, belief stays bounded away from certainty, and a large enough budget is never overrun. -/
theorem fading_replay_bounded {B : Finset Ω} {p : Ω → ℝ} {M : ℝ} (hs : ∑ k, p k = 1)
    (hB : 0 < mass p B) (hB1 : 0 < mass p Bᶜ) (hM : 0 < M) :
    ∃ K, ∀ rs : List ℝ, (∀ r ∈ rs, 0 < r) → rs.prod ≤ M →
      ¬ IsBlindSpot K (rs.foldl (fun q r => replay B r q) p) B := by
  have hd : 0 < M * mass p B + mass p Bᶜ := by positivity
  refine ⟨-log (mass p Bᶜ / (M * mass p B + mass p Bᶜ)), fun rs hrs hle => ?_⟩
  have hprod : 0 < rs.prod := List.prod_pos hrs
  have hd' : 0 < rs.prod * mass p B + mass p Bᶜ := by positivity
  unfold IsBlindSpot
  rw [neg_neg, exp_log (div_pos hB1 hd), not_lt, replays_vary rs hrs hs hB hB1, replay_mass]
  have e : 1 - rs.prod * mass p B / (rs.prod * mass p B + mass p Bᶜ) =
      mass p Bᶜ / (rs.prod * mass p B + mass p Bᶜ) := by field_simp; ring
  rw [e]
  exact div_le_div_of_nonneg_left hB1.le hd'
    (by linarith [mul_le_mul_of_nonneg_right hle hB.le])

end Exceptions

/-- Three equally likely possibilities. -/
noncomputable def third : Fin 3 → ℝ := fun _ => 1 / 3

/-- **A belief with parts can be dismantled in affordable steps.** With budget `log 2` the belief
`{0,1}` is a blind spot and the contradiction `{2}` is refused. First ruling out `0`, then `1`, each
within budget, removes the belief entirely. -/
theorem dismantled_in_steps :
    IsBlindSpot (log 2) third {0, 1} ∧ ¬ Accepts (log 2) third {2} ∧
      mass ([{1, 2}, {2}].foldl (step (log 2)) third) {0, 1} = 0 := by
  have he : exp (-log 2) = 1 / 2 := by rw [exp_neg, exp_log (by norm_num)]; norm_num
  have m2 : mass third {2} = 1 / 3 := by simp [mass, third]
  have m01 : mass third {0, 1} = 2 / 3 := by simp [mass, third]; norm_num
  have m12 : mass third {1, 2} = 2 / 3 := by simp [mass, third]; norm_num
  have s1 : step (log 2) third {1, 2} = cond third {1, 2} :=
    ite_eq_left (by unfold Accepts; rw [he, m12]; norm_num)
  have m2' : mass (cond third {1, 2}) {2} = 1 / 2 := by
    have hi : ({2} : Finset (Fin 3)) ∩ {1, 2} = {2} := by decide
    rw [mass_cond, hi, m2, m12]; norm_num
  have s2 : step (log 2) (cond third {1, 2}) {2} = cond (cond third {1, 2}) {2} :=
    ite_eq_left (by unfold Accepts; rw [he, m2'])
  refine ⟨by unfold IsBlindSpot; rw [he, m01]; norm_num,
    by unfold Accepts; rw [he, m2]; norm_num, ?_⟩
  have hi : ({0, 1} : Finset (Fin 3)) ∩ {2} = ∅ := by decide
  simp only [List.foldl_cons, List.foldl_nil]
  rw [s1, s2, mass_cond, hi]
  simp [mass]

/-! ## 6. Another perspective -/

section Pool

variable {ι : Type*} [Fintype ι]

/-- The equal-weight pool of several minds. -/
noncomputable def pool (P : ι → Ω → ℝ) (k : Ω) : ℝ := (∑ i, P i k) / Fintype.card ι

theorem pool_mass (P : ι → Ω → ℝ) (C : Finset Ω) :
    mass (pool P) C = (∑ i, mass (P i) C) / Fintype.card ι := by
  unfold mass pool
  rw [← Finset.sum_div, Finset.sum_comm]

/-- **One open mind is enough, at a price of `log n`.** The pool pays for a record at most `log n`
more than any one member would. -/
theorem pooled_cost_le (P : ι → Ω → ℝ) (hP : ∀ i k, 0 ≤ P i k) (C : Finset Ω) (i : ι)
    (hi : 0 < mass (P i) C) :
    -log (mass (pool P) C) ≤ -log (mass (P i) C) + log (Fintype.card ι) := by
  have : Nonempty ι := ⟨i⟩
  have hn : (0 : ℝ) < Fintype.card ι := by exact_mod_cast Fintype.card_pos
  have hle : mass (P i) C ≤ ∑ j, mass (P j) C :=
    Finset.single_le_sum (f := fun j => mass (P j) C)
      (fun j _ => Finset.sum_nonneg fun k _ => hP j k) (Finset.mem_univ i)
  have h := log_le_log (div_pos hi hn) (div_le_div_of_nonneg_right hle hn.le)
  rw [log_div hi.ne' hn.ne'] at h
  rw [pool_mass]
  linarith

/-- **Clones share the blind spot.** A pool of copies of one mind is that mind. -/
theorem clones_share_blind_spot [Nonempty ι] (p : Ω → ℝ) : pool (fun _ : ι => p) = p := by
  funext k
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp [pool, hn]

end Pool

/-- Two minds, one certain of `true`, one certain of `false`. -/
noncomputable def certain (i k : Bool) : ℝ := if i = k then 1 else 0

/-- **A pool sees what a member cannot.** At budget `log 2` the mind certain of `true` refuses the
record `{false}`; pooled with a mind that sees it, the record is accepted. -/
theorem pool_sees_blind_spot :
    IsBlindSpot (log 2) (certain true) {true} ∧ ¬ Accepts (log 2) (certain true) {false} ∧
      Accepts (log 2) (pool certain) {false} := by
  have he : exp (-log 2) = 1 / 2 := by rw [exp_neg, exp_log (by norm_num)]; norm_num
  refine ⟨?_, ?_, ?_⟩
  · unfold IsBlindSpot; rw [he]; simp [mass, certain]
  · unfold Accepts; rw [he]; simp [mass, certain]
  · unfold Accepts; rw [he, pool_mass]; simp [mass, certain]

end QLF.BlindSpot
