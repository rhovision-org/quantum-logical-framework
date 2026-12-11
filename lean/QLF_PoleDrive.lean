import QLF_MagneticOrientation
import QLF_VacuumDrive

/-!
# QLF_PoleDrive — the vacuum drive from poles, at one frequency

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Companion doc:
[`Vacuum_Drive.md`](../Vacuum_Drive.md) §8.

Jim, 2026-12-10: *"we already proved like poles create space and unlike annihilates it. I don't see
the problem doing it for one frequency in the model unless the whole idea is impossible."*

[`QLF_MagneticOrientation`](QLF_MagneticOrientation.lean) proves that every joint event between two
poles makes `+2` units of space when their orientations agree and `−2` when they are opposite, and that
two bodies paired unit by unit make `2 · mA · mB`, the product of their moments
(`netSpace_allPairings`). [`QLF_VacuumDrive`](QLF_VacuumDrive.lean) proves what a source at one
cell and an equal sink higher up does to the vacuum column (`drive_flow`).

This module joins them. A stack of three bodies, `C` at the bottom, `B` in the middle, `A` on top,
exchanges joint events across its two gaps at **one frequency** `f` (joint events per tick per pairing).
The bottom gap (cell `b`) makes `f · netSpace (C×B)` of space per tick and the top gap (cell `a`)
makes `f · netSpace (B×A)`.

* `poleDrive_eq_drive` — if the outer bodies have opposite moments (`mA = −mC`), the stack **is** the
  drive of `QLF_VacuumDrive` with strength `q = 2 f · mB · mC`: the ledger is balanced.
* `poleDrive_signs` — with `mB · mC > 0` the bottom gap pairs like poles and makes space, and the top
  gap pairs opposite poles and destroys it.
* `poleDrive_flow` — the vacuum flows at `q` through the middle body and nowhere else.
* `one_frequency_hovers` — for any downward ambient flow and any stack with `mB · mC > 0`, **one
  positive frequency** cancels the modelled flux at the middle body (flux cancellation, not a force or
  trajectory: no craft dynamics are modelled).
* `inverted_stack_reverses` — turn the stack over and the flow reverses: the sign flip on inversion.
* `two_frequency_balance_iff` — if the gaps run at different frequencies, the ledger is balanced iff
  `f_top · mA = − f_bot · mC`; otherwise vacuum leaks beyond the drive.

What is not here: that the joint-event rate of real magnets is a frequency we can set, that space made
in the ledger is the vacuum of the river model (the reading of `QLF_VacuumDrive`), and the size of `f`
needed (`Vacuum_Drive.md` gives the flow, not the event rate per pairing). With all three bodies in
one apparatus the effect is internal. The strength depends on the middle body's moment. No axioms.
-/

namespace QLF.PoleDrive

open QLF.MagneticOrientation QLF.VacuumDrive

/-- Space made per tick in the column by a three-body stack at one frequency `f`: the bottom gap
    (`C` with `B`) at cell `b`, the top gap (`B` with `A`) at cell `a`. -/
noncomputable def poleDrive (f : ℝ) (A B C : List Bool) (b a : ℕ) (i : ℕ) : ℝ :=
  if i = b then f * (netSpace (allPairings C B) : ℝ)
  else if i = a then f * (netSpace (allPairings B A) : ℝ) else 0

/-- The drive strength of the stack: `q = 2 f · mB · mC`. -/
noncomputable def strength (f : ℝ) (B C : List Bool) : ℝ := 2 * f * ((moment B : ℝ) * moment C)

/-- **The pole stack is the vacuum drive.** With opposite outer moments the stack makes `q` at the
    bottom gap and destroys `q` at the top gap. -/
theorem poleDrive_eq_drive (f : ℝ) (A B C : List Bool) {b a : ℕ} (hba : b < a)
    (hAC : moment A = - moment C) :
    poleDrive f A B C b a = drive (strength f B C) b a := by
  funext i
  have hne : a ≠ b := Nat.ne_of_gt hba
  unfold poleDrive drive strength
  rw [netSpace_allPairings, netSpace_allPairings, hAC]
  by_cases h1 : i = b
  · simp only [h1, ↓reduceIte]; push_cast; ring
  · simp only [h1, ↓reduceIte]
    by_cases h2 : i = a
    · simp only [h2, ↓reduceIte]; push_cast; ring
    · simp only [h2, ↓reduceIte]

