import QLF_LorentzSymbol

set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

/-!
# QLF_DiscreteTwistor — twistors over twist histories (issue #406, package T1)

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Write-up:
[`Twistors_In_QLF.md`](../Twistors_In_QLF.md).

A Penrose twistor is a pair of 2-spinors `Z = (ω, π)`. It is *incident* with a spacetime point `x`
(a 2×2 Hermitian matrix) when `ω = i x π`, and its Hermitian norm `Z·Z̄ = ⟨ω,π⟩ + ⟨π,ω⟩` (signature
`(2,2)`) is twice its helicity. QLF already has the points: a twist history's net displacement is a
`Form`, and `Form.toMatrix` is the Hermitian matrix `x^{AA'}` (time on `I`, space on the Paulis,
`QLF_LorentzSymbol`). This module puts the two together and tests the two readings that
issue #406 proposes for package T1.

## Results (no axioms)

* **`incident_null`** — a twistor incident with any real point is null. This is the elementary half
  of the Klein correspondence, stated over QLF's `Form`.
* **`history_twistor_null`** — so the twistor of *every* twist history is null, closed or not.
  **The reading "null twistor = exact ZFA closure" is rejected as stated:** nullness holds for every
  history, so it cannot single out closures.
* **`closed_iff_omega_zero`** — what closure does single out: a history is count-balanced (ZFA, with
  Pauli closure following by `count_balanced_pauli_closed`) **iff its twistor has `ω = 0` for every
  spinor `π`**, i.e. iff its whole incidence family passes through the event it started from.
  Via `countBalanced_iff_disp_zero`: count balance is a zero net displacement. The quantifier is
  essential: **`one_spinor_not_enough`** exhibits an unbalanced history (`+/`, displacement
  `(1,0,0,1)`) and a nonzero spinor whose twistor has `ω = 0`. For a geometric (light-ray) reading
  take `π ≠ 0`; `π = 0` gives the zero twistor, and projectivization is left to T5.
* **`helicity_of_complex_point`** — helicity comes from the *imaginary* part of a complex point:
  for `ω = i (x + i y) π`, `s = −π† y π`. A real displacement, balanced or not, contributes nothing.
  **The reading "helicity = residual twist deficit" is rejected as stated:** an unclosed residual is a
  real displacement and carries helicity `0` (`history_twistor_null`).
* **`gaussian_helicity_int`, `gaussian_no_half_helicity`, `gaussian_no_neg_half_helicity`** — a
  twistor whose components are Gaussian integers has integer helicity, so it never carries `s = ±½`.
  This is a statement about **coordinate representatives**: scaling both spinors by `λ` scales the
  helicity by `|λ|²`, so it is not an invariant of projective twistor space without a normalization,
  and it is not a physical exclusion of spin-½.
* **`no_single_twist_null`, `null_pair_iff`, `null_pairs_card`, `null_pair_vectors_card`** — no
  single twist is a null displacement; a two-twist word has zero interval iff it is a conjugate pair
  (zero displacement: a closure, the apex of the cone) or pairs one gauge twist (`±`) with one spatial
  twist. The second kind are `24` of the `64` ordered words; the two orders of a pair give the same
  displacement, so they reach `12` distinct nonzero null vectors (2 time signs × 6 spatial signs),
  or `6` lines if opposite vectors are identified. These are the shortest null directions of the lattice, the point set of the
  real light rays a discrete twistor can describe. `histForm_det` ties the integer interval to
  `det (Form.toMatrix)`.
* **`conj_history_omega`, `helicity_neg`, `conj_defect_helicity`** — conjugating every twist
  (`Twist.conj`) reverses the displacement, so it sends `ω ↦ −ω` on history twistors (which all have
  helicity `0`). For general twistor data, reversing `ω` reverses helicity. This does **not** show
  that the alphabet carries both nonzero helicity sectors: the defect `δ` in `conj_defect_helicity`
  is supplied from outside, and a history-derived imaginary carrier and its conjugation law are open.
  Nothing here touches holomorphicity, the content of Penrose's googly problem.

