import QLF_LatticeRaychaudhuri
import QLF_HolographicBoundary
import Mathlib

/-!
# QLF_ClausiusFromCounting — the cell Clausius law from counting closures

`einstein_from_clausius` (`QLF_LatticeRaychaudhuri`) derives the linearized field equations on the
lattice from a **cell Clausius law**: at every site and probe, the heat `κ_s T_kk` crossing the
one-cell horizon equals the temperature `κ_s/2π` times the entropy change `η · focusing`. That law
has been a premise. This module splits it into counts of closures, following Jim: *"Delay is
inverse energy"*, *"Temperature is just the average frequency"*, and *"How could one closure not be
some variable size interval"*.

At each cell horizon (site `p`, probe `P`) count the closures that cross it: `N` of them, each one
bit (`log 2`), carrying total energy `Q = Σ ħ/dᵢ` (`closureEnergy`), their delays `dᵢ` varying.

* **Temperature is the average frequency** (definition, `avgTemp`): `Θ = Q / (N log 2)`, the mean
  closure energy per bit. Then heat = temperature × entropy holds for the crossing closures as an
  identity (`clausius_identity`), whatever the delays.
* **The two counting premises** (`CellCount`):
  1. *heat is boost energy at that temperature*: the counted energy is `Q = κ_s T_kk`, and where
     closures cross, `Θ = κ_s / 2π` (Jacobson's heat and Unruh's temperature; `κ_s` cancels, so only this ratio
     matters);
  2. *one bit per unit of horizon area*: `N log 2 = η · focusing`, entropy density `η` per unit
     of the horizon's area change.
* **The cell law follows** (`cell_clausius_of_counting`), and with conservation the field
  equations (`einstein_from_counting`), with coupling `8πG` when `η = 1/(4G)`
  (`einstein_from_counting_8piG`).

**Why a variable-size closure still counts one unit of area.** A closure's interval in far-away
coordinates varies with its delay, but it is one bit, and the horizon's area in premise 2 is its
own proper area change (the focusing of the perturbed metric, `horizonFocusing`). Measured in its
own local ticks every closure is one tick, the same reason the ruler follows the clock
(`QLF_RulerClock.gamma_one`). The variable size is the metric.

**Scope.** This is a reduction, not a derivation of the premises: it shows the cell law is exactly
the two counting statements above, given the definition of temperature as average frequency.
Premise 2 is the area law as an equality per crossing; QLF proves the area law as a bound
(`cutEntropy_le_area`). Premise 1 identifies the average closure frequency at a cell horizon with
its Unruh temperature. Linearized, as in `QLF_LatticeRaychaudhuri`. No axioms.
-/

namespace QLF.ClausiusFromCounting

open QLF.NullTensor QLF.Bianchi QLF.LatticeDivergence QLF.LatticeRaychaudhuri

/-- **Temperature is the average frequency**: the mean energy per bit of the crossing closures. -/
noncomputable def avgTemp (Q N : ℝ) : ℝ := Q / (N * Real.log 2)

/-- **Clausius as an identity.** For any nonzero number of crossing closures, heat equals the
    average-frequency temperature times the entropy, whatever the individual delays. -/
theorem clausius_identity (Q N : ℝ) (hN : N ≠ 0) : Q = avgTemp Q N * (N * Real.log 2) := by
  have hl : Real.log 2 ≠ 0 := (Real.log_pos one_lt_two).ne'
  unfold avgTemp
  field_simp

/-- The energy of closures with delays `d` (units `ħ = 1`): delay is inverse energy. -/
noncomputable def closureEnergy {m : ℕ} (d : Fin m → ℝ) : ℝ := ∑ i, 1 / d i

/-- **The count at one cell horizon.** `m` closures are cut by the horizon, with delays `d`. Each
    carries one quantum of action (`ħ` is action, not energy); the horizon's perspective reads the
    action it cuts per tick as energy
    `Σ 1/dᵢ`; the two premises tie the count to the flux and to the area change. A cell with no
    crossing closures carries no heat and no entropy. -/
