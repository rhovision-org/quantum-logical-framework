import QLF_DiscreteTwistor
import QLF_EdgeSign

set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

/-!
# QLF_ZFAHedron — midpoint cells and reflection positivity of the signed census (issue #406, T2)

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Write-up:
[`Twistors_In_QLF.md`](../Twistors_In_QLF.md) §8.

The amplituhedron's positivity has two parts: the canonical form is positive inside the geometry,
and a triangulation tiles the geometry into cells without overlap. This module proves a discrete
version for the **signed closure census**
`A_{2n} = Σ_{closed w, |w| = 2n} (fold of w)`, where each closed history folds to `±I`.

## Results (no axioms)

* **`census_eq_int`** — the matrix census is the integer `A_{2n}` (`signedCensus n`, a sum of
  edge-holonomy phases) times `I`, by `fold_eq_connectionPhase`.
* **`census_reflection`** — **the midpoint tiling.** Cut every closed history of length `2n` at its
  midpoint `x`. Each closed history lies in exactly one cell, and
  `(−1)^n · census_{2n} = Σ_x S_x S_x†`, where `S_x` (`cell n x`) is the summed fold of the
  length-`n` histories reaching `x`. The second half of a closed history is the reversed conjugate
  (`rc`) of a history reaching `x`, and `fold_rc` turns it into `(−1)^n S_x†`.
* **`census_psd`** — so `(−1)^n · census_{2n}` is a sum of positive semidefinite cells: a finite
  midpoint Gram-positivity analogue of reflection positivity. The Osterwalder–Schrader reflection
  kernel over general positive-time observables, and reconstruction, are not established here.
* **`signedCensus_pos`** — **`1 ≤ (−1)^n A_{2n}` for every `n`.** The cell of the straight time-like
  history `+ⁿ` is exactly `I` (`cell_axis`), and every other cell adds a nonnegative trace.
* **`history_sign_flips`** — positivity is a property of cells, not of histories: the closure
  `^>v<` (`n = 2`) folds to `−I`, opposite to `(−1)^2`. (Numerically, 24 of the 168 length-4 closures
  and 1488 of the 5120 length-6 closures flip; [`zfa_hedron_census.py`](../zfa_hedron_census.py).)

## Scope

This is the census of closed histories, graded by length. It is not the amplituhedron's canonical
form on a Grassmannian, and it says nothing about scattering amplitudes until a rendering map exists
(T5, B-OPEN). The tiling by midpoints is one triangulation; whether other cuts give positive cells
is not addressed.
-/

namespace QLF.ZFAHedron

open QLF QLF.RelativityScale QLF.DiscreteTwistor QLF.EdgeSign Finset Matrix
open scoped ComplexOrder

-- ==========================================
-- §1  Reversed conjugates
-- ==========================================

/-- The reversed conjugate of a history: conjugate every twist and reverse the order. -/
def rc (v : List Twist) : List Twist := (v.map Twist.conj).reverse

theorem conj_conj (t : Twist) : t.conj.conj = t := by cases t <;> rfl

theorem rc_rc (v : List Twist) : rc (rc v) = v := by
  simp [rc, List.map_reverse, List.map_map, Function.comp_def, conj_conj]

theorem length_rc (v : List Twist) : (rc v).length = v.length := by simp [rc]

theorem disp_append (u v : List Twist) : disp (u ++ v) = disp u + disp v := by
  funext i; simp [disp]

theorem disp_rc (v : List Twist) : disp (rc v) = -disp v := by
  funext i
  have h1 : disp (v.map Twist.conj).reverse i = disp (v.map Twist.conj) i := by
    simp [disp, List.map_reverse, List.sum_reverse]
  simp only [rc, h1, disp_conj, Pi.neg_apply]

theorem fold_cons (t : Twist) (w : List Twist) :
    twistMatrixFold (t :: w) = t.toMatrix * twistMatrixFold w := rfl

theorem fold_append (u v : List Twist) :
    twistMatrixFold (u ++ v) = twistMatrixFold u * twistMatrixFold v := by
  induction u with
  | nil => simp [twistMatrixFold]
  | cons t u ih => rw [List.cons_append, fold_cons, fold_cons, ih, mul_assoc]

theorem toMatrix_conj (t : Twist) : t.conj.toMatrix = -t.toMatrix := by
  cases t <;> simp [Twist.conj, Twist.toMatrix]

