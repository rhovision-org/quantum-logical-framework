import QLF_ChemicalRepresentation

/-!
# QLF_ColourBlindCoupling — colour-blind coupling is gauge-only

[`QLF_ChemicalRepresentation`](QLF_ChemicalRepresentation.lean) proved one direction:
a chemical word made only of gauge twists has the same interleaving weight on every nuclear word
and on its colour relabelling (`gauge_coupling_colour_blind`). This module proves the converse,
registered in [`Chemical_Fusion.md`](../Chemical_Fusion.md) §14 before the proof was written.

* **`weight_closed`.** For the nuclear words `+^r t` (`r` gauge twists, then one twist `t`), the
  weight on `v` is `Σ_k C(k+r, r)·s_t(k)`, where `s_t(k)` is the sign of moving `t` past the
  first `k` letters of `v`.
* **`pascal_system`.** The matrix `C(k+r, r)` (rows `r ≥ c`, columns `k ≤ m`) has trivial kernel.
* **`colour_blind_iff_gauge`.** A chemical word `v` is colour-blind (its weight is unchanged by
  the colour cycle on every nuclear word) **iff every twist of `v` is a gauge twist**.
* **`colour_blind_preserves_zero`.** So colour-blind chemistry commutes with every nuclear twist,
  and by [`QLF_CrossCoupling`](QLF_CrossCoupling.lean) `commuting_interleaving_preserves_zero`
  it lifts no cancellation in a channel whose histories share one length, which includes every
  order channel. Across lengths it can (`QLF_RogueFocusing.cross_length_channel_lifted`).

No axioms. Reading: if electromagnetism is colour-blind, which is the Standard Model's statement
and the §27b amendment's, then a chemical environment cannot lift a nuclear interference zero
between histories of one length by interleaving. That reading rests on the representations of `QLF_ChemicalRepresentation` and on
the interleaving weight as the coupling (CH4).
-/

set_option linter.unusedSectionVars false

namespace QLF.ColourBlindCoupling

open QLF QLF.CrossCoupling QLF.ChemicalRepresentation

/-! ## Recursion for the weight -/

theorem weight_nil_left (v : List Twist) : weight [] v = 1 := by
  simp [weight, sshuf]

theorem weight_nil_right (u : List Twist) : weight u [] = 1 := by
  simp [weight, sshuf_nil_right]

private lemma sum_mul_snd (c : ℤ) (L : List (List Twist × ℤ)) :
    (L.map (fun p => c * p.2)).sum = c * (L.map Prod.snd).sum := by
  induction L with
  | nil => simp
  | cons x L ih => simp [ih, mul_add]

theorem weight_cons_cons (a b : Twist) (u v : List Twist) :
    weight (a :: u) (b :: v) = weight u (b :: v) + crossW b (a :: u) * weight (a :: u) v := by
  simp only [weight, sshuf, List.map_append, List.map_map, List.sum_append]
  congr 1
  rw [← sum_mul_snd]
  rfl

/-! ## The weight of `+^r t` -/

/-- The sign of moving `t` past the first `k` letters of `v`. -/
def sg (t : Twist) (v : List Twist) (k : ℕ) : ℤ := ((v.take k).map (eps t)).prod

@[simp] theorem sg_zero (t : Twist) (v : List Twist) : sg t v 0 = 1 := by simp [sg]

@[simp] theorem sg_succ (t b : Twist) (v : List Twist) (k : ℕ) :
    sg t (b :: v) (k + 1) = eps t b * sg t v k := by simp [sg]

private lemma eps_plus (b : Twist) : eps Twist.plus b = 1 := by cases b <;> decide

theorem crossW_rep (b t : Twist) (r : ℕ) :
    crossW b (List.replicate r Twist.plus ++ [t]) = eps t b := by
  induction r with
  | zero => simp [crossW]
  | succ r ih => simp [List.replicate_succ, crossW, eps_plus, ih]

private lemma choose_step (j r : ℕ) :
    (Nat.choose (j + 1 + (r + 1)) (r + 1) : ℤ) =
      Nat.choose (j + 1 + r) r + Nat.choose (j + (r + 1)) (r + 1) := by
  rw [show j + 1 + (r + 1) = (j + 1 + r) + 1 by omega, Nat.choose_succ_succ',
    show j + 1 + r = j + (r + 1) by omega]
  push_cast
  ring_nf

