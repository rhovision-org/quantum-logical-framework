import QLF_LatticeRaychaudhuri
import Mathlib

/-!
# QLF_RulerClock — rulers stretch with clocks: PPN `γ = 1` on the substrate lattice

Light passing a mass bends by `(1 + γ) · 2GM/(bc²)`. The clock half (`γ = 0`) is the slowed clock,
`h_tt = 2Φ`; GR's other half is the ruler, the spatial metric `h_xx = 2γΦ`. Whether a slow site is
also "longer" is the question of `γ`.

This module answers it for the linearized field equations on `ℤ⁴` (`QLF_LatticeRaychaudhuri`,
`einstein_from_clausius`). In isotropic gauge (`h` diagonal, `h_xx = h_yy = h_zz`), static, with a
pressureless source of any density profile:

* **Off-diagonal equations** (`offdiag_forces`): `R_xy = −½ Δ_x Δ_y χ`, where `χ = h_tt − h_xx`
  is the gap between clock and ruler, so `G_xy = 0` forces every mixed second difference of `χ`
  to vanish.
* **Diagonal differences** (`diag_forces`): `G_xx − G_yy = −½ (Δ_x² − Δ_y²) χ`, so the source's
  isotropy (no pressure, or equal pressure on every axis) forces equal pure second differences.
* **Bounded ⟹ constant** (`clock_ruler_gap_const`): a lattice field whose Hessian is a multiple of
  the identity at every site has a constant multiple, hence grows quadratically unless it is zero,
  and then linearly unless constant. A bounded gap is constant, and if it vanishes at one site
  (both potentials zero far away) it vanishes everywhere: `h_xx = h_tt`, which is `γ = 1`
  (`gamma_one`).

So the ruler half is not a separate assumption: it is forced by the same field equations that give
the clock delay its Poisson equation (`delay_poisson`), through their spatial, anisotropic part.
No axioms.

**Scope.** Linearized, static, isotropic gauge, source with isotropic stress. The field equations
are those of `einstein_from_clausius`, which hold on the lattice given the cell Clausius law and
conservation (hypotheses there). Identifying `h_tt` with closure delay is the open bridge stated
in `QLF_LatticeRaychaudhuri`. See `Spacetime_Geometry_Of_Ways.md` §5b.
-/

namespace QLF.RulerClock

open QLF.NullTensor QLF.Bianchi QLF.LatticeDivergence QLF.LatticeRaychaudhuri

/-- The gap between clock and ruler, `χ = h_tt − h_xx`. -/
def gap (h : TensorField Site) : Site → ℝ := fun q => (h q).tt - (h q).xx

/-- Static, diagonal, isotropic perturbation (isotropic gauge). -/
structure Isotropic (h : TensorField Site) : Prop where
  static : ∀ q, h (q + step 0) = h q
  tx : ∀ q, (h q).tx = 0
  ty : ∀ q, (h q).ty = 0
  tz : ∀ q, (h q).tz = 0
  xy : ∀ q, (h q).xy = 0
  xz : ∀ q, (h q).xz = 0
  yz : ∀ q, (h q).yz = 0
  yy : ∀ q, (h q).yy = (h q).xx
  zz : ∀ q, (h q).zz = (h q).xx

theorem D0_zero {h : TensorField Site} (hi : Isotropic h) (a b : Fin 4) : D 0 (hc h a b) = 0 := by
  funext q; simp [D, hc, hi.static]

theorem D0_tr {h : TensorField Site} (hi : Isotropic h) : D 0 (htr h) = 0 := by
  funext q; simp [D, htr, hc, hi.static]

theorem D_zero_fn (a : Fin 4) : D a (0 : Site → ℝ) = 0 := by
  funext q; simp [D]

