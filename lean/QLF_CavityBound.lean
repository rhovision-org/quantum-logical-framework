import QLF_CavityWalls

set_option linter.unusedVariables false

/-!
# QLF_CavityBound — **no passive wall raises the growth of the signed census, nor its average over the cavity**

Companion to [`QLF_CavityWalls`](QLF_CavityWalls.lean) and [`Discoveries_2026.md`](../Discoveries_2026.md)
§10, part of the [Quantum Logical Framework (QLF)](../README.md). ZFA is equal and opposite quantum
logical action with zero free energy, the principle of QLF.

[`QLF_CavityWalls`](QLF_CavityWalls.lean) settles the walls that close every silent site. Here the
wall is **arbitrary**: any set of open sites, any shape.

* **`skew`** — each hop is minus its own adjoint, on square-summable terms (finite support).
* **`energy_le`** — one step of the signed walk stretches a finitely supported function by at most
  `ρ = 2 + 2√3` (`edge`), because the three spatial hops anticommute.
* **`ampIn_le_edge`** — so `|A^Ω_n(x, z)| ≤ ρⁿ` for every wall, every pair of sites, every length.
* **`cavity_gain_polynomial`** — against the free census this leaves at most a polynomial gain,
  `|A^Ω_{2m}| ≤ 2(2m+1)⁴ |A_{2m}|`: no wall changes the exponential rate upward.
* **`cavity_average_le_free`** — for a finite cavity there is no gain at all on average: the signed
  returns of its sites sum to at most `|Ω| · |A_{2m}|`.

Scope: whether a wall can raise the return at one *single* site above the free value is not decided
here; exhaustive single-site walls and a search over wall shapes to length 12 found none
([`cavity_walls.py`](../cavity_walls.py)). No axioms.
-/

namespace QLF.CavityBound

open QLF QLF.PhaseRule QLF.EdgeSign QLF.StationaryPhase QLF.SignedCensusGrowth QLF.CavityWalls Finset

-- ==========================================
-- 1. Finitely supported real functions
-- ==========================================

/-- Finite support. -/
abbrev Fin' (f : Pos → ℝ) : Prop := (Function.support f).Finite

/-- The pairing `Σ_x f(x) g(x)`. -/
noncomputable def ip (f g : Pos → ℝ) : ℝ := ∑' x, f x * g x

theorem summ {f : Pos → ℝ} (h : Fin' f) : Summable f := summable_of_hasFiniteSupport h

theorem Fin'.mulr {f : Pos → ℝ} (h : Fin' f) (g : Pos → ℝ) : Fin' (fun x => f x * g x) :=
  h.subset (fun x hx => left_ne_zero_of_mul hx)

theorem Fin'.mull {f : Pos → ℝ} (h : Fin' f) (g : Pos → ℝ) : Fin' (fun x => g x * f x) :=
  h.subset (fun x hx => right_ne_zero_of_mul hx)

