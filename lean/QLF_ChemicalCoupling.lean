import Mathlib

/-!
# QLF_ChemicalCoupling — environmental dressing of a closure channel (gates CH0–CH2)

[`Chemical_Fusion.md`](../Chemical_Fusion.md) asks whether a chemical organization can change which
nuclear closures are reachable. Before any physics, three pieces of algebra decide what such a
change could even look like. This module proves them. No axioms.

* **CH0 — the block resolvent.** [`QLF_SharedClosure`](QLF_SharedClosure.lean) `feshbach_entry` is
  the two-site case. Here the nuclear sector `N` and the chemical sector `C` are matrices of any
  size, coupled by `V` (chemical → nuclear) and `W` (nuclear → chemical). Eliminating the chemical
  block from `(1 − zK)·[X; Y] = [1; 0]` gives `(1 − z·N_eff)·X = 1` with
  `N_eff = N + z·V(1 − zC)⁻¹W` (`schur_elimination`, `block_resolvent_entry`). The scalar case is
  `feshbach_entry`'s denominator (`feshbach_is_block_case`). With no coupling, `N_eff = N`
  (`decoupled_no_dressing`).
* **CH1 — uniform dressing preserves interference zeros.** If the environment multiplies every
  history of a channel by the same factor, a channel whose amplitudes cancel stays cancelled
  (`uniform_dressing_preserves_zero`). Over a field the zero is also reflected when the factor is
  non-zero (`uniform_dressing_zero_iff`). The kernel form: a scalar self-energy
  `V(1 − zC)⁻¹W = c·1` keeps every symmetry of `N` (`scalar_self_energy_keeps_symmetry`).
* **CH2 — which dressings change a zero.** Three classifications.
  - *All zeros.* A dressing preserves every cancellation iff it is uniform
    (`preserves_all_zeros_iff_uniform`). Two opposite histories: `w₁ − w₂ ≠ 0 ↔ w₁ ≠ w₂`
    (`two_history_lifted_iff`).
  - *Symmetry-protected zeros.* If the amplitudes are odd under an involution `σ` of the histories,
    any `σ`-invariant dressing keeps the zero (`invariant_dressing_keeps_protected_zero`), and the
    dressings that keep **every** `σ`-protected zero are exactly the `σ`-invariant ones
    (`preserves_protected_zeros_iff_invariant`). So the environment lifts a zero that a symmetry
    enforces only by breaking that symmetry.
  - *Kernel form.* If the coupling is equivariant (`P·V = V·Q`, `W·P = Q·W`) and `Q` commutes with
    the chemical kernel, the self-energy commutes with `P` (`equivariant_self_energy_commutes`),
    and so does `N_eff` whenever `N` does (`equivariant_coupling_keeps_symmetry`).

**What this does not do.** It does not derive `V`, `W` or `C` from the twist algebra (gate CH4),
represent any chemical or nuclear state (CH3), or say anything about fusion rates. The theorems are
conditions any derived coupling would have to meet: a coupling that respects a symmetry cannot lift
a cancellation that symmetry enforces, and a dressing that is the same on every history cannot lift
any cancellation at all.

**Credit.** Block elimination is the Schur complement (Schur 1917) and, as a resolvent, Feshbach's
projection (*Ann. Phys.* **5**, 357 (1958)). Part of the
[Quantum Logical Framework (QLF)](../README.md).
-/

set_option linter.unusedSectionVars false

namespace QLF.ChemicalCoupling

open Matrix

section Block

variable {R : Type*} [CommRing R] {n m : Type*} [Fintype n] [Fintype m]
  [DecidableEq n] [DecidableEq m]

/-- The effective nuclear kernel: the nuclear kernel plus the round trip through the chemical
    sector, `N + z·V·Rc·W`, where `Rc` is a left inverse of `1 − zC`. -/
def Neff (N : Matrix n n R) (V : Matrix n m R) (W : Matrix m n R) (Rc : Matrix m m R) (z : R) :
    Matrix n n R :=
  N + z • (V * Rc * W)

/-- **Schur elimination.** If `A·X − B·Y = 1` and `D·Y − C·X = 0`, and `Dinv·D = 1`, then
    `(A − B·Dinv·C)·X = 1`. -/
