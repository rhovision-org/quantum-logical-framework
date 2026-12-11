import Mathlib

/-!
# QLF_CavityCurrent — what a Casimir cavity can and cannot change in a closure ledger

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Companion:
[`data/casimir_diode_registration.md`](../data/casimir_diode_registration.md),
[`Vacuum_Drive.md`](../Vacuum_Drive.md).

Jim, 2026-12-10: *"Casimir creates a lower energy where electrons can be routed. It powers the
ratchet."* Moddel et al. (*Symmetry* **13**, 517 (2021)) report a steady zero-bias current from
metal–insulator–metal diodes with a Casimir cavity on one side. This module states, in a 1-D
transport ledger, what the closure reading predicts for such a device.

**The ledger.** Charge-transfer events across the junction are histories of signed hops (`+1` across,
`−1` back). Each event class `k` has a history `l k` and a weight `w k` (how often it happens). A cavity
changes the weights: which classes occur and how often (the mode spectrum). The net current is
`Σ_k w k · Σ (l k)`.

* `closed_classes_carry_no_current` — if every class is a closure (returns: `Σ (l k) = 0`), the net
  current is zero **for every choice of weights**. A cavity that only reweights closures cannot make a
  current.
* `current_needs_open_class` — any nonzero current requires some weighted class that is open.
* `current_is_open_part` — the net current equals the contribution of the open classes alone.
* `reweighting_changes_nothing` — two cavities (two weightings) over the same closed classes give the
  same current, zero.

**Three things kept apart.** (1) The *observable*: a net current in this ledger. (2) The *physical
source* that supplies it. (3) The *vacuum bridge*: whether a device removes vacuum (bridge 3 of
`Vacuum_Drive.md`). These theorems are about (1) in the model only: an open class is how the ledger
represents a source, and nothing here says what that source physically is or that it is a vacuum.

Under the reading that vacuum-induced transfers are closed classes, a steady current from a static
cavity is carried by an open class and vanishes when all contributing open classes are removed. That
reading is under test, not a theorem. A measured current that survives every registered control would
be an unexplained residual challenging the tested device model (removing known sources does not
exclude unknown conventional ones), not necessarily the reading itself; it would not contradict these identities, identify its
source, or by itself establish a vacuum sink. No axioms.
-/

namespace QLF.CavityCurrent

open Finset

variable {ι : Type*} (S : Finset ι)

/-- Net transport of one event class: its signed hops summed. -/
def disp (l : List ℤ) : ℤ := l.sum

/-- Net current of a weighted census of event classes. -/
def current (w : ι → ℝ) (l : ι → List ℤ) : ℝ := ∑ k ∈ S, w k * (disp (l k) : ℝ)

/-- **Closed classes carry no current, whatever the weights.** -/
theorem closed_classes_carry_no_current (w : ι → ℝ) (l : ι → List ℤ)
    (hclosed : ∀ k ∈ S, disp (l k) = 0) : current S w l = 0 := by
  unfold current
  apply sum_eq_zero
  intro k hk
  rw [hclosed k hk]; simp

/-- **Reweighting closed classes changes nothing.** Two cavities over the same closed classes give the
    same current. -/
theorem reweighting_changes_nothing (w w' : ι → ℝ) (l : ι → List ℤ)
    (hclosed : ∀ k ∈ S, disp (l k) = 0) : current S w l = current S w' l := by
  rw [closed_classes_carry_no_current S w l hclosed, closed_classes_carry_no_current S w' l hclosed]

/-- **A current needs an open class.** -/
theorem current_needs_open_class (w : ι → ℝ) (l : ι → List ℤ) (h : current S w l ≠ 0) :
    ∃ k ∈ S, w k ≠ 0 ∧ disp (l k) ≠ 0 := by
  by_contra hno
  push_neg at hno
  apply h
  unfold current
  apply sum_eq_zero
  intro k hk
  by_cases hw : w k = 0
  · rw [hw, zero_mul]
  · rw [hno k hk hw]; simp

/-- **The current is the open part.** Only open classes contribute. -/
theorem current_is_open_part (w : ι → ℝ) (l : ι → List ℤ) :
    current S w l = ∑ k ∈ S.filter (fun k => disp (l k) ≠ 0), w k * (disp (l k) : ℝ) := by
  unfold current
  rw [← sum_filter_add_sum_filter_not S (fun k => disp (l k) ≠ 0)]
  have : ∑ k ∈ S.filter (fun k => ¬ disp (l k) ≠ 0), w k * (disp (l k) : ℝ) = 0 := by
    apply sum_eq_zero
    intro k hk
    rw [mem_filter] at hk
    have : disp (l k) = 0 := by
      have := hk.2; push_neg at this; exact this
    rw [this]; simp
  rw [this, add_zero]

/-- A worked closed class: across, then back. -/
theorem hop_and_return_closed : disp [1, -1] = 0 := by decide

end QLF.CavityCurrent
