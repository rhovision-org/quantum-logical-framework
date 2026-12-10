import QLF_RogueFocusing
import QLF_LeptonStageB

/-!
# QLF_LeptonCatalyst — the catalytic segment of a lepton loop

[`Chemical_Fusion.md`](../Chemical_Fusion.md) §22 found that the `D + T` entrance zero of the
concatenated §30 nucleon words is lifted by a strand with no quark number that is odd on two
spatial axes, and that the closed electron cycle cannot lift it. This module asks what a muon has to
be to do the job, using the frozen lepton rungs of [`QLF_LeptonStageB`](QLF_LeptonStageB.lean)
(`e = ^<v>`, `μ = ^^<vv>`, `τ = ^^</>vv\`). The census is
[`muon_catalyst_census.py`](../muon_catalyst_census.py), registered in
[`data/muon_catalyst_registration.md`](../data/muon_catalyst_registration.md).

* `unmixes_iff_two_odd` — an addition `d` unmixes an entrance that is odd on all three spatial axes
  iff `d` is odd on at least two of them. This is the parity statement behind §21–§22.
* `nW_disp`, `leptonic_not_three_odd` — a strand with no quark number (`N = 0`) is never odd on all
  three axes, so a leptonic catalyst is odd on exactly two.
* `whole_rung_keeps_dt_zero`, `charged_rung_keeps_dt_zero` — no whole lepton rung, neutral or with
  one charge twist, lifts the zero at any length. A closed loop exchanges no spatial action.
* `cut_balances` — cutting a *neutral* closed loop (`disp = 0`) at any point gives a segment and a
  remainder with opposite boundaries, so it straddles the reaction with the ledger balanced.
  `cut_sum`, `charged_rung_disp` — for a charged rung the two pieces sum to the lepton's own boundary
  `(0, 0, 0, 1)`, so the ledger balances with that charge counted once; `cut_balances` does not apply.
* `catalytic_segment_generation_blind` — every generation's rung contains the same leptonic
  two-twist segment `^<` (half of the electron cycle, a shorter piece of the longer rungs) at the
  start of a rotation, and that segment unmixes the entrance. The channel amplitude is a function of
  the boundary alone, so the three generations give the same amplitude for it. This is
  non-identifiability within the representation, not uniqueness of a physical catalyst; and
  unmixing is not a nonzero-amplitude theorem.
* `neutrino_cuts_keep_dt_zero` — the one-axis neutrino `^v` has no cut that lifts the zero.

That the unmixed channel is nonzero is the exact computation of the census, not a theorem here.
No QLF axioms.
-/

namespace QLF.LeptonCatalyst

open QLF QLF.ClosureChannels QLF.RogueFocusing QLF.LeptonStageB QLF.ChemicalRepresentation

/-- **Unmixing an all-odd entrance needs two odd axes.** -/
theorem unmixes_iff_two_odd (v d : ℤ × ℤ × ℤ × ℤ)
    (h1 : Odd v.1) (h2 : Odd v.2.1) (h3 : Odd v.2.2.1) :
    ¬ Mixed (v + d) ↔
      (Odd d.1 ∧ Odd d.2.1) ∨ (Odd d.1 ∧ Odd d.2.2.1) ∨ (Odd d.2.1 ∧ Odd d.2.2.1) := by
  obtain ⟨a, b, c, g⟩ := v
  obtain ⟨x, y, z, w⟩ := d
  simp only [Mixed, Prod.mk_add_mk] at *
  simp only [Int.odd_add, Int.odd_mul, ← Int.not_odd_iff_even] at *
  tauto

/-- The quark number `N` read through the boundary state (the `x` axis of `disp` is signed
    `left − right`, opposite to `nSign`). -/
theorem nW_disp (m : List Twist) :
    QLF.QuarkSignature.nW m = (disp m).1 - (disp m).2.1 + (disp m).2.2.1 := by
  induction m with
  | nil => simp [QLF.QuarkSignature.nW, disp]
  | cons t m ih =>
    have hn : QLF.QuarkSignature.nW (t :: m) =
        QLF.QuarkSignature.nSign t + QLF.QuarkSignature.nW m := by
      simp [QLF.QuarkSignature.nW]
    rw [hn, ih]
    cases t <;> simp (config := { decide := true }) [disp, QLF.QuarkSignature.nSign, List.count_cons] <;> ring

/-- **A leptonic strand is never odd on all three axes.** -/
theorem leptonic_not_three_odd (m : List Twist) (h : QLF.QuarkSignature.nW m = 0) :
    ¬ (Odd (disp m).1 ∧ Odd (disp m).2.1 ∧ Odd (disp m).2.2.1) := by
  rw [nW_disp] at h
  rintro ⟨⟨a, ha⟩, ⟨b, hb⟩, ⟨c, hc⟩⟩
  omega

theorem dt_disp : disp (deuteronW ++ tritonW) = (5, -5, 5, 8) := dt_entrance_disp

/-- **No whole neutral rung lifts the `D + T` zero.** -/
theorem whole_rung_keeps_dt_zero (k : Fin 3) (L : ℕ) :
    chanAmp (disp (deuteronW ++ tritonW ++ rung k)) L = 0 := by
  apply mixed_channel_zero
  have : disp (deuteronW ++ tritonW ++ rung k) = (5, -5, 5, 8) := by
    fin_cases k <;> (unfold rung deuteronW tritonW protonW neutronW; decide)
  rw [this, Mixed, Int.odd_iff]; norm_num

/-- **No whole charged rung lifts it either** (one `+`, as in `electronCharged`). -/
theorem charged_rung_keeps_dt_zero (k : Fin 3) (L : ℕ) :
    chanAmp (disp (deuteronW ++ tritonW ++ (rung k ++ [Twist.plus]))) L = 0 := by
  apply mixed_channel_zero
  have : disp (deuteronW ++ tritonW ++ (rung k ++ [Twist.plus])) = (5, -5, 5, 9) := by
    fin_cases k <;> (unfold rung deuteronW tritonW protonW neutronW; decide)
  rw [this, Mixed, Int.odd_iff]; norm_num

/-- **A neutral loop cut anywhere balances.** The hypothesis is zero total displacement; a charged
    rung does not satisfy it (see `charged_rung_disp`). -/
theorem cut_balances (a c : List Twist) (h : disp (a ++ c) = 0) : disp a = -disp c := by
  rw [disp_append] at h
  exact eq_neg_of_add_eq_zero_left h

/-- **Cut pieces sum to the loop's boundary**, whatever it is. -/
theorem cut_sum (a c : List Twist) : disp a + disp c = disp (a ++ c) := (disp_append a c).symm

/-- **A charged rung carries boundary `(0, 0, 0, 1)`**, so its two cut pieces sum to that charge,
    not to zero. -/
theorem charged_rung_disp (k : Fin 3) : disp (rung k ++ [Twist.plus]) = (0, 0, 0, 1) := by
  fin_cases k <;> (unfold rung; decide)

/-- The leptonic two-twist catalytic segment `^<`. -/
def catSegment : List Twist := [Twist.up, Twist.left]

/-- **The catalytic segment is the same in every generation.** Each rung has `^<` as the first two
    twists of a rotation (half of the electron cycle, a shorter piece of the longer rungs); the
    segment has `N = 0`, and it unmixes the `D + T` entrance. -/
theorem catalytic_segment_generation_blind (k : Fin 3) :
    (∃ r, ((rung k).rotate r).take 2 = catSegment) ∧
      QLF.QuarkSignature.nW catSegment = 0 ∧
      ¬ Mixed (disp (deuteronW ++ tritonW ++ catSegment)) := by
  refine ⟨?_, by decide, ?_⟩
  · fin_cases k
    · exact ⟨0, by decide⟩
    · exact ⟨1, by decide⟩
    · exact ⟨1, by decide⟩
  · have : disp (deuteronW ++ tritonW ++ catSegment) = (6, -4, 5, 8) := by
      unfold deuteronW tritonW protonW neutronW catSegment; decide
    rw [this, Mixed, Int.odd_iff]; norm_num

/-- **The neutrino has no catalytic cut.** Both cuts of `^v` leave the entrance mixed. -/
theorem neutrino_cuts_keep_dt_zero (L : ℕ) :
    chanAmp (disp (deuteronW ++ tritonW ++ [Twist.up])) L = 0 ∧
      chanAmp (disp (deuteronW ++ tritonW ++ [Twist.down])) L = 0 := by
  have h1 : disp (deuteronW ++ tritonW ++ [Twist.up]) = (6, -5, 5, 8) := by
    unfold deuteronW tritonW protonW neutronW; decide
  have h2 : disp (deuteronW ++ tritonW ++ [Twist.down]) = (4, -5, 5, 8) := by
    unfold deuteronW tritonW protonW neutronW; decide
  refine ⟨mixed_channel_zero ?_ L, mixed_channel_zero ?_ L⟩
  · rw [h1, Mixed, Int.odd_iff]; norm_num
  · rw [h2, Mixed, Int.odd_iff]; norm_num

end QLF.LeptonCatalyst
