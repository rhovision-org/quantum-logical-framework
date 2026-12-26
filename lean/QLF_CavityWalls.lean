import QLF_SignedCensusGrowth

set_option linter.unusedVariables false

/-!
# QLF_CavityWalls — **a wall can only remove ways to close, and one wall removes exactly the cancellation**

Companion to [`Discoveries_2026.md`](../Discoveries_2026.md) §10, part of the
[Quantum Logical Framework (QLF)](../README.md). ZFA is equal and opposite quantum logical action
with zero free energy, the principle of QLF.

A **passive wall** forbids some sites of the closure walk on `ℤ⁴` and changes nothing else: a history
survives if every site it lands on is open (`Stays`). `waysIn` counts the surviving histories,
`ampIn` sums their phases.

* **`waysIn_mono`, `waysIn_le_ways`** — closing sites never adds a way to close.
* **`amp_silent_zero`** — call a site *silent* when at least two of its three spatial coordinates are
  odd. The signed amplitude between a silent site and the origin is zero at every length: the orders
  in which it can be reached cancel exactly.
* **`ampIn_eq_amp`** — so walls on silent sites, all of them or any choice of them, leave the signed
  census exactly unchanged.
* **`ampIn_eq_waysIn`** — with every silent site walled off, all surviving closures of length `2m`
  carry the same phase `(−1)^m`.
* **`signed_census_counts_quiet_closures`** — hence `|A_{2m}|` *is a number of histories*: the
  closures that never visit a silent site. Everything else in the census cancels.
* **`quiet_wall_le_free`** — any further wall inside the quiet sites can only lower the signed
  census.

Scope: a wall here is a set of forbidden sites. That a laboratory cavity acts on a material as such a
set is a reading, not a theorem. No axioms.
-/

namespace QLF.CavityWalls

open QLF QLF.PhaseRule QLF.EdgeSign QLF.StationaryPhase QLF.SignedCensusGrowth Finset

-- ==========================================
-- 1. Histories that stay in the open region
-- ==========================================

/-- Every site a history lands on, walking from `x`, is open. -/
def Stays (Ω : Pos → Prop) : Pos → List Twist → Prop
  | _, [] => True
  | x, t :: u => Ω (stepPos x t) ∧ Stays Ω (stepPos x t) u

theorem Stays.mono {Ω Ω' : Pos → Prop} (h : ∀ x, Ω x → Ω' x) (u : List Twist) :
    ∀ x, Stays Ω x u → Stays Ω' x u := by
  induction u with
  | nil => intro x _; trivial
  | cons t u ih => intro x hx; exact ⟨h _ hx.1, ih _ hx.2⟩

open Classical in
/-- The signed census from `x` to `z` inside the open region `Ω`. -/
noncomputable def ampIn (Ω : Pos → Prop) (m : ℕ) (x z : Pos) : ℤ :=
  ∑ u ∈ paths m, if Stays Ω x u ∧ positionFrom x u = z then connAux x u else 0

open Classical in
/-- The number of ways from `x` to `z` inside the open region `Ω`. -/
noncomputable def waysIn (Ω : Pos → Prop) (m : ℕ) (x z : Pos) : ℤ :=
  ∑ u ∈ paths m, if Stays Ω x u ∧ positionFrom x u = z then 1 else 0

/-- **Opening sites never removes a way; closing them never adds one.** -/
theorem waysIn_mono {Ω Ω' : Pos → Prop} (h : ∀ x, Ω x → Ω' x) (m : ℕ) (x z : Pos) :
    waysIn Ω m x z ≤ waysIn Ω' m x z := by
  unfold waysIn
  refine Finset.sum_le_sum (fun u _ => ?_)
  by_cases h1 : Stays Ω x u ∧ positionFrom x u = z
  · rw [ite_eq_left h1, ite_eq_left ⟨h1.1.mono h, h1.2⟩]
  · rw [ite_eq_right h1]; split_ifs <;> norm_num