/-- The component fields of an isotropic perturbation. -/
theorem hc_iso {h : TensorField Site} (hi : Isotropic h) :
    hc h 0 1 = 0 ∧ hc h 0 2 = 0 ∧ hc h 0 3 = 0 ∧ hc h 1 2 = 0 ∧ hc h 1 3 = 0 ∧ hc h 2 3 = 0 ∧
    hc h 1 0 = 0 ∧ hc h 2 0 = 0 ∧ hc h 3 0 = 0 ∧ hc h 2 1 = 0 ∧ hc h 3 1 = 0 ∧ hc h 3 2 = 0 ∧
    hc h 2 2 = hc h 1 1 ∧ hc h 3 3 = hc h 1 1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> funext q <;>
    simp [hi.tx, hi.ty, hi.tz, hi.xy, hi.xz, hi.yz, hi.yy, hi.zz]

theorem htr_iso {h : TensorField Site} (hi : Isotropic h) :
    htr h = fun q => (h q).tt - 3 * (h q).xx := by
  funext q; simp [htr, Fin.sum_univ_four, hi.yy, hi.zz]; ring

theorem D_sub (a : Fin 4) (f g : Site → ℝ) : D a (fun q => f q - g q) = fun q => D a f q - D a g q := by
  funext q; simp [D]; ring

theorem D_smul (a : Fin 4) (c : ℝ) (f : Site → ℝ) : D a (fun q => c * f q) = fun q => c * D a f q := by
  funext q; simp [D]; ring

/-- **Mixed components.** `R_ij = −½ Δ_i Δ_j χ` for `i ≠ j` spatial. -/
theorem ric_offdiag {h : TensorField Site} (hi : Isotropic h) (q : Site) :
    ricC h 1 2 q = -(1 / 2) * D 1 (D 2 (gap h)) q ∧
    ricC h 1 3 q = -(1 / 2) * D 1 (D 3 (gap h)) q ∧
    ricC h 2 3 q = -(1 / 2) * D 2 (D 3 (gap h)) q := by
  obtain ⟨h01, h02, h03, h12, h13, h23, h10, h20, h30, h21, h31, h32, h22, h33⟩ := hc_iso hi
  have htr := htr_iso hi
  have g : gap h = fun q => (h q).tt - (h q).xx := rfl
  refine ⟨?_, ?_, ?_⟩ <;>
  · simp only [ricC, Fin.sum_univ_four, h01, h02, h03, h12, h13, h23, h10, h20, h30, h21, h31,
      h32, h22, h33, D0_zero hi, D_zero_fn, htr, g]
    simp only [D, hc_11, hc_00, etaL_0, etaL_1, etaL_2, etaL_3, Pi.zero_apply, site_swap _ 1 2,
      site_swap _ 1 3, site_swap _ 2 3]
    ring_nf

/-- **Diagonal components.** `R_ii = ½ ∇²h_xx − ½ Δ_i² χ`. -/
theorem ric_diag_sub {h : TensorField Site} (hi : Isotropic h) (q : Site) :
    ricC h 1 1 q - ricC h 2 2 q = -(1 / 2) * (D 1 (D 1 (gap h)) q - D 2 (D 2 (gap h)) q) ∧
    ricC h 1 1 q - ricC h 3 3 q = -(1 / 2) * (D 1 (D 1 (gap h)) q - D 3 (D 3 (gap h)) q) := by
  obtain ⟨h01, h02, h03, h12, h13, h23, h10, h20, h30, h21, h31, h32, h22, h33⟩ := hc_iso hi
  have htr := htr_iso hi
  have g : gap h = fun q => (h q).tt - (h q).xx := rfl
  refine ⟨?_, ?_⟩ <;>
  · simp only [ricC, Fin.sum_univ_four, h01, h02, h03, h12, h13, h23, h10, h20, h30, h21, h31,
      h32, h22, h33, D0_zero hi, D_zero_fn, htr, g]
    simp only [D, hc_11, hc_00, etaL_0, etaL_1, etaL_2, etaL_3, Pi.zero_apply]
    ring

/-- The field equations with a pressureless source, at every site. -/
def FieldEqs (h : TensorField Site) (κ Λ : ℝ) (ρ : Site → ℝ) : Prop :=
  ∀ q, einsteinTensor (linRicci h) q + metricMultiple Λ = κ • dust (ρ q)

