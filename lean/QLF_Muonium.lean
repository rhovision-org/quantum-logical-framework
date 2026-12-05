import QLF_ColourClosure
import QLF_QuarkStructure

set_option linter.unusedVariables false

/-!
# QLF_Muonium — the pure-leptonic control at every logical density

Muonium (`μ⁺e⁻`) is the **charged light-proton benchmark**: it has a hydrogen-like
electromagnetic/atomic interface but no three-axis colour junction. It is a colour-singlet
joint closure with `B = 0`; it therefore cannot support the Borromean/partonic unfolding of
[`QLF_EffectiveHadron`](QLF_EffectiveHadron.lean) and remains simple at every density `ρ`.

The word used here is the **colour projection** of muonium's lepton pair
(`^<v>^>v<`), using the four `x/y` spin directions. The `/\\` depth pair in the full
depth-progression word is a fold-depth label, not a colour junction; the colour projection is
what the singlet/Borromean test needs.

The reduced-mass sandwich is exact rational arithmetic:

  `995/1000 < μ_Mu/μ_H < 996/1000`.

The two dimensionless inputs (`m_μ/m_e`, `m_p/m_e`) are external rational anchors; the
theorem makes no empirical DIS claim and imports no fitted hadronic parameter. No new axioms.

See [`Particles.md`](../Particles.md), [`Quarks.md`](../Quarks.md) §4b,
[`Beta_Decay_Neutrino_Nature.md`](../Beta_Decay_Neutrino_Nature.md) §2a, and
[#377](https://github.com/rhovision-org/quantum-logical-framework/issues/377).
-/

namespace QLF.Muonium

open QLF QLF.BaryonWinding QLF.ColourClosure

/-- A representative colour projection of the muonium lepton pair `μ⁺e⁻`: four `x/y`
    half-spin pairs, no colour (`z`) junction. This is a closure word, not a hadron word. -/
def muonium_word : List Twist :=
  [Twist.up, Twist.left, Twist.down, Twist.right,
   Twist.up, Twist.right, Twist.down, Twist.left]

/-- The word used by the Borromean test is closed. -/
theorem muonium_word_zfa : countBalanced muonium_word := by
  decide

/-- Muonium is a colour singlet. -/
theorem muonium_colour_singlet : colourTotal muonium_word = 0 :=
  closure_is_colour_singlet muonium_word_zfa

/-- No baryon winding, hence no Borromean three-axis carrier. -/
theorem muonium_word_baryon_zero : baryonNumber muonium_word = 0 := by
  decide

/-- The Borromean test used by the hadron branch: a non-zero three-axis winding. -/
def IsBorromeanThreeAxis (w : List Twist) : Prop :=
  baryonNumber w ≠ 0

/-- **Muonium is not Borromean.** Its colour projection has no three-axis winding, so it
    cannot supply the hadronic unfolding channel. -/
theorem muonium_not_borromean : ¬ IsBorromeanThreeAxis muonium_word := by
  unfold IsBorromeanThreeAxis
  rw [muonium_word_baryon_zero]
  decide

/-- The combinatorial unfolding gate: a word supports the Borromean channel exactly when it
    carries non-zero three-axis winding. -/
def SupportsBorromeanUnfolding (w : List Twist) : Prop :=
  IsBorromeanThreeAxis w

/-- **Muonium remains simple at every density.** No Borromean channel exists for its lepton
    colour projection. -/
theorem muonium_no_partonic_unfolding :
    ¬ SupportsBorromeanUnfolding muonium_word := by
  unfold SupportsBorromeanUnfolding
  exact muonium_not_borromean

/-- The muonium control is a closed colour singlet with no baryon winding. -/
theorem muonium_is_leptonic_control :
    countBalanced muonium_word ∧
    colourTotal muonium_word = 0 ∧
    baryonNumber muonium_word = 0 :=
  ⟨muonium_word_zfa, muonium_colour_singlet, muonium_word_baryon_zero⟩

/-- Dimensionless `m_μ/m_e` rational anchor (PDG `206.768283`). -/
def muon_electron_ratio : ℚ := 206768283 / 1000000

/-- Dimensionless `m_p/m_e` rational anchor (PDG `1836.152`). -/
def proton_electron_ratio : ℚ := 1836152 / 1000

/-- The reduced-mass ratio `μ_Mu/μ_H` from the two heavy/light ratios. -/
def reduced_mass_ratio (heavy_light hydrogen_heavy_light : ℚ) : ℚ :=
  (heavy_light / (1 + heavy_light)) / (hydrogen_heavy_light / (1 + hydrogen_heavy_light))

/-- Muonium/hydrogen reduced-mass ratio. -/
def muonium_reduced_mass_ratio : ℚ :=
  reduced_mass_ratio muon_electron_ratio proton_electron_ratio

/-- **Exact rational sandwich for the muonium/hydrogen reduced-mass ratio.** The measured
    anchors give `μ_Mu/μ_H ≈ 0.9952`; this is the PR B rational bound, not a floating-point
    approximation. -/
theorem muonium_reduced_mass_bounds :
    (995 / 1000 : ℚ) < muonium_reduced_mass_ratio ∧
    muonium_reduced_mass_ratio < (996 / 1000 : ℚ) := by
  unfold muonium_reduced_mass_ratio reduced_mass_ratio
    muon_electron_ratio proton_electron_ratio
  norm_num

/-- The lepton control and the reduced-mass sandwich together. -/
theorem muonium_control_summary :
    countBalanced muonium_word ∧
    colourTotal muonium_word = 0 ∧
    ¬ IsBorromeanThreeAxis muonium_word ∧
    (995 / 1000 : ℚ) < muonium_reduced_mass_ratio ∧
    muonium_reduced_mass_ratio < (996 / 1000 : ℚ) :=
  ⟨muonium_word_zfa, muonium_colour_singlet, muonium_not_borromean,
    muonium_reduced_mass_bounds.1, muonium_reduced_mass_bounds.2⟩

end QLF.Muonium
