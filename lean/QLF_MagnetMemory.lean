import Mathlib

/-!
# QLF_MagnetMemory — the boundary cost of flipping a region

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Companion doc:
[`Magnetism.md`](../Magnetism.md) §2.8a.

Jim, 2026-12-10, asking how a magnet becomes permanent. Two steps make a permanent magnet: order
survives with the field off, and the order keeps the direction it was given. This module proves a
boundary count that bears on the second step: **flipping a finite region of an infinite lattice makes
walls along its edge; in the plane their number grows with the region, on a chain it does not.** It
does not prove remanence, a retention time or a dynamical reversal barrier.

A body is a set of up/down units on a lattice. Reverse the units in a finite region `R` and every
neighbour bond crossing the region's edge becomes a wall (opposite neighbours). In
[`QLF_MagneticOrientation`](QLF_MagneticOrientation.lean) §15–§16 each wall costs a factor `x = b/a`
of the weight (`chainWeight`), with `x < 1` when like neighbours are favoured.

* **`chain_reversal_walls`** — on a chain, reversing any segment `[a, b]` makes exactly **two** walls,
  however long the segment.
* **`plane_reversal_barrier`** — in the plane, reversing any finite region of `n` units makes `w` walls
  with `16 n ≤ w²`, that is `w ≥ 4√n`.
* **`walls_ge_rows_add_cols`** — the step behind it: every occupied row has a leftmost and a rightmost
  unit, every occupied column a top and a bottom one, so `w ≥ 2(rows + columns)`, while
  `n ≤ rows × columns`.
* **`barrier_weight`** — with wall factor `0 ≤ x ≤ 1`, a reversal's weight is at most `x^m` for any
  `m ≤ w`; so a reversed region of `n` units weighs at most `x^m` with `m² ≤ 16n` forced only by
  `w` (`plane_reversal_weight`).

This is the isoperimetric inequality on `ℤ²` in its simplest form (the `rows + columns` projection
bound), not a new mathematical result. It weighs one prescribed configuration (a finite set flipped
inside an infinite lattice), not the total over reversal paths; a finite sample can flip as a whole with
no internal wall.

**Not here.** Remanence, retention and reversal dynamics, finite-sample boundary conditions, the first step (order survives with no field: the Peierls contour map, beyond the wall
bound `plane_walls_lose`), coercive field values, pinning and anisotropy, and the sign of the neighbour
pairing (whether like neighbours are favoured, `x < 1`), which is an input. No axioms.
-/

namespace QLF.MagnetMemory

-- ==========================================
-- §1  The chain: reversal costs two walls, whatever the size
-- ==========================================

/-- Walls made by reversing the units of a finite set `S` of chain sites: units of `S` whose right
    neighbour is outside, plus those whose left neighbour is outside. -/
def chainWalls (S : Finset ℤ) : ℕ :=
  (S.filter (fun x => x + 1 ∉ S)).card + (S.filter (fun x => x - 1 ∉ S)).card

/-- **Flipping a chain segment makes two walls**, whatever its length. -/
theorem chain_reversal_walls (a b : ℤ) (hab : a ≤ b) : chainWalls (Finset.Icc a b) = 2 := by
  have h1 : (Finset.Icc a b).filter (fun x => x + 1 ∉ Finset.Icc a b) = {b} := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_singleton, not_and_or, not_le]
    omega
  have h2 : (Finset.Icc a b).filter (fun x => x - 1 ∉ Finset.Icc a b) = {a} := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_singleton, not_and_or, not_le]
    omega
  unfold chainWalls
  rw [h1, h2]
  rfl

-- ==========================================
-- §2  The plane: every row and column has two ends
-- ==========================================