/-- **The field equations force the gap's Hessian to be a multiple of the identity.** -/
theorem hessian_scalar {h : TensorField Site} (hi : Isotropic h) {κ Λ : ℝ} {ρ : Site → ℝ}
    (hfe : FieldEqs h κ Λ ρ) (q : Site) :
    D 1 (D 2 (gap h)) q = 0 ∧ D 1 (D 3 (gap h)) q = 0 ∧ D 2 (D 3 (gap h)) q = 0 ∧
    D 2 (D 2 (gap h)) q = D 1 (D 1 (gap h)) q ∧ D 3 (D 3 (gap h)) q = D 1 (D 1 (gap h)) q := by
  have e := hfe q
  have exy := congrArg SymTensor4.xy e
  have exz := congrArg SymTensor4.xz e
  have eyz := congrArg SymTensor4.yz e
  have exx := congrArg SymTensor4.xx e
  have eyy := congrArg SymTensor4.yy e
  have ezz := congrArg SymTensor4.zz e
  simp only [einsteinTensor, add_xy, add_xz, add_yz, add_xx, add_yy, add_zz, sub_xy, sub_xz,
    sub_yz, sub_xx, sub_yy, sub_zz, smul_xy, smul_xz, smul_yz, smul_xx, smul_yy, smul_zz,
    metricMultiple, dust, linRicci] at exy exz eyz exx eyy ezz
  obtain ⟨o12, o13, o23⟩ := ric_offdiag hi q
  obtain ⟨d12, d13⟩ := ric_diag_sub hi q
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-! ## Bounded with scalar Hessian ⟹ constant -/

theorem D_comm' (a b : Fin 4) (g : Site → ℝ) (q : Site) : D a (D b g) q = D b (D a g) q := by
  rw [D_comm]

/-- A forward difference that vanishes everywhere annihilates every further difference. -/
theorem D_of_zero (a : Fin 4) {f : Site → ℝ} (hf : ∀ q, f q = 0) (q : Site) : D a f q = 0 := by
  simp [D, hf]

/-- A quadratic in `n` bounded on `ℕ` has zero quadratic and linear parts. -/
theorem bounded_quadratic (c d l M : ℝ)
    (hb : ∀ n : ℕ, |c + d * n + l * (n * (n - 1) / 2)| ≤ M) : l = 0 ∧ d = 0 := by
  have key : ∀ n : ℕ, |l| * ((n : ℝ) ^ 2) ≤ 4 * M := by
    intro n
    have h0 := hb 0
    have h1 := hb n
    have h2 := hb (2 * n)
    have hid : l * (n : ℝ) ^ 2 = (c + d * ((2 * n : ℕ) : ℝ) + l * (((2 * n : ℕ) : ℝ) * (((2 * n : ℕ) : ℝ) - 1) / 2))
        - 2 * (c + d * (n : ℝ) + l * ((n : ℝ) * ((n : ℝ) - 1) / 2))
        + (c + d * ((0 : ℕ) : ℝ) + l * (((0 : ℕ) : ℝ) * (((0 : ℕ) : ℝ) - 1) / 2)) := by
      push_cast; ring
    have : |l * (n : ℝ) ^ 2| ≤ 4 * M := by
      rw [hid]
      calc _ ≤ |c + d * ((2 * n : ℕ) : ℝ) + l * (((2 * n : ℕ) : ℝ) * (((2 * n : ℕ) : ℝ) - 1) / 2)
              - 2 * (c + d * (n : ℝ) + l * ((n : ℝ) * ((n : ℝ) - 1) / 2))|
              + |c + d * ((0 : ℕ) : ℝ) + l * (((0 : ℕ) : ℝ) * (((0 : ℕ) : ℝ) - 1) / 2)| := abs_add_le _ _
        _ ≤ (|c + d * ((2 * n : ℕ) : ℝ) + l * (((2 * n : ℕ) : ℝ) * (((2 * n : ℕ) : ℝ) - 1) / 2)|
              + |2 * (c + d * (n : ℝ) + l * ((n : ℝ) * ((n : ℝ) - 1) / 2))|) + |c + d * ((0 : ℕ) : ℝ) + l * (((0 : ℕ) : ℝ) * (((0 : ℕ) : ℝ) - 1) / 2)| := by
              gcongr; exact abs_sub _ _
        _ ≤ 4 * M := by
              rw [abs_mul, abs_two]; linarith
    rwa [abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) ^ 2)] at this
  have hl : l = 0 := by
    by_contra hne
    have hpos : 0 < |l| := abs_pos.mpr hne
    obtain ⟨n, hn⟩ := exists_nat_gt (4 * M / |l| + 1)
    have hk := key n
    have hn1 : (1 : ℝ) ≤ n := by
      have : (0 : ℝ) ≤ 4 * M / |l| := by
        have hM : 0 ≤ M := le_trans (abs_nonneg _) (hb 0)
        positivity
      linarith
    have hsq : (n : ℝ) ≤ (n : ℝ) ^ 2 := by nlinarith
    have : 4 * M < |l| * n := by
      have := (div_lt_iff₀ hpos).mp (by linarith : 4 * M / |l| < n)
      linarith
    nlinarith
  subst hl
  refine ⟨rfl, ?_⟩
  have key2 : ∀ n : ℕ, |d| * n ≤ 2 * M := by
    intro n
    have h0 := hb 0
    have h1 := hb n
    simp only [Nat.cast_zero, mul_zero, add_zero, zero_mul] at h0 h1
    have : |d * n| ≤ 2 * M := by
      have hid : d * (n : ℝ) = (c + d * n) - c := by ring
      rw [hid]
      calc _ ≤ |c + d * n| + |c| := abs_sub _ _
        _ ≤ 2 * M := by linarith
    rwa [abs_mul, Nat.abs_cast] at this
  by_contra hne
  have hpos : 0 < |d| := abs_pos.mpr hne
  obtain ⟨n, hn⟩ := exists_nat_gt (2 * M / |d|)
  have := (div_lt_iff₀ hpos).mp hn
  have := key2 n
  linarith