theorem sigma_x_herm : σxᴴ = σx := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [σx, conjTranspose_apply]

theorem sigma_y_herm : σyᴴ = σy := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [σy, conjTranspose_apply]

theorem sigma_z_herm : σzᴴ = σz := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [σz, conjTranspose_apply]

theorem toMatrix_herm (t : Twist) : t.toMatrixᴴ = t.toMatrix := by
  cases t <;> simp [Twist.toMatrix, conjTranspose_neg, sigma_x_herm, sigma_y_herm, sigma_z_herm]

/-- **The reversed conjugate folds to `(−1)^n` times the adjoint.** -/
theorem fold_rc (v : List Twist) :
    twistMatrixFold (rc v) = ((-1 : ℂ) ^ v.length) • (twistMatrixFold v)ᴴ := by
  induction v with
  | nil => simp [rc, twistMatrixFold]
  | cons t v ih =>
    have hrc : rc (t :: v) = rc v ++ [t.conj] := by simp [rc]
    have h1 : twistMatrixFold [t.conj] = -t.toMatrix := by
      rw [fold_cons, toMatrix_conj]; simp [twistMatrixFold]
    rw [hrc, fold_append, ih, h1, fold_cons t v, conjTranspose_mul, toMatrix_herm,
      List.length_cons, pow_succ, smul_mul_assoc, mul_neg, mul_smul, neg_one_smul, smul_neg]

-- ==========================================
-- §2  Splitting a word sum at the midpoint
-- ==========================================

theorem sum_words_add {β : Type} [AddCommMonoid β] (m n : ℕ) (f : List Twist → β) :
    ∑ w ∈ words Twist (m + n), f w = ∑ u ∈ words Twist m, ∑ v ∈ words Twist n, f (u ++ v) := by
  induction m generalizing f with
  | zero => simp [words]
  | succ m ih =>
    rw [Nat.succ_add, sum_words_succ, sum_words_succ]
    apply Finset.sum_congr rfl
    intro t _
    rw [ih (fun w => f (t :: w))]
    rfl

theorem sum_rc {β : Type} [AddCommMonoid β] (n : ℕ) (g : List Twist → β) :
    ∑ v ∈ words Twist n, g (rc v) = ∑ v ∈ words Twist n, g v := by
  apply Finset.sum_nbij' rc rc
  · intro a ha; rw [mem_words] at ha ⊢; rw [length_rc]; exact ha
  · intro a ha; rw [mem_words] at ha ⊢; rw [length_rc]; exact ha
  · intro a _; exact rc_rc a
  · intro a _; exact rc_rc a
  · intro a _; rfl

-- ==========================================
-- §3  The census, the cells, the tiling
-- ==========================================

/-- The matrix census of closed histories of length `2n`. -/
noncomputable def census (n : ℕ) : M :=
  ∑ w ∈ words Twist (n + n), if disp w = 0 then twistMatrixFold w else 0

/-- The integer signed census `A_{2n}`: the edge-holonomy phases of the closed histories. -/
def signedCensus (n : ℕ) : ℤ :=
  ∑ w ∈ words Twist (n + n), if disp w = 0 then connectionPhase w else 0

/-- The cell at midpoint `x`: the summed fold of the length-`n` histories that reach `x`. -/
noncomputable def cell (n : ℕ) (x : Fin 4 → ℤ) : M :=
  ∑ u ∈ words Twist n, if disp u = x then twistMatrixFold u else 0

/-- The midpoints reached at step `n`. -/
def mids (n : ℕ) : Finset (Fin 4 → ℤ) := (words Twist n).image disp

/-- The census is the integer `A_{2n}` times `I`. -/
theorem census_eq_int (n : ℕ) : census n = ((signedCensus n : ℤ) : ℂ) • (1 : M) := by
  unfold census signedCensus
  rw [Int.cast_sum, Finset.sum_smul]
  apply Finset.sum_congr rfl
  intro w _
  split_ifs with h
  · have hb : countBalanced w := (countBalanced_iff_disp_zero w).mpr (fun i => congrFun h i)
    exact fold_eq_connectionPhase hb
  · simp

