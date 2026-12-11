import QLF_PoleDrive

/-!
# QLF_SortingGrating — a directional pump identity for travelling gratings, and the ledger of an assumed sorted vacuum (conditional)

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Companion doc:
[`Vacuum_Drive.md`](../Vacuum_Drive.md), section "A travelling grating".

Jim, 2026-12-10: *"how about a quantum grating?"*, then *"do it."*

[`QLF_PoleDrive`](QLF_PoleDrive.lean) shows a three-body stack is the vacuum drive, but with all three
bodies inside a craft the effect is internal. To fly, the craft must be the **middle** body and its
partners the vacuum above and below. The vacuum is balanced (zero moment), and a body paired with a
balanced partner makes no space (`neutral_holds_distance`). So the vacuum must be **sorted**: opposite
orientation gathered above the craft, like orientation below, net zero. This module proves which
gratings can sort.

**The grating (one frequency, one period).** A modulation `g i t` on a ring of `N` cells over `N`
ticks (period in space = period in time, one cell per tick). Its **pump** is the lowest-order
directional coupling: how much the pattern at `(i, t)` reappears one cell up versus one cell down one
tick later,

  `pump g = Σ_{i,t} g(i,t) · (g(i+1, t+1) − g(i−1, t+1))`.

**Unvalidated constitutive premise.** Nothing here maps `pump g` to an orientation current `J`, or
`J` to a sorted state `s`: `sort_ledger` takes `J` as an input and `sorted_vacuum_drives` assumes the
sorted lists. A nonzero pump is a property of the modulation, not evidence of sorting. The chain
pump → `J` → `s` is the missing bridge.

* `standing_pumps_nothing` — any **separable** standing modulation `a(i)·b(t)` has zero pump,
  whatever `a` and `b` are. Non-separable, non-travelling fields are not covered.
* `mirror_reverses` — turning the grating over reverses the pump.
* `travelling_pump_eq` — a pattern travelling up, `f(i − t)`, pumps
  `(N/2)·Σ_j (f j − f(j−2))²`; `travelling_pumps` — strictly positive unless `f` repeats every two
  cells. `reverse_travel_reverses` — travelling down pumps the opposite way.
* `sort_ledger` — *given* a rate `J`, moving `+` units down and `−` units up moves no vacuum count and
  moves moment `−2J`.
* `sorted_vacuum_drives` — *given* sorted vacuum (`s` down-units above, `s` up-units below) and a
  craft of moment `m`, the ledger is the pole drive with strength `2f·m·s` (zero when `m = 0`).
* `unsorted_vacuum_no_drive` — unsorted (balanced) vacuum gives no drive at all.

**Which gratings can sort** (under the rule that `+` feels `g + h`, `−` feels `g − h`, and each drifts
by the pump of what it feels, with `g` orientation-blind and `h` orientation-coupled):

* `pump_neg` — the pump is even in the modulation, so
* `lone_scalar_no_sort`, `lone_coupled_no_sort` — **a single grating cannot sort**: both orientations
  drift the same way;
* `sortCurrent_eq` — the sorting current is `2(cross g h + cross h g)`, the cross pump of the two;
* `flip_coupled_reverses` — flipping the orientation-coupled grating reverses the sorting;
* `cotravelling_sorts` — a scalar and an orientation-coupled grating travelling together sort, strictly.

* `sortCurrent_amplitudes`, `laser_angle_signature` — sorting is bilinear in the two amplitudes; for a
  same-profile (in-phase) pair with amplitudes `cos θ`, `sin θ` it is `2 sin 2θ` times the pump: zero for parallel and crossed polarizations
  (`laser_angle_parallel`, `laser_angle_crossed`), reversed by `θ ↦ −θ` (`laser_angle_reverses`).

* `travelling_cross_eq`, `sortCurrent_travelling` — for co-travelling profiles `f`, `k` sorting is
  `2N Σ (f j (k j − k(j−2)) + k j (f j − f(j−2)))`: it depends on their relative phase.
  `quadrature_no_sort` — an example on four cells: profiles in quadrature sort nothing although each pumps
  (`quadrature_each_pumps`). So `laser_angle_signature` is a **same-profile** identity; in an ordinary
  lin-θ-lin pattern the intensity and circular-polarization terms are in quadrature, and which optical
  quantity is `h`, with what phase, is a further unvalidated premise.

