import Mathlib

/-!
# QLF_VacuumDrive — gravity as vacuum contraction, and a drive that destroys vacuum above and regenerates it below

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Companion doc:
[`Vacuum_Drive.md`](../Vacuum_Drive.md).

The reading (the doc's "restorative contraction"): vacuum is made of closures; matter destroys vacuum
around it, the network contracts, and a free body is carried with the contracting vacuum. Antigravity
is the opposite act, regenerating vacuum. A drive destroys vacuum above a craft and regenerates the same
amount below, so its ledger is balanced (ZFA) and the vacuum between flows upward, carrying the craft.

**The column (1-D lattice).** `s i` is the net vacuum made in cell `i` per tick (synthesis minus
annihilation); `flow s n` is the vacuum crossing the face above cell `n - 1`, the discrete form of
`div v = s`.

* `balanced_no_far_flow` — a balanced ledger (`Σ s = 0`) leaves no flow beyond the drive.
* `drive_flow` — regenerate `q` at cell `b`, destroy `q` at cell `a > b`: the flow is `q` upward on
  every face between them and zero everywhere else.
* `flow_add`, `hover_iff` — flows add (the divergence is linear; superposition is the model's premise),
  and a craft between the plates is at rest in the vacuum iff the drive's flow cancels the ambient flow.

**Gravity as contraction (the river picture).**

* `river_newton` — if the vacuum falls in with speed `v` where `v² = 2GM/r`, a body carried with it
  accelerates at `v·v' = −GM/r²`: Newton's law. (Painlevé–Gullstrand form of Schwarzschild; the
  "river model" of Hamilton and Lisle.)
* `point_sink_not_newton` — a pure point sink of incompressible vacuum (`v = −k/r²`) gives
  `v·v' = −2k²/r⁵`, not inverse-square. So matter cannot be a sink at its own location only: the
  Newtonian inflow destroys vacuum throughout the surrounding space.
* `hover_fraction` — the flow that cancels Earth's inflow, in units of `c`, is `√(r_s/R)`.

**Scope.** These are conditional results about a 1-D flux model: prefix sums and their cancellation,
and the derivative of an assumed river profile. They establish no craft trajectory, force, proper
acceleration or momentum balance, no physical vacuum-destruction mechanism, and no 3-D exterior field
(a zero integrated source does not make the exterior field vanish in 3-D). "Hover" means cancellation
of the modelled flux. No axioms.
-/

namespace QLF.VacuumDrive

open Finset

/-- Vacuum crossing the face above the first `n` cells: everything made below it. -/
def flow (s : ℕ → ℝ) (n : ℕ) : ℝ := ∑ i ∈ range n, s i

theorem flow_zero (s : ℕ → ℝ) : flow s 0 = 0 := by simp [flow]

theorem flow_succ (s : ℕ → ℝ) (n : ℕ) : flow s (n + 1) = flow s n + s n := by
  simp [flow, sum_range_succ]

theorem flow_add (s t : ℕ → ℝ) (n : ℕ) : flow (fun i => s i + t i) n = flow s n + flow t n := by
  simp [flow, sum_add_distrib]

/-- **A balanced ledger leaves no flow beyond the drive.** -/
theorem balanced_no_far_flow (s : ℕ → ℝ) (N : ℕ) (hzero : ∀ i, N ≤ i → s i = 0)
    (hbal : flow s N = 0) : ∀ n, N ≤ n → flow s n = 0 := by
  intro n hn
  induction n, hn using Nat.le_induction with
  | base => exact hbal
  | succ m hm ih => rw [flow_succ, ih, hzero m hm, add_zero]

/-- The drive: regenerate `q` at cell `b`, destroy `q` at cell `a`. -/
def drive (q : ℝ) (b a : ℕ) (i : ℕ) : ℝ := if i = b then q else if i = a then -q else 0

/-- **The drive's flow** is `q` on every face strictly between regeneration and destruction, and
    zero everywhere else. -/
theorem drive_flow (q : ℝ) {b a : ℕ} (hba : b < a) (n : ℕ) :
    flow (drive q b a) n = if b < n ∧ n ≤ a then q else 0 := by
  induction n with
  | zero => simp [flow_zero]
  | succ m ih =>
    rw [flow_succ, ih]
    unfold drive
    by_cases h1 : m = b
    · have h3 : ¬ (b < m ∧ m ≤ a) := by omega
      have h4 : b < m + 1 ∧ m + 1 ≤ a := by omega
      rw [if_neg h3, if_pos h1, if_pos h4]; ring
    · by_cases h2 : m = a
      · have h3 : b < m ∧ m ≤ a := by omega
        have h4 : ¬ (b < m + 1 ∧ m + 1 ≤ a) := by omega
        rw [if_pos h3, if_neg h1, if_pos h2, if_neg h4]; ring
      · by_cases h3 : b < m ∧ m ≤ a
        · have h4 : b < m + 1 ∧ m + 1 ≤ a := by omega
          rw [if_pos h3, if_neg h1, if_neg h2, if_pos h4]; ring
        · have h4 : ¬ (b < m + 1 ∧ m + 1 ≤ a) := by omega
          rw [if_neg h3, if_neg h1, if_neg h2, if_neg h4]; ring

/-- The drive's ledger is balanced: everything destroyed is regenerated. -/
theorem drive_balanced (q : ℝ) {b a : ℕ} (hba : b < a) : flow (drive q b a) (a + 1) = 0 := by
  rw [drive_flow q hba]
  have : ¬ (b < a + 1 ∧ a + 1 ≤ a) := by omega
  simp [this]

/-- **Hover.** A craft between the plates is at rest in the vacuum iff the drive's flow is minus the
    ambient flow there. -/
theorem hover_iff (amb : ℕ → ℝ) (q : ℝ) {b a n : ℕ} (hba : b < a) (hn : b < n ∧ n ≤ a) :
    flow (fun i => amb i + drive q b a i) n = 0 ↔ q = - flow amb n := by
  rw [flow_add, drive_flow q hba, if_pos hn]
  constructor <;> intro h <;> linarith

-- ==========================================
-- Gravity as contraction: the river picture
-- ==========================================

/-- **Newton from the contracting vacuum.** If the inflow speed satisfies `v² = 2GM/r` near `r > 0`,
    a body carried with it accelerates at `v · v' = −GM/r²`. -/
theorem river_newton {v : ℝ → ℝ} {GM r v' : ℝ} (hr : 0 < r)
    (hsq : ∀ x, 0 < x → v x ^ 2 = 2 * GM / x) (hv : HasDerivAt v v' r) :
    v r * v' = - GM / r ^ 2 := by
  have h1 : HasDerivAt (fun x => v x ^ 2) (↑(2 : ℕ) * v r ^ (2 - 1) * v') r := hv.pow 2
  have h2 : HasDerivAt (fun x => 2 * GM * x⁻¹) (2 * GM * (-(r ^ 2)⁻¹)) r :=
    (hasDerivAt_inv hr.ne').const_mul (2 * GM)
  have heq : (fun x => v x ^ 2) =ᶠ[nhds r] (fun x => 2 * GM * x⁻¹) := by
    filter_upwards [lt_mem_nhds hr] with x hx
    rw [hsq x hx, div_eq_mul_inv]
  have h3 := h1.congr_of_eventuallyEq heq.symm
  have := h3.unique h2
  rw [neg_div, div_eq_mul_inv]
  norm_num at this
  linarith

/-- **A point sink is not Newtonian.** Incompressible inflow into a point, `v = −k/r²`, carries a body
    at acceleration `v · v' = −2k²/r⁵`: inverse fifth power, not inverse square. -/
theorem point_sink_not_newton (k r : ℝ) (hr : 0 < r) :
    HasDerivAt (fun x => -k * (x ^ 2)⁻¹) (2 * k / r ^ 3) r ∧
      (-k * (r ^ 2)⁻¹) * (2 * k / r ^ 3) = -2 * k ^ 2 / r ^ 5 := by
  constructor
  · have h := ((hasDerivAt_pow 2 r).inv (pow_ne_zero 2 hr.ne')).const_mul (-k)
    have e : (-k * (-(↑(2:ℕ) * r ^ (2 - 1)) / (r ^ 2) ^ 2)) = 2 * k / r ^ 3 := by
      have : r ≠ 0 := hr.ne'
      field_simp
      ring
    rw [e] at h
    exact h
  · field_simp

/-- **The hover flow in units of `c`** is `√(r_s/R)`, with `r_s = 2GM/c²`. -/
theorem hover_fraction (GM R c : ℝ) (hGM : 0 ≤ GM) (hR : 0 < R) (hc : 0 < c) :
    Real.sqrt (2 * GM / R) / c = Real.sqrt ((2 * GM / c ^ 2) / R) := by
  have hx : 0 ≤ 2 * GM / R := div_nonneg (by linarith) hR.le
  have : (2 * GM / c ^ 2) / R = (2 * GM / R) / c ^ 2 := by
    field_simp
  rw [this, Real.sqrt_div hx, Real.sqrt_sq hc.le]

end QLF.VacuumDrive
