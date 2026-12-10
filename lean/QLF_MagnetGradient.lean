import QLF_SphereCount

/-!
# QLF_MagnetGradient — a lattice model of magnetic falloff and of the force between two magnets

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Companion doc:
[`Magnetism.md`](../Magnetism.md) §4b.

Jim, 2026-12-10: *"can we say something about the gradient? I thought we proved the law already."*

[`QLF_SphereCount`](QLF_SphereCount.lean) proves the spatial `ℓ¹` sphere of radius `R ≥ 1` has exactly
`4R² + 2` sites (`sphere3_card`). This module turns that count into the falloff laws.

**Model choices (stated, not proved).** (1) A pole's oriented events spread evenly over each shell, so
a conserved flux `Q ≥ 0` is shared by the `4R² + 2` sites at distance `R`. (2) A magnet's two poles
superpose as scalars. (3) The force is *defined* as a second finite difference. The results are about
this lattice expression; there is no dynamical or energy-to-force map, and the physical dipole laws
they resemble are far-field approximations.

* **`shell_flux_conserved`** — the shell at every `R ≥ 1` carries the whole flux `Q`.
* **`pole_inverse_square`** — the density per site lies between `Q/(6R²)` and `Q/(4R²)`: a single
  pole's density falls as `1/R²` in this model.
* **`dipole_axis_eq`** — a magnet is a balanced pair, `+Q` and `−Q` one step apart (no monopole). On
  its axis, at distance `R` from the near pole, the densities nearly cancel and leave
  `4Q(2R+1) / ((4R²+2)(4(R+1)²+2))`.
* **`dipole_inverse_cube`** — for `Q ≥ 0`, `R ≥ 1`, that residue lies between `Q/(18R³)` and
  `3Q/(4R³)`: one power faster than a pole's, the power of the far-field dipole law.
* **`dipole_gradient_falls`** — for `Q > 0` the residue strictly decreases with distance.

* **`pairForce_eq`, `pairForce_sign`, `pairForce_inverse_fourth`** — **the model force between two magnets.**
  `mA` and `mB` are the strengths of the two poles that face each other across the gap. A second
  magnet on the first's axis at distance `R` makes `2 · mA · mB` times the first's residue of space in
  the gap (`pairSpace`); its far pole sits one step further out, which is why the force is the change
  of that space by one step (`pairForce`, a definition). With distance read as delay it is the
  clock/space gradient across the gap. It has the sign of `mA · mB` (like poles: more space as they approach, so they are pushed
  apart; unlike: less, so they are pulled together) and its size lies between `|mA mB|/(10R⁴)` and
  `4|mA mB|/R⁴`, the power of the far-field coaxial dipole–dipole law. The `R ≥ 1` bounds belong to
  this lattice expression, not to the near field of real finite magnets. Two bar magnets end to end and pointing the
  same way face north to south (unlike), so they attract, as observed.

**Not here.** That the spread is even, the off-axis angular pattern, the prefactor
(`3μ₀/2π` in SI, which needs units), and that the ledger's gradient is a force on the magnet (the
reading `distance = delay`, and differential delay as force, `GR_From_Delay.md`). `QLF_GravityFromDelay.newton_exponent` is a definition (`d − 1`), so the count
here, not that definition, is what carries the `1/R²`. No axioms.
-/

namespace QLF.MagnetGradient

/-- The density per site of a conserved flux `Q` spread evenly over the shell of radius `R`. -/
noncomputable def shellDensity (Q : ℝ) (R : ℕ) : ℝ := Q / (4 * (R : ℝ) ^ 2 + 2)

theorem shell_pos (R : ℕ) : (0 : ℝ) < 4 * (R : ℝ) ^ 2 + 2 := by positivity