theorem schur_elimination (A X : Matrix n n R) (B : Matrix n m R) (C : Matrix m n R)
    (D Dinv : Matrix m m R) (Y : Matrix m n R) (hD : Dinv * D = 1)
    (h1 : A * X - B * Y = 1) (h2 : D * Y - C * X = 0) :
    (A - B * Dinv * C) * X = 1 := by
  have hY : Y = Dinv * (C * X) := by
    calc Y = (Dinv * D) * Y := by rw [hD, Matrix.one_mul]
      _ = Dinv * (D * Y) := by rw [Matrix.mul_assoc]
      _ = Dinv * (C * X) := by rw [sub_eq_zero.mp h2]
  rw [Matrix.sub_mul]
  simp only [Matrix.mul_assoc]
  rw [← hY]
  exact h1

/-- **CH0, the block resolvent.** If `[X; Y]` is the first block column of the resolvent of the
    coupled kernel `K = [[N, V], [W, C]]`, then `X` inverts `1 − z·N_eff`. -/
theorem block_resolvent_entry (N : Matrix n n R) (V : Matrix n m R) (W : Matrix m n R)
    (C Rc : Matrix m m R) (z : R) (hRc : Rc * (1 - z • C) = 1)
    (X : Matrix n n R) (Y : Matrix m n R)
    (h1 : (1 - z • N) * X - z • (V * Y) = 1)
    (h2 : (1 - z • C) * Y - z • (W * X) = 0) :
    (1 - z • Neff N V W Rc z) * X = 1 := by
  have h1' : (1 - z • N) * X - (z • V) * Y = 1 := by rw [Matrix.smul_mul]; exact h1
  have h2' : (1 - z • C) * Y - (z • W) * X = 0 := by rw [Matrix.smul_mul]; exact h2
  have key := schur_elimination (1 - z • N) X (z • V) (z • W) (1 - z • C) Rc Y hRc h1' h2'
  have e : 1 - z • Neff N V W Rc z = 1 - z • N - z • V * Rc * (z • W) := by
    simp only [Neff, smul_add, Matrix.smul_mul, Matrix.mul_smul, smul_smul, sub_add_eq_sub_sub,
      Matrix.mul_assoc]
  rw [e]
  exact key

/-- The same statement for the full block matrix: if `(1 − zK)·[[X, P], [Y, Q]] = 1` for
    `K = fromBlocks N V W C`, then `(1 − z·N_eff)·X = 1`. -/
theorem block_resolvent_fromBlocks (N : Matrix n n R) (V : Matrix n m R) (W : Matrix m n R)
    (C Rc : Matrix m m R) (z : R) (hRc : Rc * (1 - z • C) = 1)
    (X : Matrix n n R) (P : Matrix n m R) (Y : Matrix m n R) (Q : Matrix m m R)
    (h : (1 - z • fromBlocks N V W C) * fromBlocks X P Y Q = 1) :
    (1 - z • Neff N V W Rc z) * X = 1 := by
  have hK : (1 - z • fromBlocks N V W C : Matrix (n ⊕ m) (n ⊕ m) R) =
      fromBlocks (1 - z • N) (-(z • V)) (-(z • W)) (1 - z • C) := by
    rw [← fromBlocks_one, fromBlocks_smul]
    ext (i | i) (j | j) <;> simp [Matrix.one_apply]
  rw [hK, fromBlocks_multiply, ← fromBlocks_one] at h
  have h11 := congrArg toBlocks₁₁ h
  have h21 := congrArg toBlocks₂₁ h
  simp only [toBlocks_fromBlocks₁₁, toBlocks_fromBlocks₂₁] at h11 h21
  apply block_resolvent_entry N V W C Rc z hRc X Y
  · rw [Matrix.neg_mul, Matrix.smul_mul, ← sub_eq_add_neg] at h11
    exact h11
  · rw [Matrix.neg_mul, Matrix.smul_mul, add_comm, ← sub_eq_add_neg] at h21
    exact h21

/-- **No coupling, no dressing.** If the chemical sector does not feed back (`V = 0`), the
    effective nuclear kernel is the bare one: the kill condition "the sectors are exactly
    separable" is this case. -/
theorem decoupled_no_dressing (N : Matrix n n R) (W : Matrix m n R) (Rc : Matrix m m R) (z : R) :
    Neff N 0 W Rc z = N := by
  simp [Neff]

theorem decoupled_no_dressing' (N : Matrix n n R) (V : Matrix n m R) (Rc : Matrix m m R) (z : R) :
    Neff N V 0 Rc z = N := by
  simp [Neff]

/-- **CH1, kernel form.** A scalar self-energy `V·Rc·W = c·1` shifts the nuclear kernel by a
    multiple of the identity, so every matrix that commutes with `N` commutes with `N_eff`: the
    environment moves all levels together and breaks no symmetry. -/
