import Mathlib
import QLF_ChemicalCoupling
import QLF_CrossCoupling

/-!
# QLF_QuantumGrating — what a periodic environment can do to a closure channel (gates QG0–QG2.5)

[`Quantum_Grating.md`](../Quantum_Grating.md) asks whether a periodic environment (a lattice, a
phonon or an optical standing wave) can change which nuclear closures are reachable by organizing
phases rather than by raising temperature. [`QLF_ChemicalCoupling`](QLF_ChemicalCoupling.lean)
(CH0–CH2) and [`QLF_CrossCoupling`](QLF_CrossCoupling.lean) (CH4) already decide most of it. This
module specializes them to a periodic environment and settles the scale gate QG2.5. No axioms.

**QG0 — a grating.** A dressing `g : ℤ → R` with period `L`, read at the site of each history
(`gratingDressing`). It commutes with translation by `L`: it is the same at `x` and `x + kL`
(`grating_shift_invariant`).

**QG2.5 — scale localization, decided.**

* **`grating_lifts_some_zero_iff`.** A grating lifts some interference zero of a channel iff it
  takes two different values on the channel's own sites. What a grating does elsewhere is
  irrelevant: only its variation across the channel counts.
* **`lift_le_oscillation`.** If a channel cancels bare, its dressed amplitude is at most the
  dressing's spread about any reference value, times the channel's total absolute amplitude.
* **`lipschitz_window_lift`.** If the grating changes by at most `K` per unit distance and the
  channel's sites lie within `ℓ` of one point, the lifted amplitude is at most `K·ℓ·Σ|A|`, where
  `Σ|A|` is the sum of the histories' absolute amplitudes. `K` is a hypothesis: periodicity does not
  imply it. If, as a physical assumption, a grating of wavelength `λ` is a smooth unit-depth
  modulation, `K ≤ 2π/λ` and the factor is `2πℓ/λ`.
* **`translation_protected_zero_survives`.** A cancellation between histories whose sites differ by
  whole periods is never lifted. A grating can only act on cancellations between histories at
  sub-period offsets.

**QG1 — discrete quasi-phase matching.** For a grating and a channel sign pattern of the same period,
the sum over `N` periods is `N` times the overlap of one period (`quasi_phase_matching`). If the
one-period overlap is zero the sum stays zero for every `N`; otherwise it grows linearly.
`alternating_bare_cancels` and `alternating_matched_grows` are the two cases for the alternating
pattern.

**QG2 — a grating word in the twist algebra.** A grating built of `N` copies of a unit cell `c`
carries `N` times the cell's signed action (`act_gratingWord`).

* **`balanced_grating_completes_only_closed`.** If the cell closes (`countBalanced c`), a joint history
  of a nuclear word `u` with the grating closes iff `u` already closes. A grating that injects no
  action can make no open nuclear history reachable.
* **`grating_completes_at_most_one_length`.** If the cell does not close, it completes a given
  nuclear word at most at one number of periods. The grating is then a source tuned to that word, a
  resonance condition, not organization without input.

Part of the [Quantum Logical Framework (QLF)](../README.md).
-/

set_option linter.unusedSectionVars false

namespace QLF.QuantumGrating

open QLF QLF.ChemicalCoupling QLF.CrossCoupling

/-! ## QG0: a grating is a periodic dressing read at each history's site -/

section Grating

variable {ι R : Type*} [Fintype ι]

/-- The dressing a grating `g` gives a channel whose histories sit at sites `pos`. -/
def gratingDressing (g : ℤ → R) (pos : ι → ℤ) : ι → R := fun i => g (pos i)

/-- **QG0.** A grating of period `L` is unchanged by translation through any whole number of
    periods: it commutes with the shift `T : x ↦ x + L`. -/
theorem grating_shift_invariant (g : ℤ → R) (L : ℤ) (hg : Function.Periodic g L) (k x : ℤ) :
    g (x + k * L) = g x :=
  (hg.int_mul k) x

variable [DecidableEq ι]

/-- **QG2.5, the localization condition.** A grating lifts some interference zero of a channel iff it
    takes two different values on the channel's own sites. -/
theorem grating_lifts_some_zero_iff [CommRing R] (g : ℤ → R) (pos : ι → ℤ) :
    (∃ A : ι → R, ∑ i, A i = 0 ∧ dressed (gratingDressing g pos) A ≠ 0) ↔
      ∃ i j, g (pos i) ≠ g (pos j) := by
  have h := preserves_all_zeros_iff_uniform (gratingDressing g pos)
  constructor
  · rintro ⟨A, hA, hd⟩
    by_contra hc
    push Not at hc
    exact hd (h.mpr hc A hA)
  · rintro ⟨i, j, hij⟩
    by_contra hc
    push Not at hc
    exact hij (h.mp hc i j)