/-- **A wall never adds a way to close.** -/
theorem waysIn_le_ways (Ω : Pos → Prop) (m : ℕ) (x z : Pos) : waysIn Ω m x z ≤ ways m x z := by
  unfold waysIn ways
  rw [Finset.sum_filter]
  refine Finset.sum_le_sum (fun u _ => ?_)
  by_cases h1 : Stays Ω x u ∧ positionFrom x u = z
  · rw [ite_eq_left h1, ite_eq_left h1.2]
  · rw [ite_eq_right h1]; split_ifs <;> norm_num

theorem waysIn_nonneg (Ω : Pos → Prop) (m : ℕ) (x z : Pos) : 0 ≤ waysIn Ω m x z := by
  unfold waysIn; exact Finset.sum_nonneg (fun u _ => by split_ifs <;> norm_num)

open Classical in
/-- First-step recursion inside a region. -/
theorem ampIn_succ (Ω : Pos → Prop) (m : ℕ) (x z : Pos) :
    ampIn Ω (m + 1) x z
      = ∑ t : Twist, if Ω (stepPos x t) then edgeSign x t * ampIn Ω m (stepPos x t) z else 0 := by
  unfold ampIn paths
  rw [RelativityScale.sum_words_succ]
  refine Finset.sum_congr rfl (fun t _ => ?_)
  by_cases h : Ω (stepPos x t)
  · rw [ite_eq_left h, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun u _ => ?_)
    by_cases h1 : Stays Ω (stepPos x t) u ∧ positionFrom (stepPos x t) u = z
    · rw [ite_eq_left h1, ite_eq_left ⟨⟨h, h1.1⟩, h1.2⟩]; rfl
    · rw [ite_eq_right h1, ite_eq_right (fun h2 => h1 ⟨h2.1.2, h2.2⟩), mul_zero]
  · rw [ite_eq_right h]
    exact Finset.sum_eq_zero (fun u _ => ite_eq_right (fun h2 => h h2.1.1))

/-- First-step recursion in free space. -/
theorem amp_step (m : ℕ) (x z : Pos) :
    amp (m + 1) x z = ∑ t : Twist, edgeSign x t * amp m (stepPos x t) z := by
  rw [amp_eq_sum]
  unfold paths
  rw [RelativityScale.sum_words_succ]
  refine Finset.sum_congr rfl (fun t _ => ?_)
  rw [amp_eq_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun u _ => ?_)
  by_cases h : positionFrom (stepPos x t) u = z
  · rw [ite_eq_left h, ite_eq_left (show positionFrom x (t :: u) = z from h)]; rfl
  · rw [ite_eq_right h, ite_eq_right (show ¬ positionFrom x (t :: u) = z from h), mul_zero]

-- ==========================================
-- 2. Silent sites
-- ==========================================

/-- A **quiet** site has at most one odd spatial coordinate; the others are **silent**. -/
def Quiet (x : Pos) : Prop :=
  (Even (x .X) ∧ Even (x .Y)) ∨ (Even (x .X) ∧ Even (x .Z)) ∨ (Even (x .Y) ∧ Even (x .Z))

/-- All three spatial coordinates are even. -/
def AllEven (x : Pos) : Prop := Even (x .X) ∧ Even (x .Y) ∧ Even (x .Z)

/-- `ψ` lives on the sites whose spatial coordinates are all even. -/
def EvenSupp (ψ : Pos → ℤ) : Prop := ∀ x, ¬ AllEven x → ψ x = 0