/-- The Gram form of the census. -/
noncomputable def gram (n : ℕ) : M :=
  ∑ u ∈ words Twist n, ∑ v ∈ words Twist n,
    if disp u = disp v then twistMatrixFold u * (twistMatrixFold v)ᴴ else 0

theorem census_eq_gram (n : ℕ) : ((-1 : ℂ) ^ n) • census n = gram n := by
  unfold census gram
  rw [sum_words_add, Finset.smul_sum]
  apply Finset.sum_congr rfl
  intro u _
  rw [← sum_rc n, Finset.smul_sum]
  apply Finset.sum_congr rfl
  intro v hv
  rw [mem_words] at hv
  rw [disp_append, disp_rc, fold_append, fold_rc, hv]
  have hiff : (disp u + -disp v = 0) ↔ (disp u = disp v) := by
    constructor
    · intro h; have := congrArg (· + disp v) h; simpa using this
    · intro h; rw [h]; simp
  by_cases h : disp u = disp v
  · rw [if_pos (hiff.mpr h), if_pos h, mul_smul_comm, smul_smul, ← pow_add, ← two_mul, pow_mul]
    simp
  · rw [if_neg (fun h' => h (hiff.mp h')), if_neg h, smul_zero]

theorem gram_eq_cells (n : ℕ) : gram n = ∑ x ∈ mids n, cell n x * (cell n x)ᴴ := by
  have hR : (∑ x ∈ mids n, cell n x * (cell n x)ᴴ) =
      ∑ x ∈ mids n, ∑ u ∈ words Twist n, ∑ v ∈ words Twist n,
        (if disp u = x then twistMatrixFold u else 0) *
          (if disp v = x then twistMatrixFold v else 0)ᴴ := by
    unfold cell
    simp_rw [conjTranspose_sum, Finset.sum_mul_sum]
  rw [hR, Finset.sum_comm]
  unfold gram
  apply Finset.sum_congr rfl
  intro u hu
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro v _
  symm
  have hmem : disp u ∈ mids n := Finset.mem_image_of_mem _ hu
  have key : ∀ x : Fin 4 → ℤ,
      (if disp u = x then twistMatrixFold u else 0) * (if disp v = x then twistMatrixFold v else 0)ᴴ =
        if disp u = x then (if disp u = disp v then twistMatrixFold u * (twistMatrixFold v)ᴴ else 0)
        else 0 := by
    intro x
    by_cases h1 : disp u = x
    · subst h1
      by_cases h2 : disp v = disp u
      · rw [if_pos rfl, if_pos h2, if_pos rfl, if_pos h2.symm]
      · rw [if_pos rfl, if_neg h2, if_pos rfl, if_neg (fun h => h2 h.symm)]; simp
    · rw [if_neg h1, if_neg h1, zero_mul]
  simp_rw [key]
  rw [Finset.sum_ite_eq, if_pos hmem]

/-- **The midpoint tiling.** `(−1)^n · census_{2n} = Σ_x S_x S_x†`. -/
theorem census_reflection (n : ℕ) :
    ((-1 : ℂ) ^ n) • census n = ∑ x ∈ mids n, cell n x * (cell n x)ᴴ := by
  rw [census_eq_gram, gram_eq_cells]

/-- **Reflection positivity**: every cell, hence the signed census, is positive semidefinite. -/
theorem census_psd (n : ℕ) : (((-1 : ℂ) ^ n) • census n).PosSemidef := by
  rw [census_reflection]
  exact posSemidef_sum _ (fun x _ => posSemidef_self_mul_conjTranspose _)

private instance lawfulBEqTwist : LawfulBEq Twist where
  eq_of_beq := by intro a b h; cases a <;> cases b <;> first | rfl | exact absurd h (by decide)
  rfl := by intro a; cases a <;> decide

-- ==========================================
-- §4  The straight cell, and strict positivity
-- ==========================================

/-- The displacement of `n` steps along `+`. -/
def axisPt (n : ℕ) : Fin 4 → ℤ := fun i => if i = 0 then (n : ℤ) else 0

theorem disp_replicate_plus (n : ℕ) : disp (List.replicate n Twist.plus) = axisPt n := by
  funext i
  fin_cases i <;> simp [disp, axisPt, List.map_replicate, List.sum_replicate, step]

theorem fold_replicate_plus (n : ℕ) : twistMatrixFold (List.replicate n Twist.plus) = 1 := by
  induction n with
  | zero => simp [twistMatrixFold]
  | succ n ih => rw [List.replicate_succ, fold_cons, ih]; simp [Twist.toMatrix]