/-- Units of `R` whose right neighbour is outside `R`. -/
def rightEnds (R : Finset (ℤ × ℤ)) : Finset (ℤ × ℤ) := R.filter (fun p => (p.1 + 1, p.2) ∉ R)
/-- Units of `R` whose left neighbour is outside `R`. -/
def leftEnds (R : Finset (ℤ × ℤ)) : Finset (ℤ × ℤ) := R.filter (fun p => (p.1 - 1, p.2) ∉ R)
/-- Units of `R` whose upper neighbour is outside `R`. -/
def topEnds (R : Finset (ℤ × ℤ)) : Finset (ℤ × ℤ) := R.filter (fun p => (p.1, p.2 + 1) ∉ R)
/-- Units of `R` whose lower neighbour is outside `R`. -/
def bottomEnds (R : Finset (ℤ × ℤ)) : Finset (ℤ × ℤ) := R.filter (fun p => (p.1, p.2 - 1) ∉ R)

/-- Walls made by reversing a finite region `R` of the plane: one per bond leaving `R`, counted from
    its unit inside `R`. -/
def planeWalls (R : Finset (ℤ × ℤ)) : ℕ :=
  (rightEnds R).card + (leftEnds R).card + (topEnds R).card + (bottomEnds R).card

/-- Occupied rows. -/
def rows (R : Finset (ℤ × ℤ)) : Finset ℤ := R.image Prod.snd
/-- Occupied columns. -/
def cols (R : Finset (ℤ × ℤ)) : Finset ℤ := R.image Prod.fst

theorem rows_le_rightEnds (R : Finset (ℤ × ℤ)) : (rows R).card ≤ (rightEnds R).card := by
  refine le_trans (Finset.card_le_card ?_) (Finset.card_image_le (f := Prod.snd))
  intro y hy
  obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hy
  have hne : (R.filter (fun p => p.2 = q.2)).Nonempty := ⟨q, Finset.mem_filter.mpr ⟨hq, rfl⟩⟩
  obtain ⟨m, hm, hmax⟩ := Finset.exists_max_image _ Prod.fst hne
  rw [Finset.mem_filter] at hm
  refine Finset.mem_image.mpr ⟨m, ?_, hm.2⟩
  refine Finset.mem_filter.mpr ⟨hm.1, fun h => ?_⟩
  have := hmax _ (Finset.mem_filter.mpr ⟨h, hm.2⟩)
  simp at this

theorem rows_le_leftEnds (R : Finset (ℤ × ℤ)) : (rows R).card ≤ (leftEnds R).card := by
  refine le_trans (Finset.card_le_card ?_) (Finset.card_image_le (f := Prod.snd))
  intro y hy
  obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hy
  have hne : (R.filter (fun p => p.2 = q.2)).Nonempty := ⟨q, Finset.mem_filter.mpr ⟨hq, rfl⟩⟩
  obtain ⟨m, hm, hmin⟩ := Finset.exists_min_image _ Prod.fst hne
  rw [Finset.mem_filter] at hm
  refine Finset.mem_image.mpr ⟨m, ?_, hm.2⟩
  refine Finset.mem_filter.mpr ⟨hm.1, fun h => ?_⟩
  have := hmin _ (Finset.mem_filter.mpr ⟨h, hm.2⟩)
  simp at this

theorem cols_le_topEnds (R : Finset (ℤ × ℤ)) : (cols R).card ≤ (topEnds R).card := by
  refine le_trans (Finset.card_le_card ?_) (Finset.card_image_le (f := Prod.fst))
  intro x hx
  obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hx
  have hne : (R.filter (fun p => p.1 = q.1)).Nonempty := ⟨q, Finset.mem_filter.mpr ⟨hq, rfl⟩⟩
  obtain ⟨m, hm, hmax⟩ := Finset.exists_max_image _ Prod.snd hne
  rw [Finset.mem_filter] at hm
  refine Finset.mem_image.mpr ⟨m, ?_, hm.2⟩
  refine Finset.mem_filter.mpr ⟨hm.1, fun h => ?_⟩
  have := hmax _ (Finset.mem_filter.mpr ⟨h, hm.2⟩)
  simp at this

