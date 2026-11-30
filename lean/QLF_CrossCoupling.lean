import QLF_TwistAlphabet

/-!
# QLF_CrossCoupling — the coupling the twist algebra gives two strands (gate CH4)

[`QLF_ChemicalCoupling`](QLF_ChemicalCoupling.lean) proved what any coupling between a nuclear and a
chemical sector can do (CH0–CH2). This module derives the coupling itself from the twist algebra,
with no coupling constant chosen. Two strands, a nuclear word `u` and a chemical word `v`, share a
closure when a joint history (any interleaving of `u` and `v`) is a ZFA closure. No axioms.

**Count level: the coupling is the exchange of signed action.**

* **`joint_closure_iff_exchange`.** A joint history of `u` and `v` (any rearrangement of `u ++ v`)
  is count-balanced iff `act u = −act v`: the chemical strand carries exactly the opposite signed
  action of the nuclear one. This is ZFA, equal and opposite action, read across two strands. By
  the keystone it is then Pauli-closed too (`joint_closure_pauli_closed`).
* **`cross_closure_exists`.** `[^]` and `[v]` each fail to close and close together, so the sectors
  are not separable: the first kill condition of [`Chemical_Fusion.md`](../Chemical_Fusion.md) §4
  does not hold for this algebra.
* **`coupling_count_depends_only_on_charge`.** The number of chemical words in any finite reservoir
  that complete a nuclear history depends on that history only through its signed action.

**Phase level: when chemistry can and cannot change a nuclear cancellation.**

* **`concat_dressing_factorizes`.** If the chemical word follows the nuclear one, the joint fold is
  `fold u · fold v`, so a channel's dressed sum is its bare sum times `fold v`: a cancelled channel
  stays cancelled (`concat_preserves_zero`).
* **`commuting_shuffle_fold`, `commuting_interleaving_preserves_zero`.** If every chemical twist
  commutes with every nuclear twist, every interleaving folds to `fold u · fold v`, and again no
  cancellation changes. Twists commute when they share an axis or one of them is a gauge twist
  (`twist_commute_of_compatible`).
* **`interleaving_lifts_order_zero`.** The two orderings `^>` and `>^` cancel
  (`order_channel_cancels`: `σyσx + σxσy = 0`). Interleaved in every way with the completing
  chemical word `v<`, they sum to `4·I`. A chemical strand acting on axes other than the nuclear
  ones, overlapping it in time, lifts the cancellation.

So the derived coupling dresses a nuclear channel uniformly, and therefore lifts nothing, at the
count level, for sequential chemistry, and for chemistry that commutes with the nucleus. It can
change a cancellation only through joint histories that interleave anticommuting twists: distinct
spatial axes, overlapping in time.

**What this does not do.** It does not say that real nuclear or chemical states are such words
(CH3), it carries no energy scale, and it says nothing about rates. Part of the
[Quantum Logical Framework (QLF)](../README.md).
-/

set_option linter.unusedSectionVars false

namespace QLF.CrossCoupling

open QLF Matrix

/-! ## The signed action vector -/