/-- Shifting by `n` steps along axis `a`. -/
theorem shift_succ (q : Site) (a : Fin 4) (n : ℕ) :
    q + (n + 1 : ℕ) • step a = q + n • step a + step a := by
  rw [succ_nsmul, add_assoc]

/-- **Bounded, with scalar Hessian, ⟹ every first difference vanishes.** -/
theorem first_diff_zero (χ : Site → ℝ) (M : ℝ) (hM : ∀ q, |χ q| ≤ M) (a : Fin 4)
    (hl3 : ∀ q, D a (D a (D a χ)) q = 0) (q : Site) : D a χ q = 0 := by
  set l := D a (D a χ) q
  set d := D a χ q
  have hl : ∀ n : ℕ, D a (D a χ) (q + n • step a) = l := by
    intro n; induction n with
    | zero => simp [l]
    | succ n ih =>
      have := hl3 (q + n • step a)
      simp only [D] at this
      rw [shift_succ, ← ih]; simp only [D]; linarith
  have hd : ∀ n : ℕ, D a χ (q + n • step a) = d + n * l := by
    intro n; induction n with
    | zero => simp [d]
    | succ n ih =>
      have := hl n
      simp only [D] at this ih ⊢
      rw [shift_succ]; push_cast; linarith
  have hv : ∀ n : ℕ, χ (q + n • step a) = χ q + d * n + l * (n * (n - 1) / 2) := by
    intro n; induction n with
    | zero => simp
    | succ n ih =>
      have := hd n
      simp only [D] at this
      rw [shift_succ]; push_cast
      have e : χ (q + n • step a + step a) = χ (q + n • step a) + (d + n * l) := by linarith
      rw [e, ih]; ring
  have hb : ∀ n : ℕ, |χ q + d * n + l * (n * (n - 1) / 2)| ≤ M := by
    intro n; rw [← hv]; exact hM _
  exact (bounded_quadratic _ _ _ _ hb).2