theorem cols_le_bottomEnds (R : Finset (ℤ × ℤ)) : (cols R).card ≤ (bottomEnds R).card := by
  refine le_trans (Finset.card_le_card ?_) (Finset.card_image_le (f := Prod.fst))
  intro x hx
  obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hx
  have hne : (R.filter (fun p => p.1 = q.1)).Nonempty := ⟨q, Finset.mem_filter.mpr ⟨hq, rfl⟩⟩
  obtain ⟨m, hm, hmin⟩ := Finset.exists_min_image _ Prod.snd hne
  rw [Finset.mem_filter] at hm
  refine Finset.mem_image.mpr ⟨m, ?_, hm.2⟩
  refine Finset.mem_filter.mpr ⟨hm.1, fun h => ?_⟩
  have := hmin _ (Finset.mem_filter.mpr ⟨h, hm.2⟩)
  simp at this

/-- **Every occupied row and column has two ends**: `w ≥ 2(rows + columns)`. -/
theorem walls_ge_rows_add_cols (R : Finset (ℤ × ℤ)) :
    2 * ((rows R).card + (cols R).card) ≤ planeWalls R := by
  have := rows_le_rightEnds R
  have := rows_le_leftEnds R
  have := cols_le_topEnds R
  have := cols_le_bottomEnds R
  unfold planeWalls
  omega

/-- A region fits in the box of its rows and columns: `n ≤ rows × columns`. -/
theorem card_le_rows_mul_cols (R : Finset (ℤ × ℤ)) : R.card ≤ (cols R).card * (rows R).card := by
  rw [← Finset.card_product]
  apply Finset.card_le_card
  intro p hp
  exact Finset.mem_product.mpr ⟨Finset.mem_image_of_mem _ hp, Finset.mem_image_of_mem _ hp⟩

/-- **The reversal barrier in the plane.** Reversing a region of `n` units makes `w` walls with
    `16 n ≤ w²`, i.e. `w ≥ 4√n`: the cost of turning a region over grows with its size. -/
theorem plane_reversal_barrier (R : Finset (ℤ × ℤ)) : 16 * R.card ≤ (planeWalls R) ^ 2 := by
  have hw := walls_ge_rows_add_cols R
  have hn := card_le_rows_mul_cols R
  set r := (rows R).card
  set c := (cols R).card
  set w := planeWalls R
  have h1 : (2 * (r + c)) ^ 2 ≤ w ^ 2 := Nat.pow_le_pow_left hw 2
  have h2 : 16 * (c * r) ≤ (2 * (r + c)) ^ 2 := by
    have : (0 : ℤ) ≤ ((r : ℤ) - c) ^ 2 := sq_nonneg _
    have h : (16 * (c * r) : ℤ) ≤ (2 * (r + c)) ^ 2 := by nlinarith
    exact_mod_cast h
  omega

-- ==========================================
-- §3  What the barrier does to the weight
-- ==========================================

/-- With a wall factor `0 ≤ x ≤ 1`, more walls never weigh more. -/
theorem barrier_weight (x : ℝ) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) {m w : ℕ} (hmw : m ≤ w) :
    x ^ w ≤ x ^ m :=
  pow_le_pow_of_le_one hx0 hx1 hmw

/-- **A reversed plane region of `n` units weighs at most `x^m` for any `m` with `m² ≤ 16 n`.** -/
theorem plane_reversal_weight (x : ℝ) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (R : Finset (ℤ × ℤ)) {m : ℕ}
    (hm : m ^ 2 ≤ 16 * R.card) : x ^ planeWalls R ≤ x ^ m := by
  apply barrier_weight x hx0 hx1
  have h := plane_reversal_barrier R
  by_contra hlt
  replace hlt := Nat.lt_of_not_le hlt
  have : (planeWalls R) ^ 2 < m ^ 2 := Nat.pow_lt_pow_left hlt (by norm_num)
  omega

/-- On a chain the weight of reversing a segment is `x²` whatever its length. -/
theorem chain_reversal_weight (x : ℝ) (a b : ℤ) (hab : a ≤ b) :
    x ^ chainWalls (Finset.Icc a b) = x ^ 2 := by
  rw [chain_reversal_walls a b hab]

end QLF.MagnetMemory
