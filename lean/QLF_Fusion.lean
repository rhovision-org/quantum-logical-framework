import QLF_Spin

set_option linter.unusedVariables false

/-!
# QLF_Fusion — what the fusion keystone does and does not prove

The first fusion step in every hydrogen-burning star forms a deuteron from two protons, so one
proton must change flavour (`u→d`) by the weak interaction: `p + p → ²H + e⁺ + ν_e` (β⁺), or, in
the pep branch, `p + e⁻ + p → ²H + ν_e` (electron capture). The necessity is weak **flavour
conversion**, not β⁺ emission as such.

This module packages two already-verified facts and states their reach exactly:

* **`diproton_pauli_blocked`.** `fermi_antisym p p = 0` (`pauli_exclusion`,
  [`PauliExclusion`](PauliExclusion.lean)): the commutator of a closure with itself vanishes, so a
  pair occupying the **same complete state** has no antisymmetric combination. It does **not** say
  two protons have no joint antisymmetric state. They do: in an `s` wave the pp pair must be a spin
  singlet (`¹S₀`, isospin `T = 1`), which is antisymmetric and physically established. What Pauli
  forbids two protons is the deuteron's channel (`³S₁`, `T = 0`), which needs one proton and one
  neutron. That the `¹S₀` channel does not bind is a fact about the nuclear force, not about Pauli:
  the `np` pair in `¹S₀` is unbound too.
* **`deuteron_channel_closes`.** A product of two Hermitian twist pairs folds to `+I`
  (`QLF.Spin.opposite_spin_singlet_closes`). It holds for **every** `s, t`, including `s = t`
  (`deuteron_channel_closes_identical`), so it is not a witness of distinguishability.

So `pp_join_requires_distinguishability` is the conjunction of these two facts. The physics
statement it is named for, that a bound NN pair needs the `T = 0` channel and two protons can
reach it only by weak flavour conversion, is a reading that rests on the measured spin dependence
of the nuclear force, not a consequence of the conjunction. The **rate** (`G_F`) is open
(`fusion_weak_rate_in_progress`). See [`Fusion.md`](../Fusion.md) §3a,
[`Beta_Decay_Neutrino_Nature.md`](../Beta_Decay_Neutrino_Nature.md). Part of the
[Quantum Logical Framework (QLF)](../README.md).
-/

namespace QLF.Fusion

open QLF QLF.Spin Matrix

/-- **A closure commutes with itself.** `fermi_antisym p p = 0`: a pair in the same complete state
    has no antisymmetric combination. This does not exclude the pp spin singlet, whose two members
    differ in spin. Direct reuse of `pauli_exclusion`. -/
theorem diproton_pauli_blocked (p : RhoProcess) : fermi_antisym p p = 0 :=
  pauli_exclusion p

/-- **Two Hermitian twist pairs fold to the identity.** Holds for any `s, t`, so it is not by itself
    a statement about the `p+n` channel (see `deuteron_channel_closes_identical`). Direct reuse of
    `QLF.Spin.opposite_spin_singlet_closes`. -/
theorem deuteron_channel_closes (s t : Twist) :
    (s.toMatrix * s.conj.toMatrix) * (t.toMatrix * t.conj.toMatrix) = (1 : M) :=
  opposite_spin_singlet_closes s t

/-- **The binding fold does not see identity.** `deuteron_channel_closes` holds with both twist
    pairs equal, so it cannot be what distinguishes `p+n` from `p+p`. -/
theorem deuteron_channel_closes_identical (s : Twist) :
    (s.toMatrix * s.conj.toMatrix) * (s.toMatrix * s.conj.toMatrix) = (1 : M) :=
  opposite_spin_singlet_closes s s

/-- **The conjunction named for the fusion keystone.** `fermi_antisym p p = 0` together with the
    Hermitian-pair fold. The reading it is named for (two protons reach the bound `T = 0` channel
    only by weak flavour conversion, β⁺ or electron capture) rests on the spin dependence of the
    nuclear force, which this conjunction does not encode. Name kept for downstream references. -/
theorem pp_join_requires_distinguishability (p : RhoProcess) (s t : Twist) :
    fermi_antisym p p = 0 ∧
      (s.toMatrix * s.conj.toMatrix) * (t.toMatrix * t.conj.toMatrix) = (1 : M) :=
  ⟨diproton_pauli_blocked p, deuteron_channel_closes s t⟩

/-- **Open:** the weak-conversion rate (`G_F`) that sets how slow the pp chain is, and a derivation
    of the spin dependence that leaves the `¹S₀` NN channel unbound. -/
theorem fusion_weak_rate_in_progress : True := trivial

end QLF.Fusion
