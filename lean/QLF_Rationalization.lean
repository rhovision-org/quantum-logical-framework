import QLF_BigIdeas
import QLF_LatentPrediction
import QLF_ForgettingMerge
import Mathlib.LinearAlgebra.Matrix.Kronecker

/-!
# QLF_Rationalization: why a wrong conclusion can always be closed

Companion: [`Rationalization.md`](../Rationalization.md). Registry: P44, P45 (proved here) and C49
(people, language models and quantum questions, a conjecture) in [`Principles.md`](../Principles.md).

A conclusion is modelled as an open history, its support as a completion.

1. **Any conclusion closes if the support is free.** `every_conclusion_closes`. So "it can be made to
   close" is a settled answer and carries zero information (`free_support_says_nothing`).
2. **Fixed records decide.** Two conclusions that close with the same records carry one ledger
   (`fixed_records_decide`). With an allowance of `k` invented twists, a conclusion closes iff it
   misses the records by at most `k` (`allowance_iff`), and one invented twist is enough to close a
   conclusion the records leave open (`one_invented_twist`).
3. **Memory and entropy.** An account told from a retained record is right for at most one history per
   record (`accounts_right_le_records`). It can be right every time iff the forgotten entropy
   `H(X | D X)` is zero (`forgotten_zero_iff`). A closed idea of length `2n` keeps none of its
   `C(2n,n)` routes, so it forgets `log C(2n,n)` (`closed_idea_forgets`), and a story of how it was
   reached is right for at most one of them (`story_of_closed_idea`).
4. **The quantum case.** Six questions about nine two-body twist observables have definite joint
   answers (`square_commutes`, `square_operators`). Any five of the six can be given consistent values in advance
   (`any_five_have_a_story`), and all six cannot (`no_story_for_all_six`). This is the Peres–Mermin
   square (Peres 1990, Mermin 1990).

**Scope.** (1), (2) and the counting part of (3) are elementary. The entropy in (3) uses equal weight
for every route; other weights give other values. Nothing here says people or language models use
amplitudes.

No QLF axioms.
-/

namespace QLF.Rationalization

open QLF QLF.Abstraction QLF.LatentPrediction QLF.QuantumComputer QLF.HorizonClosure QLF.ClosureDepth
  QLF.ClosureDepthLaw QLF.ClosureInference

/-! ### 1. Free support closes anything -/

/-- **Any conclusion can be closed** when its support is free. -/
theorem every_conclusion_closes (C : List Twist) : ∃ A : List Twist, countBalanced (C ++ A) :=
  ⟨completion C, completion_closes C⟩

open Classical in
/-- **"It can be made to close" says nothing.** Over any prior on conclusions, the answer is settled in
    advance, so asking is worth zero. -/
theorem free_support_says_nothing {H : Type*} [Fintype H] {p : H → ℝ} (hp : ∀ h, 0 ≤ p h)
    (hs : ∑ h, p h = 1) (concl : H → List Twist) :
    inquiryValue p (fun h => decide (∃ A : List Twist, countBalanced (concl h ++ A))) = 0 := by
  rw [inquiryValue_zero_iff hp hs]
  intro x y _ _
  simp [every_conclusion_closes]

/-! ### 2. Fixed records decide -/

/-- **The same records close only one ledger.** Conclusions that disagree cannot both close with
    records that were fixed first. -/
theorem fixed_records_decide {E C C' : List Twist} (h : countBalanced (E ++ C))
    (h' : countBalanced (E ++ C')) : netAction C = netAction C' := by
  simp only [countBalanced, List.count_append] at h h'
  simp only [netAction, Prod.mk.injEq]
  omega

/-- **The allowance.** With at most `k` invented twists, a conclusion closes with the records iff it
    misses them by at most `k`. -/
theorem allowance_iff (E C : List Twist) (k : ℕ) :
    (∃ A : List Twist, A.length ≤ k ∧ countBalanced (E ++ C ++ A)) ↔ imbalance (E ++ C) ≤ k :=
  ⟨fun ⟨A, hA, h⟩ => (closing_cost_lower _ A h).trans hA,
    fun h => ⟨completion (E ++ C), by rw [completion_length]; exact h, completion_closes _⟩⟩

