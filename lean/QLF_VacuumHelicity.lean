import QLF_ZFAHedron

/-!
# Vacuum helicity: inaction in 4D, action by perspective

Issue #406, the helicity carrier of T1 (Twistors_In_QLF.md §10). Part of the Quantum Logical
Framework (QLF), see README.md.

A history is a walk on `ℤ⁴` (axes `0` gauge, `1` x, `2` y, `3` z; `QLF.RelativityScale.step`).
A closure rejoins: its net displacement is zero on every axis (`countBalanced_iff_disp_zero`), so it
carries no net action. It still encloses an oriented area in each coordinate plane. `area a b x w` is
twice that area (the shoelace sum `Σ x_a Δx_b − x_b Δx_a`, an integer) for the walk `w` started at `x`.

A 3D perspective picks one axis `t` as time. It reads the area bivector as two 3-vectors: `E`, the
areas of the three planes containing `t`, and `B`, the areas of the three planes that do not.

Proved here, with no QLF-specific axioms (the footprints are Lean's `propext`, `Classical.choice`,
`Quot.sound`):

* `perspective_agree`: in every one of the four perspectives `E·B = ±Pf`, where
  `Pf = A₀₁A₂₃ − A₀₂A₁₃ + A₀₃A₁₂`, with the sign set by the perspective's orientation. (`A` here is
  twice the area, so this `Pf` is four times the Pfaffian that `helicity_carrier.py` prints.)
* `perspectives_differ`, `perspectives_differ_B`: different perspectives see different `E` and `B`
  on the same closure (witnessed on one plaquette, not proved for every closure).
* `norm_agree`: `|E|² + |B|²` is also shared by every perspective; it is mirror-even, so `Pf` is the
  shared quantity that tells the handedness, not the only shared quantity.
