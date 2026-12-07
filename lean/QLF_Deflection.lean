import Mathlib

/-!
# QLF_Deflection — the light-bending integral, and 1.75″ at the solar limb

`QLF_RulerClock` proves that the lattice field equations force the ruler to follow the clock,
PPN `γ = 1`. This module does the last step to the number: the deflection of a ray passing a mass.

A static weak field acts on light as an index of refraction `n = 1 + (1 + γ) GM/(c² r)`: the clock
gives `GM/(c²r)` and the ruler gives `γ` times it. To first order a ray at impact parameter `b`
travels straight along `z` and picks up, per unit length, the transverse index gradient
`|∂_b n| = (1 + γ)(GM/c²) · b/r³` with `r = √(b² + z²)` (`index_gradient`). Its total bend is the
integral of that gradient over the whole ray.

* **The integral** (`bend_integral`): `∫_{−∞}^{∞} b / (r² · r) dz = 2/b`, by the fundamental theorem
  of calculus on the whole line with antiderivative `z / (b r)`, which runs from `−1/b` to `1/b`.
* **The deflection** (`deflection_eq`): `(1 + γ) · 2GM/(bc²)`; with `γ = 1`, `4GM/(bc²)`
  (`deflection_gamma_one`), twice the clock-only value (`deflection_clock_only`).
* **The solar limb** (`solar_limb_deflection`): with the IAU 2015 nominal
  `GM_⊙ = 1.32712440018 × 10²⁰ m³/s²`, `R_⊙ = 6.957 × 10⁸ m` and `c = 299792458 m/s`, the
  deflection lies strictly between 1.75″ and 1.76″, using Mathlib's `3.1415 < π < 3.1416`.

**Scope.** First-order (Born) ray optics: the ray's bend is the integral of the transverse index
gradient along the undeflected line. That is the standard small-angle step, exact at order
`GM/(bc²)` (here about `4 × 10⁻⁶`). The index itself is the weak-field metric with `γ` from
`QLF_RulerClock`; identifying the potential with closure delay is the open bridge stated in
`QLF_LatticeRaychaudhuri`. No axioms. See `Spacetime_Geometry_Of_Ways.md` §5b.
-/

namespace QLF.Deflection

open MeasureTheory Filter Topology

/-- The transverse pull along the ray: `b / (r² · r)`, `r = √(b² + z²)`. -/
noncomputable def pull (b z : ℝ) : ℝ := b / ((b ^ 2 + z ^ 2) * √(b ^ 2 + z ^ 2))

/-- Its antiderivative in `z`. -/
noncomputable def anti (b z : ℝ) : ℝ := z / (b * √(b ^ 2 + z ^ 2))