/-- **One invented twist is enough** to close a conclusion that the records leave open, whatever the
    records are. -/
theorem one_invented_twist (E : List Twist) :
    ∃ (C : List Twist) (t : Twist), ¬ countBalanced (E ++ C) ∧ countBalanced (E ++ C ++ [t]) := by
  refine ⟨completion E ++ [Twist.up], Twist.down, ?_, ?_⟩ <;>
    have h := completion_closes E <;>
    simp only [countBalanced, List.count_append] at h ⊢ <;>
    simp (config := {decide := true}) <;> omega

/-! ### 3. Memory and entropy -/

/-- **An account told from memory is right at most once per memory.** `D` is what was retained and `g`
    any rule that reconstructs the history from it. -/
theorem accounts_right_le_records {H R : Type*} [DecidableEq H] [DecidableEq R] (D : H → R)
    (g : R → H) (S : Finset H) :
    (S.filter (fun x => g (D x) = x)).card ≤ (S.image D).card := by
  apply Finset.card_le_card_of_injOn D
  · intro x hx
    exact Finset.mem_image_of_mem D (Finset.mem_filter.1 hx).1
  · intro x hx y hy hxy
    rw [← (Finset.mem_filter.1 hx).2, ← (Finset.mem_filter.1 hy).2, hxy]

section Entropy

variable {H R : Type*} [Fintype H] [Fintype R] [DecidableEq R]

/-- **Nothing forgotten iff the memory settles the history.** The forgotten entropy `H(X | D X)` is
    zero iff no two live histories share a memory. -/