* `vacuum_net_action`: every closure has zero net displacement (the definition, restated).
* `vacuum_net_area`: summed over all closures of any length, every plane's area is zero.
* `vacuum_net_helicity`: summed over all closures of any length, the helicity is zero.
* `helicity_needs_four_axes`: a closure missing an axis has helicity zero.
* `helicity_one_witness`: `+>-<^/v\` closes with helicity one (`Pf = 4` in doubled areas).
* `fold_blind_to_helicity`: the gauge mirror `+ ↔ −` flips a closure's helicity and leaves its
  Pauli fold unchanged. So `census_helicity_split`: the matrix census of closures splits equally
  between helicity `+` and helicity `−`. No Pauli-fold observable sees helicity; breaking
  the mirror needs a reference that treats the gauge axis as a direction.
* `joint_fold_blind`: the same holds jointly. In any interleaving of two histories, mirroring only the
  partner's letters keeps the fold when the partner closes, and flips the partner's helicity. So no
  signed count over interleavings sees relative helicity (§10c's `J1` null is forced).
* `mirror_invariant_blind`: more generally, any quantity that one mirror leaves unchanged totals the
  same over both helicities. Helicity is visible only relative to something handed.

So the vacuum, all closures of a length taken together, has no net action, no net area and no net
helicity. A single closure has a definite helicity that every perspective agrees on; how it splits
into `E` and `B` exists only by perspective. Reading the helicity-one closures as photons is open
(Twistors_In_QLF.md §10a).
-/

namespace QLF.VacuumHelicity

open QLF QLF.RelativityScale QLF.DiscreteTwistor Finset

/-- Mirror along axis `c`: swap the two twists on that axis. -/
def mirror : Fin 4 → Twist → Twist
  | 0, .plus => .minus
  | 0, .minus => .plus
  | 1, .right => .left
  | 1, .left => .right
  | 2, .up => .down
  | 2, .down => .up
  | 3, .slash => .backslash
  | 3, .backslash => .slash
  | _, t => t

/-- The sign a mirror along `c` puts on coordinate `i`. -/
def flip (c i : Fin 4) : ℤ := if i = c then -1 else 1

theorem mirror_mirror (c : Fin 4) (t : Twist) : mirror c (mirror c t) = t := by
  fin_cases c <;> cases t <;> rfl

theorem step_mirror (c : Fin 4) (t : Twist) (i : Fin 4) :
    step (mirror c t) i = flip c i * step t i := by
  fin_cases c <;> cases t <;> fin_cases i <;> simp [mirror, step, flip]

theorem disp_mirror (c : Fin 4) (w : List Twist) (i : Fin 4) :
    disp (w.map (mirror c)) i = flip c i * disp w i := by
  induction w with
  | nil => simp
  | cons t w ih => simp [ih, step_mirror]; ring

/-- Twice the oriented area of the walk `w` in plane `(a, b)`, started at `x`. -/
def area (a b : Fin 4) : (Fin 4 → ℤ) → List Twist → ℤ
  | _, [] => 0
  | x, t :: w => (x a * step t b - x b * step t a) + area a b (fun i => x i + step t i) w

theorem area_antisymm (a b : Fin 4) (x : Fin 4 → ℤ) (w : List Twist) :
    area b a x w = -area a b x w := by
  induction w generalizing x with
  | nil => simp [area]
  | cons t w ih => simp only [area, ih]; ring

theorem area_mirror (c a b : Fin 4) (x : Fin 4 → ℤ) (w : List Twist) :
    area a b (fun i => flip c i * x i) (w.map (mirror c)) = flip c a * flip c b * area a b x w := by
  induction w generalizing x with
  | nil => simp [area]
  | cons t w ih =>
    have hx : (fun i => flip c i * x i + step (mirror c t) i) =
        (fun i => flip c i * (x i + step t i)) := by
      funext i; rw [step_mirror]; ring
    simp only [List.map_cons, area]
    rw [hx, ih, step_mirror, step_mirror]
    ring

/-- The area bivector of a history started at the origin (doubled areas). -/
def A (w : List Twist) (a b : Fin 4) : ℤ := area a b (fun _ => 0) w

theorem A_mirror (c : Fin 4) (w : List Twist) (a b : Fin 4) :
    A (w.map (mirror c)) a b = flip c a * flip c b * A w a b := by
  have h := area_mirror c a b (fun _ => 0) w
  simp only [mul_zero] at h
  exact h

theorem A_antisymm (w : List Twist) (a b : Fin 4) : A w b a = -A w a b :=
  area_antisymm a b _ w

/-- The helicity: the Pfaffian of the area bivector (in doubled areas, so `4×` the area Pfaffian). -/
def Pf (w : List Twist) : ℤ := A w 0 1 * A w 2 3 - A w 0 2 * A w 1 3 + A w 0 3 * A w 1 2

/-- The spatial axes of the perspective whose time axis is `t`, in increasing order. -/
def spatial : Fin 4 → Fin 3 → Fin 4
  | 0 => ![1, 2, 3]
  | 1 => ![0, 2, 3]
  | 2 => ![0, 1, 3]
  | 3 => ![0, 1, 2]

/-- `E` seen with time axis `t`: the areas of the planes containing `t`. -/
def E (w : List Twist) (t : Fin 4) (k : Fin 3) : ℤ := A w t (spatial t k)

/-- `B` seen with time axis `t`: the area of the plane of the other two spatial axes, with the
    orientation of the 3D cross product. -/
def B (w : List Twist) (t : Fin 4) (k : Fin 3) : ℤ :=
  A w (spatial t (k + 1)) (spatial t (k + 2))

/-- `E·B` in the perspective with time axis `t`. -/
def EdotB (w : List Twist) (t : Fin 4) : ℤ := ∑ k : Fin 3, E w t k * B w t k

/-- **Every 3D perspective agrees on the helicity.** In each of the four perspectives,
    `E·B = (−1)^t · Pf`: the sign is the perspective's orientation, the value is shared. -/
theorem perspective_agree (w : List Twist) (t : Fin 4) :
    EdotB w t = (-1) ^ (t : ℕ) * Pf w := by
  have h10 := A_antisymm w 0 1; have h20 := A_antisymm w 0 2; have h30 := A_antisymm w 0 3
  have h21 := A_antisymm w 1 2; have h31 := A_antisymm w 1 3; have h32 := A_antisymm w 2 3
  fin_cases t <;>
    simp [EdotB, E, B, Pf, spatial, Fin.sum_univ_three, h10, h20, h30, h21, h31, h32] <;> ring

/-- **What a perspective sees is not shared.** On the plaquette `+>-<` the time-axis-0 perspective
    sees `E = (2, 0, 0)` and the time-axis-1 perspective sees `E = (−2, 0, 0)`. -/
theorem perspectives_differ :
    E [.plus, .right, .minus, .left] 0 0 = 2 ∧ E [.plus, .right, .minus, .left] 1 0 = -2 := by
  decide

/-- `B` differs too: on the plaquette `+>-<` the time-axis-0 perspective sees no `B` at all, while
    the time-axis-2 perspective sees `B = (0, 0, 2)`. -/
theorem perspectives_differ_B :
    (∀ k, B [.plus, .right, .minus, .left] 0 k = 0) ∧ B [.plus, .right, .minus, .left] 2 2 = 2 := by
  refine ⟨fun k => ?_, by decide⟩
  fin_cases k <;> decide

/-- The other shared quantity: `|E|² + |B|²` is the total squared area in every perspective. It is
    unchanged by every mirror, so it cannot tell the helicities apart; `Pf` is the shared quantity
    that a mirror negates. -/
theorem norm_agree (w : List Twist) (t : Fin 4) :
    ∑ k : Fin 3, (E w t k ^ 2 + B w t k ^ 2) =
      A w 0 1 ^ 2 + A w 0 2 ^ 2 + A w 0 3 ^ 2 + A w 1 2 ^ 2 + A w 1 3 ^ 2 + A w 2 3 ^ 2 := by
  have h10 := A_antisymm w 0 1; have h20 := A_antisymm w 0 2; have h30 := A_antisymm w 0 3
  have h21 := A_antisymm w 1 2; have h31 := A_antisymm w 1 3; have h32 := A_antisymm w 2 3
  fin_cases t <;>
    simp [E, B, spatial, Fin.sum_univ_three, h10, h20, h30, h21, h31, h32] <;> ring

/-- The closures of length `n`: the vacuum's histories of that length. -/
def closures (n : ℕ) : Finset (List Twist) :=
  (words Twist n).filter (fun w => ∀ i, disp w i = 0)

/-- **No net action.** Every closure is count-balanced: it rejoins on every axis. -/
theorem vacuum_net_action (n : ℕ) (w : List Twist) (hw : w ∈ closures n) : countBalanced w := by
  rw [closures, Finset.mem_filter] at hw
  exact (countBalanced_iff_disp_zero w).mpr hw.2

theorem mirror_mem (c : Fin 4) (n : ℕ) (w : List Twist) (hw : w ∈ closures n) :
    w.map (mirror c) ∈ closures n := by
  rw [closures, Finset.mem_filter, mem_words] at hw ⊢
  refine ⟨by simpa using hw.1, fun i => ?_⟩
  rw [disp_mirror, hw.2 i, mul_zero]

theorem map_mirror_mirror (c : Fin 4) (w : List Twist) :
    (w.map (mirror c)).map (mirror c) = w := by
  simp [List.map_map, Function.comp_def, mirror_mirror]

/-- A sum over the vacuum of a quantity that a mirror negates is zero. -/
theorem vacuum_sum_zero (c : Fin 4) (n : ℕ) (f : List Twist → ℤ)
    (hf : ∀ w, f (w.map (mirror c)) = -f w) : ∑ w ∈ closures n, f w = 0 := by
  have h : ∑ w ∈ closures n, f w = ∑ w ∈ closures n, -f w :=
    Finset.sum_nbij' (fun w => w.map (mirror c)) (fun w => w.map (mirror c))
      (fun w hw => mirror_mem c n w hw) (fun w hw => mirror_mem c n w hw)
      (fun w _ => map_mirror_mirror c w) (fun w _ => map_mirror_mirror c w)
      (fun w _ => by rw [hf, neg_neg])
  rw [Finset.sum_neg_distrib] at h
  linarith

/-- **No net area.** Summed over all closures of a length, every plane's area is zero. -/
theorem vacuum_net_area (n : ℕ) (a b : Fin 4) (hab : a ≠ b) :
    ∑ w ∈ closures n, A w a b = 0 :=
  vacuum_sum_zero a n (fun w => A w a b) (fun w => by
    rw [A_mirror]; simp [flip, Ne.symm hab])

/-- A mirror along the gauge axis negates the helicity. -/
theorem Pf_mirror (w : List Twist) : Pf (w.map (mirror 0)) = -Pf w := by
  simp only [Pf, A_mirror, flip]
  simp
  ring

/-- **No net helicity.** Summed over all closures of a length, the helicity is zero: the vacuum's
    helicity spectrum is balanced. -/
theorem vacuum_net_helicity (n : ℕ) : ∑ w ∈ closures n, Pf w = 0 :=
  vacuum_sum_zero 0 n Pf Pf_mirror

/-- An axis no twist of `w` moves along stays at its starting coordinate, so every plane through it
    has zero area. -/
theorem area_unused (c b : Fin 4) (x : Fin 4 → ℤ) (hx : x c = 0) (w : List Twist)
    (hw : ∀ t ∈ w, step t c = 0) : area c b x w = 0 := by
  induction w generalizing x with
  | nil => simp [area]
  | cons t w ih =>
    simp only [area]
    rw [hx, hw t (by simp), ih _ (by rw [hx, hw t (by simp)]; ring)
      (fun s hs => hw s (by simp [hs]))]
    ring

/-- **Helicity needs all four axes.** A history that never moves along some axis has helicity zero. -/
theorem helicity_needs_four_axes (w : List Twist) (c : Fin 4) (hw : ∀ t ∈ w, step t c = 0) :
    Pf w = 0 := by
  have h : ∀ b, A w c b = 0 := fun b => area_unused c b _ rfl w hw
  have h' : ∀ b, A w b c = 0 := fun b => by rw [A_antisymm, h, neg_zero]
  fin_cases c <;> simp at h h' <;> simp [Pf, h, h']

/-- **A helicity-one closure.** `+>-<^/v\` (a gauge–x plaquette then a y–z plaquette) closes, and its
    helicity is one (`Pf = 4` in doubled areas). -/
theorem helicity_one_witness :
    [Twist.plus, .right, .minus, .left, .up, .slash, .down, .backslash] ∈ closures 8 ∧
      Pf [Twist.plus, .right, .minus, .left, .up, .slash, .down, .backslash] = 4 := by
  refine ⟨?_, by decide⟩
  rw [closures, Finset.mem_filter, mem_words]
  exact ⟨rfl, by decide⟩

-- ==========================================
-- The fold cannot see helicity
-- ==========================================

/-- The sign the gauge mirror puts on a twist's matrix. -/
noncomputable def gsign (t : Twist) : ℂ := (-1 : ℂ) ^ (step t 0)

theorem toMatrix_mirror0 (t : Twist) : (mirror 0 t).toMatrix = gsign t • t.toMatrix := by
  cases t <;> simp [mirror, gsign, step, Twist.toMatrix]

theorem fold_mirror0 (w : List Twist) :
    twistMatrixFold (w.map (mirror 0)) = ((-1 : ℂ) ^ (disp w 0)) • twistMatrixFold w := by
  induction w with
  | nil => simp [twistMatrixFold]
  | cons t w ih =>
    rw [List.map_cons, QLF.ZFAHedron.fold_cons, QLF.ZFAHedron.fold_cons, ih, toMatrix_mirror0,
      disp_cons, zpow_add₀ (by norm_num : (-1 : ℂ) ≠ 0), smul_mul_smul_comm, gsign]

/-- **The fold cannot see helicity.** On a closure, the gauge mirror flips the helicity and leaves
    the Pauli fold unchanged. -/
theorem fold_blind_to_helicity (w : List Twist) (hw : ∀ i, disp w i = 0) :
    twistMatrixFold (w.map (mirror 0)) = twistMatrixFold w ∧ Pf (w.map (mirror 0)) = -Pf w := by
  refine ⟨?_, Pf_mirror w⟩
  rw [fold_mirror0, hw 0, zpow_zero, one_smul]

/-- **The census splits equally between the helicities.** The summed Pauli fold of the closures of
    length `n` with positive helicity equals that of the closures with negative helicity. -/
theorem census_helicity_split (n : ℕ) :
    ∑ w ∈ (closures n).filter (fun w => 0 < Pf w), twistMatrixFold w =
      ∑ w ∈ (closures n).filter (fun w => Pf w < 0), twistMatrixFold w := by
  apply Finset.sum_nbij' (fun w => w.map (mirror 0)) (fun w => w.map (mirror 0))
  · intro w hw
    rw [Finset.mem_filter] at hw ⊢
    exact ⟨mirror_mem 0 n w hw.1, by rw [Pf_mirror]; linarith [hw.2]⟩
  · intro w hw
    rw [Finset.mem_filter] at hw ⊢
    exact ⟨mirror_mem 0 n w hw.1, by rw [Pf_mirror]; linarith [hw.2]⟩
  · intro w _; exact map_mirror_mirror 0 w
  · intro w _; exact map_mirror_mirror 0 w
  · intro w hw
    rw [Finset.mem_filter, closures, Finset.mem_filter] at hw
    exact (fold_blind_to_helicity w hw.1.2).1.symm

/-- Every mirror negates the helicity. -/
theorem Pf_mirror_any (c : Fin 4) (w : List Twist) : Pf (w.map (mirror c)) = -Pf w := by
  fin_cases c <;> simp [Pf, A_mirror, flip] <;> ring

/-- **Helicity is only relative.** Any quantity that some single mirror leaves unchanged takes the
    same total over the positive-helicity closures as over the negative-helicity ones. A count that
    tells the helicities apart must change under every mirror: it must carry a handedness of its own. -/
theorem mirror_invariant_blind {β : Type} [AddCommMonoid β] (c : Fin 4) (n : ℕ)
    (f : List Twist → β) (hf : ∀ w, f (w.map (mirror c)) = f w) :
    ∑ w ∈ (closures n).filter (fun w => 0 < Pf w), f w =
      ∑ w ∈ (closures n).filter (fun w => Pf w < 0), f w := by
  apply Finset.sum_nbij' (fun w => w.map (mirror c)) (fun w => w.map (mirror c))
  · intro w hw
    rw [Finset.mem_filter] at hw ⊢
    exact ⟨mirror_mem c n w hw.1, by rw [Pf_mirror_any]; linarith [hw.2]⟩
  · intro w hw
    rw [Finset.mem_filter] at hw ⊢
    exact ⟨mirror_mem c n w hw.1, by rw [Pf_mirror_any]; linarith [hw.2]⟩
  · intro w _; exact map_mirror_mirror c w
  · intro w _; exact map_mirror_mirror c w
  · intro w _; exact (hf w).symm

/-- A word whose letters are tagged by which closure they come from: `true` marks the partner. -/
abbrev Tagged := List (Bool × Twist)

/-- The interleaved history itself. -/
def plain (l : Tagged) : List Twist := l.map Prod.snd

/-- The same interleaving with only the partner's letters gauge-mirrored. -/
def mirrorPartner (l : Tagged) : List Twist := l.map (fun p => if p.1 then mirror 0 p.2 else p.2)

/-- The partner's letters, in order. -/
def partner (l : Tagged) : List Twist := (l.filter (fun p => p.1)).map Prod.snd

theorem fold_mirrorPartner (l : Tagged) :
    twistMatrixFold (mirrorPartner l) = ((-1 : ℂ) ^ (disp (partner l) 0)) • twistMatrixFold (plain l) := by
  induction l with
  | nil => simp [mirrorPartner, plain, partner, twistMatrixFold]
  | cons p l ih =>
    obtain ⟨b, t⟩ := p
    cases b
    · simp only [mirrorPartner, plain, partner, List.map_cons, List.filter_cons] at ih ⊢
      simp only [Bool.false_eq_true, ↓reduceIte, QLF.ZFAHedron.fold_cons]
      rw [ih, mul_smul_comm]
    · simp only [mirrorPartner, plain, partner, List.map_cons, List.filter_cons] at ih ⊢
      simp only [↓reduceIte, QLF.ZFAHedron.fold_cons, List.map_cons, disp_cons]
      rw [ih, toMatrix_mirror0, zpow_add₀ (by norm_num : (-1 : ℂ) ≠ 0), smul_mul_smul_comm, gsign]

/-- **No joint count sees relative helicity.** In any interleaving of two histories, gauge-mirroring
    only the partner's letters leaves the Pauli fold unchanged whenever the partner is a closure, while
    it negates the partner's helicity (`Pf_mirror`). So any signed count over interleavings, such as
    §10c's `S(w₁, w₂)`, takes the same value for a partner and for its opposite-helicity mirror. -/
theorem joint_fold_blind (l : Tagged) (h : ∀ i, disp (partner l) i = 0) :
    twistMatrixFold (mirrorPartner l) = twistMatrixFold (plain l) ∧
      Pf ((partner l).map (mirror 0)) = -Pf (partner l) := by
  refine ⟨?_, Pf_mirror _⟩
  rw [fold_mirrorPartner, h 0, zpow_zero, one_smul]

end QLF.VacuumHelicity