theorem scalar_self_energy_keeps_symmetry (N : Matrix n n R) (V : Matrix n m R)
    (W : Matrix m n R) (Rc : Matrix m m R) (z c : R) (P : Matrix n n R)
    (hc : V * Rc * W = c • (1 : Matrix n n R)) (hP : P * N = N * P) :
    P * Neff N V W Rc z = Neff N V W Rc z * P := by
  simp only [Neff, hc, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.mul_one, Matrix.one_mul, hP]

/-- **CH2, kernel form (the self-energy).** If the coupling intertwines a nuclear symmetry `P` with
    a chemical one `Q` (`P·V = V·Q`, `W·P = Q·W`) and `Q` commutes with the chemical kernel, the
    self-energy `V·Rc·W` commutes with `P`. `Rc` is a two-sided inverse of `1 − zC`. -/
theorem equivariant_self_energy_commutes (V : Matrix n m R) (W : Matrix m n R)
    (C Rc : Matrix m m R) (z : R) (P : Matrix n n R) (Q : Matrix m m R)
    (hRcl : Rc * (1 - z • C) = 1) (hRcr : (1 - z • C) * Rc = 1)
    (hV : P * V = V * Q) (hW : W * P = Q * W) (hQ : Q * C = C * Q) :
    P * (V * Rc * W) = (V * Rc * W) * P := by
  have hQD : Q * (1 - z • C) = (1 - z • C) * Q := by
    rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, Matrix.one_mul, Matrix.mul_smul,
      Matrix.smul_mul, hQ]
  have hQR : Rc * Q = Q * Rc := by
    calc Rc * Q = Rc * Q * ((1 - z • C) * Rc) := by rw [hRcr, Matrix.mul_one]
      _ = Rc * (Q * (1 - z • C)) * Rc := by simp only [Matrix.mul_assoc]
      _ = Rc * ((1 - z • C) * Q) * Rc := by rw [hQD]
      _ = (Rc * (1 - z • C)) * Q * Rc := by simp only [Matrix.mul_assoc]
      _ = Q * Rc := by rw [hRcl, Matrix.one_mul]
  calc P * (V * Rc * W) = (P * V) * Rc * W := by simp only [Matrix.mul_assoc]
    _ = V * (Q * Rc) * W := by rw [hV]; simp only [Matrix.mul_assoc]
    _ = V * (Rc * Q) * W := by rw [hQR]
    _ = V * Rc * (W * P) := by rw [hW]; simp only [Matrix.mul_assoc]
    _ = (V * Rc * W) * P := by simp only [Matrix.mul_assoc]

/-- **CH2, kernel form.** An equivariant coupling keeps every symmetry of the bare nuclear kernel:
    the chemical environment can break a nuclear symmetry only through a coupling or a chemical
    kernel that breaks it. -/
theorem equivariant_coupling_keeps_symmetry (N : Matrix n n R) (V : Matrix n m R)
    (W : Matrix m n R) (C Rc : Matrix m m R) (z : R) (P : Matrix n n R) (Q : Matrix m m R)
    (hRcl : Rc * (1 - z • C) = 1) (hRcr : (1 - z • C) * Rc = 1)
    (hV : P * V = V * Q) (hW : W * P = Q * W) (hQ : Q * C = C * Q) (hP : P * N = N * P) :
    P * Neff N V W Rc z = Neff N V W Rc z * P := by
  have hS := equivariant_self_energy_commutes V W C Rc z P Q hRcl hRcr hV hW hQ
  simp only [Neff, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul, hP, hS]

end Block

/-- **The scalar case is `feshbach_entry`.** With one nuclear and one chemical site
    (`N = a`, `C = b`, `V = W = g`), `1 − z·N_eff` is the denominator of
    [`QLF_SharedClosure`](QLF_SharedClosure.lean) `feshbach_entry`. -/
theorem feshbach_is_block_case (a b g z : ℂ) :
    1 - z * (a + z * (g * (1 / (1 - z * b)) * g)) = 1 - z * a - z ^ 2 * g ^ 2 / (1 - z * b) := by
  ring

section Dressing

variable {ι R : Type*} [Fintype ι]

/-- The amplitude of a channel whose histories carry amplitudes `A` and environmental factors `w`. -/
def dressed [CommRing R] (w A : ι → R) : R := ∑ i, w i * A i

/-- **CH1.** A uniform dressing (the same factor on every history) preserves an interference
    zero. -/
theorem uniform_dressing_preserves_zero [CommRing R] (c : R) (A : ι → R) (hA : ∑ i, A i = 0) :
    dressed (fun _ => c) A = 0 := by
  simp [dressed, ← Finset.mul_sum, hA]

/-- **CH1, both directions.** Over a field a non-zero uniform factor neither creates nor removes a
    zero. -/