/-- **The flux is conserved shell by shell**: the `4R² + 2` sites at distance `R` carry all of `Q`. -/
theorem shell_flux_conserved (Q : ℝ) (R : ℕ) (hR : 1 ≤ R) :
    ((QLF.HolographicArea.sphere3 R).card : ℝ) * shellDensity Q R = Q := by
  rw [QLF.SphereCount.sphere3_card R hR, shellDensity]
  push_cast
  field_simp

/-- **A pole's effect falls as `1/R²`**: `Q/(6R²) ≤ density ≤ Q/(4R²)` for `Q ≥ 0`, `R ≥ 1`. -/
theorem pole_inverse_square (Q : ℝ) (hQ : 0 ≤ Q) (R : ℕ) (hR : 1 ≤ R) :
    Q / (6 * (R : ℝ) ^ 2) ≤ shellDensity Q R ∧ shellDensity Q R ≤ Q / (4 * (R : ℝ) ^ 2) := by
  have hr : (1 : ℝ) ≤ R := by exact_mod_cast hR
  have h2 : (0 : ℝ) < (R : ℝ) ^ 2 := by positivity
  unfold shellDensity
  constructor
  · apply div_le_div_of_nonneg_left hQ (shell_pos R)
    nlinarith
  · apply div_le_div_of_nonneg_left hQ (by positivity)
    nlinarith

/-- A magnet on its axis: `+Q` at distance `R`, `−Q` at distance `R + 1`. -/
noncomputable def dipoleAxis (Q : ℝ) (R : ℕ) : ℝ := shellDensity Q R - shellDensity Q (R + 1)

/-- **The two poles nearly cancel.** -/
theorem dipole_axis_eq (Q : ℝ) (R : ℕ) :
    dipoleAxis Q R =
      4 * Q * (2 * (R : ℝ) + 1) / ((4 * (R : ℝ) ^ 2 + 2) * (4 * ((R : ℝ) + 1) ^ 2 + 2)) := by
  have h1 := shell_pos R
  have h2 : (0 : ℝ) < 4 * ((R : ℝ) + 1) ^ 2 + 2 := by positivity
  unfold dipoleAxis shellDensity
  push_cast
  rw [div_sub_div _ _ (ne_of_gt h1) (ne_of_gt h2)]
  congr 1
  ring

/-- **A magnet's effect falls as `1/R³`**: `Q/(18R³) ≤ residue ≤ 3Q/(4R³)` for `Q ≥ 0`, `R ≥ 1`. -/
theorem dipole_inverse_cube (Q : ℝ) (hQ : 0 ≤ Q) (R : ℕ) (hR : 1 ≤ R) :
    Q / (18 * (R : ℝ) ^ 3) ≤ dipoleAxis Q R ∧ dipoleAxis Q R ≤ 3 * Q / (4 * (R : ℝ) ^ 3) := by
  have hr : (1 : ℝ) ≤ R := by exact_mod_cast hR
  have hR0 : (0 : ℝ) < R := by linarith
  have hD : (0 : ℝ) < (4 * (R : ℝ) ^ 2 + 2) * (4 * ((R : ℝ) + 1) ^ 2 + 2) := by positivity
  have h3 : (0 : ℝ) < (R : ℝ) ^ 3 := by positivity
  rw [dipole_axis_eq]
  constructor
  · rw [div_le_div_iff₀ (by positivity) hD]
    have hpoly : (4 * (R : ℝ) ^ 2 + 2) * (4 * ((R : ℝ) + 1) ^ 2 + 2)
        ≤ 18 * (R : ℝ) ^ 3 * (4 * (2 * (R : ℝ) + 1)) := by nlinarith [sq_nonneg ((R : ℝ) - 1)]
    nlinarith [mul_le_mul_of_nonneg_left hpoly hQ]
  · rw [div_le_div_iff₀ hD (by positivity)]
    have hpoly : 4 * (2 * (R : ℝ) + 1) * (4 * (R : ℝ) ^ 3)
        ≤ 3 * ((4 * (R : ℝ) ^ 2 + 2) * (4 * ((R : ℝ) + 1) ^ 2 + 2)) := by
      nlinarith [sq_nonneg (R : ℝ), mul_pos hR0 hR0]
    nlinarith [mul_le_mul_of_nonneg_left hpoly hQ]