/-- **Like poles at the bottom make space, opposite poles at the top destroy it.** With `mB · mC > 0`
    and `mA = −mC`, the bottom pairing makes space and the top pairing destroys the same amount. -/
theorem poleDrive_signs (A B C : List Bool) (hAC : moment A = - moment C)
    (hBC : 0 < moment B * moment C) :
    0 < netSpace (allPairings C B) ∧ netSpace (allPairings B A) < 0 ∧
      netSpace (allPairings C B) + netSpace (allPairings B A) = 0 := by
  rw [netSpace_allPairings, netSpace_allPairings, hAC]
  refine ⟨by nlinarith, by nlinarith, by ring⟩

/-- **The vacuum flows through the middle body and nowhere else.** -/
theorem poleDrive_flow (f : ℝ) (A B C : List Bool) {b a : ℕ} (hba : b < a)
    (hAC : moment A = - moment C) (n : ℕ) :
    flow (poleDrive f A B C b a) n = if b < n ∧ n ≤ a then strength f B C else 0 := by
  rw [poleDrive_eq_drive f A B C hba hAC, drive_flow _ hba]

/-- **One frequency cancels the modelled flux.** For any downward ambient flow at the middle body and
    any stack whose bottom gap pairs like poles, there is one positive frequency at which the modelled
    flux at the middle body is zero. -/
theorem one_frequency_hovers (amb : ℕ → ℝ) (A B C : List Bool) {b a n : ℕ} (hba : b < a)
    (hn : b < n ∧ n ≤ a) (hAC : moment A = - moment C) (hBC : 0 < moment B * moment C)
    (hdown : flow amb n < 0) :
    ∃ f : ℝ, 0 < f ∧ flow (fun i => amb i + poleDrive f A B C b a i) n = 0 := by
  have hm : (0 : ℝ) < (moment B : ℝ) * moment C := by exact_mod_cast hBC
  refine ⟨- flow amb n / (2 * ((moment B : ℝ) * moment C)), ?_, ?_⟩
  · apply div_pos (by linarith) (by linarith)
  · have hB0 : (moment B : ℝ) ≠ 0 := left_ne_zero_of_mul hm.ne'
    have hC0 : (moment C : ℝ) ≠ 0 := right_ne_zero_of_mul hm.ne'
    rw [flow_add, poleDrive_flow _ A B C hba hAC, strength]
    simp only [hn, and_self, ↓reduceIte]
    field_simp
    ring

/-- **Turn the stack over and the flow reverses.** Putting `A` at the bottom and `C` on top gives the
    drive of strength `−q`: the top gap now pairs like poles and makes space. -/
theorem inverted_stack_reverses (f : ℝ) (A B C : List Bool) {b a : ℕ} (hba : b < a)
    (hAC : moment A = - moment C) :
    poleDrive f C B A b a = drive (- strength f B C) b a := by
  have hCA : moment C = - moment A := by rw [hAC]; ring
  rw [poleDrive_eq_drive f C B A hba hCA]
  congr 1
  unfold strength
  rw [hAC]; push_cast; ring

/-- **Two frequencies balance only in proportion.** With the top gap at `fa` and the bottom gap at
    `fb`, the stack's ledger is balanced iff `fa · mA = − fb · mC` (for `mB ≠ 0`). -/
theorem two_frequency_balance_iff (fa fb : ℝ) (A B C : List Bool) (hB : moment B ≠ 0) :
    fb * (netSpace (allPairings C B) : ℝ) + fa * (netSpace (allPairings B A) : ℝ) = 0 ↔
      fa * (moment A : ℝ) = - (fb * moment C) := by
  rw [netSpace_allPairings, netSpace_allPairings]
  have hB' : (moment B : ℝ) ≠ 0 := by exact_mod_cast hB
  push_cast
  constructor
  · intro h
    have : 2 * (moment B : ℝ) * (fa * moment A + fb * moment C) = 0 := by linear_combination h
    have h2 : fa * (moment A : ℝ) + fb * moment C = 0 := by
      rcases mul_eq_zero.mp this with h3 | h3
      · exfalso; apply hB'; linarith
      · exact h3
    linarith
  · intro h
    linear_combination (2 * (moment B : ℝ)) * h

end QLF.PoleDrive