theorem uniform_dressing_zero_iff [Field R] (c : R) (hc : c ≠ 0) (A : ι → R) :
    dressed (fun _ => c) A = 0 ↔ ∑ i, A i = 0 := by
  simp [dressed, ← Finset.mul_sum, hc]

/-- **Two opposite histories.** The cancelled pair `1 + (−1)` dressed by `w₁, w₂` has amplitude
    `w₁ − w₂`, non-zero exactly when the factors differ. -/
theorem two_history_lifted_iff [CommRing R] (w₁ w₂ : R) :
    w₁ * 1 + w₂ * (-1) ≠ 0 ↔ w₁ ≠ w₂ := by
  rw [mul_one, mul_neg_one, ← sub_eq_add_neg, Ne, sub_eq_zero]

variable [DecidableEq ι]

/-- **CH2, all zeros.** A dressing preserves every interference zero iff it is uniform. -/
theorem preserves_all_zeros_iff_uniform [CommRing R] (w : ι → R) :
    (∀ A : ι → R, ∑ i, A i = 0 → dressed w A = 0) ↔ ∀ i j, w i = w j := by
  constructor
  · intro h i j
    have hA : ∑ k, ((if k = i then (1 : R) else 0) - (if k = j then 1 else 0)) = 0 := by
      rw [Finset.sum_sub_distrib, Finset.sum_ite_eq' Finset.univ i,
        Finset.sum_ite_eq' Finset.univ j]
      simp
    have := h _ hA
    simp only [dressed, mul_sub, mul_ite, mul_one, mul_zero, Finset.sum_sub_distrib,
      Finset.sum_ite_eq' Finset.univ, Finset.mem_univ, ite_true] at this
    exact sub_eq_zero.mp this
  · intro h A hA
    rcases isEmpty_or_nonempty ι with hι | ⟨⟨i₀⟩⟩
    · simp [dressed]
    · have : w = fun _ => w i₀ := funext fun i => h i i₀
      rw [this]
      exact uniform_dressing_preserves_zero _ A hA

/-- **CH2, symmetry-protected zeros.** If the amplitudes are odd under an involution `σ` of the
    histories and the dressing is `σ`-invariant, the dressed amplitude vanishes. -/
theorem invariant_dressing_keeps_protected_zero [Field R] [CharZero R] (σ : Equiv.Perm ι)
    (w A : ι → R) (hw : ∀ i, w (σ i) = w i) (hA : ∀ i, A (σ i) = -A i) :
    dressed w A = 0 := by
  have h : dressed w A = -dressed w A := by
    calc dressed w A = ∑ i, w (σ i) * A (σ i) := (Equiv.sum_comp σ (fun i => w i * A i)).symm
      _ = -dressed w A := by
        simp only [hw, hA, mul_neg, Finset.sum_neg_distrib, dressed]
  have h2 : (2 : R) * dressed w A = 0 := by linear_combination h
  rcases mul_eq_zero.mp h2 with h3 | h3
  · exact absurd h3 two_ne_zero
  · exact h3

/-- **CH2, classification.** For an involution `σ` of the histories, the dressings that keep
    **every** `σ`-protected zero are exactly the `σ`-invariant ones. An environment lifts a
    cancellation enforced by a symmetry only by breaking that symmetry. -/
theorem preserves_protected_zeros_iff_invariant [Field R] [CharZero R] (σ : Equiv.Perm ι)
    (hσ : ∀ i, σ (σ i) = i) (w : ι → R) :
    (∀ A : ι → R, (∀ i, A (σ i) = -A i) → dressed w A = 0) ↔ ∀ i, w (σ i) = w i := by
  constructor
  · intro h i
    let A : ι → R := fun k => (if k = i then 1 else 0) - (if k = σ i then 1 else 0)
    have hA : ∀ k, A (σ k) = -A k := by
      intro k
      have e1 : (σ k = i) ↔ (k = σ i) :=
        ⟨fun e => by rw [← e, hσ], fun e => by rw [e, hσ]⟩
      have e2 : (σ k = σ i) ↔ (k = i) := σ.injective.eq_iff
      simp only [A, e1, e2]
      ring
    have := h A hA
    simp only [dressed, A, mul_sub, mul_ite, mul_one, mul_zero, Finset.sum_sub_distrib,
      Finset.sum_ite_eq' Finset.univ, Finset.mem_univ, ite_true] at this
    exact (sub_eq_zero.mp this).symm
  · intro hw A hA
    exact invariant_dressing_keeps_protected_zero σ w A hw hA

end Dressing

end QLF.ChemicalCoupling
