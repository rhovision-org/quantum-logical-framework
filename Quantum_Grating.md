# Quantum Grating: can a periodic environment organize a nuclear closure?

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

**Status.** The algebraic gates QG0, QG1, QG2 and the scale gate QG2.5 are theorems in
[`lean/QLF_QuantumGrating.lean`](lean/QLF_QuantumGrating.lean), no axioms. QG4 is CH2 of
[`Chemical_Fusion.md`](Chemical_Fusion.md), already proved. **The scale gate decides against the
proposal as posed:** a grating can lift a nuclear interference zero only through its variation across
the nuclear channel's own sites, and that lift is bounded by `2πℓ/λ` times the channel's total
amplitude, which is `10⁻⁴` for a crystal lattice and `10⁻⁷` for an optical standing wave
(§3). QG3 and QG5 are therefore expected null at any accessible precision (§5). No nuclear rate or
energy claim is made.

## 1. The question

A **quantum grating** is a periodic constraint on joint closure histories that changes which ways a
nuclear closure can complete by organizing their relative phase, not by raising temperature or
logical density. The proposal (Jim, 2026-12-09, from a Grok draft; [issue #394](https://github.com/rhovision-org/quantum-logical-framework/issues/394)) reads it as cooperative synthesis
([`Cooperative_Intelligence.md`](Cooperative_Intelligence.md)) applied to a nucleus and its
environment, and asks it to answer [issue #11](https://github.com/rhovision-org/quantum-logical-framework/issues/11)
with an orientation-dependent observable and [#376](https://github.com/rhovision-org/quantum-logical-framework/issues/376)
with accessibility by organization.

It is a special case of the chemical-coupling ladder CH0–CH8
([`Chemical_Fusion.md`](Chemical_Fusion.md)), whose kill conditions it inherits, and of the fusion
gates CF0–CF7 ([`Fusion.md`](Fusion.md) §3d). CF7 already names an environment-dependent observable at
fixed energy; QG5 is a variant of it.

**Physical precedents, credited** (motivation only; none is evidence for QLF):

- Quasi-phase matching: periodic reversal of the nonlinear coefficient stops successive
  contributions from cancelling (Armstrong, Bloembergen, Ducuing and Pershan, *Phys. Rev.* 127, 1918
  (1962)).
- Kapitza–Dirac scattering: a standing light wave diffracts matter waves.
- Coherent control: interference between alternative reaction paths changes branching at fixed
  energy (Brumer and Shapiro).
- The long-wavelength (multipole) approximation: a field of wavenumber `k` acting on a system of size
  `R` couples beyond its uniform part only at order `kR`. §3 is the closure-algebra form of this.

## 2. What was already proved

| Result | Theorem | Consequence for a grating |
|---|---|---|
| CH1 | `uniform_dressing_preserves_zero` | A dressing that is the same on every history of a channel lifts nothing |
| CH2 | `preserves_all_zeros_iff_uniform`, `preserves_protected_zeros_iff_invariant` | A zero protected by a symmetry is lifted only by breaking it |
| CH4 | `joint_closure_iff_exchange`, `interleaving_lifts_order_zero`, `commuting_interleaving_preserves_zero` | The coupling is exchange of signed action; only interleaved anticommuting twists change a cancellation |
| §8 census | [`data/chemical_closure_census.json`](data/chemical_closure_census.json) | Every cancelled order channel found is **open**; closed channels showed none to lift through length 6 |
| CH6 | `colour_blind_iff_gauge`, `perfect_focus_iff_gauge`, `gauge_length_reweighting` | Colour-blind chemistry is gauge-only; it focuses perfectly and reweights only by history length |
| CC2/CC6 | `parity_resolves_iff` ([`QLF_CooperativeClosure`](lean/QLF_CooperativeClosure.lean)) | Some joint closures need every participant |

## 3. The gates, and what is now proved

| Gate | Result | Status |
|---|---|---|
| QG0 | A grating is a dressing `g : ℤ → R` of period `L`, read at each history's site. It commutes with translation by `L` (`grating_shift_invariant`) | **Proved** (definition and shift invariance). The draft also asked that `G` anticommute with the nuclear word's order-channel phase; that condition is not well defined for a scalar dressing and is dropped |
| QG1 | **Discrete quasi-phase matching.** For a grating and a channel sign pattern of the same period, the sum over `N` periods is `N` times the one-period overlap (`quasi_phase_matching`). Zero overlap stays zero for every `N` (`unmatched_stays_zero`); the alternating channel cancels bare (`alternating_bare_cancels`) and grows as `2N` when matched (`alternating_matched_grows`) | **Proved** |
| QG2 | A grating word of `N` cells carries `N` times the cell's signed action (`act_gratingWord`), and a joint history closes iff the grating supplies the opposite action (`grating_exchange`) | **Proved** |
| QG2.5 | **Scale localization** (below) | **Proved; decides against the proposal for lattice, phonon and optical gratings** |
| QG3 | Environmental coherence changes nuclear amplitudes independently of temperature | Bounded by QG2.5; open only for environments structured on the nuclear scale |
| QG4 | Interference cancellation versus symmetry prohibition | **Proved** as CH2. Added here: a cancellation between histories whose sites differ by whole periods is never lifted (`translation_protected_zero_survives`) |
| QG5 | An orientation-dependent observable beyond conventional physics | Expected null (§5); does not answer #11 |

### QG2.5, scale localization

Three theorems settle it.

1. **Only the variation across the channel counts.** A grating lifts some zero of a channel iff it
   takes two different values on that channel's own sites (`grating_lifts_some_zero_iff`). Its
   values anywhere else do nothing.
2. **The lift is bounded by that variation.** If a channel cancels bare and the dressing stays within
   `δ` of one value on all its histories, the dressed amplitude is at most `δ · Σ|A_i|`
   (`lift_le_oscillation`). If the grating changes by at most `K` per unit distance and the
   channel's sites lie within `ℓ` of one point, the bound is `K·ℓ·Σ|A_i|`
   (`lipschitz_window_lift`).
3. **Whole-period pairs are protected.** If the histories pair off with sites a whole number of
   periods apart and opposite amplitudes, the grating keeps the zero
   (`translation_protected_zero_survives`). Periodicity itself is a symmetry the grating preserves.

The theorems are scale-free: only the ratio of the channel's extent to the grating's wavelength
enters. A grating of unit modulation depth and wavelength `λ` has `K ≤ 2π/λ`. With a nuclear channel
extent `ℓ = 10 fm` (generous: the deuteron radius is about 2 fm), the largest fraction of the
channel's amplitude that any such grating can lift is:

| Grating | `λ` | Amplitude bound `2πℓ/λ` | Rate scale `(2πℓ/λ)²` |
|---|---|---|---|
| X-ray standing wave | 1 Å | `6 × 10⁻⁴` | `4 × 10⁻⁷` |
| Pd lattice | 3.89 Å | `1.6 × 10⁻⁴` | `3 × 10⁻⁸` |
| Shortest lattice phonon | 7.8 Å | `8 × 10⁻⁵` | `7 × 10⁻⁹` |
| Optical standing wave | 1 μm | `6 × 10⁻⁸` | `4 × 10⁻¹⁵` |
| Muonic `ddμ` molecule (comparison) | ~500 fm | `0.13` | `0.016` |

A real modulation is weaker than unit depth, so these are upper bounds. Standing-wave nodes,
Bragg momentum transfer and defect pinning do not escape the bound: each varies on the scale of its
wavelength or of an atomic core, both `≫ 1 fm`. An environment lifts a nuclear zero appreciably only
if it is structured on the nuclear scale, which in momentum is `ħ/ℓ ≈ 20–100 MeV/c`; a lattice supplies
`ħG ≈ 3 keV/c`.

**Reading, labelled.** The last row is the one environment known to catalyse fusion, muon-catalysed
fusion, and it is the one the bound leaves unsuppressed. That agreement is retrospective and is
already the conventional explanation (the muon shrinks the molecule by `m_μ/m_e ≈ 207`), so it
supports the bound's ranking of environments, not a new mechanism.

### QG2 in the twist algebra: organization without input opens nothing

The draft asked for a grating that "does not inject free action but reweights". Two theorems say
what that means for reachability.

- **A closed cell supplies nothing.** If the grating's unit cell is count-balanced, a joint history
  of a nuclear word with the grating closes iff the nuclear word already closes on its own
  (`balanced_grating_completes_only_closed`). A grating that injects no signed action can make no
  open nuclear history reachable.
- **An open cell is a tuned source.** If the cell carries net action, it completes a given nuclear
  word at most at one number of periods (`grating_completes_at_most_one_length`). It is then a
  resonance condition that supplies action, not organization without input.

So the only thing a non-injecting grating can do is reweight channels that already close, and §8 of
[`Chemical_Fusion.md`](Chemical_Fusion.md) found no order cancellation among closed channels to
reweight through length 6. What remains is CH6's length reweighting (`gauge_length_reweighting`),
which lifts only cancellations between histories of different lengths and is colour-blind.

## 4. The Coherent Organization Principle (C44), a reading

*When `N` contributions are phase-matched by a periodic constraint, their amplitude grows as `N`
(`quasi_phase_matching`), so the rate grows as `N²` against `N` for unmatched contributions, without
added action.* QG1 proves the amplitude part in the closure algebra. The `N²` rate is superradiance-like
coherent scaling, known since Dicke (1954).

**Domain and known exceptions.** Proved exceptions: a grating acts on a channel only through its
variation across the channel, bounded by `2πℓ/λ` (`lipschitz_window_lift`); a whole-period pair is never
lifted (`translation_protected_zero_survives`); a non-injecting grating opens no open channel
(`balanced_grating_completes_only_closed`). So the principle holds where the organizing structure
matches the scale of what it organizes, and fails across a large scale gap, nuclear organization by
atomic or optical gratings included. Recorded on [`Principle_Ladder.md`](Principle_Ladder.md) rung 8 and
in [`Principles.md`](Principles.md) as candidate **C44**, status reading.

## 5. The observable (QG5), and what QLF expects

The draft proposed `R(θ) = σ(D(d,p)T) / σ(D(d,n)³He)` at fixed energy in an oriented metal-hydride or
crystal target, with a standing-wave drive aligned with, or orthogonal to, a crystal axis.

**What QLF expects.** By QG2.5 a grating-induced change in `R` is at most of order `(2πℓ/λ)²`: about
`10⁻⁸` for a lattice or phonon drive and `10⁻¹⁵` for an optical drive. This is registered as the
prediction: **no grating-induced anisotropy in `R` above `10⁻⁶` relative**. It does not distinguish
QLF from conventional physics, which predicts the same null for the same reason, so it does not answer
#11.

**Corrections to the draft's comparison.**

- *Orientation effects are not absent conventionally.* Beam channeling along crystal axes changes
  D+D yields with orientation; simulations of 20 keV deuterons in textured diamond give flux-peaking
  enhancements up to 2.2 for a parallel beam ([Bagulya et al., arXiv:1612.04769](https://arxiv.org/abs/1612.04769)).
  The draft's statement that conventional screening and recoil "shift total cross-sections without
  preferred orientation" is wrong for a crystal target.
- *Spin polarization changes the two D–D branches* conventionally, and a polarized drive can polarize
  deuterons ([Paetz gen. Schieck, *Eur. Phys. J. A* 44, 321 (2010)](https://doi.org/10.1140/epja/i2010-10964-4)).
  A polarization-dependent `R` is therefore not a QLF signature.
- The comparators Chen et al. 2025 and Karahadian et al. 2026 are as stated in
  [`Fusion.md`](Fusion.md) §3d: beam-driven, rate-level, not evidence for QLF.

## 6. What would change the verdict

| Route | What it needs |
|---|---|
| An environment structured on the nuclear scale | A derived source of `~100 MeV/c` structure inside the environment. Muons are the known case and are conventional |
| A cancellation among closed nuclear channels | The §8 census found none through length 6; a longer search, registered first, could find one for CH6's length reweighting to act on |
| A coupling that is not a dressing | QG2.5 bounds every scalar dressing. A coupling that changes the nuclear words themselves is CH3's open question, not a grating |

## 7. What was not done, and why

- **No census and no simulator.** The draft asked for a periodic extension of
  [`chemical_closure_census.py`](chemical_closure_census.py) and a new simulator. QG2.5 bounds every
  scalar grating dressing for all lengths, so a census would measure what the theorem already fixes.
  A census becomes worth running only for the second route of §6.
- **No laboratory proposal.** With the expected effect below `10⁻⁶`, a measurement could not
  separate a grating effect from channeling and polarization backgrounds.

Related: [`Chemical_Fusion.md`](Chemical_Fusion.md) · [`Fusion.md`](Fusion.md) ·
[`Cooperative_Intelligence.md`](Cooperative_Intelligence.md) · [`Principle_Ladder.md`](Principle_Ladder.md) ·
[`Photon_Energy_Bits.md`](Photon_Energy_Bits.md) · [`Open_Problems.md`](Open_Problems.md)
