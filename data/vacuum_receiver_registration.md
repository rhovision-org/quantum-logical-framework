# Registration: a vacuum-receiving grating for the Whitescarver Clock (2026-12-10)

Part of the [Quantum Logical Framework (QLF)](../README.md). Issues
[#376](https://github.com/rhovision-org/quantum-logical-framework/issues/376) and
[#396](https://github.com/rhovision-org/quantum-logical-framework/issues/396). Design spec plus
predictions, committed before any comparison is computed. Jim, 2026-12-10: *"So how do we design the
grating to receive vacuum fluctuations?"*, then *"Do it."*

## 1. What the proofs already fix

| Design rule | Source |
|---|---|
| A listener of capacity `R` hears exactly the closures of depth `≤ R`, and frequency is `1/depth`, so the cell's capacity selects the band | `horizon_resolves_iff` ([`QLF_PerspectiveAction`](../lean/QLF_PerspectiveAction.lean)); `internalFrequency` ([`QLF_FrequencyBridge`](../lean/QLF_FrequencyBridge.lean)) |
| Two complementary sublattices, `A` (up) and `B` (down), make the tick `A ⊕ B = 1` | `listeners_complementary`, `tick_is_or` ([`QLF_WhitescarverClock`](../lean/QLF_WhitescarverClock.lean)) |
| The sublattices must be in mirror phase: mirror-phase strands double, same-phase strands cannot | `phase_matched_doubling`, `same_phase_no_doubling` ([`Chemical_Fusion.md`](../Chemical_Fusion.md) §24) |
| The period must make up the phase mismatch | `quasi_phase_matching` ([`QLF_QuantumGrating`](../lean/QLF_QuantumGrating.lean)) |
| The tick keeps only the relational bit, never the side | `xor_record_does_not_select_side` |
| Closed (vacuum) strands carry no action, so a passive grating's ticks deliver nothing, and the load is fed only by a supply | `vacuum_ratchet_ticks`, `vacuum_supply_feeds_nothing`, `load_fed_by_supply` |

## 2. The design

A **travelling, time-modulated grating**: a line of cells, alternately `A` and `B`, whose coupling to
the line is modulated at angular frequency `ω_d`, with the `B` cells modulated in antiphase to the `A`
cells (mirror phase). The modulation is the supply rail. A tick is a correlated pair of real quanta
at `ω_d/2 ± ν`.

This is the dynamical Casimir effect (DCE) with a sublattice structure added. Both measured DCE
experiments are the single-phase version of this design:

- [Wilson et al., *Nature* 479, 376 (2011)](https://doi.org/10.1038/nature10561)
  ([arXiv:1105.4714](https://arxiv.org/abs/1105.4714)). A SQUID terminating a coplanar waveguide at
  50 mK, driven at 8.70 and 11.30 GHz, with emission analysed at 4–6 GHz (5.63 and 5.67 GHz for the
  11.30 GHz drive). The two-mode cross-correlations are about 100 times the parasitic amplifier
  correlation; the two-mode squeezing statistic is `σ₂ ≈ 0.04`; and the single-mode fields stay
  unsqueezed.
- [Lähteenmäki et al., *PNAS* 110, 4234 (2013)](https://pmc.ncbi.nlm.nih.gov/articles/PMC3600497).
  A metamaterial of 250 SQUIDs, 4 mm long, at 50 mK, flux-pumped at 10.8 GHz, with pairs symmetric about
  5.4 GHz. Nonseparability `0.18 ± 0.01 < 1/4`, and a symmetric "sparrow-tail" spectrum that thermal
  amplification would make asymmetric.

The 250-SQUID line is already a grating, modulated uniformly from one flux line. The QLF design adds
the `A`/`B` sublattices, which takes two flux lines in antiphase.

## 3. Predictions

Each is labelled by whether standard circuit-QED theory makes the same prediction. A prediction that
standard theory shares is an encoding check that could fail, not evidence for QLF
([`ScientificApproach.md`](../ScientificApproach.md): symmetry-locked agreement is not evidence).

- **V1 (no drive, no ticks).** With the modulation off, there are no pairs above the thermal level.
  The passive grating's vacuum closures do not tick as real events (`vacuum_supply_feeds_nothing`).
  *Shared with standard theory; consistent with both experiments.*
- **V2 (pairs at half the drive).** The ticks come at `ω_d/2 ± ν`, symmetric. *Shared; measured in
  both.*
- **V3 (the tick is relational).** The two quanta of a tick are correlated as a pair (`A ⊕ B = 1`),
  while each mode on its own is unsqueezed: the relation is certain and the side is not
  (`relation_certain_sides_open`). *Shared; measured by Wilson (single-mode unsqueezed, two-mode
  correlated) and Lähteenmäki (nonseparability).*
- **V4 (mirror sublattices impart the grating vector).** With uniform modulation, the pair momenta
  sum to zero (counter-propagating pairs). With `A`/`B` antiphase modulation at sublattice period
  `2a`, they sum to the grating vector `π/a`, so pairs that a uniform drive cannot make become
  allowed. *Shared (modulation momentum conservation); not yet measured. This is the design's
  new measurement.*
- **V5 (same phase does not double).** Two sublattices modulated in phase behave as one uniform
  grating of period `a`. No pair channel opens beyond the uniform one (the circuit form of D1).
  *Shared; not yet measured.*
- **V6 (the pump pays; QLF ledger).** Over any run, the energy in the pairs is at most the drive
  energy absorbed by the line, and a load gated by the ticks receives only what a connected supply
  provides (`load_fed_by_supply`). *Standard theory gives the energy part. The gating part is the
  QLF FE3 reading.*

**Kill conditions.** V1 fails if correlated pairs appear with the drive off at a rate above the
thermal level. V6 fails if a gated load receives more than the connected supply provides. Either
failure would make the vacuum receiver a candidate source and would contradict the FE3 theorems as a
model of the device.

## 4. What this does not claim

No net energy and no effect beyond standard circuit QED: V1–V5 are shared predictions. What QLF adds is
the reading, with the vacuum as closed strands, the tick as the relational bit, and the drive as the
supply rail. It also adds the design rules of §1 and the FE3 accounting. The GHz band of these
devices (tens of µeV) is far below the meV vacuum scale and the keV–MeV nuclear scales of §24. FE5
(energy rendering) stays open.

## 5. Alignment with the gravity-propulsion grating (PR #400), added before any comparison

PR [#400](https://github.com/rhovision-org/quantum-logical-framework/pull/400)
([`Vacuum_Drive.md`](https://github.com/rhovision-org/quantum-logical-framework/pull/400),
`QLF_SortingGrating`) proves under one coupling rule (`+` feels `g + h`, `−` feels `g − h`) that a
single grating cannot sort (`lone_scalar_no_sort`, `lone_coupled_no_sort`), that a scalar grating `g`
and an orientation-coupled grating `h` travelling together do (`cotravelling_sorts`), and that a
lin-θ-lin lattice sorts as `2 sin 2θ` times the pump (`laser_angle_signature`). It also finds that a
single-bath vacuum ratchet supplies no power. That agrees with §1 here: the ticks are bookkeeping, and
the load is fed only by the supply (FE3).

**Term map (premise).** The `A`/`B` sublattices are the two orientation classes `+` and `−`. Driving the cells
uniformly is `g`; driving `B` in antiphase to `A` (mirror phase) is `h`. A drive with amplitudes
`g = cos θ` and `h = sin θ`, travelling along the line, is the circuit form of the lin-θ-lin
lattice. The direction of travel (the sign of the phase gradient) plays the role of the detuning sign.

- **V7 (conditional on PR #400's coupling rule).** With a travelling drive of mixing angle `θ`, the
  forward–backward asymmetry of the pair emission goes as `sin 2θ` times the pump. It is zero at
  `θ = 0` (uniform) and `θ = 90°` (pure antiphase), reverses at `−θ`, reverses when the direction of
  travel is reversed, and vanishes for a standing drive (`standing_pumps_nothing`). *Not a standard-
  theory prediction in this form. Whether circuit QED gives the same angle law is to be computed, and
  the coupling rule is PR #400's stated premise.*

  *Amendment (2026-12-10, before any comparison, following Aria's review of PR #400).* The
  `sin 2θ` law holds only when `g` and `h` share one travelling profile and are in phase along the
  line. With relative phase `ψ` the sorting goes as `cos ψ` for sinusoidal drives
  (`sortCurrent_travelling`), and two drives a quarter period apart sort nothing, although each
  pumps on its own (`quadrature_no_sort`, PR #400 commit e53f4ea). V7 therefore **requires** the
  uniform drive and the antiphase-`B` drive to be in phase along the SQUID line, and predicts an
  asymmetry `∝ sin 2θ · cos ψ`, which vanishes at `ψ = 90°`. That gives a third control. The
  identification of the uniform drive with `g` and the antiphase drive with `h` is a **premise**,
  not a derived result.

**One apparatus, two bands.** The `θ` and travel-sign controls are shared. PR #400's mm-wave lattice
at 160 GHz with a torsion balance looks for a force. This circuit version looks for the same `sin 2θ`
law in the pair statistics, at GHz and 50 mK, with measured DCE as the baseline.

## 6. Scope after review (2026-12-11, Aria on PR #402), before any comparison

**Encoding map (premise).** The clock's listeners are not the two photon modes of a pair. An ideal
pair state `|1,1⟩` gives *simultaneous* detections in both modes, so reading `A` and `B` as mode
detections would contradict `A ⊕ B = 1`. The encoding used here is the following. A **tick** is one
coincidence detection of a pair. `A` and `B` label the two outcomes of a separate binary measurement
on that pair. Operationally: within the coincidence window, record the in-phase quadratures `I₊` and
`I₋` of the two modes at a fixed reference phase. `A` is `I₊I₋ > 0`, `B` is `I₊I₋ < 0`, and a product
within the amplifier-noise band is discarded as no event. The ensemble correlation `⟨I₊I₋⟩` (the
`⟨I₊I₋⟩ = −⟨Q₊Q₋⟩` structure Wilson reports) is the average of this per-pair record, not the record
itself. This map is a premise. Two-mode correlation or
squeezing does not establish it. W1–W4 are theorems about the Boolean model; that the device
realizes the model through this map is the bridge.

- **V3, restated as an observable.** Single-mode fields unsqueezed, two-mode fields correlated, and
  no excess coincidences above the measured background (thermal, amplifier and parasitic) with the
  drive off. That is what was measured. The clock reading through the map
  above is a premise, not a consequence of W1.
- **V4 and V5 need a device model.** The selection rules stated in §3 hold for an ideal infinite
  uniform line. For the proposed finite SQUID line, the allowed pair channels depend on the line's
  dispersion, the modulation wavevector, reciprocal-lattice equivalence at sublattice period `2a`,
  and the phase-matching bandwidth set by the finite length. Until those are specified, V4 and V5
  are design targets, not predictions of the device.
- **V7, the observable.** The signed pair observable is
  `D = N_fwd − N_bwd`, the forward minus backward coincidence count per unit drive time. A travelling
  drive with only one component (`g` or `h`) can still give a nonzero `D` from ordinary driven
  emission, so the prediction concerns only the **mixed part**,
  `D_× = [D(θ) − D(−θ)]/2` at fixed travel direction. Through PR #400's sorting identity this part is
  predicted to go as `sin 2θ · cos ψ`. Mapping the sorting current to `D_×` is a premise, and so is
  the coupling rule. The physical response and a standard circuit-QED computation of `D_×` are open.
- **Kill conditions, restated.** V1 and V6 reject the **device model**, not the Lean identities. They
  apply only after accounting for backgrounds (thermal, amplifier, parasitic correlations), changes in
  stored energy, all supplies, and uncertainties.
- **V6, the accounting interval.** Over an interval `[t₀, t₁]`:
  `E_pairs + E_load + ΔE_stored ≤ E_drive + E_other inputs`, within uncertainty. A residual does not
  identify vacuum feeding. The signed load ledger of `load_fed_by_supply` is not a joule measurement;
  joules need FE5.