/-- **The weight of `+^r t` on `v`** is `Σ_k C(k+r, r)·s_t(k)`. -/
theorem weight_closed (t : Twist) (v : List Twist) : ∀ r : ℕ,
    weight (List.replicate r Twist.plus ++ [t]) v =
      ∑ k ∈ Finset.range (v.length + 1), (Nat.choose (k + r) r : ℤ) * sg t v k := by
  induction v with
  | nil => intro r; simp [weight_nil_right]
  | cons b v ih =>
    intro r
    induction r with
    | zero =>
      have h0 := ih 0
      simp only [List.replicate_zero, List.nil_append] at h0 ⊢
      rw [weight_cons_cons, weight_nil_left, h0, List.length_cons,
        Finset.sum_range_succ' (fun k => (Nat.choose (k + 0) 0 : ℤ) * sg t (b :: v) k)]
      simp [crossW, Finset.mul_sum]
      ring
    | succ r ihr =>
      have h1 := ih (r + 1)
      rw [List.replicate_succ, List.cons_append] at h1 ⊢
      rw [weight_cons_cons, ← List.cons_append, ← List.replicate_succ, crossW_rep,
        List.replicate_succ, List.cons_append, h1, ihr, List.length_cons,
        Finset.sum_range_succ', Finset.sum_range_succ' (fun k => _ * sg t (b :: v) k)]
      simp only [sg_succ, sg_zero, choose_step, add_mul, Finset.sum_add_distrib, Finset.mul_sum]
      simp only [Nat.zero_add, Nat.choose_self, Nat.cast_one]
      ring_nf
      simp only [Nat.add_right_comm 1 _ r]
      have hc : ∀ x, ((1 + r + x).choose r : ℤ) * eps t b * sg t v x =
          eps t b * ((1 + r + x).choose r : ℤ) * sg t v x := fun x => by ring
      simp only [hc]
      ring

/-! ## The Pascal system has trivial kernel -/

theorem pascal_system (m : ℕ) : ∀ (c : ℕ) (g : ℕ → ℤ),
    (∀ r, c ≤ r → ∑ k ∈ Finset.range (m + 1), (Nat.choose (k + r) r : ℤ) * g k = 0) →
      ∀ k ≤ m, g k = 0 := by
  induction m with
  | zero =>
    intro c g h k hk
    have := h c le_rfl
    simp at this
    rw [show k = 0 by omega]
    exact this
  | succ m ih =>
    intro c g h
    have h' : ∀ r, c + 1 ≤ r →
        ∑ j ∈ Finset.range (m + 1), (Nat.choose (j + r) r : ℤ) * g (j + 1) = 0 := by
      intro r hr
      obtain ⟨r', rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
      have h1 := h (r' + 1) (by omega)
      have h0 := h r' (by omega)
      rw [Finset.sum_range_succ'] at h1 h0
      simp only [choose_step, add_mul, Finset.sum_add_distrib] at h1
      simp only [Nat.zero_add, Nat.choose_self, Nat.cast_one] at h1 h0
      linarith
    have hs := ih (c + 1) (fun j => g (j + 1)) h'
    intro k hk
    cases k with
    | succ k => exact hs k (by omega)
    | zero =>
      have h0 := h c le_rfl
      rw [Finset.sum_range_succ'] at h0
      have hz : ∑ j ∈ Finset.range (m + 1), (Nat.choose (j + 1 + c) c : ℤ) * g (j + 1) = 0 :=
        Finset.sum_eq_zero (fun j hj => by
          rw [hs j (by simp at hj; omega), mul_zero])
      rw [hz] at h0
      simpa using h0

/-! ## Colour-blind iff gauge-only -/

/-- A chemical word is **colour-blind** when its interleaving weight is unchanged by the colour
    cycle on every nuclear word. -/
def ColourBlind (v : List Twist) : Prop :=
  ∀ u : List Twist, weight (u.map QLF.BaryonWinding.cycTwist) v = weight u v

private lemma map_rep (r : ℕ) (t : Twist) :
    (List.replicate r Twist.plus ++ [t]).map QLF.BaryonWinding.cycTwist =
      List.replicate r Twist.plus ++ [QLF.BaryonWinding.cycTwist t] := by
  simp [List.map_replicate, QLF.BaryonWinding.cycTwist]

private lemma signs_agree (v : List Twist) (h : ColourBlind v) (t : Twist) :
    ∀ k ≤ v.length, sg (QLF.BaryonWinding.cycTwist t) v k = sg t v k := by
  have := pascal_system v.length 0
    (fun k => sg (QLF.BaryonWinding.cycTwist t) v k - sg t v k) (by
      intro r _
      have hr := h (List.replicate r Twist.plus ++ [t])
      rw [map_rep, weight_closed, weight_closed] at hr
      simp only [mul_sub, Finset.sum_sub_distrib, hr, sub_self])
  intro k hk
  exact sub_eq_zero.mp (this k hk)

theorem gauge_of_signs (v : List Twist)
    (h : ∀ k ≤ v.length, sg Twist.up v k = sg Twist.right v k ∧
      sg Twist.slash v k = sg Twist.up v k) : ∀ t ∈ v, axisOf t = 3 := by
  induction v with
  | nil => simp
  | cons b v ih =>
    have h1 := h 1 (by simp)
    simp only [sg_succ, sg_zero, mul_one] at h1
    have hb : axisOf b = 3 := by revert h1; cases b <;> decide
    have he : ∀ t, eps t b = 1 := by intro t; simp [eps, anti, hb]
    intro t ht
    rcases List.mem_cons.mp ht with rfl | ht
    · exact hb
    · refine ih (fun k hk => ?_) t ht
      have := h (k + 1) (by simp; omega)
      simpa only [sg_succ, he, one_mul] using this

/-- **Colour-blind iff gauge-only.** A chemical word keeps its weight under the colour cycle on
    every nuclear word exactly when all its twists are gauge twists. -/
theorem colour_blind_iff_gauge (v : List Twist) : ColourBlind v ↔ ∀ t ∈ v, axisOf t = 3 := by
  constructor
  · intro h
    apply gauge_of_signs
    intro k hk
    exact ⟨signs_agree v h Twist.right k hk, signs_agree v h Twist.up k hk⟩
  · intro hv u
    exact gauge_coupling_colour_blind u v hv

/-- **Colour-blind chemistry lifts no cancellation.** If a nuclear order channel of one length
    cancels, interleaving a colour-blind chemical word leaves it cancelled. -/
theorem colour_blind_preserves_zero (U : List (List Twist)) (v : List Twist) (n : ℕ)
    (hlen : ∀ u ∈ U, u.length = n) (hv : ColourBlind v) (h0 : (U.map fold).sum = 0) :
    interleaved U v = 0 :=
  commuting_interleaving_preserves_zero U v n hlen
    (fun _ _ _ _ t ht => Or.inr (Or.inl ((colour_blind_iff_gauge v).mp hv t ht))) h0

end QLF.ColourBlindCoupling
