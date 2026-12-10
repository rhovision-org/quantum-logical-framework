# Registration: Casimir-cavity diode replication, then a cavity grating (2026-12-10)

Part of the [Quantum Logical Framework (QLF)](../README.md). Context:
[`Vacuum_Drive.md`](../Vacuum_Drive.md) (candidate exception, laser drive),
[`lean/QLF_CavityCurrent.lean`](../lean/QLF_CavityCurrent.lean). This file fixes the test and the
predictions before any data are taken or read.

Jim, 2026-12-10: *"Casimir creates a lower energy where electrons can be routed. It powers the
ratchet."* *"But I still think we need a grating."*

## The claim under test

Moddel et al., *Symmetry* **13**, 517 (2021), [doi:10.3390/sym13030517](https://doi.org/10.3390/sym13030517)
([arXiv:2101.03085](https://arxiv.org/abs/2101.03085)): a metal–insulator–metal (MIM) diode with a
Casimir cavity (dielectric plus mirror) on one electrode gives a steady current at zero applied bias.
The current grows as the cavity thins. The largest reported output is `1.4 pW` from `0.02 µm²` (33 nm
cavity). Over 1,000 devices from 21 batches showed it, it was stable for 4 h, and eight artifact tests
were negative. The mechanism is the authors' conjecture: suppressed vacuum modes on one side unbalance
electron injection.

## Two readings, two predictions

| Reading | Predicts |
|---|---|
| **R0 (closure vacuum, QLF as proved):** vacuum-induced transfers are closed classes. A cavity reweights them (`reweighting_changes_nothing`). Any current is carried by an open strand (`current_needs_open_class`, `current_is_open_part`) | short-circuit current → 0 when every open strand is removed; what remains tracks an identified open strand (heat flow, light, chemistry, charge relaxation) |
| **R1 (vacuum-fed, Moddel's conjecture):** zero-point fluctuations feed the current | current persists with every open strand removed, independent of temperature, scaling with cavity thickness as reported |

R0 is what QLF currently says. R1 surviving every control is an **exception** to
`vacuum_supply_feeds_nothing` and to the static-grating no-go (`standing_pumps_nothing`), and under
the principle-and-exception method it restricts their domain. Both outcomes are progress.

## Stage 1: replicate the diode (independent lab)

Devices are built to the published recipe, with three thicknesses including 33 nm. Every die carries
paired controls, so device-to-device spread does not stand in for an effect.

| Control | Removes | R0 expects | R1 expects |
|---|---|---|---|
| **C1** Same stack, mirror present but cavity replaced by a thick (≫ 1 µm) spacer | the Casimir cavity only | same as cavity device (both ~0) | ~0 (cavity gone) while cavity device persists |
| **C2** Dark, light-tight, radiation shields at the device temperature | stray light and thermal radiation imbalance | current → 0 | unchanged |
| **C3** Cryogenic run: device and shields at 4 K, then 300 K, same device | thermally excited carriers (rates fall as `exp(−Φ/kT)`) | current falls with `T` (or tracks residual gradient) | unchanged across `T` (zero-point is temperature-independent) |
| **C4** Isothermal check: thermocouples on both electrodes, gradient nulled actively | thermoelectric open strand | current → 0 at zero gradient, sign follows gradient | unchanged at zero gradient |
| **C5** Long run (≥ 30 days) with charge integrated | chemical or charge-relaxation strand (one-shot settling) | total charge bounded and the current decays | steady with no decay; integrated charge grows without bound |
| **C6** Reverse the cavity side (cavity on the other electrode) | — | — | sign reverses |

**Kill condition for R0:** a current that survives C1 through C5 and reverses under C6. That is a
measured exception, and it would be recorded in [`Vacuum_Drive.md`](../Vacuum_Drive.md) and the principle
table. **Kill condition for R1:** any of C2–C5 driving the current to zero within error, with C1 matching
the cavity device.

Pre-stated analysis: one figure per control, `I_sc` with 95% intervals over at least 20 devices per
cell. No device is excluded after unblinding. Thresholds are set before data: "→ 0" means an
interval containing zero and an upper bound below 10% of the uncontrolled mean.

## Stage 2: a cavity grating (only if Stage 1 shows R1)

A row of cavities is a grating. The drive results apply directly: a static cavity grating is a
standing modulation, and so is excluded by `standing_pumps_nothing` *unless* Stage 1 has excepted that
result. With the exception in hand, the step toward a drive is a cavity grating whose thickness
pattern travels (piezo or electrostatic modulation of the gap, phase-shifted along the row), paired with
an orientation-coupled grating as `cotravelling_sorts` requires. Prediction under the coupling rule: the
sorting signal goes as the product of the two amplitudes (`sortCurrent_amplitudes`), reverses with the
direction of travel, and vanishes for a standing pattern. Stage 2 is registered here in outline only. Its
detailed predictions will be fixed in a follow-up registration before Stage 2 is built.

## What this file does not claim

- No outcome bears on the energy readings of [`Vacuum_Drive.md`](../Vacuum_Drive.md) (the CMB band, the
  energy per volume) or on craft dynamics.
- R0's prediction rests on reading vacuum-induced transfers as closed classes. That reading is the thing
  under test, not a theorem.