theorem Fin'.add {f g : Pos → ℝ} (h : Fin' f) (h' : Fin' g) : Fin' (f + g) :=
  (h.union h').subset (Function.support_add f g)

theorem ip_comm (f g : Pos → ℝ) : ip f g = ip g f := tsum_congr (fun x => mul_comm _ _)

theorem ip_add {f : Pos → ℝ} (hf : Fin' f) (g h : Pos → ℝ) : ip f (g + h) = ip f g + ip f h := by
  unfold ip
  rw [← (summ (hf.mulr g)).tsum_add (summ (hf.mulr h))]
  exact tsum_congr (fun x => by rw [Pi.add_apply]; ring)

theorem ip_neg (f g : Pos → ℝ) : ip f (-g) = -ip f g := by
  unfold ip; rw [← tsum_neg]; exact tsum_congr (fun x => by rw [Pi.neg_apply]; ring)

theorem ip_self_nonneg (f : Pos → ℝ) : 0 ≤ ip f f := tsum_nonneg (fun x => mul_self_nonneg _)

theorem ip_self_zero {f : Pos → ℝ} (hf : Fin' f) (h : ip f f = 0) : f = 0 := by
  funext x
  have h1 := (summ (hf.mulr f)).le_tsum x (fun y _ => mul_self_nonneg (f y))
  have h2 : f x * f x ≤ 0 := h1.trans_eq h
  exact mul_self_eq_zero.1 (le_antisymm h2 (mul_self_nonneg _))

/-- Cauchy–Schwarz. -/
theorem cs_ip {f g : Pos → ℝ} (hf : Fin' f) (hg : Fin' g) : ip f g ^ 2 ≤ ip f f * ip g g := by
  classical
  set s := hf.toFinset ∪ hg.toFinset with hs
  have z : ∀ x ∉ s, f x = 0 ∧ g x = 0 := fun x hx => by
    simp only [hs, Finset.mem_union, Set.Finite.mem_toFinset, Function.mem_support, not_or,
      not_not] at hx
    exact hx
  have e : ∀ p q : Pos → ℝ, (∀ x ∉ s, p x = 0) → ip p q = ∑ x ∈ s, p x * q x := fun p q h =>
    tsum_eq_sum (fun x hx => by rw [h x hx, zero_mul])
  rw [e f g (fun x hx => (z x hx).1), e f f (fun x hx => (z x hx).1),
    e g g (fun x hx => (z x hx).2)]
  have := Finset.sum_mul_sq_le_sq_mul_sq s f g
  simpa only [sq] using this

-- ==========================================
-- 2. The hops over the reals
-- ==========================================

/-- The signed hop along one axis, on real functions. -/
def DR (a : Axis) : Module.End ℝ (Pos → ℝ) where
  toFun f x := (sg x a : ℝ) * (f (sh x a 1) - f (sh x a (-1)))
  map_add' f g := by funext x; simp only [Pi.add_apply]; ring
  map_smul' c f := by funext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem DR_apply (a : Axis) (f : Pos → ℝ) (x : Pos) :
    DR a f x = (sg x a : ℝ) * (f (sh x a 1) - f (sh x a (-1))) := rfl

/-- Integer functions read as real ones. -/
def re (ψ : Pos → ℤ) : Pos → ℝ := fun x => (ψ x : ℝ)

theorem re_D (a : Axis) (ψ : Pos → ℤ) : re (D a ψ) = DR a (re ψ) := by
  funext x; simp only [re, D_apply, DR_apply]; push_cast; ring

/-- Moving along an axis is a bijection of the sites. -/
def shE (a : Axis) (s : ℤ) : Pos ≃ Pos where
  toFun x := sh x a s
  invFun x := sh x a (-s)
  left_inv x := by funext b; simp only [sh]; split_ifs <;> ring
  right_inv x := by funext b; simp only [sh]; split_ifs <;> ring

theorem sh_sh (x : Pos) (a : Axis) (s : ℤ) : sh (sh x a s) a (-s) = x := (shE a s).left_inv x

theorem fin_sh {f : Pos → ℝ} (h : Fin' f) (a : Axis) (s : ℤ) : Fin' (fun x => f (sh x a s)) :=
  h.preimage (shE a s).injective.injOn

theorem fin_D {f : Pos → ℝ} (h : Fin' f) (a : Axis) : Fin' (DR a f) := by
  refine ((fin_sh h a 1).union (fin_sh h a (-1))).subset (fun x hx => ?_)
  by_contra hc
  simp only [Set.mem_union, Function.mem_support, not_or, not_not] at hc
  exact hx (by rw [DR_apply, hc.1, hc.2]; ring)

theorem sg_own (x : Pos) (a : Axis) (s : ℤ) (hs : ((s : ℤ) : ZMod 2) = 1) :
    sg (sh x a s) a = sg x a := by
  rw [sg_sh x a a s hs]; cases a <;> simp [cs]

/-- **Each hop is minus its own adjoint.** -/
theorem skew (a : Axis) {f : Pos → ℝ} (hf : Fin' f) (g : Pos → ℝ) :
    ip (DR a f) g = -ip f (DR a g) := by
  have key : ∀ s : ℤ, ((s : ℤ) : ZMod 2) = 1 →
      ∑' x, (sg x a : ℝ) * f (sh x a s) * g x = ∑' x, (sg x a : ℝ) * f x * g (sh x a (-s)) := by
    intro s hs
    rw [← (shE a s).tsum_eq (fun x => (sg x a : ℝ) * f x * g (sh x a (-s)))]
    refine tsum_congr (fun x => ?_)
    show _ = (sg (sh x a s) a : ℝ) * f (sh x a s) * g (sh (sh x a s) a (-s))
    rw [sg_own x a s hs, sh_sh]
  have S1 : ∀ s, Summable fun x => (sg x a : ℝ) * f (sh x a s) * g x := fun s =>
    summ (((fin_sh hf a s).mull _).mulr _)
  have S2 : ∀ s, Summable fun x => (sg x a : ℝ) * f x * g (sh x a s) := fun s =>
    summ ((hf.mull _).mulr _)
  have k1 := key 1 one2
  have k2 := key (-1) neg2
  rw [neg_neg] at k2
  calc ip (DR a f) g
      = ∑' x, ((sg x a : ℝ) * f (sh x a 1) * g x - (sg x a : ℝ) * f (sh x a (-1)) * g x) :=
        tsum_congr (fun x => by rw [DR_apply]; ring)
    _ = -∑' x, ((sg x a : ℝ) * f x * g (sh x a 1) - (sg x a : ℝ) * f x * g (sh x a (-1))) := by
        rw [(S1 1).tsum_sub (S1 (-1)), k1, k2, (S2 1).tsum_sub (S2 (-1))]; ring
    _ = -ip f (DR a g) := by
        congr 1; exact tsum_congr (fun x => by rw [DR_apply]; ring)

theorem sg_sqR (x : Pos) (a : Axis) : (sg x a : ℝ) ^ 2 = 1 := by
  rw [sq]; exact_mod_cast sg_sq x a

/-- One hop at most doubles the length: `‖D f‖² ≤ 4 ‖f‖²`. -/
theorem hop_le (a : Axis) {f : Pos → ℝ} (hf : Fin' f) : ip (DR a f) (DR a f) ≤ 4 * ip f f := by
  have T : ∀ s, ∑' x, f (sh x a s) * f (sh x a s) = ip f f := fun s =>
    (shE a s).tsum_eq (fun x => f x * f x)
  have S : ∀ s, Summable fun x => f (sh x a s) * f (sh x a s) := fun s =>
    summ ((fin_sh hf a s).mulr _)
  calc ip (DR a f) (DR a f)
      ≤ ∑' x, (2 * (f (sh x a 1) * f (sh x a 1)) + 2 * (f (sh x a (-1)) * f (sh x a (-1)))) := by
        refine Summable.tsum_le_tsum (fun x => ?_) (summ ((fin_D hf a).mulr _))
          (((S 1).mul_left 2).add ((S (-1)).mul_left 2))
        rw [DR_apply]
        nlinarith [sg_sqR x a, sq_nonneg (f (sh x a 1) + f (sh x a (-1)))]
    _ = 4 * ip f f := by
        rw [((S 1).mul_left 2).tsum_add ((S (-1)).mul_left 2), tsum_mul_left, tsum_mul_left, T, T]
        ring

theorem DR_mul (a b : Axis) (f : Pos → ℝ) (x : Pos) :
    DR a (DR b f) x = (cs a b : ℝ) * ((sg x a : ℝ) * (sg x b : ℝ)) *
      ((f (sh (sh x a 1) b 1) - f (sh (sh x a 1) b (-1)))
        - (f (sh (sh x a (-1)) b 1) - f (sh (sh x a (-1)) b (-1)))) := by
  simp only [DR_apply]
  rw [sg_sh x a b 1 one2, sg_sh x a b (-1) neg2]
  push_cast; ring

theorem DR_anti {a b : Axis} (h : cs a b * cs b a = -1) (f : Pos → ℝ) :
    DR a (DR b f) = -DR b (DR a f) := by
  funext x
  rw [Pi.neg_apply, DR_mul, DR_mul, sh_comm x a b 1 1, sh_comm x a b 1 (-1), sh_comm x a b (-1) 1,
    sh_comm x a b (-1) (-1)]
  have h' : cs a b = -cs b a := by revert h; cases a <;> cases b <;> simp [cs]
  rw [h']; push_cast; ring

/-- **Two different spatial hops are orthogonal.** -/
theorem hops_orthogonal {a b : Axis} (h : cs a b * cs b a = -1) {f : Pos → ℝ} (hf : Fin' f) :
    ip (DR a f) (DR b f) = 0 := by
  have h1 := skew a hf (DR b f)
  have h2 := skew b hf (DR a f)
  rw [DR_anti h, ip_neg] at h1
  rw [ip_comm] at h2
  linarith

/-- One step of the signed walk. -/
def HR : Module.End ℝ (Pos → ℝ) := DR .I + (DR .X + DR .Y + DR .Z)

theorem fin_H {f : Pos → ℝ} (h : Fin' f) : Fin' (HR f) :=
  (fin_D h _).add (((fin_D h _).add (fin_D h _)).add (fin_D h _))

theorem skew_H {f : Pos → ℝ} (hf : Fin' f) {g : Pos → ℝ} (hg : Fin' g) :
    ip (HR f) g = -ip f (HR g) := by
  have e : ∀ p : Pos → ℝ, HR p = DR .I p + (DR .X p + DR .Y p + DR .Z p) := fun _ => rfl
  rw [e f, ip_comm, ip_add hg, ip_add hg, ip_add hg, e g, ip_add hf, ip_add hf, ip_add hf]
  simp only [ip_comm g, skew _ hf]
  ring

/-- **One step stretches by at most `ρ = 2 + 2√3`.** -/
theorem energy_le {f : Pos → ℝ} (hf : Fin' f) : ip (HR f) (HR f) ≤ edge ^ 2 * ip f f := by
  set A := DR .I f
  set B := DR .X f + DR .Y f + DR .Z f with hB
  have fA : Fin' A := fin_D hf _
  have fX := fin_D hf .X
  have fY := fin_D hf .Y
  have fZ := fin_D hf .Z
  have fB : Fin' B := (fX.add fY).add fZ
  have e : HR f = A + B := rfl
  have hBB : ip B B ≤ 12 * ip f f := by
    have xy : ip (DR .X f) (DR .Y f) = 0 := hops_orthogonal rfl hf
    have xz : ip (DR .X f) (DR .Z f) = 0 := hops_orthogonal rfl hf
    have yz : ip (DR .Y f) (DR .Z f) = 0 := hops_orthogonal rfl hf
    have : ip B B = ip (DR .X f) (DR .X f) + ip (DR .Y f) (DR .Y f) + ip (DR .Z f) (DR .Z f) := by
      rw [show ip B B = ip B (DR .X f + DR .Y f + DR .Z f) from rfl, ip_add fB, ip_add fB,
        ip_comm B, ip_comm B, ip_comm B, hB, ip_add fX, ip_add fX, ip_add fY, ip_add fY,
        ip_add fZ, ip_add fZ, ip_comm (DR .Y f) (DR .X f), ip_comm (DR .Z f) (DR .X f),
        ip_comm (DR .Z f) (DR .Y f), xy, xz, yz]
      ring
    linarith [hop_le .X hf, hop_le .Y hf, hop_le .Z hf]
  have hAA : ip A A ≤ 4 * ip f f := hop_le .I hf
  have h3 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  have h3p : 0 < √3 := Real.sqrt_pos.2 (by norm_num)
  -- Young's inequality with weight `√3`
  have hAB : 2 * ip A B ≤ √3 * ip A A + √3 / 3 * ip B B := by
    have hy : 2 * ip A B = ∑' x, 2 * (A x * B x) := (tsum_mul_left).symm
    have hr : √3 * ip A A + √3 / 3 * ip B B
        = ∑' x, (√3 * (A x * A x) + √3 / 3 * (B x * B x)) := by
      rw [((summ (fA.mulr A)).mul_left _).tsum_add ((summ (fB.mulr B)).mul_left _), tsum_mul_left,
        tsum_mul_left]; rfl
    rw [hy, hr]
    refine Summable.tsum_le_tsum (fun x => ?_) ((summ (fA.mulr B)).mul_left 2)
      (((summ (fA.mulr A)).mul_left _).add ((summ (fB.mulr B)).mul_left _))
    have hsq : √3 * (A x * A x) + √3 / 3 * (B x * B x) - 2 * (A x * B x)
        = √3 / 3 * (√3 * A x - B x) ^ 2 := by
      linear_combination (-(√3 / 3 * (A x * A x)) + 2 / 3 * (A x * B x)) * h3
    nlinarith [mul_nonneg (div_nonneg h3p.le (by norm_num : (0 : ℝ) ≤ 3)) (sq_nonneg (√3 * A x - B x))]
  have hex : ip (HR f) (HR f) = ip A A + 2 * ip A B + ip B B := by
    rw [e, ip_add (fA.add fB), ip_comm (A + B), ip_comm (A + B), ip_add fA, ip_add fB, ip_comm B A]
    ring
  rw [hex, edge_sq]
  nlinarith [mul_le_mul_of_nonneg_left hAA h3p.le, mul_le_mul_of_nonneg_left hBB h3p.le]

-- ==========================================
-- 3. Every wall: the growth rate is never raised
-- ==========================================

open Classical in
/-- Keep only the open sites. -/
noncomputable def cut (Ω : Pos → Prop) (f : Pos → ℝ) : Pos → ℝ := fun x => if Ω x then f x else 0

theorem fin_cut {f : Pos → ℝ} (h : Fin' f) (Ω : Pos → Prop) : Fin' (cut Ω f) :=
  h.subset (fun x hx => fun h0 => hx (by unfold cut; rw [h0, ite_self]))

theorem cut_le {f : Pos → ℝ} (h : Fin' f) (Ω : Pos → Prop) : ip (cut Ω f) (cut Ω f) ≤ ip f f := by
  refine Summable.tsum_le_tsum (fun x => ?_) (summ ((fin_cut h Ω).mulr _)) (summ (h.mulr _))
  unfold cut; split_ifs
  · exact le_rfl
  · rw [zero_mul]; exact mul_self_nonneg _

/-- One step of the walled walk: cut, then hop. -/
theorem ampIn_step (Ω : Pos → Prop) (m : ℕ) (z : Pos) :
    re (fun y => ampIn Ω (m + 1) y z) = HR (cut Ω (re fun y => ampIn Ω m y z)) := by
  classical
  funext x
  have e : ∀ t, (if Ω (stepPos x t) then edgeSign x t * ampIn Ω m (stepPos x t) z else 0)
      = twistStep t * (sg x (axisOf t) *
          (if Ω (sh x (axisOf t) (twistStep t)) then ampIn Ω m (sh x (axisOf t) (twistStep t)) z
            else 0)) := by
    intro t
    have : stepPos x t = sh x (axisOf t) (twistStep t) := rfl
    rw [this]; unfold edgeSign sg; split_ifs <;> ring
  show ((ampIn Ω (m + 1) x z : ℤ) : ℝ) = _
  rw [ampIn_succ, Finset.sum_congr rfl (fun t _ => e t), sum_twist]
  have p1 : twistStep .plus = 1 ∧ twistStep .right = 1 ∧ twistStep .up = 1 ∧ twistStep .slash = 1 := by
    decide
  have p2 : twistStep .minus = -1 ∧ twistStep .left = -1 ∧ twistStep .down = -1 ∧
      twistStep .backslash = -1 := by decide
  simp only [HR, LinearMap.add_apply, Pi.add_apply, DR_apply, cut, re, axisOf, p1, p2]
  push_cast
  ring

theorem ampIn_zero (Ω : Pos → Prop) (x z : Pos) : ampIn Ω 0 x z = if x = z then 1 else 0 := by
  classical
  unfold ampIn paths
  have : words Twist 0 = {[]} := by
    ext u; simp [mem_words, List.length_eq_zero_iff]
  rw [this, Finset.sum_singleton]
  simp only [Stays, positionFrom, connAux, true_and]

theorem ampIn_fin (Ω : Pos → Prop) (m : ℕ) (z : Pos) :
    Fin' (re fun y => ampIn Ω m y z) ∧
      ip (re fun y => ampIn Ω m y z) (re fun y => ampIn Ω m y z) ≤ edge ^ (2 * m) := by
  induction m with
  | zero =>
      have hs : ∀ x, x ≠ z → re (fun y => ampIn Ω 0 y z) x = 0 := fun x hx => by
        simp [re, ampIn_zero, hx]
      refine ⟨(Set.finite_singleton z).subset (fun x hx => by_contra fun h => hx (hs x h)), ?_⟩
      unfold ip
      rw [tsum_eq_single z (fun x hx => by rw [hs x hx, zero_mul])]
      simp [re, ampIn_zero]
  | succ m ih =>
      obtain ⟨h1, h2⟩ := ih
      rw [ampIn_step]
      refine ⟨fin_H (fin_cut h1 Ω), (energy_le (fin_cut h1 Ω)).trans ?_⟩
      calc edge ^ 2 * _ ≤ edge ^ 2 * edge ^ (2 * m) :=
            mul_le_mul_of_nonneg_left ((cut_le h1 Ω).trans h2) (sq_nonneg _)
        _ = edge ^ (2 * (m + 1)) := by ring

/-- **Every wall, every pair of sites, every length:** `|A^Ω_n(x, z)| ≤ ρⁿ`. -/
theorem ampIn_le_edge (Ω : Pos → Prop) (n : ℕ) (x z : Pos) :
    |(ampIn Ω n x z : ℝ)| ≤ edge ^ n := by
  obtain ⟨h1, h2⟩ := ampIn_fin Ω n z
  have h3 := (summ (h1.mulr _)).le_tsum x (fun y _ => mul_self_nonneg (re (fun y => ampIn Ω n y z) y))
  have h4 : (ampIn Ω n x z : ℝ) * ampIn Ω n x z ≤ edge ^ (2 * n) := h3.trans h2
  refine abs_le_of_sq_le_sq ?_ (pow_nonneg edge_pos.le n)
  rw [← pow_mul, mul_comm n 2, sq]; exact h4

/-- **No wall raises the growth rate**: the gain over free space is at most polynomial. -/
theorem cavity_gain_polynomial (Ω : Pos → Prop) (m : ℕ) (x z : Pos) :
    |(ampIn Ω (m + m) x z : ℝ)| ≤ 2 * (2 * m + 1) ^ 4 * |(amp (m + m) 0 0 : ℝ)| := by
  rw [abs_amp]
  refine le_trans ?_ (S_ge m)
  rw [two_mul]; exact ampIn_le_edge Ω (m + m) x z

-- ==========================================
-- 4. A finite cavity: no gain on average
-- ==========================================

/-- Iterates of the step keep finite support. -/
theorem fin_Hpow {f : Pos → ℝ} (h : Fin' f) (k : ℕ) : Fin' ((HR ^ k) f) := by
  induction k with
  | zero => exact h
  | succ k ih => rw [pow_succ', Module.End.mul_apply]; exact fin_H ih

/-- The energy after `k` steps. -/
noncomputable def en (f : Pos → ℝ) (k : ℕ) : ℝ := ip ((HR ^ k) f) ((HR ^ k) f)

/-- **Energies are log-convex in the number of steps.** -/
theorem en_logconvex {f : Pos → ℝ} (h : Fin' f) (k : ℕ) :
    en f (k + 1) ^ 2 ≤ en f k * en f (k + 2) := by
  have h1 : en f (k + 1) = -ip ((HR ^ k) f) ((HR ^ (k + 2)) f) := by
    unfold en
    conv_lhs => rw [show (HR ^ (k + 1)) f = HR ((HR ^ k) f) by rw [pow_succ', Module.End.mul_apply]]
    rw [skew_H (fin_Hpow h k) (fin_H (fin_Hpow h k))]
    rw [show (HR ^ (k + 2)) f = HR (HR ((HR ^ k) f)) by
      rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply]]
  rw [h1, neg_sq]
  exact cs_ip (fin_Hpow h k) (fin_Hpow h (k + 2))

theorem en_nonneg (f : Pos → ℝ) (k : ℕ) : 0 ≤ en f k := ip_self_nonneg _

/-- Jensen for the walk: a unit function whose first step has energy `a` has energy at least `aᵐ`
    after `m` steps. -/
theorem en_pow_le {f : Pos → ℝ} (h : Fin' f) (h0 : en f 0 = 1) (m : ℕ) : en f 1 ^ m ≤ en f m := by
  have key : ∀ k, en f k * en f 1 ≤ en f (k + 1) := by
    intro k
    induction k with
    | zero => rw [h0, one_mul]
    | succ k ih =>
        have hl := en_logconvex h k
        rcases (en_nonneg f k).eq_or_lt with h' | h'
        · rw [← h', zero_mul] at hl
          have : en f (k + 1) = 0 := by nlinarith [en_nonneg f (k + 1)]
          rw [this, zero_mul]; exact en_nonneg _ _
        · refine le_of_mul_le_mul_left ?_ h'
          nlinarith [mul_le_mul_of_nonneg_left ih (en_nonneg f (k + 1))]
  induction m with
  | zero => rw [pow_zero, h0]
  | succ m ih =>
      rw [pow_succ]
      exact (mul_le_mul_of_nonneg_right ih (en_nonneg f 1)).trans (key m)

section Average

variable (s : Finset Pos)

/-- Functions on the finite cavity `s`. -/
abbrev Cav := EuclideanSpace ℝ s

open Classical in
/-- Extend by zero. -/
noncomputable def ext : Cav s →ₗ[ℝ] (Pos → ℝ) where
  toFun v x := if h : x ∈ s then v ⟨x, h⟩ else 0
  map_add' v w := by funext x; by_cases h : x ∈ s <;> simp [h]
  map_smul' c v := by funext x; by_cases h : x ∈ s <;> simp [h]

/-- Restrict to the cavity. -/
noncomputable def res : (Pos → ℝ) →ₗ[ℝ] Cav s where
  toFun f := WithLp.toLp 2 fun x => f x
  map_add' f g := rfl
  map_smul' c f := rfl

theorem ext_mem (v : Cav s) (x : s) : ext s v x = v x := by
  show (if h : (x : Pos) ∈ s then v ⟨x, h⟩ else 0) = _; rw [dite_eq_left x.2]

theorem ext_not (v : Cav s) {x : Pos} (h : x ∉ s) : ext s v x = 0 := by
  show (if h : (x : Pos) ∈ s then v ⟨x, h⟩ else 0) = _; rw [dite_eq_right h]

theorem fin_ext (v : Cav s) : Fin' (ext s v) :=
  s.finite_toSet.subset (fun x hx => by_contra fun h => hx (ext_not s v h))

theorem inner_res (v : Cav s) (f : Pos → ℝ) : inner ℝ v (res s f) = ip (ext s v) f := by
  unfold ip
  rw [tsum_eq_sum (s := s) (fun x hx => by rw [ext_not s v hx, zero_mul]), PiLp.inner_apply,
    ← Finset.sum_coe_sort s]
  refine Finset.sum_congr rfl (fun x _ => ?_)
  rw [ext_mem]
  show inner ℝ (v x) (f x) = _
  rw [real_inner_comm]; rfl

theorem res_ext (v : Cav s) : res s (ext s v) = v := by
  ext x; exact ext_mem s v x

/-- One step of the walk inside the cavity. -/
noncomputable def T : Module.End ℝ (Cav s) := res s ∘ₗ HR ∘ₗ ext s

theorem T_apply (v : Cav s) : T s v = res s (HR (ext s v)) := rfl

theorem inner_T (v w : Cav s) : inner ℝ v (T s w) = -inner ℝ (T s v) w := by
  rw [T_apply, inner_res, real_inner_comm, T_apply, inner_res, ip_comm (ext s w), skew_H (fin_ext s v) (fin_ext s w), neg_neg]

theorem inner_Tpow (k : ℕ) : ∀ v w : Cav s,
    inner ℝ v ((T s ^ k) w) = (-1) ^ k * inner ℝ ((T s ^ k) v) w := by
  induction k with
  | zero => intro v w; simp
  | succ k ih =>
      intro v w
      rw [pow_succ', Module.End.mul_apply, inner_T, ih, ← Module.End.mul_apply, ← pow_succ,
        ← pow_succ', pow_succ (-1 : ℝ)]
      ring

open Classical in
/-- The unit function at one site. -/
noncomputable def unit' (z : s) : Cav s := EuclideanSpace.single z 1

/-- The cavity walk is the walled signed census. -/
theorem T_ampIn (m : ℕ) (z : s) :
    ext s ((T s ^ m) (unit' s z)) = cut (· ∈ s) (re fun y => ampIn (· ∈ s) m y z) := by
  classical
  induction m with
  | zero =>
      funext x
      by_cases h : x ∈ s
      · have := ext_mem s (unit' s z) ⟨x, h⟩
        simp only [pow_zero, Module.End.one_apply] at *
        rw [this]
        simp only [cut, h, ite_true, re, ampIn_zero, unit', PiLp.single_apply]
        by_cases h2 : x = (z : Pos)
        · subst h2; simp
        · have : (⟨x, h⟩ : s) ≠ z := fun h3 => h2 (congrArg Subtype.val h3)
          simp [h2, this]
      · rw [ext_not s _ h]; simp [cut, h]
  | succ m ih =>
      rw [pow_succ', Module.End.mul_apply, T_apply, ih, ampIn_step]
      funext x
      by_cases h : x ∈ s
      · rw [show x = ((⟨x, h⟩ : s) : Pos) from rfl, ext_mem]
        simp only [cut, h, ite_true]; rfl
      · rw [ext_not s _ h]; simp [cut, h]

theorem inner_unit (z : s) (v : Cav s) : inner ℝ (unit' s z) v = v z := by
  classical
  unfold unit'; rw [EuclideanSpace.inner_single_left]; simp

theorem T_diag (m : ℕ) (z : s) :
    inner ℝ (unit' s z) ((T s ^ m) (unit' s z)) = (ampIn (· ∈ s) m z z : ℝ) := by
  rw [inner_unit, ← ext_mem, T_ampIn]
  simp [cut, re]

/-- **Inside a cavity every site's signed return has the free sign** `(−1)^m`. -/
theorem cavity_return_sign (m : ℕ) (z : s) :
    0 ≤ (-1 : ℝ) ^ m * (ampIn (· ∈ s) (m + m) z z : ℝ) := by
  rw [← T_diag, pow_add, Module.End.mul_apply, inner_Tpow, ← mul_assoc, ← mul_pow]
  norm_num

theorem trace_unit (L : Module.End ℝ (Cav s)) :
    LinearMap.trace ℝ _ L = ∑ z, inner ℝ (unit' s z) (L (unit' s z)) := by
  classical
  rw [LinearMap.trace_eq_sum_inner L (EuclideanSpace.basisFun s ℝ)]
  refine Finset.sum_congr rfl (fun z _ => ?_)
  rw [EuclideanSpace.basisFun_apply]; rfl

/-- Free amplitudes are powers of the free step. -/
theorem HR_amp (m : ℕ) (z : Pos) :
    (HR ^ m) (re fun y => amp 0 y z) = re fun y => amp m y z := by
  induction m with
  | zero => rfl
  | succ m ih =>
      rw [pow_succ', Module.End.mul_apply, ih]
      have : (fun y => amp (m + 1) y z) = (D .I + (D .X + D .Y + D .Z)) (fun y => amp m y z) :=
        funext fun x => amp_succ m x z
      rw [this]
      have a : ∀ p q : Pos → ℤ, re (p + q) = re p + re q := fun p q => by
        funext x; simp [re]
      simp only [LinearMap.add_apply, a, re_D, HR]

theorem ext_unit (z : s) : ext s (unit' s z) = re fun y => amp 0 y z := by
  have h := T_ampIn s 0 z
  rw [pow_zero, Module.End.one_apply] at h
  rw [h]; funext x
  have e : amp 0 x z = ampIn (· ∈ s) 0 x z := by
    rw [ampIn_zero, amp_eq_sum]; unfold paths
    have : words Twist 0 = {[]} := by ext u; simp [mem_words, List.length_eq_zero_iff]
    rw [this, Finset.sum_singleton]; rfl
  simp only [cut, re, e, ampIn_zero]
  by_cases hx : x ∈ s
  · simp [hx]
  · have : x ≠ z := fun h' => hx (h' ▸ z.2)
    simp [hx, this]

/-- The free walk seen from the cavity, `m` steps out and `m` back. -/
noncomputable def K (m : ℕ) : Module.End ℝ (Cav s) := ((-1 : ℝ) ^ m) • (res s ∘ₗ (HR ^ (m + m)) ∘ₗ ext s)

theorem ip_smul (f g : Pos → ℝ) (c : ℝ) : ip f (c • g) = c * ip f g := by
  unfold ip; rw [← tsum_mul_left]
  exact tsum_congr (fun x => by rw [Pi.smul_apply, smul_eq_mul]; ring)

theorem ip_Hpow {f : Pos → ℝ} (hf : Fin' f) (m : ℕ) : ∀ {g : Pos → ℝ}, Fin' g →
    ip f ((HR ^ m) g) = (-1) ^ m * ip ((HR ^ m) f) g := by
  induction m with
  | zero => intro g _; simp
  | succ m ih =>
      intro g hg
      rw [pow_succ, Module.End.mul_apply, ih (fin_H hg), ← neg_neg (ip _ (HR g)),
        ← skew_H (fin_Hpow hf m) hg, ← Module.End.mul_apply, ← pow_succ']
      rw [pow_succ (-1 : ℝ), pow_succ HR]; ring

theorem inner_K (m : ℕ) (v : Cav s) : inner ℝ v (K s m v) = en (ext s v) m := by
  show inner ℝ v (((-1 : ℝ) ^ m) • res s ((HR ^ (m + m)) (ext s v))) = _
  rw [inner_smul_right, inner_res, pow_add, Module.End.mul_apply,
    ip_Hpow (fin_ext s v) m (fin_Hpow (fin_ext s v) m), ← mul_assoc, ← mul_pow]
  norm_num [en]

theorem trace_K (m : ℕ) : LinearMap.trace ℝ _ (K s m) = s.card * |(amp (m + m) 0 0 : ℝ)| := by
  rw [trace_unit]
  have h : ∀ z : s, inner ℝ (unit' s z) (K s m (unit' s z)) = |(amp (m + m) 0 0 : ℝ)| := by
    intro z
    have h1 : inner ℝ (unit' s z) (K s m (unit' s z)) = (-1 : ℝ) ^ m * (amp (m + m) 0 0 : ℝ) := by
      rw [inner_unit]
      show (-1 : ℝ) ^ m * (HR ^ (m + m)) (ext s (unit' s z)) z = _
      rw [ext_unit, HR_amp]
      show _ * ((amp (m + m) z z : ℤ) : ℝ) = _
      rw [amp_closed_translate]
    have h2 : 0 ≤ inner ℝ (unit' s z) (K s m (unit' s z)) := by rw [inner_K]; exact en_nonneg _ _
    rw [h1] at h2 ⊢
    rw [← abs_of_nonneg h2, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
  rw [Finset.sum_congr rfl (fun z _ => h z)]; simp

/-- `−T²`, a symmetric operator. -/
noncomputable def N : Module.End ℝ (Cav s) := -(T s * T s)

theorem N_symm : (N s).IsSymmetric := by
  intro v w
  show inner ℝ (-(T s (T s v))) w = inner ℝ v (-(T s (T s w)))
  rw [inner_neg_left, inner_neg_right, inner_T, inner_T, neg_neg]

theorem N_pow (m : ℕ) : N s ^ m = ((-1 : ℝ) ^ m) • T s ^ (m + m) := by
  unfold N
  rw [neg_pow, ← sq, ← pow_mul, two_mul]
  ext1 v
  rcases Nat.even_or_odd m with h | h <;> simp [h.neg_one_pow]

/-- Every unit eigenvector pays at least as much in free space as in the cavity. -/
theorem eigen_le {v : Cav s} (hv : inner ℝ v v = (1 : ℝ)) {c : ℝ} (h : N s v = c • v) (m : ℕ) :
    inner ℝ v ((N s ^ m) v) ≤ inner ℝ v (K s m v) := by
  have hc : c = inner ℝ (T s v) (T s v) := by
    have h1 : inner ℝ v (N s v) = c := by rw [h, inner_smul_right, hv, mul_one]
    rw [← h1]
    show inner ℝ v (-(T s (T s v))) = _
    rw [inner_neg_right, inner_T, neg_neg]
  have h0 : 0 ≤ c := hc ▸ real_inner_self_nonneg
  have hp : (N s ^ m) v = c ^ m • v := by
    induction m with
    | zero => simp
    | succ m ih => rw [pow_succ', Module.End.mul_apply, ih, map_smul, h, smul_smul, ← pow_succ]
  have hle : c ≤ en (ext s v) 1 := by
    rw [hc]
    have e : inner ℝ (T s v) (T s v) = ip (ext s (T s v)) (ext s (T s v)) := by
      conv_lhs => rw [← res_ext s (T s v)]
      rw [res_ext, ← inner_res, res_ext]
    have e2 : ext s (T s v) = cut (· ∈ s) (HR (ext s v)) := by
      funext x
      by_cases hx : x ∈ s
      · rw [show x = ((⟨x, hx⟩ : s) : Pos) from rfl, ext_mem]; simp only [cut, hx, ite_true]; rfl
      · rw [ext_not s _ hx]; simp [cut, hx]
    rw [e, e2]
    have := cut_le (fin_H (fin_ext s v)) (· ∈ s)
    simpa [en] using this
  have hu : en (ext s v) 0 = 1 := by
    rw [← hv]; conv_rhs => rw [← res_ext s v]
    rw [res_ext, ← inner_K]
    simp [K, res_ext]
  rw [hp, inner_smul_right, hv, mul_one, inner_K]
  exact (pow_le_pow_left₀ h0 hle m).trans (en_pow_le (fin_ext s v) hu m)

/-- **No finite cavity gains on average**: summed over its sites, the signed returns are at most
    what the same number of sites have in free space. -/
theorem cavity_average_le_free (m : ℕ) :
    ∑ z ∈ s, |(ampIn (· ∈ s) (m + m) z z : ℝ)| ≤ s.card * |(amp (m + m) 0 0 : ℝ)| := by
  have h1 : ∑ z ∈ s, |(ampIn (· ∈ s) (m + m) z z : ℝ)| = LinearMap.trace ℝ _ (N s ^ m) := by
    rw [trace_unit, ← Finset.sum_coe_sort s]
    refine Finset.sum_congr rfl (fun z _ => ?_)
    rw [N_pow, LinearMap.smul_apply, inner_smul_right, T_diag, ← abs_of_nonneg
      (cavity_return_sign s m z), abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
  rw [h1, ← trace_K]
  let b := (N_symm s).eigenvectorBasis rfl
  rw [LinearMap.trace_eq_sum_inner _ b, LinearMap.trace_eq_sum_inner _ b]
  refine Finset.sum_le_sum (fun i _ => ?_)
  refine eigen_le s ?_ ((N_symm s).apply_eigenvectorBasis rfl i) m
  rw [real_inner_self_eq_norm_sq, b.norm_eq_one]; norm_num

end Average

end QLF.CavityBound