/-- **The gradient points toward the magnet**: for `Q > 0` the residue strictly decreases outward. -/
theorem dipole_gradient_falls (Q : ℝ) (hQ : 0 < Q) (R : ℕ) :
    dipoleAxis Q (R + 1) < dipoleAxis Q R := by
  rw [dipole_axis_eq, dipole_axis_eq]
  have hR : (0 : ℝ) ≤ R := Nat.cast_nonneg R
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]
  push_cast
  have key : (2 * ((R : ℝ) + 1) + 1) * ((4 * (R : ℝ) ^ 2 + 2) * (4 * ((R : ℝ) + 1) ^ 2 + 2))
      < (2 * (R : ℝ) + 1) * ((4 * ((R : ℝ) + 1) ^ 2 + 2) * (4 * ((R : ℝ) + 1 + 1) ^ 2 + 2)) := by
    nlinarith [sq_nonneg (R : ℝ), mul_nonneg hR (sq_nonneg (R : ℝ)), mul_nonneg hR hR,
      mul_nonneg (mul_nonneg hR hR) (sq_nonneg (R : ℝ))]
  nlinarith [mul_lt_mul_of_pos_left key (by linarith : (0 : ℝ) < 4 * Q)]

-- ==========================================
-- The force between two magnets
-- ==========================================

/-- Second difference of the shell density: how the dipole residue itself changes per step. -/
noncomputable def secondDiff (R : ℕ) : ℝ :=
  shellDensity 1 R - 2 * shellDensity 1 (R + 1) + shellDensity 1 (R + 2)

theorem secondDiff_eq (R : ℕ) :
    secondDiff R = 48 * (2 * (R : ℝ) ^ 2 + 4 * R + 1) /
      ((4 * (R : ℝ) ^ 2 + 2) * (4 * ((R : ℝ) + 1) ^ 2 + 2) * (4 * ((R : ℝ) + 2) ^ 2 + 2)) := by
  have h1 := shell_pos R
  have h2 : (0 : ℝ) < 4 * ((R : ℝ) + 1) ^ 2 + 2 := by positivity
  have h3 : (0 : ℝ) < 4 * ((R : ℝ) + 2) ^ 2 + 2 := by positivity
  unfold secondDiff shellDensity
  push_cast
  rw [eq_div_iff (by positivity)]
  field_simp
  ring

/-- **The second difference falls as `1/R⁴`**: `1/(20R⁴) ≤ secondDiff R ≤ 2/R⁴` for `R ≥ 1`. -/
theorem secondDiff_inverse_fourth (R : ℕ) (hR : 1 ≤ R) :
    1 / (20 * (R : ℝ) ^ 4) ≤ secondDiff R ∧ secondDiff R ≤ 2 / (R : ℝ) ^ 4 := by
  obtain ⟨k, rfl⟩ : ∃ k, R = k + 1 := ⟨R - 1, by omega⟩
  rw [secondDiff_eq]
  push_cast
  set s : ℝ := (k : ℝ) with hs
  have s0 : 0 ≤ s := Nat.cast_nonneg k
  have hD : (0 : ℝ) < (4 * (s + 1) ^ 2 + 2) * (4 * (s + 1 + 1) ^ 2 + 2) * (4 * (s + 1 + 2) ^ 2 + 2) := by
    positivity
  constructor
  · rw [div_le_div_iff₀ (by positivity) hD]
    have hP : 0 ≤ 1856 * s ^ 6 + 14592 * s ^ 5 + 45152 * s ^ 4 + 70656 * s ^ 3 + 58256 * s ^ 2
        + 22848 * s + 2616 := by positivity
    nlinarith [hP]
  · rw [div_le_div_iff₀ hD (by positivity)]
    have hP : 0 ≤ 32 * s ^ 6 + 768 * s ^ 5 + 5168 * s ^ 4 + 15936 * s ^ 3 + 25760 * s ^ 2
        + 21696 * s + 7872 := by positivity
    nlinarith [hP]