theorem anti_hasDerivAt {b : ℝ} (hb : 0 < b) (z : ℝ) : HasDerivAt (anti b) (pull b z) z := by
  have hs : 0 < b ^ 2 + z ^ 2 := by positivity
  have hq : 0 < √(b ^ 2 + z ^ 2) := Real.sqrt_pos.mpr hs
  have h1 : HasDerivAt (fun y => b ^ 2 + y ^ 2) (2 * z) z := by
    simpa using ((hasDerivAt_id z).pow 2).const_add (b ^ 2)
  have h2 := (h1.sqrt hs.ne').const_mul b
  have h3 := (hasDerivAt_id z).div h2 (by positivity)
  have hsq : √(b ^ 2 + z ^ 2) ^ 2 = b ^ 2 + z ^ 2 := Real.sq_sqrt hs.le
  refine (h3.congr_deriv ?_).congr_of_eventuallyEq (Eventually.of_forall fun y => ?_)
  · unfold pull
    simp only [id]
    field_simp
    rw [hsq]
    ring
  · simp [anti]

theorem pull_le {b : ℝ} (hb : 0 < b) (z : ℝ) :
    pull b z ≤ (1 / min (b ^ 2) 1) * (1 + z ^ 2)⁻¹ := by
  have hs : 0 < b ^ 2 + z ^ 2 := by positivity
  have hm : 0 < min (b ^ 2) 1 := lt_min (by positivity) one_pos
  have hb' : b ≤ √(b ^ 2 + z ^ 2) :=
    calc b = √(b ^ 2) := (Real.sqrt_sq hb.le).symm
      _ ≤ √(b ^ 2 + z ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
  have step1 : pull b z ≤ 1 / (b ^ 2 + z ^ 2) := by
    unfold pull
    rw [div_le_div_iff₀ (by positivity) hs]
    nlinarith [mul_le_mul_of_nonneg_left hb' hs.le]
  have step2 : 1 / (b ^ 2 + z ^ 2) ≤ (1 / min (b ^ 2) 1) * (1 + z ^ 2)⁻¹ := by
    rw [one_div_mul_eq_div, ← one_div, div_div, div_le_div_iff₀ hs (by positivity)]
    have := min_le_left (b ^ 2) 1
    have := min_le_right (b ^ 2) 1
    nlinarith [sq_nonneg z]
  linarith

theorem pull_integrable {b : ℝ} (hb : 0 < b) : Integrable (pull b) := by
  have hcont : Continuous (pull b) := by
    unfold pull
    refine Continuous.div continuous_const (by fun_prop) fun z => ?_
    have hs : 0 < b ^ 2 + z ^ 2 := by positivity
    have := Real.sqrt_pos.mpr hs
    positivity
  refine (integrable_inv_one_add_sq.const_mul (1 / min (b ^ 2) 1)).mono'
    hcont.aestronglyMeasurable (Eventually.of_forall fun z => ?_)
  have hs : 0 < b ^ 2 + z ^ 2 := by positivity
  have : 0 ≤ pull b z := by unfold pull; have := Real.sqrt_pos.mpr hs; positivity
  rw [Real.norm_eq_abs, abs_of_nonneg this]
  exact pull_le hb z

theorem anti_atTop {b : ℝ} (hb : 0 < b) : Tendsto (anti b) atTop (𝓝 (1 / b)) := by
  have hlim : Tendsto (fun z : ℝ => b / z) atTop (𝓝 0) := tendsto_const_nhds.div_atTop tendsto_id
  have hcont : Continuous (fun u : ℝ => 1 / b * (1 / √(u ^ 2 + 1))) := by
    refine continuous_const.mul (Continuous.div continuous_const (by fun_prop) fun u => ?_)
    exact (Real.sqrt_pos.mpr (by positivity)).ne'
  have h := (hcont.tendsto 0).comp hlim
  simp only [Function.comp_def] at h
  norm_num at h
  rw [one_div]
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with z hz
  unfold anti
  have hs : 0 < b ^ 2 + z ^ 2 := by positivity
  have key : √(b ^ 2 + z ^ 2) = z * √((b / z) ^ 2 + 1) := by
    have e : b ^ 2 + z ^ 2 = z ^ 2 * ((b / z) ^ 2 + 1) := by
      field_simp
    rw [e, Real.sqrt_mul (sq_nonneg z), Real.sqrt_sq hz.le]
  rw [key]
  have : 0 < √((b / z) ^ 2 + 1) := Real.sqrt_pos.mpr (by positivity)
  field_simp

theorem anti_odd (b z : ℝ) : anti b (-z) = -anti b z := by
  unfold anti; rw [neg_sq]; ring

theorem anti_atBot {b : ℝ} (hb : 0 < b) : Tendsto (anti b) atBot (𝓝 (-(1 / b))) := by
  have h := ((anti_atTop hb).comp tendsto_neg_atBot_atTop).neg
  refine h.congr fun z => ?_
  simp [anti_odd]

/-- **The bending integral.** `∫_{−∞}^{∞} b / ((b² + z²) √(b² + z²)) dz = 2/b`. -/
theorem bend_integral {b : ℝ} (hb : 0 < b) : ∫ z, pull b z = 2 / b := by
  rw [integral_of_hasDerivAt_of_tendsto (anti_hasDerivAt hb) (pull_integrable hb)
    (anti_atBot hb) (anti_atTop hb)]
  ring

/-- The weak-field index of refraction at distance `r`: clock plus `γ` times ruler. -/
noncomputable def index (γ GM c b z : ℝ) : ℝ := 1 + (1 + γ) * GM / c ^ 2 / √(b ^ 2 + z ^ 2)

/-- **The transverse gradient of the index** is `−(1+γ)(GM/c²) · pull`: toward the mass. -/
theorem index_gradient (γ GM c z : ℝ) {b : ℝ} (hb : 0 < b) :
    HasDerivAt (fun b' => index γ GM c b' z) (-((1 + γ) * GM / c ^ 2) * pull b z) b := by
  have hs : 0 < b ^ 2 + z ^ 2 := by positivity
  have hq : 0 < √(b ^ 2 + z ^ 2) := Real.sqrt_pos.mpr hs
  have h1 : HasDerivAt (fun y => y ^ 2 + z ^ 2) (2 * b) b := by
    simpa using ((hasDerivAt_id b).pow 2).add_const (z ^ 2)
  have h2 := ((h1.sqrt hs.ne').inv hq.ne').const_mul ((1 + γ) * GM / c ^ 2)
  have h3 := h2.const_add 1
  have hsq : √(b ^ 2 + z ^ 2) ^ 2 = b ^ 2 + z ^ 2 := Real.sq_sqrt hs.le
  refine (h3.congr_deriv ?_).congr_of_eventuallyEq (Eventually.of_forall fun y => ?_)
  · unfold pull
    field_simp
    rw [hsq]
  · simp [index, div_eq_mul_inv]

/-- The first-order deflection: the integrated transverse index gradient along the ray. -/
noncomputable def deflection (γ GM c b : ℝ) : ℝ := (1 + γ) * GM / c ^ 2 * ∫ z, pull b z

/-- **The deflection angle** `(1 + γ) · 2GM/(bc²)`. -/
theorem deflection_eq (γ GM c : ℝ) {b : ℝ} (hb : 0 < b) :
    deflection γ GM c b = (1 + γ) * 2 * GM / (b * c ^ 2) := by
  unfold deflection
  rw [bend_integral hb]
  by_cases hc : c = 0
  · simp [hc]
  field_simp

/-- **With the ruler (`γ = 1`): `4GM/(bc²)`.** -/
theorem deflection_gamma_one (GM c : ℝ) {b : ℝ} (hb : 0 < b) :
    deflection 1 GM c b = 4 * GM / (b * c ^ 2) := by
  rw [deflection_eq _ _ _ hb]; ring

/-- **Clock alone (`γ = 0`): half of it.** -/
theorem deflection_clock_only (GM c : ℝ) {b : ℝ} (hb : 0 < b) :
    deflection 0 GM c b = deflection 1 GM c b / 2 := by
  rw [deflection_eq _ _ _ hb, deflection_eq _ _ _ hb]; ring

/-- Radians to arcseconds. -/
noncomputable def arcsec (θ : ℝ) : ℝ := θ * (648000 / Real.pi)

/-- **1.75″ at the solar limb.** IAU 2015 nominal `GM_⊙`, `R_⊙`, and the defined `c`. -/
theorem solar_limb_deflection :
    1.75 < arcsec (deflection 1 132712440018e9 299792458 6957e5) ∧
      arcsec (deflection 1 132712440018e9 299792458 6957e5) < 1.76 := by
  rw [deflection_gamma_one _ _ (by norm_num)]
  unfold arcsec
  have hp1 := Real.pi_gt_d4
  have hp2 := Real.pi_lt_d4
  have hpos : 0 < Real.pi := Real.pi_pos
  constructor
  · rw [mul_div_assoc', lt_div_iff₀ hpos]; norm_num; nlinarith
  · rw [mul_div_assoc', div_lt_iff₀ hpos]; norm_num; nlinarith

end QLF.Deflection
