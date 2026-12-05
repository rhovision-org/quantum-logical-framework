import QLF_ClosureKernel
import QLF_ColourClosure
import QLF_QuarkStructure
import QLF_SpinorInformation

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

end QLF.EffectiveHadron