theorem eq_replicate_of_disp {u : List Twist} (hu : u.length = n) (h : disp u = axisPt n) :
    u = List.replicate n Twist.plus := by
  obtain ⟨h0, -, -, -⟩ := disp_counts u
  have e := congrFun h 0
  rw [h0] at e
  simp [axisPt] at e
  have hle : u.count Twist.plus ≤ u.length := List.count_le_length
  have hcount : u.count Twist.plus = u.length := by omega
  rw [List.eq_replicate_iff]
  refine ⟨hu, ?_⟩
  intro b hb
  have := List.count_eq_length.mp hcount b hb
  exact this.symm

/-- **The straight cell is the identity**: only `+ⁿ` reaches `(n,0,0,0)`. -/
theorem cell_axis (n : ℕ) : cell n (axisPt n) = 1 := by
  unfold cell
  have : ∀ u ∈ words Twist n, (if disp u = axisPt n then twistMatrixFold u else 0) =
      if List.replicate n Twist.plus = u then 1 else 0 := by
    intro u hu
    rw [mem_words] at hu
    by_cases h : disp u = axisPt n
    · rw [if_pos h, if_pos (eq_replicate_of_disp hu h).symm, eq_replicate_of_disp hu h,
        fold_replicate_plus]
    · rw [if_neg h, if_neg]
      intro he; subst he; exact h (disp_replicate_plus n)
  rw [Finset.sum_congr rfl this, Finset.sum_ite_eq, if_pos]
  rw [mem_words]; simp

theorem axisPt_mem (n : ℕ) : axisPt n ∈ mids n := by
  rw [← disp_replicate_plus]
  exact Finset.mem_image_of_mem _ ((mem_words _ _).mpr (by simp))

/-- The trace of `(−1)^n · census_{2n}` is at least `2`. -/
theorem census_trace_ge_two (n : ℕ) : (2 : ℂ) ≤ (((-1 : ℂ) ^ n) • census n).trace := by
  rw [census_reflection, trace_sum, ← Finset.add_sum_erase _ _ (axisPt_mem n), cell_axis]
  have h1 : (1 * (1 : M)ᴴ).trace = 2 := by simp
  rw [h1]
  apply le_add_of_nonneg_right
  apply Finset.sum_nonneg
  intro x _
  exact (posSemidef_self_mul_conjTranspose (cell n x)).trace_nonneg

/-- **`1 ≤ (−1)^n A_{2n}` for every `n`.** -/
theorem signedCensus_pos (n : ℕ) : 1 ≤ (-1 : ℤ) ^ n * signedCensus n := by
  have h := census_trace_ge_two n
  have hc : ((-1 : ℂ) ^ n * ((signedCensus n : ℤ) : ℂ)) =
      (((-1 : ℤ) ^ n * signedCensus n : ℤ) : ℂ) := by
    push_cast; ring
  rw [census_eq_int, smul_smul, hc, trace_smul, trace_one] at h
  generalize (-1 : ℤ) ^ n * signedCensus n = d at h ⊢
  rw [Complex.le_def] at h
  obtain ⟨hre, -⟩ := h
  simp at hre
  exact_mod_cast (by linarith : (1 : ℝ) ≤ (d : ℝ))

-- ==========================================
-- §5  Individual histories flip
-- ==========================================

/-- **Positivity is per cell, not per history.** The closure `^>v<` (`n = 2`) folds to `−I`,
    opposite in sign to `(−1)^2`. -/
theorem history_sign_flips :
    disp [Twist.up, Twist.right, Twist.down, Twist.left] = 0 ∧
      twistMatrixFold [Twist.up, Twist.right, Twist.down, Twist.left] = -(1 : M) := by
  have hd : disp [Twist.up, Twist.right, Twist.down, Twist.left] = 0 := by
    funext i; fin_cases i <;> decide
  refine ⟨hd, ?_⟩
  have hb : countBalanced [Twist.up, Twist.right, Twist.down, Twist.left] :=
    (countBalanced_iff_disp_zero _).mpr (fun i => congrFun hd i)
  rw [fold_eq_connectionPhase hb, plaquette_yx]
  simp

end QLF.ZFAHedron