structure CellCount (h T : TensorField Site) (η κs : ℝ) (p : Site) (P : Probe) where
  m : ℕ
  d : Fin m → ℝ
  /-- Heat is the boost energy flux. -/
  heat : closureEnergy d = κs * contract (T p) P.frame.k
  /-- Where closures cross, their average frequency is the Unruh temperature. -/
  temp : 0 < m → avgTemp (closureEnergy d) m = κs / (2 * Real.pi)
  /-- One bit per unit of horizon area. -/
  area : (m : ℝ) * Real.log 2 = η * horizonFocusing P h p

/-- **The cell Clausius law from counting.** -/
theorem cell_clausius_of_counting {h T : TensorField Site} {η κs : ℝ} {p : Site} {P : Probe}
    (c : CellCount h T η κs p P) :
    κs * contract (T p) P.frame.k = κs / (2 * Real.pi) * (η * horizonFocusing P h p) := by
  rw [← c.heat, ← c.area]
  rcases Nat.eq_zero_or_pos c.m with h0 | hpos
  · have : closureEnergy c.d = 0 := by
      unfold closureEnergy
      have : IsEmpty (Fin c.m) := by rw [h0]; infer_instance
      simp
    rw [this, h0]; simp
  · rw [← c.temp hpos]
    exact clausius_identity _ _ (by exact_mod_cast hpos.ne')

/-- **The premises ask no more than the law.** Conversely, where the cell law holds with nonzero
    heat and the area change is `m` bits, `m > 0`, there is a count: `m` closures of equal delay
    `m / (κ_s T_kk)`. So `CellCount` is the cell law split into its counting parts. -/
theorem cellCount_of_clausius {h T : TensorField Site} {η κs : ℝ} {p : Site} {P : Probe}
    (m : ℕ) (hm : 0 < m)
    (hlaw : κs * contract (T p) P.frame.k = κs / (2 * Real.pi) * (η * horizonFocusing P h p))
    (hQ : κs * contract (T p) P.frame.k ≠ 0)
    (harea : (m : ℝ) * Real.log 2 = η * horizonFocusing P h p) :
    Nonempty (CellCount h T η κs p P) := by
  set Q := κs * contract (T p) P.frame.k
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  have hl : Real.log 2 ≠ 0 := (Real.log_pos one_lt_two).ne'
  have hE : closureEnergy (fun _ : Fin m => (m : ℝ) / Q) = Q := by
    unfold closureEnergy
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    field_simp
  refine ⟨⟨m, fun _ => (m : ℝ) / Q, hE, fun _ => ?_, harea⟩⟩
  have hF : η * horizonFocusing P h p ≠ 0 := by rw [← harea]; exact mul_ne_zero hm' hl
  rw [hE, avgTemp, harea, hlaw, mul_div_assoc, div_self hF, mul_one]

/-- **The field equations from counting closures.** With a count at every cell horizon and
    conservation, `G_ab + Λ η_ab = (2π/η) T_ab` on the lattice. -/
theorem einstein_from_counting (h T : TensorField Site) (η κs : ℝ) (hη : η ≠ 0) (hκs : κs ≠ 0)
    (count : ∀ p P, CellCount h T η κs p P) (hcons : ldiv T = 0) :
    ∃ Λ : ℝ, ∀ p, einsteinTensor (linRicci h) p + metricMultiple Λ = (2 * Real.pi / η) • T p :=
  einstein_from_clausius h T η κs hη hκs (fun p P => cell_clausius_of_counting (count p P)) hcons

/-- **With one bit per `4G` of area the coupling is `8πG`.** -/
theorem einstein_from_counting_8piG (h T : TensorField Site) (G κs : ℝ) (hG : G ≠ 0)
    (hκs : κs ≠ 0) (count : ∀ p P, CellCount h T (QLF.entropy_density G) κs p P)
    (hcons : ldiv T = 0) :
    ∃ Λ : ℝ, ∀ p, einsteinTensor (linRicci h) p + metricMultiple Λ =
      QLF.einstein_coupling G • T p :=
  einstein_from_clausius_8piG h T G κs hG hκs
    (fun p P => cell_clausius_of_counting (count p P)) hcons

/-! ## Bits are entanglements: when the area law is an equality

Jim: *"The number of bits is the number of entanglements."* In `QLF_HolographicBoundary` the
entropy a region shares with its outside is `log 2` per shared pair the cut separates
(`cutEntropy`; for singlets it is the von Neumann entropy, `cutEntropy_eq_vonNeumann`), and locality
bounds it by the area (`cutEntropy_le_area`). Premise 2 above asks for equality. Equality holds
exactly when **every adjacent pair straddling the cut is entangled** (`area_law_saturated_iff`,
`cutEntropy_eq_area_iff`): one entanglement per unit of area. So premise 2 is the statement that the
vacuum entangles every boundary link, and if adjacency *is* a shared pair it holds for every region
(`space_from_entanglement`). -/

section Saturation

open QLF.HolographicBoundary

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- **The area law is saturated iff every boundary link carries a shared pair.** -/
theorem area_law_saturated_iff (adj : V → V → Prop) [DecidableRel adj]
    (P : Finset (V × V)) (A : Finset V) (hloc : ∀ e ∈ P, adj e.1 e.2) :
    (cutPairs P A).card = (edgeBoundary adj A).card ↔ edgeBoundary adj A ⊆ P := by
  have hsub : cutPairs P A ⊆ edgeBoundary adj A := by
    intro e he
    simp only [cutPairs, edgeBoundary, Finset.mem_filter, Finset.mem_univ, true_and] at he ⊢
    exact ⟨hloc e he.1, he.2⟩
  constructor
  · intro hc e he
    have heq := Finset.eq_of_subset_of_card_le hsub hc.ge
    rw [← heq] at he
    exact (Finset.mem_filter.mp he).1
  · intro hP
    have : edgeBoundary adj A ⊆ cutPairs P A := by
      intro e he
      simp only [cutPairs, Finset.mem_filter]
      exact ⟨hP he, (Finset.mem_filter.mp he).2⟩
    exact le_antisymm (Finset.card_le_card hsub) (Finset.card_le_card this)

/-- **One bit per unit of area iff one entanglement per boundary link.** -/
theorem cutEntropy_eq_area_iff (adj : V → V → Prop) [DecidableRel adj]
    (P : Finset (V × V)) (A : Finset V) (hloc : ∀ e ∈ P, adj e.1 e.2) :
    cutEntropy P A = ((edgeBoundary adj A).card : ℝ) * QLF.per_event_entropy ↔
      edgeBoundary adj A ⊆ P := by
  rw [← area_law_saturated_iff adj P A hloc]
  have hl : QLF.per_event_entropy ≠ 0 := by
    unfold QLF.per_event_entropy; exact (Real.log_pos one_lt_two).ne'
  unfold cutEntropy
  constructor
  · intro h; exact_mod_cast mul_right_cancel₀ hl h
  · intro h; rw [h]

/-- **Entanglement is the only relation: the area law is an equality.** If two sites are adjacent
    exactly when they share a pair (Jim: *"entanglement is the only thing that exists"*, so space
    has no other link), then every region's shared entropy is its area: `log 2` per boundary link,
    for every region. -/
theorem space_from_entanglement (P : Finset (V × V)) (A : Finset V) :
    cutEntropy P A =
      ((edgeBoundary (fun a b => (a, b) ∈ P) A).card : ℝ) * QLF.per_event_entropy :=
  (cutEntropy_eq_area_iff (fun a b => (a, b) ∈ P) P A (fun e he => by simpa using he)).mpr
    (fun e he => by simpa [edgeBoundary] using (Finset.mem_filter.mp he).1)

end Saturation

end QLF.ClausiusFromCounting