theorem EvenSupp.add {ψ φ : Pos → ℤ} (h : EvenSupp ψ) (h' : EvenSupp φ) : EvenSupp (ψ + φ) := by
  intro x hx; rw [Pi.add_apply, h x hx, h' x hx, add_zero]

theorem EvenSupp.DI {ψ : Pos → ℤ} (h : EvenSupp ψ) : EvenSupp (D .I ψ) := by
  intro x hx
  have k : ∀ s, ψ (sh x .I s) = 0 := fun s => h _ (fun hy => hx (by simpa [AllEven, sh] using hy))
  rw [D_apply, k, k]; ring

theorem EvenSupp.Dsq {ψ : Pos → ℤ} (h : EvenSupp ψ) (a : Axis) : EvenSupp ((D a ^ 2) ψ) := by
  intro x hx
  have k : ∀ s t : ℤ, Even (s + t) → ψ (sh (sh x a s) a t) = 0 := by
    intro s t hst
    refine h _ (fun hy => hx ?_)
    have e : ∀ n : ℤ, Even (n + s + t) → Even n := fun n hn => by
      rw [add_assoc] at hn; exact (Int.even_add.1 hn).2 hst
    obtain ⟨h1, h2, h3⟩ := hy
    cases a <;> simp only [sh, ite_true, ite_false, reduceCtorEq] at h1 h2 h3 <;>
      first
        | exact ⟨h1, h2, h3⟩
        | exact ⟨e _ h1, h2, h3⟩
        | exact ⟨h1, e _ h2, h3⟩
        | exact ⟨h1, h2, e _ h3⟩
  rw [sq, D_mul, k 1 1 (by decide), k 1 (-1) (by decide), k (-1) 1 (by decide),
    k (-1) (-1) (by decide)]
  ring

/-- One spatial step from the all-even sites never reaches a silent site. -/
theorem hop_silent {ψ : Pos → ℤ} (h : EvenSupp ψ) {x : Pos} (hx : ¬ Quiet x) (a : Axis) :
    D a ψ x = 0 := by
  have k : ∀ s, ψ (sh x a s) = 0 := by
    intro s
    refine h _ (fun hy => hx ?_)
    obtain ⟨h1, h2, h3⟩ := hy
    cases a <;> simp only [sh, ite_true, ite_false, reduceCtorEq] at h1 h2 h3
    · exact Or.inl ⟨h1, h2⟩
    · exact Or.inr (Or.inr ⟨h2, h3⟩)
    · exact Or.inr (Or.inl ⟨h1, h3⟩)
    · exact Or.inl ⟨h1, h2⟩
  rw [D_apply, k, k]; ring

/-- At every length the amplitude to the origin is an all-even part plus one spatial hop of an
    all-even part. -/
theorem amp_split (m : ℕ) : ∃ e f : Pos → ℤ, EvenSupp e ∧ EvenSupp f ∧
    (fun y => amp m y 0) = e + (D .X + D .Y + D .Z) f := by
  induction m with
  | zero =>
      refine ⟨fun y => amp 0 y 0, 0, ?_, fun _ _ => rfl, by rw [map_zero, add_zero]⟩
      intro y hy
      have hne : y ≠ 0 := by rintro rfl; exact hy ⟨Even.zero, Even.zero, Even.zero⟩
      show amp 0 y 0 = 0
      rw [amp_eq_sum]
      refine Finset.sum_eq_zero (fun u hu => ite_eq_right (fun h => hne ?_))
      have hl : u = [] := List.length_eq_zero_iff.1 (by simpa [paths, mem_words] using hu)
      rw [hl] at h; exact h
  | succ m ih =>
      obtain ⟨e, f, he, hf, h⟩ := ih
      refine ⟨D .I e + ((D .X ^ 2) f + ((D .Y ^ 2) f + (D .Z ^ 2) f)), e + D .I f,
        he.DI.add ((hf.Dsq _).add ((hf.Dsq _).add (hf.Dsq _))), he.add hf.DI, ?_⟩
      have hs : (fun y => amp (m + 1) y 0)
          = (D .I + (D .X + D .Y + D .Z)) (fun y => amp m y 0) := funext fun x => amp_succ m x 0
      have hc : D .I ((D .X + D .Y + D .Z) f) = (D .X + D .Y + D .Z) (D .I f) :=
        LinearMap.congr_fun (((comm_I .X).add_right (comm_I .Y)).add_right (comm_I .Z)).eq f
      have hq : (D .X + D .Y + D .Z) ((D .X + D .Y + D .Z) f)
          = (D .X ^ 2) f + ((D .Y ^ 2) f + (D .Z ^ 2) f) := by
        have := LinearMap.congr_fun spatial_sq f
        rwa [sq, Module.End.mul_apply] at this
      rw [hs, h, map_add, LinearMap.add_apply, LinearMap.add_apply (D .I), hc, hq, map_add]
      abel

/-- **Silent sites carry no signed amplitude**, at any length. -/
theorem amp_silent_zero (m : ℕ) {y : Pos} (hy : ¬ Quiet y) : amp m y 0 = 0 := by
  obtain ⟨e, f, he, hf, h⟩ := amp_split m
  have h1 : e y = 0 := he y (fun h' => hy (Or.inl ⟨h'.1, h'.2.1⟩))
  have h2 := congrFun h y
  simp only [Pi.add_apply, LinearMap.add_apply, h1, hop_silent hf hy] at h2
  simpa using h2

/-- **Walls on silent sites leave the signed census unchanged**, whichever of them are closed. -/
theorem ampIn_eq_amp {Ω : Pos → Prop} (hΩ : ∀ y, Quiet y → Ω y) (m : ℕ) :
    ∀ y, ampIn Ω m y 0 = amp m y 0 := by
  classical
  induction m with
  | zero =>
      intro y
      rw [amp_eq_sum]; unfold ampIn
      refine Finset.sum_congr rfl (fun u hu => ?_)
      have hl : u = [] := List.length_eq_zero_iff.1 (by simpa [paths, mem_words] using hu)
      subst hl
      by_cases h : positionFrom y [] = 0
      · rw [ite_eq_left h, ite_eq_left ⟨trivial, h⟩]
      · rw [ite_eq_right h, ite_eq_right (fun h' => h h'.2)]
  | succ m ih =>
      intro y
      rw [ampIn_succ, amp_step]
      refine Finset.sum_congr rfl (fun t _ => ?_)
      by_cases h : Ω (stepPos y t)
      · rw [ite_eq_left h, ih]
      · rw [ite_eq_right h, amp_silent_zero m (fun hq => h (hΩ _ hq)), mul_zero]

-- ==========================================
-- 3. Quiet closures all carry one phase
-- ==========================================

/-- A step between quiet sites reads no inversion sign. -/
theorem quiet_edge {x : Pos} {t : Twist} (hx : Quiet x) (hy : Quiet (stepPos x t)) :
    edgeSign x t = twistStep t := by
  have key : edgeParity (posMod x) (axisOf t) = 0 := by
    have c : ∀ n : ℤ, Even n → ((n : ℤ) : ZMod 2) = 0 := fun n hn =>
      (ZMod.intCast_zmod_eq_zero_iff_dvd n 2).2 (by exact_mod_cast hn.two_dvd)
    have o : ∀ n : ℤ, ¬ Even n → ((n : ℤ) : ZMod 2) = 1 := fun n hn => by
      obtain ⟨k, rfl⟩ := Int.not_even_iff_odd.1 hn
      push_cast; rw [show (2 : ZMod 2) = 0 from rfl]; ring
    have hs : twistStep t = 1 ∨ twistStep t = -1 := by cases t <;> decide
    have p : ∀ n : ℤ, Even (n + twistStep t) ↔ ¬ Even n := fun n => by
      rcases hs with h | h <;> rw [h] <;> simp [Int.even_add, parity_simps]
    unfold Quiet at hx hy
    cases ha : axisOf t <;> simp only [stepPos, ha, ite_true, ite_false, reduceCtorEq, p] at hy <;>
      simp only [edgeParity, posMod]
    · by_cases h1 : Even (x .X) <;> by_cases h2 : Even (x .Y) <;> by_cases h3 : Even (x .Z) <;>
        simp_all
    · by_cases h1 : Even (x .X) <;> by_cases h2 : Even (x .Y) <;> by_cases h3 : Even (x .Z) <;>
        simp_all
  unfold edgeSign; rw [key]; simp [sgn]

/-- A history between quiet sites has the phase `(−1)^n`, with `n` its number of backward steps,
    which its endpoint and length fix. -/
theorem quiet_phase (u : List Twist) : ∀ x : Pos, Quiet x → Stays Quiet x u →
    ∃ n : ℕ, connAux x u = (-1) ^ n ∧
      ∑ b, positionFrom x u b = ∑ b, x b + u.length - 2 * n := by
  induction u with
  | nil => intro x _ _; exact ⟨0, rfl, by simp [positionFrom]⟩
  | cons t u ih =>
      intro x hx hs
      obtain ⟨n, h1, h2⟩ := ih _ hs.1 hs.2
      have hsum : ∑ b, stepPos x t b = ∑ b, x b + twistStep t := by
        have e : ∀ b, stepPos x t b = x b + if axisOf t = b then twistStep t else 0 := by
          intro b; unfold stepPos; split_ifs <;> ring
        rw [Finset.sum_congr rfl (fun b _ => e b), Finset.sum_add_distrib, Finset.sum_ite_eq]
        simp
      have hs1 : twistStep t = 1 ∨ twistStep t = -1 := by cases t <;> decide
      have hc : connAux x (t :: u) = twistStep t * connAux (stepPos x t) u := by
        show edgeSign x t * _ = _; rw [quiet_edge hx hs.1]
      have hp : positionFrom x (t :: u) = positionFrom (stepPos x t) u := rfl
      rcases hs1 with h | h
      · refine ⟨n, by rw [hc, h, h1, one_mul], ?_⟩
        rw [hp, h2, hsum, h, List.length_cons]; push_cast; ring
      · refine ⟨n + 1, by rw [hc, h, h1, pow_succ]; ring, ?_⟩
        rw [hp, h2, hsum, h, List.length_cons]; push_cast; ring

theorem quiet_zero : Quiet 0 := Or.inl ⟨Even.zero, Even.zero⟩

/-- **Behind a wall that closes every silent site, nothing cancels**: every surviving closure of
    length `2m` has phase `(−1)^m`. -/
theorem ampIn_eq_waysIn {Ω : Pos → Prop} (hΩ : ∀ y, Ω y → Quiet y) (m : ℕ) :
    ampIn Ω (m + m) 0 0 = (-1) ^ m * waysIn Ω (m + m) 0 0 := by
  unfold ampIn waysIn
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun u hu => ?_)
  by_cases h : Stays Ω 0 u ∧ positionFrom 0 u = 0
  · rw [ite_eq_left h, ite_eq_left h, mul_one]
    obtain ⟨n, h1, h2⟩ := quiet_phase u 0 quiet_zero (h.1.mono hΩ)
    have hl : u.length = m + m := by simpa [paths, mem_words] using hu
    rw [h.2, hl] at h2
    simp only [Pi.zero_apply, Finset.sum_const_zero] at h2
    push_cast at h2
    rw [h1, show n = m by omega]
  · rw [ite_eq_right h, ite_eq_right h, mul_zero]

/-- **The signed census is a count of histories**: `A_{2m} = (−1)^m` times the number of closures
    that never visit a silent site. All the rest cancel. -/
theorem signed_census_counts_quiet_closures (m : ℕ) :
    amp (m + m) 0 0 = (-1) ^ m * waysIn Quiet (m + m) 0 0 := by
  rw [← ampIn_eq_amp (fun _ h => h) (m + m) 0, ampIn_eq_waysIn (fun _ h => h)]

theorem abs_amp_eq_quiet (m : ℕ) : |amp (m + m) 0 0| = waysIn Quiet (m + m) 0 0 := by
  rw [signed_census_counts_quiet_closures, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_nonneg (waysIn_nonneg _ _ _ _)]

/-- **What the silent wall does**: the signed census is untouched, every surviving way carries it,
    and the ways that are lost are exactly those that cancelled. -/
theorem silent_wall (m : ℕ) :
    ampIn Quiet (m + m) 0 0 = amp (m + m) 0 0 ∧
      |ampIn Quiet (m + m) 0 0| = waysIn Quiet (m + m) 0 0 ∧
      waysIn Quiet (m + m) 0 0 ≤ ways (m + m) 0 0 := by
  refine ⟨ampIn_eq_amp (fun _ h => h) _ _, ?_, waysIn_le_ways _ _ _ _⟩
  rw [ampIn_eq_amp (fun _ h => h), abs_amp_eq_quiet]

/-- **Beyond that, walls only lower the signed census.** -/
theorem quiet_wall_le_free {Ω : Pos → Prop} (hΩ : ∀ y, Ω y → Quiet y) (m : ℕ) :
    |ampIn Ω (m + m) 0 0| ≤ |amp (m + m) 0 0| := by
  rw [abs_amp_eq_quiet, ampIn_eq_waysIn hΩ, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_nonneg (waysIn_nonneg _ _ _ _)]
  exact waysIn_mono hΩ _ _ _

end QLF.CavityWalls