/-- **QG2.5, period-protected zeros.** If the histories pair off under an involution `σ` that moves
    each history's site by a whole number of periods, and the amplitudes are odd under `σ`, the
    grating keeps the cancellation. -/
theorem translation_protected_zero_survives [Field R] [CharZero R] (g : ℤ → R) (L : ℤ)
    (hg : Function.Periodic g L) (pos : ι → ℤ) (σ : Equiv.Perm ι) (k : ι → ℤ)
    (hpos : ∀ i, pos (σ i) = pos i + k i * L) (A : ι → R) (hA : ∀ i, A (σ i) = -A i) :
    dressed (gratingDressing g pos) A = 0 := by
  apply invariant_dressing_keeps_protected_zero σ _ A _ hA
  intro i
  simp only [gratingDressing, hpos]
  exact grating_shift_invariant g L hg (k i) (pos i)

end Grating

/-! ## QG2.5: the size of the lift is the dressing's spread across the channel -/

section Bound

variable {ι : Type*} [Fintype ι]

/-- **QG2.5, the bound.** If a channel cancels bare and the dressing stays within `δ` of a reference
    value `c` on every history, the dressed amplitude is at most `δ · Σ ‖A i‖`. -/
theorem lift_le_oscillation (w A : ι → ℂ) (hA : ∑ i, A i = 0) (c : ℂ) (δ : ℝ)
    (hw : ∀ i, ‖w i - c‖ ≤ δ) :
    ‖dressed w A‖ ≤ δ * ∑ i, ‖A i‖ := by
  have e : dressed w A = ∑ i, (w i - c) * A i := by
    have h0 : ∑ i, c * A i = 0 := by rw [← Finset.mul_sum, hA, mul_zero]
    simp only [dressed, sub_mul, Finset.sum_sub_distrib, h0, sub_zero]
  rw [e, Finset.mul_sum]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [norm_mul]
  exact mul_le_mul_of_nonneg_right (hw i) (norm_nonneg _)

/-- **QG2.5, the window form.** A grating that changes by at most `K` per unit distance, read on a
    channel whose sites lie within `ℓ` of a point `x₀`, lifts a cancelled channel by at most
    `K · ℓ · Σ ‖A i‖`. -/
theorem lipschitz_window_lift (g : ℤ → ℂ) (K ℓ : ℝ) (hK : 0 ≤ K)
    (hg : ∀ x y : ℤ, ‖g x - g y‖ ≤ K * |(x : ℝ) - y|) (pos : ι → ℤ) (x₀ : ℤ)
    (hwin : ∀ i, |((pos i : ℤ) : ℝ) - x₀| ≤ ℓ) (A : ι → ℂ) (hA : ∑ i, A i = 0) :
    ‖dressed (gratingDressing g pos) A‖ ≤ K * ℓ * ∑ i, ‖A i‖ := by
  apply lift_le_oscillation _ A hA (g x₀)
  intro i
  exact (hg (pos i) x₀).trans (mul_le_mul_of_nonneg_left (hwin i) hK)

end Bound

/-! ## QG1: discrete quasi-phase matching -/

section QPM

/-- A periodic sequence summed over `N` whole periods is `N` times its sum over one period. -/
theorem periodic_sum {R : Type*} [AddCommMonoid R] (f : ℕ → R) (p : ℕ)
    (hf : Function.Periodic f p) (N : ℕ) :
    ∑ j ∈ Finset.range (N * p), f j = N • ∑ j ∈ Finset.range p, f j := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Nat.succ_mul, Finset.sum_range_add, ih, succ_nsmul]
    congr 1
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [add_comm]
    exact (hf.nat_mul N) x

/-- **QG1, discrete quasi-phase matching.** For a grating `g` and a channel sign pattern `a` of the
    same period `p`, the dressed sum over `N` periods is `N` times the one-period overlap. -/
theorem quasi_phase_matching {R : Type*} [CommRing R] (g a : ℕ → R) (p : ℕ)
    (hg : Function.Periodic g p) (ha : Function.Periodic a p) (N : ℕ) :
    ∑ j ∈ Finset.range (N * p), g j * a j = N * ∑ j ∈ Finset.range p, g j * a j := by
  have hf : Function.Periodic (fun j => g j * a j) p := fun x => by simp only [hg x, ha x]
  rw [periodic_sum _ p hf N, nsmul_eq_mul]