What is not here: a derivation of that rule, the current → state law, craft/field dynamics (force, trajectory, momentum),
any energy budget, the coupling strength of a real grating, and the identification of a vacuum band with
the drive's vacuum. These are conditional mathematical results. No axioms.
-/

namespace QLF.SortingGrating

open QLF.MagneticOrientation QLF.VacuumDrive QLF.PoleDrive

variable {N : ℕ} [NeZero N]

/-- The pump of a modulation `g` on a ring of `N` cells over `N` ticks. -/
def pump (g : ZMod N → ZMod N → ℝ) : ℝ :=
  ∑ i, ∑ t, g i t * (g (i + 1) (t + 1) - g (i - 1) (t + 1))

/-- Shifting a ring sum by one cell changes nothing. -/
theorem sum_shift (h : ZMod N → ℝ) (c : ZMod N) : ∑ i, h (i + c) = ∑ i, h i :=
  Fintype.sum_equiv (Equiv.addRight c) _ _ (fun _ => rfl)

/-- **A separable standing grating has zero pump.** -/
theorem standing_pumps_nothing (a b : ZMod N → ℝ) :
    pump (fun i t => a i * b t) = 0 := by
  unfold pump
  have key : ∑ i, a i * a (i + 1) = ∑ i, a i * a (i - 1) := by
    rw [← sum_shift (fun i => a i * a (i - 1)) 1]
    apply Finset.sum_congr rfl; intro i _; simp [mul_comm]
  have : ∀ i, ∑ t, a i * b t * (a (i + 1) * b (t + 1) - a (i - 1) * b (t + 1)) =
      (a i * a (i + 1) - a i * a (i - 1)) * ∑ t, b t * b (t + 1) := by
    intro i; rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro t _; ring
  simp only [this, ← Finset.sum_mul, Finset.sum_sub_distrib, key, sub_self, zero_mul]

/-- **Turning the grating over reverses the pump.** -/
theorem mirror_reverses (g : ZMod N → ZMod N → ℝ) :
    pump (fun i t => g (-i) t) = - pump g := by
  unfold pump
  rw [← Fintype.sum_equiv (Equiv.neg (ZMod N)) _ _ (fun _ => rfl)]
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl; intro i _
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl; intro t _
  simp only [Equiv.neg_apply, neg_neg, neg_add, neg_sub, sub_neg_eq_add]
  rw [show i + -1 = i - 1 by ring, show (1 : ZMod N) + i = i + 1 by ring]
  ring

/-- **A pattern travelling up pumps** `(N/2)·Σ (f j − f(j−2))²`. -/
theorem travelling_pump_eq (f : ZMod N → ℝ) :
    pump (fun i t => f (i - t)) = (N : ℝ) / 2 * ∑ j, (f j - f (j - 2)) ^ 2 := by
  unfold pump
  have inner : ∀ t : ZMod N, ∑ i, f (i - t) * (f (i + 1 - (t + 1)) - f (i - 1 - (t + 1))) =
      ∑ j, f j * (f j - f (j - 2)) := by
    intro t
    rw [← sum_shift (fun j => f j * (f j - f (j - 2))) (-t)]
    apply Finset.sum_congr rfl; intro i _
    congr 1 <;> [congr 1; congr 1] <;> ring_nf
  have sq : ∑ j, f (j - 2) ^ 2 = ∑ j, f j ^ 2 := by
    simpa [sub_eq_add_neg] using sum_shift (fun j => f j ^ 2) (-2)
  rw [Finset.sum_comm]
  simp only [inner, Finset.sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul]
  have expand : ∑ j, (f j - f (j - 2)) ^ 2 = 2 * ∑ j, f j * (f j - f (j - 2)) := by
    have : ∀ j, (f j - f (j - 2)) ^ 2 =
        2 * (f j * (f j - f (j - 2))) + (f (j - 2) ^ 2 - f j ^ 2) := by intro j; ring
    simp only [this, Finset.sum_add_distrib, Finset.sum_sub_distrib, sq, sub_self, add_zero,
      ← Finset.mul_sum]
  rw [expand]; ring