theorem forgotten_zero_iff (D : H → R) {p : H → ℝ} (hp : ∀ h, 0 ≤ p h) :
    condEntropy D p = 0 ↔ ∀ x y, 0 < p x → 0 < p y → D x = D y → x = y := by
  classical
  have hle : ∀ h, p h ≤ pushforward D p (D h) := fun h =>
    Finset.single_le_sum (f := p) (fun i _ => hp i) (Finset.mem_filter.2 ⟨Finset.mem_univ h, rfl⟩)
  have hq0 : ∀ b, 0 ≤ pushforward D p b := fun b => Finset.sum_nonneg fun h _ => hp h
  have hterm : ∀ b, ∀ h ∈ Finset.univ.filter (fun h => D h = b),
      0 ≤ Real.negMulLog (p h / pushforward D p b) := by
    intro b h hh
    obtain rfl := (Finset.mem_filter.1 hh).2
    exact Real.negMulLog_nonneg (div_nonneg (hp h) (hq0 _)) (div_le_one_of_le₀ (hle h) (hq0 _))
  constructor
  · intro h x y hx hy hxy
    by_contra hne
    have hq : p x + p y ≤ pushforward D p (D x) := by
      rw [← Finset.sum_pair hne]
      apply Finset.sum_le_sum_of_subset_of_nonneg
      · intro z hz
        rcases Finset.mem_insert.1 hz with rfl | hz
        · simp
        · rw [Finset.mem_singleton.1 hz]; simp [hxy]
      · exact fun i _ _ => hp i
    have hqpos : 0 < pushforward D p (D x) := by linarith
    have hb := (Finset.sum_eq_zero_iff_of_nonneg fun b _ =>
      mul_nonneg (hq0 b) (Finset.sum_nonneg (hterm b))).1 h (D x) (Finset.mem_univ _)
    have hz := (mul_eq_zero.1 hb).resolve_left hqpos.ne'
    have hx0 := (Finset.sum_eq_zero_iff_of_nonneg (hterm (D x))).1 hz x (by simp)
    have h1 : 0 < p x / pushforward D p (D x) := div_pos hx hqpos
    have h2 : p x / pushforward D p (D x) < 1 := by rw [div_lt_one hqpos]; linarith
    have h3 : Real.log (p x / pushforward D p (D x)) < 0 := Real.log_neg h1 h2
    unfold Real.negMulLog at hx0
    nlinarith
  · intro h
    unfold condEntropy
    apply Finset.sum_eq_zero
    intro b _
    rw [Finset.sum_eq_zero, mul_zero]
    intro x hx
    obtain rfl := (Finset.mem_filter.1 hx).2
    rcases eq_or_lt_of_le (hp x) with h0 | hpos
    · rw [← h0, zero_div, Real.negMulLog_zero]
    · have : pushforward D p (D x) = p x := by
        unfold pushforward
        apply Finset.sum_eq_single_of_mem x (by simp)
        intro y hy hne
        by_contra hy0
        exact hne (h y x (lt_of_le_of_ne (hp y) (Ne.symm hy0)) hpos (Finset.mem_filter.1 hy).2)
      rw [this, div_self hpos.ne', Real.negMulLog_one]

/-- With equal weights and nothing retained, the forgotten entropy is the logarithm of the count. -/
theorem forgotten_uniform [Nonempty H] :
    condEntropy (fun _ : H => ()) (fun _ => (1 : ℝ) / Fintype.card H) = Real.log (Fintype.card H) := by
  have hc : (Fintype.card H : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hq : pushforward (fun _ : H => ()) (fun _ => (1 : ℝ) / Fintype.card H) () = 1 := by
    simp [pushforward, hc]
  unfold condEntropy
  rw [Fintype.sum_unique]
  change pushforward _ _ () * _ = _
  rw [hq]
  simp [Real.negMulLog, hc]

end Entropy

/-- The ways to close a length-`2n` history. -/
abbrev Way (n : ℕ) := {w : List Bool // w ∈ ClosureMultiplicity.boundedWays n n}

theorem card_way (n : ℕ) : Fintype.card (Way n) = n.centralBinom := by
  rw [Fintype.card_coe]; exact BigIdeas.all_ways n

/-- Every way prunes to the empty history: the closed result is one and the same. -/
theorem way_closes (n : ℕ) (w : Way n) :
    boundedPrune n (ClosureMultiplicity.hist w.1) = [] :=
  ((ClosureMultiplicity.mem_boundedWays_iff_closed n n w.1).1 w.2).2.2

/-- **What a closed idea forgets.** All its routes leave the same record, and at equal weight the
    forgotten entropy is `log C(2n,n)`. -/
theorem closed_idea_forgets (n : ℕ) :
    (∀ w w' : Way n, boundedPrune n (ClosureMultiplicity.hist w.1) =
      boundedPrune n (ClosureMultiplicity.hist w'.1)) ∧
    condEntropy (fun _ : Way n => ()) (fun _ => (1 : ℝ) / Fintype.card (Way n)) =
      Real.log n.centralBinom := by
  refine ⟨fun w w' => by rw [way_closes, way_closes], ?_⟩
  have : Nonempty (Way n) := Fintype.card_pos_iff.1 (by rw [card_way]; exact n.centralBinom_pos)
  rw [forgotten_uniform, card_way]

/-- **The story of how it was reached.** Any rule that reads only the closed result names the true
    route in at most one of the `C(2n,n)` cases. -/
theorem story_of_closed_idea (n : ℕ) (g : TopoString → Way n) :
    (Finset.univ.filter
      (fun w : Way n => g (boundedPrune n (ClosureMultiplicity.hist w.1)) = w)).card ≤ 1 := by
  rw [Finset.card_le_one]
  intro a ha b hb
  rw [← (Finset.mem_filter.1 ha).2, ← (Finset.mem_filter.1 hb).2, way_closes, way_closes]

/-! ### 4. Quantum questions: the Peres–Mermin square -/

open Matrix Kronecker

/-- The nine observables, each a pair of twist matrices. -/
noncomputable def square : Fin 3 → Fin 3 → Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  ![![σx ⊗ₖ 1, 1 ⊗ₖ σx, σx ⊗ₖ σx],
    ![1 ⊗ₖ σy, σy ⊗ₖ 1, σy ⊗ₖ σy],
    ![σx ⊗ₖ σy, σy ⊗ₖ σx, σz ⊗ₖ σz]]

/-- The sign each of the six questions must return: `+1`, except `−1` for the last column. -/
def answer : Fin 3 ⊕ Fin 3 → ℤ
  | .inl _ => 1
  | .inr j => if j = 2 then -1 else 1

private theorem xx : σx * σx = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [σx, Matrix.mul_apply, Fin.sum_univ_two]
private theorem yy : σy * σy = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [σy, Matrix.mul_apply, Fin.sum_univ_two]
private theorem zz : σz * σz = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [σz, Matrix.mul_apply, Fin.sum_univ_two]
private theorem xy : σx * σy = Complex.I • σz := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [σx, σy, σz, Matrix.mul_apply, Fin.sum_univ_two]
private theorem yx : σy * σx = -Complex.I • σz := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [σx, σy, σz, Matrix.mul_apply, Fin.sum_univ_two]

private theorem xz : σx * σz = -(σz * σx) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [σx, σz, Matrix.mul_apply, Fin.sum_univ_two]
private theorem yz : σy * σz = -(σz * σy) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [σy, σz, Matrix.mul_apply, Fin.sum_univ_two]
private theorem kn (A B : Matrix (Fin 2) (Fin 2) ℂ) : A ⊗ₖ (-B) = -(A ⊗ₖ B) := by
  ext ⟨i, j⟩ ⟨k, l⟩; simp [kroneckerMap_apply]
private theorem nk (A B : Matrix (Fin 2) (Fin 2) ℂ) : (-A) ⊗ₖ B = -(A ⊗ₖ B) := by
  ext ⟨i, j⟩ ⟨k, l⟩; simp [kroneckerMap_apply]

/-- **Each question can be asked at once**: the observables along a row or a column commute. -/
theorem square_commutes (i j k : Fin 3) :
    square i j * square i k = square i k * square i j ∧
      square j i * square k i = square k i * square j i := by
  constructor <;> fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [square, ← mul_kronecker_mul, xy, yx, xz, yz, kn, nk, smul_kronecker, kronecker_smul]

/-- **Each question has a definite answer.** The product along every row is `+1`; down the first two
    columns `+1` and down the last `−1`. -/
theorem square_operators :
    (∀ i, square i 0 * square i 1 * square i 2 = ((answer (.inl i) : ℤ) : ℂ) • 1) ∧
      ∀ j, square 0 j * square 1 j * square 2 j = ((answer (.inr j) : ℤ) : ℂ) • 1 := by
  constructor <;> intro k <;> fin_cases k <;>
    simp [square, answer, ← mul_kronecker_mul, xx, yy, zz, xy, yx, kn, smul_kronecker,
      kronecker_smul, smul_smul]

/-- The product of a value assignment along a row or a column. -/
def told (v : Fin 3 → Fin 3 → ℤˣ) : Fin 3 ⊕ Fin 3 → ℤ
  | .inl i => (v i 0 * v i 1 * v i 2 : ℤˣ)
  | .inr j => (v 0 j * v 1 j * v 2 j : ℤˣ)

/-- **No story covers all six questions.** The product over all rows equals the product over all
    columns, and the answers disagree. -/
theorem no_story_for_all_six : ¬ ∃ v, ∀ q, told v q = answer q := by
  rintro ⟨v, h⟩
  have h0 := h (.inl 0); have h1 := h (.inl 1); have h2 := h (.inl 2)
  have k0 := h (.inr 0); have k1 := h (.inr 1); have k2 := h (.inr 2)
  simp only [told, answer, Units.val_mul] at *
  have e : ((v 0 0 : ℤ) * v 0 1 * v 0 2) * (v 1 0 * v 1 1 * v 1 2) * (v 2 0 * v 2 1 * v 2 2) =
      (v 0 0 * v 1 0 * v 2 0) * (v 0 1 * v 1 1 * v 2 1) * (v 0 2 * v 1 2 * v 2 2) := by ring
  rw [h0, h1, h2, k0, k1, k2] at e
  simp at e

/-- **Any five have one.** Leave out any single question and values fixed in advance account for the
    rest. -/
theorem any_five_have_a_story (q₀ : Fin 3 ⊕ Fin 3) : ∃ v, ∀ q, q ≠ q₀ → told v q = answer q := by
  rcases q₀ with i | j
  · refine ⟨fun a b => if a = i ∧ b = 2 then -1 else 1, ?_⟩
    fin_cases i <;> decide
  · refine ⟨fun a b => if a = 0 ∧ (b = 2 ∨ b = j) ∧ j ≠ 2 then -1 else 1, ?_⟩
    fin_cases j <;> decide

end QLF.Rationalization