/-- The space two magnets make in their gap when the second (moment `mB`) sits on the first's axis at
    distance `R` from its near pole: `2 · mA · mB` times the first magnet's residue there. -/
noncomputable def pairSpace (mA mB : ℝ) (R : ℕ) : ℝ := 2 * mA * mB * dipoleAxis 1 R

/-- The force between the magnets: the change in the space they make when the gap closes by one
    step. Read with `distance = delay`, it is the clock/space gradient across the gap; positive
    pushes the magnets apart. -/
noncomputable def pairForce (mA mB : ℝ) (R : ℕ) : ℝ := pairSpace mA mB R - pairSpace mA mB (R + 1)

theorem pairForce_eq (mA mB : ℝ) (R : ℕ) : pairForce mA mB R = 2 * mA * mB * secondDiff R := by
  unfold pairForce pairSpace dipoleAxis secondDiff
  ring

/-- **Like poles repel, unlike attract, as a gradient.** The force has the sign of `mA · mB`. -/
theorem pairForce_sign (mA mB : ℝ) (R : ℕ) : 0 < pairForce mA mB R ↔ 0 < mA * mB := by
  have hg : 0 < secondDiff R := by
    rw [secondDiff_eq]
    have : (0 : ℝ) ≤ R := Nat.cast_nonneg R
    positivity
  rw [pairForce_eq]
  constructor
  · intro h
    by_contra hc
    have : 2 * mA * mB * secondDiff R ≤ 0 := by nlinarith [not_lt.mp hc]
    linarith
  · intro h
    have : 2 * mA * mB * secondDiff R = 2 * (mA * mB) * secondDiff R := by ring
    rw [this]
    positivity

/-- **The force between two magnets falls as `1/R⁴`**:
    `|mA mB|/(10R⁴) ≤ |F| ≤ 4|mA mB|/R⁴` for `R ≥ 1`, the coaxial dipole–dipole law. -/
theorem pairForce_inverse_fourth (mA mB : ℝ) (R : ℕ) (hR : 1 ≤ R) :
    |mA * mB| / (10 * (R : ℝ) ^ 4) ≤ |pairForce mA mB R| ∧
      |pairForce mA mB R| ≤ 4 * |mA * mB| / (R : ℝ) ^ 4 := by
  obtain ⟨lo, hi⟩ := secondDiff_inverse_fourth R hR
  have hR4 : (0 : ℝ) < (R : ℝ) ^ 4 := by
    have : (1 : ℝ) ≤ R := by exact_mod_cast hR
    positivity
  have hg : 0 ≤ secondDiff R := le_trans (by positivity) lo
  have habs : |pairForce mA mB R| = 2 * |mA * mB| * secondDiff R := by
    rw [pairForce_eq, show 2 * mA * mB * secondDiff R = (mA * mB) * (2 * secondDiff R) by ring,
      abs_mul, abs_of_nonneg (by linarith : (0 : ℝ) ≤ 2 * secondDiff R)]
    ring
  rw [habs]
  have hm : 0 ≤ |mA * mB| := abs_nonneg _
  constructor
  · have : |mA * mB| / (10 * (R : ℝ) ^ 4) = 2 * |mA * mB| * (1 / (20 * (R : ℝ) ^ 4)) := by
      field_simp
      ring
    rw [this]
    exact mul_le_mul_of_nonneg_left lo (by positivity)
  · have : 4 * |mA * mB| / (R : ℝ) ^ 4 = 2 * |mA * mB| * (2 / (R : ℝ) ^ 4) := by
      field_simp
      ring
    rw [this]
    exact mul_le_mul_of_nonneg_left hi (by positivity)

end QLF.MagnetGradient
