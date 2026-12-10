# Registration: Casimir-cavity diode replication, then a cavity grating (2026-12-10)

Part of the [Quantum Logical Framework (QLF)](../README.md). Context:
[`Vacuum_Drive.md`](../Vacuum_Drive.md) (candidate exception, laser drive),
[`lean/QLF_CavityCurrent.lean`](../lean/QLF_CavityCurrent.lean). This file fixes the test and the
predictions before any data are taken or read. Amended 2026-12-10 after review (paired contrasts,
equivalence nulls with an absolute margin, oriented contrasts, batch-level inference), still before
any data.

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

## Three things kept apart

1. **The observable:** a short-circuit current `I_sc` at zero applied bias, measured as a paired
   contrast between a cavity device and its control on the same die.
2. **The physical source** that supplies that current (heat flow, light, chemistry, charge relaxation,
   or something unidentified).
3. **The vacuum bridge:** whether the device removes vacuum, in the sense of this program's "destroy
   above" (bridge 3 of [`Vacuum_Drive.md`](../Vacuum_Drive.md)).

A measured current settles only the first. It does not by itself identify its source, and it does not
by itself establish a vacuum sink. `standing_pumps_nothing` is an exact identity about the pump of a
separable field and `vacuum_supply_feeds_nothing` a theorem about the model's ledger; no measurement is
an exception to either. What a measurement can restrict is the *reading* that maps them onto devices.

## Two readings, and what each implies

