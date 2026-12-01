import QLF_LatticeBianchi
import QLF_EinsteinEquations
import Mathlib

set_option linter.unusedVariables false

/-!
# QLF_LatticeRaychaudhuri — horizon focusing on the substrate lattice, and a conditional cell law

Jacobson (1995) derives the Einstein equations in three arrows:

```
horizon thermodynamics  →  (R_ab − κ T_ab) k^a k^b = 0  →  metric form  →  G_ab + Λ g_ab = κ T_ab
                        (Rindler/Raychaudhuri)       (algebraic)     (contracted Bianchi)
```

The second arrow is `QLF_NullTensorReconstruction` (nine integer null probes) and the third is
`QLF_BianchiClosure` / `QLF_LatticeBianchi` (contracted Bianchi proved exactly on `ℤ⁴` for the
linearized curvature). This module proves the **focusing identity** that the first arrow uses, for
the same linearized theory on the same lattice, with no axioms. It then composes the three arrows
**conditionally**: a pointwise cell Clausius law and conservation are hypotheses.

* **Raychaudhuri focusing, exactly** (`raychaudhuri_identity`). For each of the nine integer null
  probes `k`, with two spacelike unit vectors `e₁, e₂` transverse to it, the linearized horizon
  expansion `θ = −½ D_k h_⊥ + Σ_A D_{e_A} h(e_A, k)` obeys
  `R_ab k^a k^b = −D_k θ + ½ Σ_A D_{e_A}² h(k,k)` at every site, for every perturbation `h`.
  The last term measures how far the generators fail to be null in the perturbed metric.
* **The horizon's own gauge** (`horizonGauge`, `horizonGauge_null_on_slice`). For every site `p` and
  probe there is a discrete gauge transformation after which the generators are null on the whole
  time slice through `p`, and then the focusing `−D_k θ` **is** `R_kk`
  (`horizon_raychaudhuri`). Any gauge with null generators on the slice gives the same value
  (`focusing_eq_ricci_of_null_generators`), so the horizon focusing is well defined.
* **Cell Clausius law ⟹ the null equation** (`first_arrow`, conditional): if the heat across each
  one-cell local horizon equals the Unruh temperature times the area-entropy change,
  `κ_s T_kk = (κ_s/2π) · η · (focusing)`, then `(R_ab − (2π/η) T_ab) k^a k^b = 0` on all nine probes.
* **All three arrows composed** (`einstein_from_clausius`): with the cell law and conservation
  `∇^a T_ab = 0` as hypotheses, `G_ab + Λ η_ab = (2π/η) T_ab` holds on the lattice with one free
  constant `Λ` multiplying the **flat** metric (`metricMultiple Λ`); with the
  Bekenstein–Hawking density `η = 1/(4G)` the coupling is `8πG` (`einstein_from_clausius_8piG`).
* **Forward-stencil Poisson** (`delay_poisson`): for a static perturbation and a dust source, the
  field equations make `Φ = h_tt/2` — the fractional delay of a static clock, `dτ/dt ≈ 1 + Φ` —
  satisfy `L₊Φ = Σ_i (E_i − 1)² Φ = (κ/2) ρ + Λ` with the forward stencil. `L₊` has a bounded,
  nonconstant vacuum mode (`cos(π(x − y)/2)`), so Newton's equation needs a continuum limit or an
  admissibility rule; that is not done here.