/-- **A travelling grating has a strictly positive pump** unless its profile repeats every two cells.
    (Whether a pump sorts anything is the unvalidated premise of the module header.) -/
theorem travelling_pumps (f : ZMod N → ℝ) (hf : ∃ j, f j ≠ f (j - 2)) :
    0 < pump (fun i t => f (i - t)) := by
  rw [travelling_pump_eq]
  obtain ⟨j, hj⟩ := hf
  have hN : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne N)
  have hpos : 0 < ∑ j, (f j - f (j - 2)) ^ 2 := by
    apply lt_of_lt_of_le (b := (f j - f (j - 2)) ^ 2)
    · exact lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 (sub_ne_zero.mpr hj)))
    · exact Finset.single_le_sum (f := fun j => (f j - f (j - 2)) ^ 2)
        (fun _ _ => sq_nonneg _) (Finset.mem_univ j)
  positivity

/-- **Travelling down pumps the other way.** -/
theorem reverse_travel_reverses (f : ZMod N → ℝ) :
    pump (fun i t => f (-(i + t))) = - pump (fun i t => f (i - t)) := by
  have h := mirror_reverses (fun i t => f (i - t))
  have e : (fun i t => f (-(i + t))) = (fun (i t : ZMod N) => f (-i - t)) := by
    funext i t; congr 1; ring
  rw [e]; exact h

/-- **Given a rate `J`, sorting moves no count.** Moving `+` units down and `−` units up at rate `J`: no vacuum is moved
    (count flux `J − J = 0`), and moment `−2J` is moved (each `+` going down and each `−` going up
    carries moment down). -/
theorem sort_ledger (J : ℝ) :
    ((-J) + J = 0) ∧ ((unitArea true : ℝ) * (-J) + (unitArea false : ℝ) * J = -2 * J) := by
  constructor
  · ring
  · simp [unitArea]; ring

/-- The sorted vacuum: `s` down-units above the craft, `s` up-units below it. -/
def above (s : ℕ) : List Bool := List.replicate s false
def below (s : ℕ) : List Bool := List.replicate s true

theorem moment_above (s : ℕ) : moment (above s) = - s := by
  rw [above, moment_replicate]; simp [unitArea]

theorem moment_below (s : ℕ) : moment (below s) = s := by
  rw [below, moment_replicate]; simp [unitArea]

/-- **Given sorted vacuum, the ledger is the pole drive.** A craft of moment `m` between `s` down-units
    above and `s` up-units below has the ledger of the vacuum drive of strength `2f·m·s`. The sorted
    lists are assumed, not derived from any modulation. -/
theorem sorted_vacuum_drives (f : ℝ) (craft : List Bool) (s : ℕ) {b a : ℕ} (hba : b < a) :
    poleDrive f (above s) craft (below s) b a =
      drive (2 * f * ((moment craft : ℝ) * s)) b a := by
  have hAC : moment (above s) = - moment (below s) := by rw [moment_above, moment_below]
  rw [poleDrive_eq_drive f _ craft _ hba hAC, strength, moment_below]
  push_cast; ring_nf

/-- **The craft's top destroys space and its bottom makes it** (craft moment up, `s > 0`). -/
theorem sorted_vacuum_signs (craft : List Bool) (s : ℕ) (hm : 0 < moment craft) (hs : 0 < s) :
    0 < netSpace (allPairings (below s) craft) ∧ netSpace (allPairings craft (above s)) < 0 := by
  have hAC : moment (above s) = - moment (below s) := by rw [moment_above, moment_below]
  have hBC : 0 < moment craft * moment (below s) := by
    rw [moment_below]; exact mul_pos hm (by exact_mod_cast hs)
  obtain ⟨h1, h2, -⟩ := poleDrive_signs (above s) craft (below s) hAC hBC
  exact ⟨h1, h2⟩

/-- **Unsorted vacuum gives no drive.** -/
theorem unsorted_vacuum_no_drive (f : ℝ) (A craft C : List Bool) (b a : ℕ)
    (hA : moment A = 0) (hC : moment C = 0) :
    poleDrive f A craft C b a = fun _ => 0 := by
  funext i
  unfold poleDrive
  rw [netSpace_allPairings, netSpace_allPairings, hA, hC]
  split_ifs <;> simp