## Scope

The construction factors through a history's **net displacement** and takes an arbitrary complex
spinor. It does not build a spinor from a pair of half-closures (the composite #406 proposed), and
it does not distinguish histories with the same displacement; both stay open. Everything is finite
algebra over `ℂ`. Nothing here renders twistor space `ℂℙ³`, its complex
structure, or sheaf cohomology; those belong to package T5 and stay B-OPEN.
-/

namespace QLF.DiscreteTwistor

open QLF QLF.RelativityScale QLF.Minkowski Complex

-- ==========================================
-- §1  Spinors, twistors, the norm
-- ==========================================

/-- A 2-spinor. -/
abbrev Spinor := Fin 2 → ℂ

/-- A twistor `Z = (ω, π)`. -/
structure Twistor where
  ω : Spinor
  π : Spinor

/-- The Hermitian pairing `⟨a, b⟩ = Σ_A a_A · conj b_A`. -/
def pair (a b : Spinor) : ℂ := a 0 * (starRingEnd ℂ) (b 0) + a 1 * (starRingEnd ℂ) (b 1)

/-- The twistor norm `Z·Z̄ = ⟨ω,π⟩ + ⟨π,ω⟩`, a Hermitian form of signature `(2,2)`. -/
def tnorm (Z : Twistor) : ℂ := pair Z.ω Z.π + pair Z.π Z.ω

/-- Helicity `s = ½ Z·Z̄ = Re ⟨ω,π⟩`. -/
def helicity (Z : Twistor) : ℝ := (pair Z.ω Z.π).re

/-- The norm is real and equals twice the helicity. -/
theorem tnorm_eq_two_helicity (Z : Twistor) : tnorm Z = ((2 * helicity Z : ℝ) : ℂ) := by
  apply Complex.ext <;>
  simp [tnorm, helicity, pair, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
    Complex.conj_re, Complex.conj_im] <;> ring

/-- Reversing `ω` reverses helicity. -/
theorem helicity_neg (Z : Twistor) : helicity ⟨-Z.ω, Z.π⟩ = -helicity Z := by
  simp [helicity, pair, Complex.mul_re, Complex.add_re]
  ring

-- ==========================================
-- §2  Incidence with a Form
-- ==========================================

/-- The Hermitian matrix of a `Form` acting on a spinor, written out:
    `!![t+z, x−iy; x+iy, t−z] · p`. -/
noncomputable def act (f : Form) (p : Spinor) : Spinor :=
  ![((f.t : ℂ) + f.z) * p 0 + ((f.x : ℂ) - Complex.I * f.y) * p 1,
    ((f.x : ℂ) + Complex.I * f.y) * p 0 + ((f.t : ℂ) - f.z) * p 1]

/-- `act` is `Form.toMatrix` acting by `mulVec`. -/
theorem act_eq_mulVec (f : Form) (p : Spinor) : act f p = (Form.toMatrix f).mulVec p := by
  funext i
  fin_cases i <;>
  simp [act, Form.toMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- The incident twistor of a real point `f` and spinor `p`: `ω = i x p`. -/
noncomputable def incidentTwistor (f : Form) (p : Spinor) : Twistor :=
  ⟨fun A => Complex.I * act f p A, p⟩

/-- `π† x π` is real: the quadratic form of a Hermitian matrix. -/
theorem pair_act_im (f : Form) (p : Spinor) : (pair (act f p) p).im = 0 := by
  simp [pair, act, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
    Complex.sub_re, Complex.sub_im, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
    Complex.ofReal_re, Complex.ofReal_im]
  ring

/-- **A twistor incident with a real point is null.** -/
theorem incident_null (f : Form) (p : Spinor) : helicity (incidentTwistor f p) = 0 := by
  have h := pair_act_im f p
  simp [pair, act, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
    Complex.sub_re, Complex.sub_im, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
    Complex.ofReal_re, Complex.ofReal_im] at h
  simp [helicity, incidentTwistor, pair, act, Complex.mul_re, Complex.mul_im, Complex.add_re,
    Complex.add_im, Complex.sub_re, Complex.sub_im, Complex.conj_re, Complex.conj_im,
    Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im]
  linarith

/-- The quadratic form `p† x p` of a real point. -/
noncomputable def quad (f : Form) (p : Spinor) : ℝ := (pair (act f p) p).re

/-- **Helicity comes from the imaginary part of a complex point.** For the complex point
    `x + i y` (both real `Form`s), `ω = i (x + i y) p = i x p − y p` has helicity `−p† y p`. -/
theorem helicity_of_complex_point (x y : Form) (p : Spinor) :
    helicity ⟨fun A => Complex.I * act x p A - act y p A, p⟩ = -quad y p := by
  have h := pair_act_im x p
  simp [pair, act, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
    Complex.sub_re, Complex.sub_im, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
    Complex.ofReal_re, Complex.ofReal_im] at h
  simp [helicity, quad, pair, act, Complex.mul_re, Complex.mul_im, Complex.add_re,
    Complex.add_im, Complex.sub_re, Complex.sub_im, Complex.conj_re, Complex.conj_im,
    Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im]
  linarith

-- ==========================================
-- §3  The twistors of a twist history
-- ==========================================

/-- A history's net displacement as a `Form` (`t` = gauge axis, `x,y,z` = `σx,σy,σz` axes). -/
def histForm (w : List Twist) : Form :=
  ⟨(disp w 0 : ℝ), (disp w 1 : ℝ), (disp w 2 : ℝ), (disp w 3 : ℝ)⟩

/-- The twistor of history `w` with spinor `p`: incident with the history's end point. -/
noncomputable def histTwistor (w : List Twist) (p : Spinor) : Twistor :=
  incidentTwistor (histForm w) p

/-- **Every history twistor is null**, closed or not. -/
theorem history_twistor_null (w : List Twist) (p : Spinor) :
    helicity (histTwistor w p) = 0 :=
  incident_null _ _

/-- The integer Minkowski interval of a history's displacement. -/
def iv (w : List Twist) : ℤ := disp w 0 ^ 2 - disp w 1 ^ 2 - disp w 2 ^ 2 - disp w 3 ^ 2

/-- The integer interval is the determinant of the history's Hermitian matrix. -/
theorem histForm_det (w : List Twist) :
    (Form.toMatrix (histForm w)).det = ((iv w : ℤ) : ℂ) := by
  rw [det_toMatrix_eq_interval]
  simp [Form.interval, histForm, iv]

-- Displacement components are count differences.
theorem disp_counts (w : List Twist) :
    disp w 0 = (w.count .plus : ℤ) - w.count .minus ∧
    disp w 1 = (w.count .right : ℤ) - w.count .left ∧
    disp w 2 = (w.count .up : ℤ) - w.count .down ∧
    disp w 3 = (w.count .slash : ℤ) - w.count .backslash := by
  induction w with
  | nil => simp
  | cons t w ih =>
    obtain ⟨h0, h1, h2, h3⟩ := ih
    cases t <;> simp (config := { decide := true }) [List.count_cons, step, h0, h1, h2, h3] <;> ring

/-- **Count balance is zero net displacement.** -/
theorem countBalanced_iff_disp_zero (w : List Twist) :
    countBalanced w ↔ ∀ i, disp w i = 0 := by
  obtain ⟨h0, h1, h2, h3⟩ := disp_counts w
  unfold countBalanced
  constructor
  · rintro ⟨a, b, c, d⟩ i
    fin_cases i
    · simp only [Fin.zero_eta, h0, d, sub_self]
    · simp only [Fin.mk_one, h1, b, sub_self]
    · show disp w 2 = 0
      rw [h2, a, sub_self]
    · show disp w 3 = 0
      rw [h3, c, sub_self]
  · intro h
    have e0 := h 0; have e1 := h 1; have e2 := h 2; have e3 := h 3
    rw [h0] at e0; rw [h1] at e1; rw [h2] at e2; rw [h3] at e3
    refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

/-- **Closure is incidence with the origin.** A history is count-balanced iff, for every spinor
    `p`, its twistor has `ω = 0`: every twistor of the history passes through its starting event. -/
theorem closed_iff_omega_zero (w : List Twist) :
    countBalanced w ↔ ∀ p : Spinor, (histTwistor w p).ω = 0 := by
  rw [countBalanced_iff_disp_zero]
  constructor
  · intro h p
    funext A
    fin_cases A <;>
    simp [histTwistor, incidentTwistor, act, histForm, h 0, h 1, h 2, h 3]
  · intro h
    have e0 := congrFun (h ![1, 0]) 0
    have e1 := congrFun (h ![1, 0]) 1
    have e2 := congrFun (h ![0, 1]) 1
    simp [histTwistor, incidentTwistor, act, histForm] at e0 e1 e2
    -- e0 : t + z = 0, e1 : x + i y = 0, e2 : t − z = 0 (as complex numbers)
    have r0 := congrArg Complex.re e0
    have r1 := congrArg Complex.re e1
    have i1 := congrArg Complex.im e1
    have r2 := congrArg Complex.re e2
    simp at r0 r1 i1 r2
    have t0 : (disp w 0 : ℝ) = 0 := by linarith
    have z0 : (disp w 3 : ℝ) = 0 := by linarith
    intro i
    fin_cases i
    · exact_mod_cast t0
    · exact_mod_cast r1
    · exact_mod_cast i1
    · exact_mod_cast z0

/-- **One spinor is not enough.** The unbalanced history `+/` (displacement `(1,0,0,1)`, matrix
    `diag(2,0)`) has a nonzero spinor whose twistor has `ω = 0`. Closure needs the whole incidence
    family of `closed_iff_omega_zero`. -/
theorem one_spinor_not_enough :
    ¬ countBalanced [Twist.plus, Twist.slash] ∧
      (histTwistor [Twist.plus, Twist.slash] ![0, 1]).ω = 0 ∧ (![0, 1] : Spinor) ≠ 0 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold countBalanced; decide
  · funext A
    fin_cases A <;> simp [histTwistor, incidentTwistor, act, histForm, step]
  · intro h
    have := congrFun h 1
    simp at this

-- ==========================================
-- §4  The shortest null directions
-- ==========================================

/-- The eight twists as a list. -/
def allTwists : List Twist :=
  [.up, .down, .left, .right, .slash, .backslash, .plus, .minus]

/-- The two gauge twists. -/
def isGauge : Twist → Bool
  | .plus => true
  | .minus => true
  | _ => false

/-- **No single twist is a null displacement** (gauge twists are timelike, spatial ones
    spacelike). -/
theorem no_single_twist_null (t : Twist) : iv [t] ≠ 0 := by
  cases t <;> decide

/-- **A two-twist word has zero interval iff it is a conjugate pair (zero displacement, a closure)
    or pairs one gauge twist with one spatial twist (a nonzero null displacement).** -/
theorem null_pair_iff (a b : Twist) :
    iv [a, b] = 0 ↔ (b = a.conj ∨ isGauge a ≠ isGauge b) := by
  cases a <;> cases b <;> decide

/-- **`24` of the `64` two-twist words are nonzero null directions** (the other `8` with zero
    interval are the conjugate pairs, which do not move). -/
theorem null_pairs_card :
    ((allTwists.flatMap (fun a => allTwists.map (fun b => [a, b]))).filter
      (fun w => iv w = 0 ∧ ¬ (∀ i, disp w i = 0))).length = 24 := by
  decide

/-- The displacement of a word as a tuple. -/
def dispTuple (w : List Twist) : ℤ × ℤ × ℤ × ℤ := (disp w 0, disp w 1, disp w 2, disp w 3)

/-- **The `24` ordered null words reach `12` distinct null vectors**: the two orders of a
    gauge–spatial pair have the same displacement. -/
theorem null_pair_vectors_card :
    (((allTwists.flatMap (fun a => allTwists.map (fun b => [a, b]))).filter
      (fun w => iv w = 0 ∧ ¬ (∀ i, disp w i = 0))).map dispTuple).dedup.length = 12 := by
  decide

-- ==========================================
-- §5  Conjugation reverses ω, hence helicity
-- ==========================================

/-- Conjugating every twist reverses the displacement. -/
theorem disp_conj (w : List Twist) (i : Fin 4) :
    disp (w.map Twist.conj) i = -disp w i := by
  induction w with
  | nil => simp
  | cons t w ih =>
    simp [ih, QLF.LorentzSymbol.step_conj]
    ring

/-- **The conjugate history's twistor is `(−ω, π)`.** -/
theorem conj_history_omega (w : List Twist) (p : Spinor) :
    (histTwistor (w.map Twist.conj) p).ω = -(histTwistor w p).ω := by
  funext A
  fin_cases A <;>
  simp [histTwistor, incidentTwistor, act, histForm, disp_conj] <;> ring

/-- A conjugated defect has the opposite helicity: for any `δ`, the twistor `(i x p + δ, p)`
    and its conjugate `(−i x p − δ, p)` have opposite helicities. -/
theorem conj_defect_helicity (f : Form) (δ p : Spinor) :
    helicity ⟨-(fun A => Complex.I * act f p A + δ A), p⟩ =
      -helicity ⟨fun A => Complex.I * act f p A + δ A, p⟩ :=
  helicity_neg ⟨fun A => Complex.I * act f p A + δ A, p⟩

-- ==========================================
-- §6  Gaussian twistors have integer helicity
-- ==========================================

/-- A Gaussian integer. -/
def IsGaussian (z : ℂ) : Prop := ∃ m n : ℤ, z = (m : ℂ) + (n : ℂ) * Complex.I

/-- **A twistor with Gaussian-integer components has integer helicity**, so its norm
    `Z·Z̄ = 2s` is even and it never carries helicity `±½`. -/
theorem gaussian_helicity_int (Z : Twistor)
    (h0 : IsGaussian (Z.ω 0)) (h1 : IsGaussian (Z.ω 1))
    (h2 : IsGaussian (Z.π 0)) (h3 : IsGaussian (Z.π 1)) :
    ∃ k : ℤ, helicity Z = k := by
  obtain ⟨a, b, ha⟩ := h0
  obtain ⟨c, d, hc⟩ := h1
  obtain ⟨e, f, he⟩ := h2
  obtain ⟨g, h, hg⟩ := h3
  refine ⟨a * e + b * f + c * g + d * h, ?_⟩
  simp [helicity, pair, ha, hc, he, hg, Complex.mul_re, Complex.mul_im, Complex.add_re,
    Complex.add_im]
  ring

/-- Corollary: no Gaussian twistor has helicity `1/2`. -/
theorem gaussian_no_half_helicity (Z : Twistor)
    (h0 : IsGaussian (Z.ω 0)) (h1 : IsGaussian (Z.ω 1))
    (h2 : IsGaussian (Z.π 0)) (h3 : IsGaussian (Z.π 1)) :
    helicity Z ≠ 1 / 2 := by
  obtain ⟨k, hk⟩ := gaussian_helicity_int Z h0 h1 h2 h3
  rw [hk]
  intro hk2
  have : (2 * k : ℝ) = 1 := by linarith
  have : (2 * k : ℤ) = 1 := by exact_mod_cast this
  omega

/-- Corollary: no Gaussian twistor has helicity `−1/2`. -/
theorem gaussian_no_neg_half_helicity (Z : Twistor)
    (h0 : IsGaussian (Z.ω 0)) (h1 : IsGaussian (Z.ω 1))
    (h2 : IsGaussian (Z.π 0)) (h3 : IsGaussian (Z.π 1)) :
    helicity Z ≠ -1 / 2 := by
  obtain ⟨k, hk⟩ := gaussian_helicity_int Z h0 h1 h2 h3
  rw [hk]
  intro hk2
  have : (2 * k : ℝ) = -1 := by linarith
  have : (2 * k : ℤ) = -1 := by exact_mod_cast this
  omega

end QLF.DiscreteTwistor