/-- **QG1, unmatched.** If the one-period overlap vanishes, the sum over any number of whole periods
    vanishes: the contributions cancel period by period, however many periods there are. -/
theorem unmatched_stays_zero {R : Type*} [CommRing R] (g a : ℕ → R) (p : ℕ)
    (hg : Function.Periodic g p) (ha : Function.Periodic a p)
    (h0 : ∑ j ∈ Finset.range p, g j * a j = 0) (N : ℕ) :
    ∑ j ∈ Finset.range (N * p), g j * a j = 0 := by
  rw [quasi_phase_matching g a p hg ha N, h0, mul_zero]

/-- The alternating sign pattern `+1, −1, +1, −1, …`. -/
def alternating (j : ℕ) : ℤ := if j % 2 = 0 then 1 else -1

theorem alternating_periodic : Function.Periodic alternating 2 := fun j => by
  simp [alternating, Nat.add_mod_right]

/-- **QG1, the bare channel.** The alternating channel cancels over every whole number of periods. -/
theorem alternating_bare_cancels (N : ℕ) :
    ∑ j ∈ Finset.range (N * 2), (fun _ => (1 : ℤ)) j * alternating j = 0 := by
  apply unmatched_stays_zero _ _ 2 (fun _ => rfl) alternating_periodic
  decide

/-- **QG1, the matched grating.** Dressed by a grating with the same pattern, the alternating channel
    grows linearly: `2N` after `N` periods. -/
theorem alternating_matched_grows (N : ℕ) :
    ∑ j ∈ Finset.range (N * 2), alternating j * alternating j = 2 * N := by
  rw [quasi_phase_matching _ _ 2 alternating_periodic alternating_periodic N]
  have : ∑ j ∈ Finset.range 2, alternating j * alternating j = 2 := by decide
  rw [this, mul_comm]

end QPM

/-! ## QG2: a grating word in the twist algebra -/

section TwistGrating

/-- A grating word: `N` copies of the unit cell `c`. -/
def gratingWord (c : List Twist) : ℕ → List Twist
  | 0 => []
  | N + 1 => c ++ gratingWord c N

/-- **QG2.** A grating word carries `N` times its cell's signed action. -/
theorem act_gratingWord (c : List Twist) (N : ℕ) : act (gratingWord c N) = N • act c := by
  induction N with
  | zero => simp [gratingWord, act_nil]
  | succ N ih => rw [gratingWord, act_append, ih, succ_nsmul, add_comm]

/-- **QG2, exchange.** A joint history of a nuclear word with a grating closes iff the grating
    supplies exactly the opposite signed action. -/
theorem grating_exchange (c u h : List Twist) (N : ℕ) (hp : h.Perm (u ++ gratingWord c N)) :
    countBalanced h ↔ act u = -(N • act c) := by
  rw [joint_closure_iff_exchange u _ h hp, act_gratingWord]

/-- **QG2, a closed cell supplies nothing.** If the unit cell closes, a joint history of `u` with the
    grating closes iff `u` already closes on its own. -/
theorem balanced_grating_completes_only_closed (c u h : List Twist) (N : ℕ)
    (hc : countBalanced c) (hp : h.Perm (u ++ gratingWord c N)) :
    countBalanced h ↔ countBalanced u := by
  rw [countBalanced_iff_act_zero, countBalanced_iff_act_zero, act_perm hp, act_append,
    act_gratingWord, (countBalanced_iff_act_zero c).mp hc, smul_zero, add_zero]

/-- **QG2, an open cell is a tuned source.** If the unit cell does not close, it completes a given
    nuclear word at most at one number of periods. -/
theorem grating_completes_at_most_one_length (c u : List Twist) (N N' : ℕ) (hc : act c ≠ 0)
    (h1 : act u = -(N • act c)) (h2 : act u = -(N' • act c)) : N = N' := by
  have e : N • act c = N' • act c := neg_injective (h1.symm.trans h2)
  obtain ⟨a, ha⟩ : ∃ a, act c a ≠ 0 := by
    by_contra hne
    push Not at hne
    exact hc (funext hne)
  have ea := congrFun e a
  simp only [Pi.smul_apply, nsmul_eq_mul] at ea
  exact_mod_cast mul_right_cancel₀ ha ea

end TwistGrating

end QLF.QuantumGrating
