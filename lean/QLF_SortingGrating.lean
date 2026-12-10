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

What is not here: the pump → current → state law, craft/field dynamics (force, trajectory, momentum),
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

end QLF.SortingGrating