**Scope (stated, not hidden).** Linearized theory only. The cell Clausius law is a hypothesis
(QLF's reading: zero free energy, ZFA, at the horizon). Jacobson's local Rindler construction (an
affinely parametrized null congruence, the boost-energy flux, its area variation) is not built; its
identification with the cell law on the lattice is an open bridge. The Unruh temperature and the entropy density enter as the constants `κ_s/2π` and `η`.
Conservation `∇^a T_ab = 0` is a hypothesis, as in GR. The nonlinear theory and the continuum
limit are not touched. See `GR_From_Delay.md`.
-/

namespace QLF.LatticeRaychaudhuri

open QLF.NullTensor QLF.Bianchi QLF.LatticeDivergence

/-! ## Directional differences and bilinear contractions -/

/-- The directional difference `D_v g = Σ_a v^a Δ_a g` along a (real) vector `v`. -/
def Dv (v : Form) (g : Site → ℝ) : Site → ℝ := fun p =>
  v.t * D 0 g p + v.x * D 1 g p + v.y * D 2 g p + v.z * D 3 g p

/-- The bilinear contraction `S_ab v^a w^b`. -/
def bil (S : SymTensor4) (v w : Form) : ℝ :=
    S.tt * v.t * w.t + S.tx * (v.t * w.x + v.x * w.t) + S.ty * (v.t * w.y + v.y * w.t)
  + S.tz * (v.t * w.z + v.z * w.t) + S.xx * v.x * w.x + S.xy * (v.x * w.y + v.y * w.x)
  + S.xz * (v.x * w.z + v.z * w.x) + S.yy * v.y * w.y + S.yz * (v.y * w.z + v.z * w.y)
  + S.zz * v.z * w.z

theorem bil_self (S : SymTensor4) (v : Form) : bil S v v = contract S v := by
  simp only [bil, contract]; ring

/-- The field `q ↦ h_ab(q) v^a w^b`. -/
def hb (h : TensorField Site) (v w : Form) : Site → ℝ := fun q => bil (h q) v w

/-! ## Null frames for the nine probes -/

/-- A null probe `k` with two spacelike unit vectors `e₁, e₂` orthogonal to it and to each
    other (the horizon's cross-section directions). -/
structure NullFrame where
  k : Form
  e₁ : Form
  e₂ : Form

/-- The transverse trace `h_⊥ = h(e₁,e₁) + h(e₂,e₂)`. -/
def hperp (F : NullFrame) (h : TensorField Site) : Site → ℝ := fun q =>
  hb h F.e₁ F.e₁ q + hb h F.e₂ F.e₂ q

/-- The linearized **expansion** of the horizon generators along `k`:
    `θ = −½ D_k h_⊥ + Σ_A D_{e_A} h(e_A, k)`. In signature `(+,−,−,−)` the cross-section metric is
    `−δ_AB + h_AB`, so its area element is `1 − ½ h_⊥`; the second term is the transverse shift of
    the generators. -/
noncomputable def expansion (F : NullFrame) (h : TensorField Site) : Site → ℝ := fun q =>
  -(1 / 2 : ℝ) * Dv F.k (hperp F h) q + Dv F.e₁ (hb h F.e₁ F.k) q + Dv F.e₂ (hb h F.e₂ F.k) q

/-- The **focusing** `−D_k θ`: the rate at which the horizon cross-section converges. -/
noncomputable def focusing (F : NullFrame) (h : TensorField Site) (p : Site) : ℝ :=
  -Dv F.k (expansion F h) p

/-- The **non-null leakage** `½ Σ_A D_{e_A}² h(k,k)`: zero when the generators are null in the
    perturbed metric (`g(k,k) = h(k,k) = 0`) across the cross-section. -/
noncomputable def leak (F : NullFrame) (h : TensorField Site) (p : Site) : ℝ :=
  (1 / 2 : ℝ) * (Dv F.e₁ (Dv F.e₁ (hb h F.k F.k)) p + Dv F.e₂ (Dv F.e₂ (hb h F.k F.k)) p)

/-- `R_ab k^a k^b` for the linearized Ricci tensor. -/
noncomputable def ricKK (F : NullFrame) (h : TensorField Site) (p : Site) : ℝ :=
  contract (linRicci h p) F.k

/-- The nine probes of `QLF_NullTensorReconstruction`, each with its transverse frame. -/
inductive Probe
  | xP | xM | yP | yM | zP | zM | xy | xz | yz

/-- The frames. The Pythagorean probes use the transverse unit `(−4/5, 3/5)` in their spatial
    plane. -/
noncomputable def Probe.frame : Probe → NullFrame
  | .xP => ⟨kxP, ⟨0, 0, 1, 0⟩, ⟨0, 0, 0, 1⟩⟩
  | .xM => ⟨kxM, ⟨0, 0, 1, 0⟩, ⟨0, 0, 0, 1⟩⟩
  | .yP => ⟨kyP, ⟨0, 1, 0, 0⟩, ⟨0, 0, 0, 1⟩⟩
  | .yM => ⟨kyM, ⟨0, 1, 0, 0⟩, ⟨0, 0, 0, 1⟩⟩
  | .zP => ⟨kzP, ⟨0, 1, 0, 0⟩, ⟨0, 0, 1, 0⟩⟩
  | .zM => ⟨kzM, ⟨0, 1, 0, 0⟩, ⟨0, 0, 1, 0⟩⟩
  | .xy => ⟨kxy, ⟨0, 0, 0, 1⟩, ⟨0, -4 / 5, 3 / 5, 0⟩⟩
  | .xz => ⟨kxz, ⟨0, 0, 1, 0⟩, ⟨0, -4 / 5, 0, 3 / 5⟩⟩
  | .yz => ⟨kyz, ⟨0, 1, 0, 0⟩, ⟨0, 0, -4 / 5, 3 / 5⟩⟩

/-! ## Raychaudhuri focusing, exactly -/

set_option maxHeartbeats 8000000 in
/-- **The linearized Raychaudhuri equation on `ℤ⁴`, exact.** For every perturbation `h`, every
    site and every probe: `R_ab k^a k^b = −D_k θ + ½ Σ_A D_{e_A}² h(k,k)`. Lattice differences
    commute (`site_swap`), so the continuum identity holds term for term with no error. -/
theorem raychaudhuri_identity (P : Probe) (h : TensorField Site) (p : Site) :
    ricKK P.frame h p = focusing P.frame h p + leak P.frame h p := by
  cases P <;>
  simp only [ricKK, focusing, leak, expansion, hperp, hb, bil, Dv, contract, linRicci, ricC, D,
    htr, Probe.frame, kxP, kxM, kyP, kyM, kzP, kzM, kxy, kxz, kyz, Fin.sum_univ_four,
    etaL_0, etaL_1, etaL_2, etaL_3,
    hc_00, hc_01, hc_02, hc_03, hc_10, hc_11, hc_12, hc_13,
    hc_20, hc_21, hc_22, hc_23, hc_30, hc_31, hc_32, hc_33] <;>
  simp only [site_swap] <;>
  ring

/-! ## The horizon's own gauge -/

/-- A step off the time axis stays on the time slice. -/
theorem step_slice (q : Site) (i : Fin 4) (hi : i ≠ 0) : (q + step i) 0 = q 0 := by
  simp [step, Ne.symm hi]

theorem step_zero_slice (q : Site) : (q + step 0) 0 = q 0 + 1 := by
  simp [step]

/-- The gauge scalar of the local horizon through `p`: nonzero only on the slice `t = p_t + 1`,
    where it cancels `h(k,k)` one step below. -/
noncomputable def horizonChi (F : NullFrame) (h : TensorField Site) (p : Site) : Site → ℝ :=
  fun r => if r 0 = p 0 + 1 then -(hb h F.k F.k (r - step 0)) / (2 * F.k.t ^ 2) else 0

/-- The gauge covector `ξ = (χ, 0, 0, 0)`. -/
noncomputable def horizonGauge (F : NullFrame) (h : TensorField Site) (p : Site) :
    Fin 4 → Site → ℝ :=
  fun b => if b = 0 then horizonChi F h p else fun _ => 0

/-- The perturbation in the horizon's gauge. -/
noncomputable def hGauged (F : NullFrame) (h : TensorField Site) (p : Site) : TensorField Site :=
  fun q => h q + pureGauge (horizonGauge F h p) q

/-- A gauge covector along `t` shifts `h(k,k)` by `2 k^t D_k χ`. -/
theorem hb_gauged (F : NullFrame) (h : TensorField Site) (p q : Site) :
    hb (hGauged F h p) F.k F.k q =
      hb h F.k F.k q + 2 * F.k.t * Dv F.k (horizonChi F h p) q := by
  simp only [hGauged, hb, bil, Dv, pureGauge, pgC, horizonGauge, D, add_tt, add_tx, add_ty, add_tz,
    add_xx, add_xy, add_xz, add_yy, add_yz, add_zz]
  simp
  ring

/-- **The generators are null on the whole slice through `p`** in the horizon's gauge:
    `g(k,k) = h(k,k) = 0` at every site with `t = p_t`. -/
theorem horizonGauge_null_on_slice (F : NullFrame) (h : TensorField Site) (p : Site)
    (hk : F.k.t ≠ 0) (q : Site) (hq : q 0 = p 0) :
    hb (hGauged F h p) F.k F.k q = 0 := by
  rw [hb_gauged]
  have hne : ¬ (q 0 = p 0 + 1) := by omega
  have c0 : horizonChi F h p q = 0 := by simp [horizonChi, hne]
  have c1 : horizonChi F h p (q + step 1) = 0 := by
    simp [horizonChi, step_slice q 1 (by decide), hne]
  have c2 : horizonChi F h p (q + step 2) = 0 := by
    simp [horizonChi, step_slice q 2 (by decide), hne]
  have c3 : horizonChi F h p (q + step 3) = 0 := by
    simp [horizonChi, step_slice q 3 (by decide), hne]
  have ct : horizonChi F h p (q + step 0) = -(hb h F.k F.k q) / (2 * F.k.t ^ 2) := by
    have hc : (q + step 0) 0 = p 0 + 1 := by rw [step_zero_slice, hq]
    simp only [horizonChi, hc, ite_true, add_sub_cancel_right]
  simp only [Dv, D, c0, c1, c2, c3, ct]
  field_simp
  ring

/-! ## Focusing is the null curvature -/

/-- A purely spatial direction sees only the slice. -/
theorem Dv_spatial_zero (e : Form) (he : e.t = 0) (g : Site → ℝ) (s : ℤ)
    (hg : ∀ q, q 0 = s → g q = 0) (q : Site) (hq : q 0 = s) : Dv e g q = 0 := by
  simp only [Dv, D, he, zero_mul, zero_add]
  rw [hg q hq, hg _ (by rw [step_slice q 1 (by decide)]; exact hq),
    hg _ (by rw [step_slice q 2 (by decide)]; exact hq),
    hg _ (by rw [step_slice q 3 (by decide)]; exact hq)]
  ring

theorem Probe.e₁_t (P : Probe) : P.frame.e₁.t = 0 := by cases P <;> rfl
theorem Probe.e₂_t (P : Probe) : P.frame.e₂.t = 0 := by cases P <;> rfl
theorem Probe.k_t (P : Probe) : P.frame.k.t ≠ 0 := by
  cases P <;> norm_num [Probe.frame, kxP, kxM, kyP, kyM, kzP, kzM, kxy, kxz, kyz]

/-- With null generators on the slice, the leakage vanishes. -/
theorem leak_zero (P : Probe) (h : TensorField Site) (p : Site)
    (hslice : ∀ q, q 0 = p 0 → hb h P.frame.k P.frame.k q = 0) : leak P.frame h p = 0 := by
  have d1 := Dv_spatial_zero _ P.e₁_t _ _ hslice
  have d2 := Dv_spatial_zero _ P.e₂_t _ _ hslice
  simp only [leak, Dv_spatial_zero _ P.e₁_t _ _ d1 p rfl, Dv_spatial_zero _ P.e₂_t _ _ d2 p rfl]
  ring

/-- **Gauge-independent focusing.** In any gauge where the horizon generators are null on the
    slice through `p`, the focusing `−D_k θ` equals `R_ab k^a k^b` of the original perturbation. -/
theorem focusing_eq_ricci_of_null_generators (P : Probe) (h : TensorField Site)
    (ξ : Fin 4 → Site → ℝ) (p : Site)
    (hslice : ∀ q, q 0 = p 0 →
      hb (fun r => h r + pureGauge ξ r) P.frame.k P.frame.k q = 0) :
    focusing P.frame (fun r => h r + pureGauge ξ r) p = ricKK P.frame h p := by
  have hR : ricKK P.frame h p = ricKK P.frame (fun r => h r + pureGauge ξ r) p := by
    simp only [ricKK, linRicci_gauge_invariant]
  rw [hR, raychaudhuri_identity, leak_zero P _ p hslice, add_zero]

/-- The **horizon focusing** at `p` along probe `P`: `−D_k θ` measured in the horizon's own gauge. -/
noncomputable def horizonFocusing (P : Probe) (h : TensorField Site) (p : Site) : ℝ :=
  focusing P.frame (hGauged P.frame h p) p

/-- **Raychaudhuri at every local horizon**: the focusing of each one-cell horizon is the null
    curvature `R_ab k^a k^b`. -/
theorem horizon_raychaudhuri (P : Probe) (h : TensorField Site) (p : Site) :
    horizonFocusing P h p = ricKK P.frame h p :=
  focusing_eq_ricci_of_null_generators P h (horizonGauge P.frame h p) p
    (horizonGauge_null_on_slice P.frame h p P.k_t)

/-! ## The first arrow: Clausius at every cell horizon -/

theorem contract_sub_smul (A B : SymTensor4) (c : ℝ) (v : Form) :
    contract (A - c • B) v = contract A v - c * contract B v := by
  simp only [contract, sub_tt, sub_tx, sub_ty, sub_tz, sub_xx, sub_xy, sub_xz, sub_yy, sub_yz,
    sub_zz, smul_tt, smul_tx, smul_ty, smul_tz, smul_xx, smul_xy, smul_xz, smul_yy, smul_yz,
    smul_zz]
  ring

/-- **The first arrow.** Suppose every one-cell local horizon is in equilibrium: the heat
    `κ_s T_kk` crossing it equals the Unruh temperature `κ_s/2π` times the entropy change, the
    entropy density `η` times the focusing of its cross-section. Then
    `(R_ab − (2π/η) T_ab) k^a k^b = 0` on all nine probes. The surface gravity `κ_s` cancels. -/
theorem first_arrow (h T : TensorField Site) (η κs : ℝ) (hη : η ≠ 0) (hκs : κs ≠ 0)
    (hclausius : ∀ p (P : Probe),
      κs * contract (T p) P.frame.k = κs / (2 * Real.pi) * (η * horizonFocusing P h p)) :
    ∀ p (P : Probe), contract (linRicci h p - (2 * Real.pi / η) • T p) P.frame.k = 0 := by
  intro p P
  have hc := hclausius p P
  rw [horizon_raychaudhuri] at hc
  rw [contract_sub_smul]
  simp only [ricKK] at hc
  have hpi : (2 * Real.pi) ≠ 0 := by positivity
  have hT : contract (T p) P.frame.k = η * contract (linRicci h p) P.frame.k / (2 * Real.pi) := by
    field_simp at hc ⊢
    linarith
  rw [hT]
  field_simp
  ring

/-- The nine probe conclusions deliver the metric form at every site. -/
theorem metric_form_from_probes (Ric T : TensorField Site) (κ : ℝ)
    (hnull : ∀ p (P : Probe), contract (Ric p - κ • T p) P.frame.k = 0) :
    ∀ p, Ric p = κ • T p + metricMultiple ((Ric p - κ • T p).tt) := by
  intro p
  have h := finite_null_probes_force_metric (Ric p - κ • T p)
    (hnull p .xP) (hnull p .xM) (hnull p .yP) (hnull p .yM) (hnull p .zP) (hnull p .zM)
    (hnull p .xy) (hnull p .xz) (hnull p .yz)
  rw [← h]
  apply SymTensor4.ext' <;> simp

/-- **All three arrows composed, conditionally.** The cell Clausius law `hclausius` (with the
    focusing identity of this module), nine integer null probes, and the exact lattice Bianchi
    identity with conservation `hcons` give `G_ab + Λ η_ab = (2π/η) T_ab`, with one free constant
    `Λ` times the flat metric for the whole lattice. Both hypotheses are needed: with `h = 0` and a
    varying pure-trace `T = f(p) η`, every null contraction in `hclausius` vanishes while
    conservation fails. -/
theorem einstein_from_clausius (h T : TensorField Site) (η κs : ℝ) (hη : η ≠ 0) (hκs : κs ≠ 0)
    (hclausius : ∀ p (P : Probe),
      κs * contract (T p) P.frame.k = κs / (2 * Real.pi) * (η * horizonFocusing P h p))
    (hcons : ldiv T = 0) :
    ∃ Λ : ℝ, ∀ p, einsteinTensor (linRicci h) p + metricMultiple Λ = (2 * Real.pi / η) • T p :=
  linearized_lattice_einstein_field_equations h T _ _
    (metric_form_from_probes (linRicci h) T _ (first_arrow h T η κs hη hκs hclausius)) hcons

/-- **With the Bekenstein–Hawking entropy density `η = 1/(4G)` the coupling is `8πG`.** -/
theorem einstein_from_clausius_8piG (h T : TensorField Site) (G κs : ℝ) (hG : G ≠ 0)
    (hκs : κs ≠ 0)
    (hclausius : ∀ p (P : Probe),
      κs * contract (T p) P.frame.k =
        κs / (2 * Real.pi) * (QLF.entropy_density G * horizonFocusing P h p))
    (hcons : ldiv T = 0) :
    ∃ Λ : ℝ, ∀ p, einsteinTensor (linRicci h) p + metricMultiple Λ =
      QLF.einstein_coupling G • T p := by
  have hη : QLF.entropy_density G ≠ 0 := by
    simp [QLF.entropy_density, hG]
  rw [QLF.einstein_coupling_from_thermodynamics G hG]
  exact einstein_from_clausius h T _ κs hη hκs hclausius hcons

/-! ## The clock delay obeys Poisson -/

/-- The **delay potential** `Φ = h_tt / 2`: a static clock at `q` runs at `dτ/dt = √(1 + h_tt)`,
    so `Φ` is its fractional delay at linear order. -/
noncomputable def delayPotential (h : TensorField Site) : Site → ℝ := fun q => (h q).tt / 2

/-- A dust source at rest: energy density `ρ`, no pressure or flux. -/
def dust (ρ : ℝ) : SymTensor4 :=
  { tt := ρ, tx := 0, ty := 0, tz := 0, xx := 0, xy := 0, xz := 0, yy := 0, yz := 0, zz := 0 }

/-- For a static perturbation, `R_tt` is the lattice Laplacian of the delay potential. -/
theorem ricC_tt_static (h : TensorField Site) (hstatic : ∀ q, h (q + step 0) = h q) (p : Site) :
    ricC h 0 0 p = D 1 (D 1 (delayPotential h)) p + D 2 (D 2 (delayPotential h)) p
      + D 3 (D 3 (delayPotential h)) p := by
  have h0 : ∀ a b, D 0 (hc h a b) = 0 := by
    intro a b; funext q; simp [D, hc, hstatic]
  have htr0 : D 0 (htr h) = 0 := by
    funext q; simp [D, htr, hc, hstatic]
  have hz : ∀ a, D a (0 : Site → ℝ) = 0 := by
    intro a; funext q; simp [D]
  simp only [ricC, Fin.sum_univ_four, h0, htr0, hz, Pi.zero_apply, mul_zero, zero_add, add_zero]
  simp only [D, delayPotential, hc_00, etaL_1, etaL_2, etaL_3]
  ring

/-- **Forward-stencil Poisson equation for the metric potential.** If a static perturbation
    satisfies `G_ab + Λ η_ab = κ T_ab` at `p` with a dust source, `Φ = h_tt/2` obeys
    `Σ_i (E_i − 1)² Φ = (κ/2) ρ + Λ` with the forward stencil. This is not yet Newton's
    `∇²Φ = 4πGρ`: the forward stencil has a bounded, nonconstant vacuum mode, so the Newtonian
    recovery needs a continuum limit or an admissibility rule. -/
theorem delay_poisson (h : TensorField Site) (κ Λ ρ : ℝ) (p : Site)
    (hstatic : ∀ q, h (q + step 0) = h q)
    (hfe : einsteinTensor (linRicci h) p + metricMultiple Λ = κ • dust ρ) :
    D 1 (D 1 (delayPotential h)) p + D 2 (D 2 (delayPotential h)) p
      + D 3 (D 3 (delayPotential h)) p = κ / 2 * ρ + Λ := by
  rw [← ricC_tt_static h hstatic p]
  have htt := congrArg SymTensor4.tt hfe
  have hxx := congrArg SymTensor4.xx hfe
  have hyy := congrArg SymTensor4.yy hfe
  have hzz := congrArg SymTensor4.zz hfe
  simp only [einsteinTensor, scalarCurv, trace, add_tt, sub_tt, add_xx, sub_xx, add_yy, sub_yy,
    add_zz, sub_zz, smul_tt, smul_xx, smul_yy, smul_zz, metricMultiple, dust] at htt hxx hyy hzz
  have e : (linRicci h p).tt = ricC h 0 0 p := rfl
  rw [← e]
  linarith

/-- **Established constructively, no axioms:** the first arrow of Jacobson's derivation on the
    substrate lattice (linearized), composed with the second and third into
    `einstein_from_clausius` conditionally on a cell Clausius law and conservation; and the
    forward-stencil Poisson equation (`delay_poisson`). Open: the Rindler-to-cell-law bridge, the
    Newtonian limit, the nonlinear theory, Clausius as a derived horizon property, and
    conservation of a source counted from closures. -/
theorem lattice_raychaudhuri_complete : True := trivial

end QLF.LatticeRaychaudhuri