/-- The four axes of signed action: `y` (`^ v`), `x` (`> <`), `z` (`/ \`) and gauge (`+ −`). -/
def axisVal (t : Twist) : Fin 4 → ℤ := fun a =>
  match t, a with
  | .up, 0 => 1 | .down, 0 => -1
  | .right, 1 => 1 | .left, 1 => -1
  | .slash, 2 => 1 | .backslash, 2 => -1
  | .plus, 3 => 1 | .minus, 3 => -1
  | _, _ => 0

/-- The signed action vector of a history: the sum of its twists' unit vectors. -/
def act (ts : List Twist) : Fin 4 → ℤ := (ts.map axisVal).sum

theorem act_nil : act [] = 0 := rfl

theorem act_cons (t : Twist) (ts : List Twist) : act (t :: ts) = axisVal t + act ts := by
  simp [act]

theorem act_append (u v : List Twist) : act (u ++ v) = act u + act v := by
  simp [act]

theorem act_perm {u v : List Twist} (h : u.Perm v) : act u = act v := by
  unfold act
  exact (h.map axisVal).sum_eq

private lemma act_apply (ts : List Twist) (a : Fin 4) :
    act ts a = (ts.map (fun t => axisVal t a)).sum := by
  induction ts with
  | nil => rfl
  | cons t rest ih => simp [act_cons, ih]

private lemma act_axis (ts : List Twist) :
    act ts 0 = (ts.count .up : ℤ) - ts.count .down ∧
    act ts 1 = (ts.count .right : ℤ) - ts.count .left ∧
    act ts 2 = (ts.count .slash : ℤ) - ts.count .backslash ∧
    act ts 3 = (ts.count .plus : ℤ) - ts.count .minus := by
  induction ts with
  | nil => simp [act_nil]
  | cons t rest ih =>
    obtain ⟨h0, h1, h2, h3⟩ := ih
    simp only [act_cons, Pi.add_apply, h0, h1, h2, h3, List.count_cons]
    cases t <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> simp (config := { decide := true }) [axisVal] <;> try ring

/-- **Count balance is zero signed action.** -/
theorem countBalanced_iff_act_zero (ts : List Twist) : countBalanced ts ↔ act ts = 0 := by
  obtain ⟨h0, h1, h2, h3⟩ := act_axis ts
  unfold countBalanced
  constructor
  · rintro ⟨e0, e1, e2, e3⟩
    funext a
    fin_cases a
    · simp [h0, e0]
    · simp [h1, e1]
    · simp [h2, e2]
    · simp [h3, e3]
  · intro h
    have g0 := congrFun h 0
    have g1 := congrFun h 1
    have g2 := congrFun h 2
    have g3 := congrFun h 3
    simp only [Pi.zero_apply] at g0 g1 g2 g3
    refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

/-! ## Count level: the coupling is the exchange of signed action -/

/-- **The joint closure is an exchange.** A joint history of `u` and `v` (any rearrangement of
    `u ++ v`, in particular any interleaving) is count-balanced iff the chemical strand carries the
    opposite signed action of the nuclear strand. -/
theorem joint_closure_iff_exchange (u v h : List Twist) (hp : h.Perm (u ++ v)) :
    countBalanced h ↔ act u = -act v := by
  rw [countBalanced_iff_act_zero, act_perm hp, act_append]
  constructor
  · intro e; exact eq_neg_of_add_eq_zero_left e
  · intro e; rw [e, neg_add_cancel]

/-- **The joint closure is a full ZFA closure.** By the keystone, count balance gives Pauli
    closure. -/
theorem joint_closure_pauli_closed (u v h : List Twist) (hp : h.Perm (u ++ v))
    (he : act u = -act v) : ∃ p : PauliScalar, twistMatrixFold h = pauliScalarToMatrix p :=
  count_balanced_pauli_closed ((joint_closure_iff_exchange u v h hp).mpr he)

/-- **The sectors are not separable.** `[^]` and `[v]` each fail to close and close together. -/
theorem cross_closure_exists :
    ¬ countBalanced [Twist.up] ∧ ¬ countBalanced [Twist.down] ∧
      countBalanced [Twist.up, Twist.down] := by
  refine ⟨?_, ?_, ?_⟩ <;> unfold countBalanced <;> decide

/-- How many words of a chemical reservoir `S` complete the nuclear history `u` to a joint
    closure. -/
def completions (S : Finset (List Twist)) (u : List Twist) : ℕ :=
  (S.filter (fun v => act u + act v = 0)).card

/-- **The count coupling sees only the exchanged charge.** -/
theorem coupling_count_depends_only_on_charge (S : Finset (List Twist)) (u u' : List Twist)
    (h : act u = act u') : completions S u = completions S u' := by
  simp [completions, h]

/-! ## Phase level -/

/-- The Pauli fold of a history. -/
noncomputable abbrev fold (ts : List Twist) : M := twistMatrixFold ts

theorem fold_nil : fold [] = 1 := rfl

theorem fold_cons (t : Twist) (ts : List Twist) : fold (t :: ts) = t.toMatrix * fold ts := rfl

theorem fold_append (u v : List Twist) : fold (u ++ v) = fold u * fold v := by
  induction u with
  | nil => simp [fold_nil]
  | cons t rest ih => rw [List.cons_append, fold_cons, fold_cons, ih, Matrix.mul_assoc]

/-- **Sequential chemistry dresses uniformly.** If the chemical word follows the nuclear one, a
    channel's dressed sum is its bare sum times `fold v`. -/
theorem concat_dressing_factorizes (U : Finset (List Twist)) (v : List Twist) :
    ∑ u ∈ U, fold (u ++ v) = (∑ u ∈ U, fold u) * fold v := by
  simp [fold_append, Finset.sum_mul]

theorem concat_preserves_zero (U : Finset (List Twist)) (v : List Twist)
    (h : ∑ u ∈ U, fold u = 0) : ∑ u ∈ U, fold (u ++ v) = 0 := by
  rw [concat_dressing_factorizes, h, Matrix.zero_mul]

/-- All interleavings of two words, keeping the order within each. -/
def shuffles : List Twist → List Twist → List (List Twist)
  | [], v => [v]
  | u, [] => [u]
  | a :: u, b :: v => (shuffles u (b :: v)).map (a :: ·) ++ (shuffles (a :: u) v).map (b :: ·)

theorem shuffles_nil_right (u : List Twist) : shuffles u [] = [u] := by
  cases u <;> simp [shuffles]

theorem length_shuffles (u v : List Twist) :
    (shuffles u v).length = Nat.choose (u.length + v.length) u.length := by
  induction u generalizing v with
  | nil => simp [shuffles]
  | cons a u ihu =>
    induction v with
    | nil => simp [shuffles_nil_right]
    | cons b v ihv =>
      simp only [shuffles, List.length_append, List.length_map, ihu, ihv, List.length_cons]
      rw [show u.length + 1 + (v.length + 1) = (u.length + v.length + 1) + 1 by ring,
        Nat.choose_succ_succ]
      congr 2 <;> ring

/-- Two twists are *compatible* when they commute: one is a gauge twist, or they share an axis. -/
def axisOf : Twist → Fin 4
  | .up => 0 | .down => 0 | .right => 1 | .left => 1
  | .slash => 2 | .backslash => 2 | .plus => 3 | .minus => 3

def Compatible (s t : Twist) : Prop := axisOf s = 3 ∨ axisOf t = 3 ∨ axisOf s = axisOf t

/-- **Compatible twists commute.** -/
theorem twist_commute_of_compatible (s t : Twist) (h : Compatible s t) :
    s.toMatrix * t.toMatrix = t.toMatrix * s.toMatrix := by
  cases s <;> cases t <;> simp [Compatible, axisOf] at h <;>
    simp [Twist.toMatrix, Matrix.mul_neg, Matrix.neg_mul]

private lemma commute_fold (t : Twist) (u : List Twist) (h : ∀ s ∈ u, Compatible s t) :
    t.toMatrix * fold u = fold u * t.toMatrix := by
  induction u with
  | nil => simp [fold_nil]
  | cons s rest ih =>
    rw [fold_cons, ← Matrix.mul_assoc, ← twist_commute_of_compatible s t (h s (by simp)),
      Matrix.mul_assoc, ih (fun s' hs' => h s' (by simp [hs'])), Matrix.mul_assoc]

/-- **Commuting chemistry: every interleaving folds as the concatenation.** -/
theorem commuting_shuffle_fold (u v : List Twist) (h : ∀ s ∈ u, ∀ t ∈ v, Compatible s t) :
    ∀ w ∈ shuffles u v, fold w = fold u * fold v := by
  induction u generalizing v with
  | nil => intro w hw; simp [shuffles] at hw; subst hw; simp [fold_nil]
  | cons a u ihu =>
    induction v with
    | nil => intro w hw; simp [shuffles_nil_right] at hw; subst hw; simp [fold_nil]
    | cons b v ihv =>
      intro w hw
      simp only [shuffles, List.mem_append, List.mem_map] at hw
      rcases hw with ⟨w', hw', rfl⟩ | ⟨w', hw', rfl⟩
      · rw [fold_cons a w', ihu (b :: v) (fun s hs t ht => h s (by simp [hs]) t ht) w' hw',
          fold_cons a u, Matrix.mul_assoc]
      · rw [fold_cons b w', ihv (fun s hs t ht => h s hs t (by simp [ht])) w' hw', fold_cons b v,
          ← Matrix.mul_assoc, commute_fold b (a :: u) (fun s hs => h s hs b (by simp)),
          Matrix.mul_assoc]

/-- The dressed amplitude of a nuclear channel `U` by a chemical word `v`: the fold summed over
    every interleaving of every history in the channel. -/
noncomputable def interleaved (U : List (List Twist)) (v : List Twist) : M :=
  ((U.map (fun u => ((shuffles u v).map fold).sum))).sum

/-- **Commuting chemistry preserves every cancellation.** If the channel's histories have one
    length, every chemical twist commutes with every nuclear twist, and the channel cancels, the
    interleaved dressing cancels too. -/
theorem commuting_interleaving_preserves_zero (U : List (List Twist)) (v : List Twist) (n : ℕ)
    (hlen : ∀ u ∈ U, u.length = n) (hc : ∀ u ∈ U, ∀ s ∈ u, ∀ t ∈ v, Compatible s t)
    (h0 : (U.map fold).sum = 0) : interleaved U v = 0 := by
  have step : ∀ u ∈ U, ((shuffles u v).map fold).sum =
      (Nat.choose (n + v.length) n : ℂ) • (fold u * fold v) := by
    intro u hu
    rw [List.map_congr_left (commuting_shuffle_fold u v (hc u hu)), List.map_const',
      List.sum_replicate, length_shuffles, hlen u hu, Nat.cast_smul_eq_nsmul]
  unfold interleaved
  rw [List.map_congr_left step]
  have : ∀ (L : List (List Twist)), (L.map (fun u =>
      (Nat.choose (n + v.length) n : ℂ) • (fold u * fold v))).sum =
      (Nat.choose (n + v.length) n : ℂ) • ((L.map fold).sum * fold v) := by
    intro L
    induction L with
    | nil => simp
    | cons x L ih => simp [ih, smul_add, Matrix.add_mul]
  rw [this, h0, Matrix.zero_mul, smul_zero]

/-! ## The exhibited lift -/

/-- **An order channel that cancels.** `σyσx + σxσy = 0`. -/
theorem order_channel_cancels :
    ([[Twist.up, Twist.right], [Twist.right, Twist.up]].map fold).sum = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [fold, twistMatrixFold, Twist.toMatrix, σx, σy, Matrix.mul_apply, Fin.sum_univ_two]

/-- **Interleaving with anticommuting chemistry lifts it.** The completing chemical word `v<`,
    interleaved in every way with `^>` and `>^`, gives `4·I`. -/
theorem interleaving_lifts_order_zero :
    interleaved [[Twist.up, Twist.right], [Twist.right, Twist.up]] [Twist.down, Twist.left] =
      (4 : ℂ) • (1 : M) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [interleaved, shuffles, fold, twistMatrixFold, Twist.toMatrix, σx, σy,
      Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf

/-- The lifted joint histories are closures: `^ > v <` is count-balanced, as is every
    interleaving. -/
theorem lifted_histories_close (h : List Twist)
    (hp : h.Perm ([Twist.up, Twist.right] ++ [Twist.down, Twist.left])) : countBalanced h :=
  (joint_closure_iff_exchange _ _ h hp).mpr (by funext a; fin_cases a <;> rfl)

end QLF.CrossCoupling
