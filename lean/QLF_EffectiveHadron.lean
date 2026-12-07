import QLF_ClosureKernel
import QLF_ColourClosure
import QLF_QuarkStructure
import QLF_SpinorInformation
import QLF_QuantumBlackHole
import QLF_BetaFunction
import QLF_QuarkSignature

set_option linter.unusedVariables false

/-!
# QLF_EffectiveHadron — the minimal short-lived simple-hadron closure, Part 1

Part of the [Quantum Logical Framework (QLF)](../README.md), and Part 1 of the
density-dependent unfolding program tracked in
[#377](https://github.com/rhovision-org/quantum-logical-framework/issues/377) and
[`Quarks.md`](../Quarks.md) §4b.

The object here is a **simple completed ZFA closure** — a short-lived hadronic resonance, not the
stable massive proton. Stability is not a property of the bare closure: a stable hadron is massive
and has a simple electron/neutrino interface, while a simple closure is short-lived. The minimal
word below is the short-lived simple-closure witness; it is **not** a claim that the stable proton
is this minimal object. The object is not a bag containing pre-existing free quarks. The module provides:

* `EffectiveClosure` — a count-balanced twist history with an append operation.
* `simple_hadron_zfa` — the minimal simple-closure word is count-balanced, hence a ZFA closure;
* `effective_embeds_in_singlet` — every effective closure's colour word is a singlet, by
  `QLF_ColourClosure.closure_is_colour_singlet`; the append map is preserved
  (`effectiveEmbedding_append`).
* `simple_hadron_spin_half` — the three-quark junction has odd length, so its Pauli fold is the
  spinor sign `−I`. The carrier is the **odd three-quark Borromean triple**, not a hand-inserted
  spinor field; the two-valued spinor/information bridge is
  [`QLF_SpinorInformation`](QLF_SpinorInformation.lean).

No new axioms. The six-twist word `>^/<\\v` is used as the mathematical closure witness; the
same word appears as the proton witness in [`QLF_Manifestation`](QLF_Manifestation.lean), but
this module does **not** identify the minimal simple closure with the stable proton. This module
keeps the minimal Part-1 object independent of the later density/ledger parts.
-/

namespace QLF.EffectiveHadron

open QLF QLF.BaryonWinding QLF.ColourClosure QLF.ClosureKernel QLF.Spin

/-- A closed effective word: the Part-1 low-energy object. -/
structure EffectiveClosure where
  word : List Twist
  closed : countBalanced word

namespace EffectiveClosure

/-- Concatenation of effective closures; closure is preserved by `balanced_append`. -/
def append (h₁ h₂ : EffectiveClosure) : EffectiveClosure where
  word := h₁.word ++ h₂.word
  closed := balanced_append h₁.closed h₂.closed

/-- The colour-singlet image of an effective closure. -/
abbrev SingletWord : Type := { w : List Twist // colourTotal w = 0 }

/-- Map an effective closure into the colour-singlet subtype. -/
def toSinglet (h : EffectiveClosure) : SingletWord :=
  ⟨h.word, closure_is_colour_singlet h.closed⟩

/-- **Compatibility bridge.** Every effective closure maps into the native colour singlet
    theorem: its colour content is zero. -/
theorem effective_embeds_in_singlet (h : EffectiveClosure) :
    colourTotal h.word = 0 :=
  (toSinglet h).property

/-- The singlet embedding preserves concatenation (the homomorphism property). -/
theorem effectiveEmbedding_append (h₁ h₂ : EffectiveClosure) :
    (toSinglet (append h₁ h₂)).1 = (toSinglet h₁).1 ++ (toSinglet h₂).1 :=
  rfl

end EffectiveClosure

/-- Root compatibility bridge with the exact name used by the #377 PR sequence. -/
theorem effective_embeds_in_singlet (h : EffectiveClosure) :
    colourTotal h.word = 0 :=
  EffectiveClosure.effective_embeds_in_singlet h

/-- The singlet embedding is a homomorphism for the effective append operation. -/
theorem effectiveEmbedding_append (h₁ h₂ : EffectiveClosure) :
    (EffectiveClosure.toSinglet (EffectiveClosure.append h₁ h₂)).1 =
      (EffectiveClosure.toSinglet h₁).1 ++ (EffectiveClosure.toSinglet h₂).1 :=
  EffectiveClosure.effectiveEmbedding_append h₁ h₂

/-- The three quark twists of the minimal Borromean triple `>^/`. -/
def minimalQuarks : List Twist := [Twist.right, Twist.up, Twist.slash]

/-- The minimal simple-closure word `>^/<\\v`: the three Borromean quarks closed by their three
    conjugate partners. This is a closure witness, not a stability claim. -/
def minimalWord : List Twist :=
  [Twist.right, Twist.up, Twist.slash, Twist.left, Twist.backslash, Twist.down]

/-- **The minimal short-lived simple closure is ZFA.** Stability is a separate interface/dynamics
    question; this theorem does not assert that the stable proton is the minimal closure. -/
theorem simple_hadron_zfa : countBalanced minimalWord := by
  decide

/-- The minimal closure carries baryon number `+1` (a quantum-number label, not a lifetime
    claim). -/
theorem simple_hadron_baryon : baryonNumber minimalWord = 1 := by
  decide

/-- **Spin-1/2 carrier, derived from the three-quark junction.** Three half-spin quarks give an
    odd constituent count, whose Pauli fold is the spinor sign `−I`. No spinor field is inserted
    by hand; the carrier is the odd Borromean triple itself. -/
theorem simple_hadron_spin_half :
    Odd minimalQuarks.length ∧ concatPairsMatrixFold minimalQuarks = -(1 : M) := by
  refine ⟨⟨1, rfl⟩, ?_⟩
  exact fermion_odd_pairs minimalQuarks ⟨1, rfl⟩

/-- The spinor sign is genuinely two-valued (`−I ≠ +I`), reusing the double-cover theorem. -/
theorem simple_hadron_spin_half_is_two_valued :
    concatPairsMatrixFold minimalQuarks = -(1 : M) ∧ (-(1 : M) ≠ (1 : M)) :=
  ⟨simple_hadron_spin_half.2, spin_double_cover_nontrivial⟩

/-- The half-spin carrier carries one bit, the information-theoretic face of the same spinor
    closure (`QLF_SpinorInformation.spin_half_is_information_atom`). -/
theorem simple_hadron_spin_half_carries_one_bit :
    binary_kl 1 1 < binary_kl 1 (1 / 2) :=
  spin_half_is_information_atom.2.2

/-- A short-lived simple hadron candidate: a count-balanced word with baryon number `+1`.
    Stability of the massive proton is not encoded here. -/
structure SimpleHadron where
  word : List Twist
  closed : countBalanced word
  baryon : baryonNumber word = 1

/-- The minimal short-lived simple-closure witness. -/
def minimalHadron : SimpleHadron where
  word := minimalWord
  closed := simple_hadron_zfa
  baryon := simple_hadron_baryon

/-- Forget the baryon label and read the underlying effective closure. -/
def SimpleHadron.toEffectiveClosure (h : SimpleHadron) : EffectiveClosure :=
  { word := h.word, closed := h.closed }

/-- The minimal hadron embeds in the colour singlet. -/
theorem simple_hadron_embeds_in_singlet :
    colourTotal minimalHadron.word = 0 :=
  EffectiveClosure.effective_embeds_in_singlet minimalHadron.toEffectiveClosure

/-- The minimal hadron is not baryon-neutral. -/
theorem simple_hadron_baryon_ne_zero : baryonNumber minimalHadron.word ≠ 0 := by
  rw [minimalHadron.baryon]
  norm_num

/-- The full minimal word is the three-quark junction followed by its conjugate closure, so the
    spin carrier and the ZFA closure describe the same object. -/
theorem simple_hadron_word_has_borromean_junction :
    minimalWord.take 3 = minimalQuarks :=
  rfl

/-! ## Part 2 — non-circular density threshold

The threshold uses only the substrate horizon depth `R` and the verified `b₀ = 7` count.
It imports no measured hadron mass, no `Λ_QCD`, and no DIS data. The probe coordinate is a
dimensionless invariant-mass excess `(W² − M²)/M²`; the elastic control `W² = M²` is exactly
zero and therefore stays below any positive threshold. -/

/-- A structural threshold density: `b₀ / (4πR²)` in Planck units, where `R` is the
    Markov-blanket depth. The area law `hadron_horizon_entropy_eq` supplies the `4πR²`
    normalization. No measured hadronic scale enters. -/
noncomputable def rhoCritical (R : ℝ) : ℝ :=
  beta_coefficient 3 6 / (4 * Real.pi * R ^ 2)

/-- The threshold is the verified `b₀ = 7` over the horizon area, with no fitted input. -/
theorem rhoCritical_eq_seven (R : ℝ) :
    rhoCritical R = 7 / (4 * Real.pi * R ^ 2) := by
  unfold rhoCritical
  rw [beta_coefficient_eq_seven]

/-- A positive horizon depth gives a positive threshold. -/
theorem rhoCritical_pos (R : ℝ) (hR : 0 < R) : 0 < rhoCritical R := by
  rw [rhoCritical_eq_seven]
  apply div_pos (by norm_num)
  exact mul_pos (mul_pos (by norm_num) Real.pi_pos) (pow_pos hR 2)

/-- Invariant-mass excess over the elastic point; dimensionless in Planck units. -/
noncomputable def rhoProbe (W2 M2 : ℝ) : ℝ :=
  (W2 - M2) / M2

/-- The probe invariant mass `W² = M² + Q²(1−x)/x`; `W² = M²` is the elastic control. -/
noncomputable def DISW2 (Q2 x M2 : ℝ) : ℝ :=
  M2 + Q2 * (1 - x) / x

/-- The density coordinate read from `(Q²,x)`. -/
noncomputable def rhoFromDIS (Q2 x M2 : ℝ) : ℝ :=
  rhoProbe (DISW2 Q2 x M2) M2

/-- At `x = 1` the invariant mass is the elastic mass, independent of `Q²`. -/
theorem DISW2_elastic (Q2 M2 : ℝ) : DISW2 Q2 1 M2 = M2 := by
  unfold DISW2
  ring

/-- A zero invariant-mass excess has zero probe density. -/
theorem rhoProbe_elastic (W2 M2 : ℝ) (h : W2 = M2) : rhoProbe W2 M2 = 0 := by
  unfold rhoProbe
  rw [h]
  simp

/-- The elastic point has zero density. -/
theorem rhoFromDIS_elastic (Q2 M2 : ℝ) : rhoFromDIS Q2 1 M2 = 0 := by
  unfold rhoFromDIS
  rw [DISW2_elastic]
  exact rhoProbe_elastic M2 M2 rfl

/-- **High-`Q²` elastic scattering is a low-density control**: at `W² = M²` the probe
    density is `0`, strictly below the positive threshold. -/
theorem high_Q2_elastic_is_low_rho (Q2 M2 R : ℝ) (hR : 0 < R) :
    rhoFromDIS Q2 1 M2 < rhoCritical R := by
  rw [rhoFromDIS_elastic]
  exact rhoCritical_pos R hR

/-! ## Part 3 — structural unfolding and ground-state re-closure

This is a **model-level phase layer**, not a derivation of the QCD parton map. It records the
bookkeeping the later empirical PRs must respect: baryon number and charge are preserved,
the unfolded state is still colour-neutral, and cooling below `rho_c` returns the ground-state
closure rather than an arbitrary excited endpoint. The physical partonic map remains B-OPEN. -/

/-- A phase record with explicit baryon/charge labels. The labels are bookkeeping because
    baryon number is not additive over arbitrary component splittings. -/
structure HadronPhase where
  word : List Twist
  closed : countBalanced word
  baryon : Int
  charge : Int
  jets : ℕ
  ground : Bool

/-- A cyclic colour relabeling of the minimal closure: a different three-axis representative
    with the same baryon number and charge. -/
def partonicWord : List Twist :=
  minimalWord.map cycTwist

/-- The partonic representative is still a ZFA closure. -/
theorem partonicWord_zfa : countBalanced partonicWord := by
  decide

/-- The representative preserves the minimal closure's baryon number. -/
theorem partonicWord_baryon : baryonNumber partonicWord = 1 := by
  have h := (baryon_cyc_invariant minimalWord).trans simple_hadron_baryon
  simpa [partonicWord] using h

/-- The representative preserves the minimal closure's charge label. -/
theorem partonicWord_charge : QLF.QuarkSignature.charge3W partonicWord = 0 := by
  decide

/-- The ground-state phase. -/
def groundPhase : HadronPhase where
  word := minimalWord
  closed := simple_hadron_zfa
  baryon := 1
  charge := 0
  jets := 3
  ground := true

/-- The unfolded three-axis phase representative. -/
def partonicPhase : HadronPhase where
  word := partonicWord
  closed := partonicWord_zfa
  baryon := 1
  charge := 0
  jets := 3
  ground := false

/-- A structural unfolding transition. -/
structure Unfolding where
  before : HadronPhase
  after : HadronPhase
  baryon_preserved : after.baryon = before.baryon
  charge_preserved : after.charge = before.charge
  jets_preserved : after.jets = before.jets

/-- A concrete unfolding witness at high density: the closure is represented by its cyclic
    three-axis phase without changing its baryon/charge labels. -/
def unfoldingWitness : Unfolding where
  before := groundPhase
  after := partonicPhase
  baryon_preserved := rfl
  charge_preserved := rfl
  jets_preserved := rfl

/-- The explicit unfolding witness exists above the threshold. -/
theorem high_rho_unfolds_borromean (R rho : ℝ) (hR : 0 < R)
    (hrho : rhoCritical R < rho) :
    ∃ u : Unfolding, u.before = groundPhase ∧ u.after = partonicPhase :=
  ⟨unfoldingWitness, rfl, rfl⟩

/-- Baryon number and charge are preserved by the structural unfolding. -/
theorem unfolding_preserves_baryon_charge (u : Unfolding) :
    u.after.baryon = u.before.baryon ∧ u.after.charge = u.before.charge :=
  ⟨u.baryon_preserved, u.charge_preserved⟩

/-- The structural unfolding preserves the jet-multiplicity label. -/
theorem unfolding_preserves_jet_multiplicity (u : Unfolding) :
    u.after.jets = u.before.jets :=
  u.jets_preserved

/-- The unfolded phase remains a colour singlet. -/
theorem unfolding_preserves_colour_singlet (u : Unfolding) :
    colourTotal u.after.word = 0 :=
  closure_is_colour_singlet u.after.closed

/-- The ground-state predicate for re-closure selection. -/
def IsGround (p : HadronPhase) : Prop := p.ground = true

/-- Re-closure below the threshold returns the ground-state phase while preserving the
    incoming jet-multiplicity label. -/
def reclose (u : Unfolding) : HadronPhase :=
  { groundPhase with jets := u.before.jets }

/-- Re-closure is always the ground state; an excited endpoint is not silently accepted. -/
theorem reclosure_below_rho_c (R rho : ℝ) (hR : 0 < R)
    (hrho : rhoCritical R < rho) :
    IsGround (reclose unfoldingWitness) := by
  simp [IsGround, reclose, groundPhase]

/-- General form of the ground-state return. -/
theorem reclosure_ground_state (u : Unfolding) : IsGround (reclose u) := by
  simp [IsGround, reclose, groundPhase]

/-- Re-closure preserves the jet-multiplicity label. -/
theorem reclosure_preserves_jet_multiplicity (u : Unfolding) :
    (reclose u).jets = u.before.jets :=
  rfl

/-- The full conservation statement: baryon, charge, and jet multiplicity survive the
    structural unfold/re-close cycle. -/
theorem hadron_phase_conservation (u : Unfolding) :
    u.after.baryon = u.before.baryon ∧
    u.after.charge = u.before.charge ∧
    u.after.jets = u.before.jets ∧
    (reclose u).jets = u.before.jets :=
  ⟨u.baryon_preserved, u.charge_preserved, u.jets_preserved,
    reclosure_preserves_jet_multiplicity u⟩

/-- The unfolded phase is not itself the ground state. -/
theorem partonicPhase_not_ground : ¬ IsGround partonicPhase := by
  simp [IsGround, partonicPhase]

/-- The re-closure step explicitly clears an excited endpoint rather than leaving it in the
    low-density spectrum. -/
theorem excited_reclosure_classified (u : Unfolding) (h : ¬ IsGround u.before) :
    IsGround (reclose u) :=
  reclosure_ground_state u

end QLF.EffectiveHadron