/-- A field with every forward difference zero is constant on `ℤ⁴`. -/
theorem const_of_D_zero (χ : Site → ℝ) (h : ∀ a q, D a χ q = 0) (q q' : Site) : χ q' = χ q := by
  have shift : ∀ (a : Fin 4) (n : ℤ) (p : Site), χ (p + n • step a) = χ p := by
    intro a n p
    induction n using Int.induction_on with
    | zero => simp
    | succ n ih =>
      have := h a (p + (n : ℤ) • step a)
      simp only [D] at this
      rw [add_smul, one_smul, ← add_assoc]; linarith
    | pred n ih =>
      have := h a (p + (-(n : ℤ) - 1) • step a)
      simp only [D] at this
      have e : p + (-(n : ℤ) - 1) • step a + step a = p + (-(n : ℤ)) • step a := by
        rw [add_assoc, sub_smul, one_smul, sub_add_cancel]
      rw [e] at this; linarith
  have hv : q' = q + (q' 0 - q 0) • step 0 + (q' 1 - q 1) • step 1 + (q' 2 - q 2) • step 2
      + (q' 3 - q 3) • step 3 := by
    funext i; fin_cases i <;> simp [step, Pi.single_apply]
  rw [hv, shift, shift, shift, shift]

/-- `D_a³ χ = 0` on every spatial axis, from the scalar Hessian everywhere. -/
theorem third_diff_zero {h : TensorField Site} (hi : Isotropic h) {κ Λ : ℝ} {ρ : Site → ℝ}
    (hfe : FieldEqs h κ Λ ρ) (a : Fin 4) (q : Site) : D a (D a (D a (gap h))) q = 0 := by
  have H := hessian_scalar hi hfe
  have m12 : D 1 (D 2 (gap h)) = 0 := funext fun p => (H p).1
  have m13 : D 1 (D 3 (gap h)) = 0 := funext fun p => (H p).2.1
  have m23 : D 2 (D 3 (gap h)) = 0 := funext fun p => (H p).2.2.1
  have s2 : D 2 (D 2 (gap h)) = D 1 (D 1 (gap h)) := funext fun p => (H p).2.2.2.1
  have s3 : D 3 (D 3 (gap h)) = D 1 (D 1 (gap h)) := funext fun p => (H p).2.2.2.2
  have g0 : D 0 (gap h) = 0 := by
    funext p; simp [D, gap, hi.static]
  fin_cases a
  · simp [g0, D_zero_fn]
  · -- D1 D1 D1 χ = D1 D2 D2 χ = D2 (D1 D2 χ) = 0
    show D 1 (D 1 (D 1 (gap h))) q = 0
    rw [← s2, D_comm 1 2, m12, D_zero_fn]; rfl
  · show D 2 (D 2 (D 2 (gap h))) q = 0
    rw [s2, D_comm 2 1, D_comm 2 1 (gap h), m12, D_zero_fn]; rfl
  · show D 3 (D 3 (D 3 (gap h))) q = 0
    rw [s3, D_comm 3 1, D_comm 3 1 (gap h), m13, D_zero_fn]; rfl

/-- **Clock and ruler differ by a constant.** Static, isotropic gauge, field equations with a
    pressureless source at every site, and a bounded gap: `h_tt − h_xx` is the same everywhere. -/
theorem clock_ruler_gap_const {h : TensorField Site} (hi : Isotropic h) {κ Λ : ℝ}
    {ρ : Site → ℝ} (hfe : FieldEqs h κ Λ ρ) (M : ℝ) (hM : ∀ q, |gap h q| ≤ M) (q q' : Site) :
    gap h q' = gap h q :=
  const_of_D_zero _ (fun a p => first_diff_zero _ M hM a (third_diff_zero hi hfe a) p) q q'

/-- **PPN `γ = 1`.** If moreover clock and ruler agree at one site (both potentials vanish far
    from the source), the ruler perturbation equals the clock perturbation everywhere:
    `h_xx = h_tt`. In GR's weak field `g_tt = 1 + 2Φ`, `g_xx = −(1 − 2γΦ)`, this is `γ = 1`. -/
theorem gamma_one {h : TensorField Site} (hi : Isotropic h) {κ Λ : ℝ} {ρ : Site → ℝ}
    (hfe : FieldEqs h κ Λ ρ) (M : ℝ) (hM : ∀ q, |gap h q| ≤ M) (q₀ : Site)
    (h₀ : (h q₀).xx = (h q₀).tt) (q : Site) : (h q).xx = (h q).tt := by
  have := clock_ruler_gap_const hi hfe M hM q₀ q
  simp only [gap, h₀, sub_self] at this
  linarith

/-! ## The hypotheses are satisfiable, with a nonzero source

A check in the sense of `ScientificApproach.md` R6a: the theorem would be empty if no isotropic
perturbation solved the field equations. Every static potential `Φ` gives one, with `h_tt = h_xx = 2Φ`
and source `ρ = 2 ∇²Φ` (forward stencil), `Λ = 0`. -/

/-- The isotropic perturbation with clock and ruler both `2Φ`. -/
def isoPert (Φ : Site → ℝ) : TensorField Site := fun q =>
  { tt := 2 * Φ q, tx := 0, ty := 0, tz := 0, xx := 2 * Φ q, xy := 0, xz := 0,
    yy := 2 * Φ q, yz := 0, zz := 2 * Φ q }

/-- The forward-stencil spatial Laplacian. -/
def lap (Φ : Site → ℝ) : Site → ℝ := fun q => D 1 (D 1 Φ) q + D 2 (D 2 Φ) q + D 3 (D 3 Φ) q

theorem isoPert_isotropic (Φ : Site → ℝ) (hs : ∀ q, Φ (q + step 0) = Φ q) :
    Isotropic (isoPert Φ) where
  static q := by simp [isoPert, hs]
  tx _ := rfl
  ty _ := rfl
  tz _ := rfl
  xy _ := rfl
  xz _ := rfl
  yz _ := rfl
  yy _ := rfl
  zz _ := rfl

theorem symT_ext {A B : SymTensor4} (h1 : A.tt = B.tt) (h2 : A.tx = B.tx) (h3 : A.ty = B.ty)
    (h4 : A.tz = B.tz) (h5 : A.xx = B.xx) (h6 : A.xy = B.xy) (h7 : A.xz = B.xz) (h8 : A.yy = B.yy)
    (h9 : A.yz = B.yz) (h10 : A.zz = B.zz) : A = B := by
  cases A; cases B; simp_all

set_option maxHeartbeats 4000000 in
/-- **Every static potential solves the isotropic field equations**, with source `2∇²Φ`. -/
theorem fieldEqs_satisfiable (Φ : Site → ℝ) (hs : ∀ q, Φ (q + step 0) = Φ q) :
    FieldEqs (isoPert Φ) 1 0 (fun q => 2 * lap Φ q) := by
  intro q
  have h0 : ∀ a b, D 0 (hc (isoPert Φ) a b) = 0 := D0_zero (isoPert_isotropic Φ hs)
  have ht : D 0 (htr (isoPert Φ)) = 0 := D0_tr (isoPert_isotropic Φ hs)
  have htr' : htr (isoPert Φ) = fun q => -4 * Φ q := by
    funext q; simp [htr, Fin.sum_univ_four, isoPert]; ring
  have hs' : ∀ p (i : Fin 4), Φ (p + step 0 + step i) = Φ (p + step i) := by
    intro p i; rw [site_swap, hs]
  have hcv : ∀ a b, hc (isoPert Φ) a b = fun q => if a = b then 2 * Φ q else 0 := by
    intro a b; funext q; fin_cases a <;> fin_cases b <;> simp [isoPert, hc, LatticeDivergence.cmp]
  apply symT_ext <;>
  simp only [einsteinTensor, scalarCurv, trace, linRicci, add_tt, add_tx, add_ty, add_tz, add_xx,
    add_xy, add_xz, add_yy, add_yz, add_zz, sub_tt, sub_tx, sub_ty, sub_tz, sub_xx, sub_xy, sub_xz,
    sub_yy, sub_yz, sub_zz, smul_tt, smul_tx, smul_ty, smul_tz, smul_xx, smul_xy, smul_xz, smul_yy,
    smul_yz, smul_zz, metricMultiple, dust, ricC, Fin.sum_univ_four, h0, ht, D_zero_fn, htr', hcv,
    lap] <;>
  simp [D, etaL, hs, hs'] <;>
  ring_nf

end QLF.RulerClock
