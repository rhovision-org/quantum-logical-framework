# Where QLF came from: events, inverse size, clocks

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and opposite quantum logical action with zero free energy, the principle of QLF.

This page answers [issue #371](https://github.com/rhovision-org/quantum-logical-framework/issues/371). It tells where QLF's intuition came from and gives the path a physicist can follow from that intuition to the formal results, with the status of each step. The same story is published as six [Federated Wiki](http://fed.wiki.org) pages in [`fedwiki/`](fedwiki/README.md), which a [quantum-os](https://github.com/rhovision-org/quantum-os) room can load with `/wiki`. The formal, bottom-up order of QLF's principles is [`Principle_Ladder.md`](Principle_Ladder.md); this page is the reader's path through the physics, and it points into that ladder where they meet.

## 1. The seed

In Jim's words:

> When I was a child, my dad taught me three rules about how the physical world works.
>
> 1. **The only thing happening is quantum events.**
> 2. **Energy is inverse size.**
> 3. **Everything waves like a clock.**
>
> Take those three seriously and quantizing gravity by chopping empty space into Planck-length pixels looks backwards. If energy is inverse size and every system carries its own clock, everyday low-energy reality is not tiled out of Planck-scale bricks.

## 2. What each rule became

| Rule | In QLF | Kind ([`Framing.md`](Framing.md) §2) |
|---|---|---|
| The only thing happening is quantum events | An event is a **closure**: a history that ZFA balances. Closure is the measurement event, with no separate collapse ([`Philosophy.md`](Philosophy.md), [`Born_Rule.md`](Born_Rule.md)). ZFA is the one conjecture; everything else is derived from it or named as a bridge | ZFA: the one conjecture. Closure as event: derived |
| Energy is inverse size | A closure of depth `R` has energy `1/R` in Planck units (`mass_from_depth`), and a mass `μ` is localized within its Compton radius `1/μ` (`compton_radius`), both in [`lean/QLF_QuantumBlackHole.lean`](lean/QLF_QuantumBlackHole.lean). In SI units this is `E·R = ħc` | Bridge |
| Everything waves like a clock | A Markov blanket of depth `R` is a local clock whose period is `R` substrate ticks ([`Kitada_Local_Time_GR.md`](Kitada_Local_Time_GR.md) §3, after Kitada's local times). Every event carries its own frequency `f = 1/t` ([`Philosophy.md`](Philosophy.md) §2) | Bridge (a named structural identity; its Lean theorem is a stated target) |

## 3. The path, step by step

Each step says what is proved and what is a bridge or a reading, so that no step hides a continuum or a Planck grid.

### Step 1. Events, not bricks

The primitive is the event, not a cell of space. A history is a word in the eight twists, and the ones that happen are the ones that close ([`Closure_Walk.md`](Closure_Walk.md): a closure is a closed walk on `ℤ⁴`). Space is read off the closures; it is not a container they sit in ([`Philosophy.md`](Philosophy.md) §2, [`SpaceTime.md`](SpaceTime.md)).

### Step 2. Local time (Kitada)

There is no universal metronome. Hitoshi Kitada's theory of local times ([arXiv:gr-qc/9612043](https://arxiv.org/abs/gr-qc/9612043)) gives each local system its own proper time from its own dynamics. QLF names the matching identity: depth is a local clock's period ([`Kitada_Local_Time_GR.md`](Kitada_Local_Time_GR.md) §3). Cosmic time is then the proper time of the cosmic blanket (§4 there).

### Step 3. Closure synchronizes clocks

Isolated clocks do not make a world. Clocks share a world when they share closures. A joint closure is entanglement ([`MultiParticle.md`](MultiParticle.md)); the sharing of pairs, relays and phase is proved in [`lean/QLF_SharedReality.lean`](lean/QLF_SharedReality.lean). The electrodynamic case is in [`lean/QLF_ElectronClosure.lean`](lean/QLF_ElectronClosure.lean): the electron is a closed periodic mode, no event is ever charged, and Coulomb's law is read as a count of joint closures. The delay to construct a shared closure between clocks of different frequency is `Δt = R/f` ([`Frequency_Synchronization.md`](Frequency_Synchronization.md)).

### Step 4. The action quantum belongs to the closure

Every closure carries one quantum of action at every depth, and no temperature enters: depth `R`, energy `1/R`, action `1`. A low-energy closure is a deep one, the same quantum spread over a longer period and a larger region. Squeezing a closure into radius `r` costs energy at least `ħc/r`. This is C41, proved without axioms in `QLF_ActionLocalization` ([issue #369](https://github.com/rhovision-org/quantum-logical-framework/issues/369), [PR #370](https://github.com/rhovision-org/quantum-logical-framework/pull/370)).

The step of the walk is the Planck tick ([`Planck_Scale.md`](Planck_Scale.md)), so QLF is granular at the Planck scale: the smallest coherent closure sits at the Compton–Schwarzschild self-dual point, `√2` Planck lengths (`planck_length_floor`, `planck_self_dual` in [`lean/QLF_PlanckScale.lean`](lean/QLF_PlanckScale.lean)). What the rules exclude is something else: a background grid of space, and ordinary space filled with Planck-*localized* closures. Step 5 prices the second.

### Step 5. Planck-localized closures are priced out of ordinary matter

- **Energy.** A closure localized within one Planck length costs at least the Planck energy `E_P ≈ 1.96 × 10⁹ J`, and a context with less energy than that cannot form one (C41, A2–A3). The Planck energy density is `ρ_P = E_P/ℓ_P³ ≈ 4.6 × 10¹¹³ J/m³`. Arithmetic on known densities, with no QLF input: the cosmic mean (`≈ 8 × 10⁻¹⁰ J/m³`) is 123 orders of magnitude below it, water (`≈ 9 × 10¹⁹ J/m³`) 94 orders, and nuclear matter (`≈ 2 × 10³⁴ J/m³`) 79 orders.
- **Temperature.** Given the Boltzmann weight, which QLF borrows rather than derives, a Planck-energy closure at 300 K has weight `exp(−4.7 × 10²⁹)`. Over every Planck 4-cell in the observable universe's history (about `10²⁴⁶` tries), the expected number of such events is below one at any temperature under about `T_P/566 ≈ 2.5 × 10²⁹ K` (C41, A5; Lean proves the looser `T_P/2214`). Room temperature is about `10⁻³⁰ T_P`. On the boiling-water scale `θ = T/373.15 K`, the Planck temperature is `θ_P ≈ 3.8 × 10²⁹`.

A related, separate result: the step-level census has a preferred frame, and its cubic anisotropy falls as about `(1/3)(ℓ_P/r)²` ([`lean/QLF_RelativityScale.lean`](lean/QLF_RelativityScale.lean), [`Relativity_Principle.md`](Relativity_Principle.md)). So the step's structure is real and invisible at large `r`, and that isotropy is Euclidean, not yet boost invariance.

### Step 6. Gravity from delay

QLF does not quantize a given stage and then place events on it; it counts events and reads the stage off them. What is derived so far:

- **Newton's law**, Verlinde-style, from a holographic event count, `log 2` per event and equipartition ([`Gravity_From_Delay.md`](Gravity_From_Delay.md), [`lean/QLF_GravityFromDelay.lean`](lean/QLF_GravityFromDelay.lean)). The `1/r²` is the signature of three spatial axes (`newton_exponent_only_3d_matches`).
- **The form of the Einstein equations** as each local clock's equation of state, by Jacobson's local route ([`Einstein_Equations.md`](Einstein_Equations.md), [`lean/QLF_EinsteinEquations.lean`](lean/QLF_EinsteinEquations.lean), [`Kitada_Local_Time_GR.md`](Kitada_Local_Time_GR.md) §5.2).
- **Linearized general relativity, conditionally**: the Raychaudhuri focusing identity is proved on the substrate lattice, and from it `G_ab + Λ η_ab = 8πG T_ab` follows given two premises, equilibrium (`δQ = T δS`) at every cell horizon and conservation of the source. The clock delay `Φ = h_tt/2` obeys a lattice Poisson equation; recovering Newton's equation from that stencil needs a continuum limit. No axioms ([PR #373](https://github.com/rhovision-org/quantum-logical-framework/pull/373), `QLF_LatticeRaychaudhuri`).

The continuum metric itself is a bridge, not a postulate: the order-to-metric and curvature limits are the named boundaries `order_metric_continuum_limit` and `benincasa_dowker_limit` (see the axiom inventory in [`Open_Problems.md`](Open_Problems.md)). So the linearized field equations follow for a supplied metric perturbation, given the cell Clausius law and conservation. General relativity emerging from constructing delay remains a well-supported conjecture, at linear order as well as beyond it: identifying that perturbation with independently constructed closure delay, Clausius at the horizon derived from closures, the other metric components read off delays, and the nonlinear theory are the open steps.

### Step 7. The Law of Exceptions

"Ordinary space holds no Planck-localized closure" is a restrictive law, and by the Law of Exceptions every restrictive law has exceptions at greater capacity ([`Law_Of_Exceptions.md`](Law_Of_Exceptions.md), [`lean/QLF_LawOfExceptions.lean`](lean/QLF_LawOfExceptions.lean)). Here they are known: within a few hundred of the Planck temperature (the early universe, [`Planck_Dispersion_Prediction.md`](Planck_Dispersion_Prediction.md)) and at the self-dual point where a closure's Compton radius `ħc/E` meets its Schwarzschild radius `2GE/c⁴`, the floor of horizons. The exceptions are rare because they are the least-multiplicity histories, which is why the law looks exceptionless at everyday scales.

## 4. In one sentence

Geometry is not quantized; geometry is how quantized closures read out when local clocks share closures across energy scales, with the action quantum fixed and the size free.

## 5. The Federated Wiki pages

[`fedwiki/`](fedwiki/README.md) holds the story as six fedWiki pages with a `system/sitemap.json`. Each is fedWiki's own `{ title, story, journal }` JSON with a journal that replays to its story, so it loads in an unmodified fedWiki and in quantum-os's `/wiki`, which keeps pages losslessly ([quantum-os `docs/wiki.md`](https://github.com/rhovision-org/quantum-os/blob/main/docs/wiki.md)).

Related: [`Philosophy.md`](Philosophy.md), [`Principle_Ladder.md`](Principle_Ladder.md), [`Kitada_Local_Time_GR.md`](Kitada_Local_Time_GR.md), [`Planck_Scale.md`](Planck_Scale.md), [`Law_Of_Exceptions.md`](Law_Of_Exceptions.md), [`Theory_Of_Everything.md`](Theory_Of_Everything.md).
