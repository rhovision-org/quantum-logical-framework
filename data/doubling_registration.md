# Registration: frequency doubling in the closure algebra and the vacuum grating (2026-12-09)

Part of the [Quantum Logical Framework (QLF)](../README.md). Issue
[#396](https://github.com/rhovision-org/quantum-logical-framework/issues/396). Written and committed
before any proof or code for these questions.

## The proposal

Jim's intuition: frequency doubling from the vacuum crystal grating is the path both to fusion and to
free energy. Doubling raises frequency at each step, so a cascade could climb from low-frequency
vacuum closures to the nuclear or muonic scale. That would be the scale bridge that PR #395 says a
passive grating lacks.

## Definitions used

- Frequency is the reciprocal of closure depth (`internalFrequency R = 1/R`,
  [`QLF_FrequencyBridge`](../lean/QLF_FrequencyBridge.lean)). **Doubling** means a closure of depth `R`
  is turned into one of depth `R/2`.
- A **merger** of two strands is an order-preserving interleaving (`Interleave`,
  [`QLF_PerspectiveAction`](../lean/QLF_PerspectiveAction.lean)). On the one-axis gauge-free walk, a
  merger's depth is at most the sum of the depths (`maxExcursion_interleave_le`).
- A **vacuum closure** is a closed (count-balanced) strand. A **vacuum crystal grating** is a
  periodic arrangement of vacuum closures.

## Questions, predictions and nulls

- **D1 (proof).** If two closures have the same phase, meaning their levels never go negative,
  then every merger of them is at least as deep as the deeper one. A merger of same-phase closures
  cannot raise frequency. Prediction: provable.
- **D2 (proof).** When the closures are phase-matched (the second is the mirror profile of the
  first), merging closures of depth `2k` gives depth `k`, so doubling is attained. The phase matching
  is what the grating must supply. Prediction: provable, by an explicit interleaving.
- **D3 (census, can fail).** For one-axis gauge-free closures `u`, `v` of length up to 10, the least
  depth over all mergers equals
  `max(1, P_u − N_v, P_v − N_u, N_u − P_v, N_v − P_u)`. Here `P` is the highest level a closure
  reaches and `N` is minus its lowest. **Null: the bound is attained for every pair.** If the
  minimum is sometimes higher, the bound is not the whole story, and the census records where it
  fails.
- **D4 (proof).** A closed strand of any depth or frequency, merged with a word, leaves that word's
  signed action and displacement unchanged. So it closes no nucleon word, and it keeps the
  `D + T` entrance mixed, so the channel zero stays (§20–§22 of
  [`Chemical_Fusion.md`](../Chemical_Fusion.md)). Prediction: provable. If it holds, a doubling
  cascade of vacuum closures stays in the non-injecting class of §21 at every rung, whatever
  frequency it reaches.
- **D5 (measured data, kill condition stated first).** Stripping a stuck muon from `(αμ)⁺` with
  photons: a field that strips must deliver about `1/σ` photons per unit area at or above the
  10.9 keV binding, where `σ` is the photoionization cross-section of `(αμ)⁺`, obtained from
  hydrogen's by Z² and reduced-mass scaling. **Kill condition:** if the photon energy that a
  diffraction-limited spot needs per strip exceeds the fusion energy that a reactivated muon
  returns, then photostripping is a net loss before any conversion efficiency. This holds however
  the photons were made, whether by doubling or otherwise. The order of magnitude was estimated while
  this registration was written; the script computes it.

## Measured comparators (the universe's computation, not fits)

Second-harmonic generation, cascaded high harmonics to keV, spontaneous parametric down-conversion
and the dynamical Casimir effect. The question for each is whether the up-converted energy comes
from a pump or from the vacuum.

## Scope

Nothing here touches #376 FE5 (joules). The model has no energy scale; D5 brings one in from
measured data only.
