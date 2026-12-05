# The Planck Scale by Construction, Not Posited

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and opposite quantum logical action with zero free energy, the principle of QLF.

**Module:** [`lean/QLF_PlanckScale.lean`](lean/QLF_PlanckScale.lean) · **Builds on:** [`lean/QLF_QuantumBlackHole.lean`](lean/QLF_QuantumBlackHole.lean), [`lean/QLF_GravityFromDelay.lean`](lean/QLF_GravityFromDelay.lean)

---

## The Planck length is the minimal coherent-closure length

[QLF](README.md)'s "substrate event quantum" — *one Planck length and one Planck tick, created together, per ZFA
event* — is not a posited input alongside ZFA. It follows **by construction** from QLF's own structure:
a foundation does not assume its own granularity; the granularity *is* the smallest coherent closure.

QLF has the two ingredients this needs — **emergent gravity** (horizons form,
[`QLF_GravityFromDelay`](lean/QLF_GravityFromDelay.lean)) and **Markov-blanket closure** (reality is
made of closures). Together they place the granularity, **by construction**, at the minimal coherent
closure.

**Same principle as density-dependent unfolding.** The Planck floor is not a pre-existing lattice
or Wheeler foam: structure appears only when a coherent closure exists. That is the same
“no pre-existing microscopic structure” principle as the low-`ρ` hadron/no-free-parton reading in
[`Quarks.md`](Quarks.md) §4b and [#377](https://github.com/rhovision-org/quantum-logical-framework/issues/377).

Work in Planck units (`ℏ = c = 1`). A coherent closure of spatial extent `R` confines an energy whose
Compton radius is `R` — a mass `μ = 1/R`. That energy carries a gravitational horizon of radius
`r_s = 2μ` (`schwarzschild_radius`, `G = 1`). The closure is a **localized quantum object** — not a
self-engulfed horizon — exactly when its horizon does not exceed its extent. Three machine-checked steps
([`QLF_PlanckScale`](lean/QLF_PlanckScale.lean)):

1. **`coherent_iff_subplanck`** — `schwarzschild_radius μ < compton_radius μ ↔ μ² < 1/2`. A closure stays
   coherent **iff** it is sub-Planck in mass. (`←` reuses the already-proven
   `sub_planck_compton_gt_schwarzschild`; `→` is the one-line algebra `2μ < 1/μ ⟹ μ² < 1/2`.)
2. **`planck_length_floor`** — every coherent closure has Compton length `> √2`:
   `2 < (compton_radius μ)²`. **There is no coherent closure below the Planck length.** Try to confine a
   blanket tighter and its confinement energy's horizon grows *larger than the blanket itself* — it is
   inside its own horizon and **cannot close**.
3. **`planck_self_dual`** — the floor is the **unique self-dual point** `μ² = 1/2`, where the quantum
   (Compton) and gravitational (Schwarzschild) closure radii coincide (reuses
   `compton_eq_schwarzschild_iff`). It is the fixed point of the length ↔ length duality.

So the substrate granularity is **not arbitrary**. The smallest coherent Markov blanket sits at the
Compton–Schwarzschild self-dual point — and that point *is* the Planck scale. Given QLF's own
commitments, the substrate is granular at the Planck length **by construction**; it is the closure
floor, not a dial someone set.

> **One sentence:** below the Planck length a closure would be inside its own gravitational horizon, so
> it cannot exist — the Planck length is the minimal coherent closure, hence the substrate quantum.

## What is derived, and what is convention

| | Status |
|---|---|
| **The Planck *scale* (a dimensionless fixed point `μ²=1/2`)** | ✅ **Derived by construction** as the closure floor (`QLF_PlanckScale`). It is not a free input — the quantum's *scale* is what the minimal coherent closure is. |
| **The Planck length's *SI value in metres*** | **Not a physics question** (so not a flaw). "What a metre is" is a unit convention; you cannot derive it from logic. In Planck units the floor is the dimensionless `√2`; the `O(1)` factor is the Schwarzschild-`2μ` vs reduced-Compton convention. |
| **Where matter sits *above* the floor** (proton depth `R_p`) | 🔵 **Open, but separately tracked** — the dimensional-transmutation hierarchy `ln R_p = 14π` ([`QLF_AlphaS`](lean/QLF_AlphaS.lean), 0.07%) with a residual few-% `M_Planck` calibration. This is the hierarchy problem, **not** the granularity question settled here. |

**Why "by construction," not loose — and no circularity.** The crossing uses *both* the Compton length
(`ℏ/mc`) and the Schwarzschild radius (`Gm/c²`), which looks like it imports `ℏ` and `G` as external
scales. It does not, because in QLF neither is an independent input:

- **`G` is emergent.** `QLF_GravityFromDelay` derives `G = L_P²c³/ℏ` from holographic delay — `G` is
  *not* a fundamental constant, it co-varies with `L_P`. So using the Schwarzschild radius imports no
  scale independent of the substrate.
- **`ℏ` is just scaling.** It is the unit of action (`ℏ = 1` in natural units). Its only *physical*
  content is `ℏ ≠ 0` — the substrate's discreteness, which *is* ZFA (`Philosophy.md` §1). The value of
  `ℏ` is a unit convention, not a physical scale.

So in natural units (`ℏ = c = G = 1`) the crossing `μ² = 1/2` is a pure dimensionless fact that imports
**nothing external**. "**By construction**" therefore means *it falls out of QLF's own construction* —
emergent gravity + `ℏ`-as-discreteness + the closure ontology (the quantum = the minimal coherent
closure) — **not** "derived from nothing." QLF does not get to *choose* its granularity; its own
construction fixes it. The only thing left conventional is the SI value of a metre.

## Bottom line

The Planck length is not assumed. It is the minimal coherent-closure length **by construction** —
the self-dual point of the quantum/gravity length duality, machine-verified on top of QLF's own
Compton–Schwarzschild crossing. The substrate is granular at the Planck scale *because nothing smaller
can close*. The only residuals are a unit convention (not a flaw) and the already-logged few-percent
hierarchy calibration.

The floor is a statement about *localization*: no coherent closure is smaller. Every closure carries one quantum of action at every depth, and only squeezing it to the floor costs the Planck energy. Reading each event as creating one Planck length and one Planck tick is a further step: the action identity holds for any physical tick length (`action_does_not_fix_tick`), and energy accounting limits Planck-localized structures to a fraction `ρ/ρ_P` of space. Whether space has Planck-scale geometric structure at all is open ([#369](https://github.com/rhovision-org/quantum-logical-framework/issues/369)). See [Action_Quantum_Planck_Localization.md](Action_Quantum_Planck_Localization.md) ([`lean/QLF_ActionLocalization.lean`](lean/QLF_ActionLocalization.lean)).

## Quantum foam: what QLF denies, what it keeps, what is open

"Quantum foam" names two different things, and QLF answers them differently.

- **Wheeler's metric foam.** Wheeler (1955) applied the uncertainty principle to a continuum metric: at the Planck length its fluctuations become order one and the topology itself churns. The premise is a continuum metric field that exists first and is then quantized.
- **Vacuum activity.** Closures that start and flicker back to possibility without persisting. QLF **keeps** this: it is the vacuum foam of [Spacetime_Constructor.md](Spacetime_Constructor.md) (most of the churning closures fall back as virtual activity; how much freezes out as matter depends on the bath).

So QLF does not deny quantum foam completely. It denies Wheeler's metric foam as a primitive, for the reasons below, and three of those reasons are proved while one stays open.

| | Statement | Anchor | Status |
|---|---|---|---|
| F1 | QLF has no continuum metric field as an input, so there is nothing for a primitive metric fluctuation to be a fluctuation *of*. A finite-information region cannot realize a continuum of distinguishable states | [`no_continuum_in_finite_region`](lean/QLF_Realizability.lean); geometry as a rendering of closures, [SpaceTime.md](SpaceTime.md) §3 | The absence of Wheeler's premise, plus a proved realizability no-go. Not a derivation that foam is impossible in every model |
| F2 | No coherent closure is smaller than `√2` Planck lengths: confined tighter, its horizon exceeds its extent and it cannot close. The regions where Wheeler's fluctuations become order one hold no coherent closure | [`planck_length_floor`](lean/QLF_PlanckScale.lean), [`coherent_localization_floor`](lean/QLF_ActionLocalization.lean) | Proved, on the Compton reading `μ = 1/R` and `energy = 1/depth`, which are bridges ([#369](https://github.com/rhovision-org/quantum-logical-framework/issues/369)) |
| F3 | Planck-localized structures, each costing at least `E_P`, fill at most a fraction `ρ/ρ_P` of space: about `10⁻⁹⁴` in water and `10⁻¹²³` at the cosmic mean density. Ordinary matter cannot sit on a space-filling array of them | [`planck_occupation_fraction_bounded`](lean/QLF_ActionLocalization.lean), [`subplanck_density_excludes_full_occupation`](lean/QLF_ActionLocalization.lean) | Proved, given additive energy accounting. Temperature plays no part |
| F4 | Thermally, one such structure at 300 K carries the factor `exp(−4.72 × 10²⁹)`, and `10²⁴⁶` tries expect fewer than one event below `T_P/566` | [`room_temperature_count_lt_one`](lean/QLF_ActionLocalization.lean), [Action_Quantum_Planck_Localization.md](Action_Quantum_Planck_Localization.md) §3 | Proved given the Boltzmann weight, which is borrowed from equilibrium thermodynamics; deriving it from the census is gate G2b of #369 |
| F5 | Whether the rendered geometry has any Planck-scale structure at all: whether one logical step fixes a geometric length (G3) and whether geometry can be built from relational closures with no spatial pixels (G4) | [#369](https://github.com/rhovision-org/quantum-logical-framework/issues/369) | **Open.** The first section of this page reads each event as one Planck length and one tick; that reading is a bridge until G3–G4 settle it |

**What this predicts, and what it does not yet.** Foam models make distant sources blur: path-length fluctuations accumulate as `δℓ ≃ ℓ^{1−α} ℓ_P^α`. Perlman et al. ([ApJ 805, 10 (2015)](https://arxiv.org/abs/1411.7262)) found sharp X-ray, GeV and TeV images of distant quasars and set `α ≳ 0.72`, which rules out the random-walk model (`α = 1/2`) and appears to rule out `α = 2/3`. QLF is consistent with that null. It earns a prediction of the null only once F5 is closed, because a Planck-pixelated rendering could still carry its own fluctuations. The one Planck-scale signature QLF has registered is of a different kind: the walk dispersion of [Planck_Dispersion_Prediction.md](Planck_Dispersion_Prediction.md) is a deterministic, direction-dependent group-velocity correction with no random path-length term, and it rests on the same "step = Planck time" bridge as F5.

> **One sentence:** QLF has no metric for Wheeler's foam to fluctuate, no coherent closure below `√2 ℓ_P`, and an energy bound that keeps Planck-localized structures to a fraction `ρ/ρ_P` of space; it keeps the vacuum's virtual activity; and whether the rendered geometry has Planck-scale structure is open.