/-! ## Which gratings can sort at all

Premise (the constitutive rule, still unvalidated): a unit of orientation `+` feels the modulation
`g + h` and a unit `−` feels `g − h`, where `g` is a scalar (orientation-blind) grating and `h` couples
to orientation, as a field couples to a moment; each unit drifts by the pump of what it feels. Sorting
is the difference of the two drifts. -/

/-- Cross pump of two modulations. -/
def cross (g h : ZMod N → ZMod N → ℝ) : ℝ :=
  ∑ i, ∑ t, g i t * (h (i + 1) (t + 1) - h (i - 1) (t + 1))

/-- **The pump is even.** Reversing the modulation's sign leaves the pump unchanged. -/
theorem pump_neg (g : ZMod N → ZMod N → ℝ) : pump (fun i t => - g i t) = pump g := by
  unfold pump
  apply Finset.sum_congr rfl; intro i _
  apply Finset.sum_congr rfl; intro t _
  ring

theorem pump_add (g h : ZMod N → ZMod N → ℝ) :
    pump (fun i t => g i t + h i t) = pump g + pump h + cross g h + cross h g := by
  unfold pump cross
  simp only [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro i _
  apply Finset.sum_congr rfl; intro t _
  ring

/-- The sorting current: drift of `+` units minus drift of `−` units. -/
def sortCurrent (g h : ZMod N → ZMod N → ℝ) : ℝ :=
  pump (fun i t => g i t + h i t) - pump (fun i t => g i t - h i t)

/-- **The sorting current is the cross pump.** -/
theorem sortCurrent_eq (g h : ZMod N → ZMod N → ℝ) :
    sortCurrent g h = 2 * (cross g h + cross h g) := by
  have e : (fun i t => g i t - h i t) = (fun i t => g i t + (fun i t => - h i t) i t) := by
    funext i t; ring
  unfold sortCurrent
  rw [e, pump_add, pump_add]
  have hn : pump (fun i t => - h i t) = pump h := pump_neg h
  have c1 : cross g (fun i t => - h i t) = - cross g h := by
    unfold cross; rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl; intro i _; rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl; intro t _; ring
  have c2 : cross (fun i t => - h i t) g = - cross h g := by
    unfold cross; rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl; intro i _; rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl; intro t _; ring
  rw [hn, c1, c2]; ring

/-- **A single grating cannot sort.** If only the scalar grating is present (`h = 0`), or only the
    orientation-coupled one (`g = 0`), both orientations drift the same way and the sorting current is
    zero: a lone grating moves vacuum, it does not sort it. -/
theorem lone_scalar_no_sort (g : ZMod N → ZMod N → ℝ) : sortCurrent g (fun _ _ => 0) = 0 := by
  rw [sortCurrent_eq]; simp [cross]

theorem lone_coupled_no_sort (h : ZMod N → ZMod N → ℝ) : sortCurrent (fun _ _ => 0) h = 0 := by
  rw [sortCurrent_eq]; simp [cross]

/-- **Flipping the orientation-coupled grating reverses the sorting.** -/
theorem flip_coupled_reverses (g h : ZMod N → ZMod N → ℝ) :
    sortCurrent g (fun i t => - h i t) = - sortCurrent g h := by
  unfold sortCurrent
  have e1 : (fun i t => g i t + (fun i t => - h i t) i t) = (fun i t => g i t - h i t) := by
    funext i t; ring
  have e2 : (fun i t => g i t - (fun i t => - h i t) i t) = (fun i t => g i t + h i t) := by
    funext i t; ring
  rw [e1, e2]; ring

/-- **Two co-travelling gratings do sort.** A scalar grating and an orientation-coupled grating with
    the same travelling profile give sorting current `2N · Σ (f j − f(j−2))²` (four times the pump), strictly positive unless
    the profile repeats every two cells. -/
theorem cotravelling_sorts (f : ZMod N → ℝ) (hf : ∃ j, f j ≠ f (j - 2)) :
    0 < sortCurrent (fun i t => f (i - t)) (fun i t => f (i - t)) := by
  have h0 : sortCurrent (fun i t => f (i - t)) (fun i t => f (i - t)) =
      4 * pump (fun i t => f (i - t)) := by
    rw [sortCurrent_eq]
    have : cross (fun i t => f (i - t)) (fun i t => f (i - t)) = pump (fun i t => f (i - t)) := rfl
    rw [this]; ring
  rw [h0]
  have := travelling_pumps f hf
  linarith

/-! ## Two amplitudes: the polarization-angle signature of a laser grating

Two counter-propagating beams make a moving lattice. Its intensity pattern is the scalar grating and
its polarization pattern is the orientation-coupled grating. *Assuming* they share one travelling
profile (in phase) with amplitudes `cos θ` and `sin θ`, the sorting current under the module's rule is
bilinear in the two amplitudes. An ordinary lin-θ-lin lattice does not satisfy that assumption: its
intensity and circular-polarization terms are in quadrature (see `quadrature_no_sort` below), and the
identification of optical quantities with `g` and `h` is itself an unvalidated premise. -/

theorem cross_smul (a b : ℝ) (g h : ZMod N → ZMod N → ℝ) :
    cross (fun i t => a * g i t) (fun i t => b * h i t) = a * b * cross g h := by
  unfold cross
  rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _
  rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro t _
  ring

/-- **Sorting is the product of the two amplitudes.** A scalar grating of amplitude `a` and an
    orientation-coupled grating of amplitude `b`, sharing one travelling profile, sort at
    `4ab` times the profile's pump. -/
theorem sortCurrent_amplitudes (a b : ℝ) (f : ZMod N → ℝ) :
    sortCurrent (fun i t => a * f (i - t)) (fun i t => b * f (i - t)) =
      4 * (a * b) * pump (fun i t => f (i - t)) := by
  rw [sortCurrent_eq, cross_smul, cross_smul]
  have : cross (fun i t => f (i - t)) (fun i t => f (i - t)) = pump (fun i t => f (i - t)) := rfl
  rw [this]; ring

/-- **The polarization-angle signature.** With amplitudes `cos θ` and `sin θ` the sorting current is
    `2 sin 2θ` times the pump: zero for parallel (`θ = 0`) and crossed (`θ = π/2`) polarizations,
    largest at `θ = π/4`, and reversed by `θ ↦ −θ`. -/
theorem laser_angle_signature (θ : ℝ) (f : ZMod N → ℝ) :
    sortCurrent (fun i t => Real.cos θ * f (i - t)) (fun i t => Real.sin θ * f (i - t)) =
      2 * Real.sin (2 * θ) * pump (fun i t => f (i - t)) := by
  rw [sortCurrent_amplitudes, Real.sin_two_mul]; ring

theorem laser_angle_parallel (f : ZMod N → ℝ) :
    sortCurrent (fun i t => Real.cos 0 * f (i - t)) (fun i t => Real.sin 0 * f (i - t)) = 0 := by
  rw [laser_angle_signature]; simp

theorem laser_angle_crossed (f : ZMod N → ℝ) :
    sortCurrent (fun i t => Real.cos (Real.pi / 2) * f (i - t))
      (fun i t => Real.sin (Real.pi / 2) * f (i - t)) = 0 := by
  rw [laser_angle_signature]
  have : 2 * (Real.pi / 2) = Real.pi := by ring
  rw [this, Real.sin_pi]; ring

theorem laser_angle_reverses (θ : ℝ) (f : ZMod N → ℝ) :
    sortCurrent (fun i t => Real.cos (-θ) * f (i - t)) (fun i t => Real.sin (-θ) * f (i - t)) =
      - sortCurrent (fun i t => Real.cos θ * f (i - t)) (fun i t => Real.sin θ * f (i - t)) := by
  rw [laser_angle_signature, laser_angle_signature]
  rw [show 2 * -θ = -(2 * θ) by ring, Real.sin_neg]; ring

/-! ## Relative phase between the two gratings

Two gratings that travel together need not share a profile. With profiles `f` and `k` the cross pump
depends on their relative phase, and gratings in quadrature sort nothing. -/

/-- **Cross pump of two co-travelling profiles.** -/
theorem travelling_cross_eq (f k : ZMod N → ℝ) :
    cross (fun i t => f (i - t)) (fun i t => k (i - t)) =
      (N : ℝ) * ∑ j, f j * (k j - k (j - 2)) := by
  unfold cross
  have inner : ∀ t : ZMod N, ∑ i, f (i - t) * (k (i + 1 - (t + 1)) - k (i - 1 - (t + 1))) =
      ∑ j, f j * (k j - k (j - 2)) := by
    intro t
    rw [← sum_shift (fun j => f j * (k j - k (j - 2))) (-t)]
    apply Finset.sum_congr rfl; intro i _
    congr 1 <;> [congr 1; congr 1] <;> ring_nf
  rw [Finset.sum_comm]
  simp only [inner, Finset.sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul]

/-- **Sorting by two co-travelling profiles.** -/
theorem sortCurrent_travelling (f k : ZMod N → ℝ) :
    sortCurrent (fun i t => f (i - t)) (fun i t => k (i - t)) =
      2 * (N : ℝ) * ∑ j, (f j * (k j - k (j - 2)) + k j * (f j - f (j - 2))) := by
  rw [sortCurrent_eq, travelling_cross_eq, travelling_cross_eq, Finset.sum_add_distrib]; ring

/-- The quadrature pair on four cells (the review's counterexample): `f = [1,0,−1,0]`, `k = [0,1,0,−1]`. -/
def quadF : ZMod 4 → ℝ := ![1, 0, -1, 0]
def quadK : ZMod 4 → ℝ := ![0, 1, 0, -1]

private theorem univ4 : (Finset.univ : Finset (ZMod 4)) = {0, 1, 2, 3} := by decide
private theorem quadF_vals : quadF 0 = 1 ∧ quadF 1 = 0 ∧ quadF 2 = -1 ∧ quadF 3 = 0 :=
  ⟨rfl, rfl, rfl, rfl⟩
private theorem quadK_vals : quadK 0 = 0 ∧ quadK 1 = 1 ∧ quadK 2 = 0 ∧ quadK 3 = -1 :=
  ⟨rfl, rfl, rfl, rfl⟩
private theorem sub2 : ((0 : ZMod 4) - 2) = 2 ∧ ((1 : ZMod 4) - 2) = 3 ∧ ((2 : ZMod 4) - 2) = 0 ∧
    ((3 : ZMod 4) - 2) = 1 := ⟨rfl, rfl, rfl, rfl⟩

/-- **An example: gratings in quadrature sort nothing**, although both travel together and each pumps.
    One four-cell instance, not a theorem for arbitrary shifted profiles; the general phase dependence
    is `sortCurrent_travelling`. -/
theorem quadrature_no_sort :
    sortCurrent (N := 4) (fun i t => quadF (i - t)) (fun i t => quadK (i - t)) = 0 := by
  rw [sortCurrent_travelling]
  have : ∑ j : ZMod 4, (quadF j * (quadK j - quadK (j - 2)) + quadK j * (quadF j - quadF (j - 2))) = 0 := by
    rw [univ4, Finset.sum_insert (by decide), Finset.sum_insert (by decide),
      Finset.sum_insert (by decide), Finset.sum_singleton]
    simp only [sub2.1, sub2.2.1, sub2.2.2.1, sub2.2.2.2, quadF_vals.1, quadF_vals.2.1,
      quadF_vals.2.2.1, quadF_vals.2.2.2, quadK_vals.1, quadK_vals.2.1, quadK_vals.2.2.1,
      quadK_vals.2.2.2]
    norm_num
  rw [this]; ring

/-- Each grating of the quadrature pair pumps on its own (pump `16` each). -/
theorem quadrature_each_pumps :
    pump (N := 4) (fun i t => quadF (i - t)) = 16 ∧ pump (N := 4) (fun i t => quadK (i - t)) = 16 := by
  rw [travelling_pump_eq, travelling_pump_eq]
  constructor <;>
  · rw [univ4, Finset.sum_insert (by decide), Finset.sum_insert (by decide),
      Finset.sum_insert (by decide), Finset.sum_singleton]
    simp only [sub2.1, sub2.2.1, sub2.2.2.1, sub2.2.2.2, quadF_vals.1, quadF_vals.2.1,
      quadF_vals.2.2.1, quadF_vals.2.2.2, quadK_vals.1, quadK_vals.2.1, quadK_vals.2.2.1,
      quadK_vals.2.2.2]
    norm_num

end QLF.SortingGrating