| Reading | Implies |
|---|---|
| **R0 (closure vacuum):** vacuum-induced transfers are closed classes. A cavity reweights them (`reweighting_changes_nothing`). Any current is carried by an open class (`current_needs_open_class`, `current_is_open_part`) | the paired contrast vanishes once all contributing open classes are removed; any residual is carried by some open class, identified or not. R0 does **not** predict how fast a current decays, nor that it decays at all while an open strand is present |
| **R1 (vacuum-fed, the authors' conjecture):** zero-point fluctuations feed the current | a paired contrast that persists with every *identified* open strand removed. R1 as published does **not** fix a temperature dependence: diode barrier, cavity thickness and dielectric constant all change with temperature |

A contrast that persists through every control is an **unexplained residual**, not a proof of R1.
Removing the known sources does not exclude unknown conventional ones, so a residual challenges the
tested device model (R0 together with this registration's list of open classes), not necessarily the
vacuum-closure premise itself. It opens the source question; the vacuum bridge remains a separate step.

## Stage 1: replicate the diode (independent lab)

Devices are built to the published recipe, with three cavity thicknesses including 33 nm. Every die
carries the cavity device and its controls side by side.

**Primary contrast.** `Δ = I_sc(cavity) − I_sc(C1 control)` on the same die, same run, same wiring.
Device spread never stands in for an effect.

| Control | Removes | Response model it rejects if `Δ` stays nonzero | R0 expects | R1 expects |
|---|---|---|---|---|
| **C1** Same stack and mirror, cavity replaced by a thick (≫ 1 µm) spacer | the Casimir cavity only | any current not tied to the cavity (it is subtracted in `Δ`) | `Δ` = 0 once C2–C4 hold | `Δ` ≠ 0, growing as the cavity thins |
| **C2** Dark, light-tight, radiation shields at the device temperature | stray light, radiative imbalance | photocurrent and radiative-rectification models | `Δ` → 0 if light or radiation was the strand | `Δ` unchanged |
| **C3** Same devices at 4 K and 300 K | most thermally excited carriers | thermionic-emission models with the measured barrier (rates `∝ exp(−Φ/kT)`) | `Δ` follows the identified thermal strand | no prediction fixed by R1; recorded, not decisive |
| **C4** Thermocouples on both electrodes, gradient nulled actively, then reversed | thermoelectric strand | Seebeck models with the measured coefficient | `Δ` → 0 at zero gradient, sign follows gradient | `Δ` unchanged at zero gradient |
| **C5** Run ≥ 30 days with charge integrated | one-shot charge relaxation | relaxation models with a bounded total charge | a decaying current would identify relaxation; a steady one leaves R0 needing another strand | steady |
| **C6** Cavity moved to the other electrode | — | models blind to cavity side | — | `Δ` reverses sign |

**Pre-stated analysis.**

- **Unit and batch-level inference.** The unit is the per-die paired contrast `Δ`. Each cell needs at
  least 20 devices in at least **8 independent fabrication batches**. Inference is at the batch level:
  per-batch mean `Δ`, then a t-interval on the batch means with `B − 1` degrees of freedom (`B` =
  number of batches), so device counts cannot inflate precision and a single good batch cannot carry
  the result. A wild cluster bootstrap by batch is reported alongside as a check, not as the decision.
- **Baseline.** Each `Δ` is referenced to a shorted-input reading taken in the same run, with the same
  instrument, immediately before and after the device.
- **Noise floor and absolute margin.** Before any device data, a calibration run of shorted inputs
  and dummy dies (no diode) on the same setup fixes the noise floor `σ₀` (batch-level standard
  deviation of the baseline-referenced reading). The equivalence margin is
  `M = max(m₀, 0.1·|Δ̄_unc|)` with the absolute floor `m₀ = 3σ₀`, recorded before unblinding. `M` is
  never zero.
- **Orientation.** One pilot batch per cell, analysed first and then excluded from every later test,
  fixes the polarity `s = sign(Δ̄_pilot)` for each cavity side. All tests use the oriented contrast
  `Δ* = s·Δ`. If the pilot `|Δ̄|` is below `m₀`, the published polarity (cavity side as reported) is
  used instead.
- **Effect gate.** Controls are interpreted only if the uncontrolled oriented contrast clears the
  gate: lower 95% limit of `Δ*` above `M`. Otherwise the outcome is **effect not established at the
  registered threshold** (not evidence of absence), and no control is read. Before any confirmatory
  control analysis, `σ₀` and the reference contrast `Δ̄_unc` used for the relative margin are frozen and
  recorded.
- **Equivalence-margin nulls.** A control "removes" the effect only if **both** 95% confidence limits
  of `Δ*` under that control lie within `±M` (two one-sided tests). An interval that merely contains
  zero is not a null.
- **Persistence and reversal (sign-symmetric).** "Survives" means the lower 95% limit of `Δ*` stays
  above `M` under every control C1–C5. "Reverses" under C6 means the upper 95% limit of `Δ*` with the
  cavity moved lies below `−M`, using the same `s`.
- No device or batch is excluded after unblinding.

**Outcomes.**

- **Effect not established:** the uncontrolled contrast fails the effect gate (not evidence of absence).
- **R0 consistent:** `Δ*` inside `±M` under C2–C4, or tracking an identified strand.
- **Unexplained residual:** `Δ*` survives C1–C5 and reverses under C6. Recorded in
  [`Vacuum_Drive.md`](../Vacuum_Drive.md) as a residual that challenges the tested device model; the
  source, the vacuum-closure premise and the vacuum bridge are the next questions, not answers.
- **Inconclusive:** anything else (for example, intervals wider than the margin).

## Stage 2: a cavity grating (only after an unexplained residual)

A row of cavities is a grating. In the model a static cavity grating is a separable standing
modulation, so its pump is zero (`standing_pumps_nothing`, an identity); a Stage 1 residual would not
change that identity, only show that a device does something the model's pump does not describe. The
step toward a drive is a cavity grating whose thickness
pattern travels (piezo or electrostatic modulation of the gap, phase-shifted along the row), paired with
an orientation-coupled grating as `cotravelling_sorts` requires. Prediction under the coupling rule: the
sorting signal goes as the product of the two amplitudes (`sortCurrent_amplitudes`), reverses with the
direction of travel, and vanishes for a standing pattern. Stage 2 is registered here in outline only. Its
detailed predictions will be fixed in a follow-up registration before Stage 2 is built.

## What this file does not claim

- No outcome bears on the energy readings of [`Vacuum_Drive.md`](../Vacuum_Drive.md) (the CMB band, the
  energy per volume) or on craft dynamics.
- A persistent current is not a measured vacuum sink, and not an exception to any theorem; it is an
  observable that a reading must account for.
- In Stage 2, a force null bounds only the force component measured, in that configuration; it does
  not bound the coupling in general.
- R0's prediction rests on reading vacuum-induced transfers as closed classes. That reading is the thing
  under test, not a theorem.
