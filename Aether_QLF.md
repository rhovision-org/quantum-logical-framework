# The aether in QLF: Einstein's medium, Lorentz's frame, and what the closures supply

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

*"According to the general theory of relativity space without ether is unthinkable."*
Albert Einstein, Leiden, 5 May 1920 ([full text](https://mathshistory.st-andrews.ac.uk/Extras/Einstein_ether)).

Einstein said space must have physical qualities of its own, and that this is what "ether" should
mean. He did not say what it is made of. QLF has an answer to offer: **the medium is the network of
closures**, the histories of twists whose action balances. This page says what that answer supplies,
theorem by theorem, how it differs from Lorentz's aether, and what is still open.

**In short.**

- **Einstein's ether.** QLF gives concrete content to most of what he asked of it: clocks, lengths, a
  light speed and, in the linear theory and under stated premises, a metric shaped by matter (§2). In
  that sense it supports him.
- **Lorentz's aether** has a rest frame. A medium that looks the same to every inertial observer cannot
  have one (§3, `no_invariant_rest_frame`), and Jim's reading is that QLF's medium has none (§4).
- **New here, proved in [`QLF_Aether`](lean/QLF_Aether.lean) with no QLF axioms:** two bodies in relative motion cannot in
  general close jointly if each counts strictly in its own frame. They need a shared one, and **zero free
  action picks it**: exactly one frame sees the pair's action as equal and opposite (§4).
- **Relativity** is proved for free propagation in the large and is open with interactions
  ([`Relativity_Principle.md`](Relativity_Principle.md)).
- **"Aether" is an interpretation here.** The theorems are about histories and hold whether or not the
  word is used. No experiment so far separates Lorentz's aether from special relativity (§3).

---

## 1. Two different aethers

| | Lorentz's aether | Einstein's ether of 1920 |
|---|---|---|
| Is empty space physical? | Yes | Yes: *"space is endowed with physical qualities; in this sense, therefore, there exists an ether"* |
| State of motion | At rest: immobility is *"the only mechanical property of which it has not been deprived by H A Lorentz"* | None: *"The idea of motion may not be applied to it"* |
| Made of parts? | Not of parts that move | Not *"of parts which may be tracked through time"* |
| Acted on by matter? | No | Yes: it *"not only conditions the behaviour of inert masses, but is also conditioned in its state by them"* (said of Mach's ether, which he finds fully developed in general relativity) |

The quotations are all from the Leiden address. So Einstein's sentence supports a *medium*. It does not
support an *absolute rest frame*: he counts taking away the ether's immobility as the whole change that
special relativity made to it.

He also left a door open. The facts of quantum theory, he said, *"may set bounds to the field theory
beyond which it cannot pass."* A medium of discrete closures is one form such a bound could take.

## 2. What Einstein asked of the ether, and what closures supply

Without ether, he said, there would be *"no propagation of light, but also no possibility of existence
for standards of space and time (measuring-rods and clocks)."* His requirements, one at a time:

| Einstein's requirement | What QLF supplies | Status |
|---|---|---|
| Light propagates | The massless Dirac walk, built from twist steps, moves at exactly `c` along its axes and never faster in any direction: `diracWalk_axis_exact`, `walk_group_velocity_le_one` ([`QLF_WalkDispersionBound`](lean/QLF_WalkDispersionBound.lean)) | Proved for this walk. That nature's light follows it is not proved |
| Clocks exist | A closed history repeats without limit and its ledger never drifts; an open one drifts without bound: `ticks_balanced`, `open_residue_unbounded` ([`QLF_PerpetualClock`](lean/QLF_PerpetualClock.lean)) | Proved |
| Measuring rods exist | Distance is the shortest delay needed to close: `distance_eq_delay` ([`QLF_Manifestation`](lean/QLF_Manifestation.lean)) | Proved; that this is metric distance is a bridge (B01 in [`Principles.md`](Principles.md)) |
| Space and time intervals exist | The determinant of a `Form` is the Minkowski interval: `det_toMatrix_eq_interval` ([`QLF_Minkowski`](lean/QLF_Minkowski.lean)). The signed census has the same signature in its momentum symbol: `symbol_det` ([`QLF_LorentzSymbol`](lean/QLF_LorentzSymbol.lean)) | Proved. Reading the symbol's zeros as the law of light is an assumption |
| No parts tracked through time | Closure keeps the ledger and loses the route: `closure_forgets_route` ([`QLF_Abstraction`](lean/QLF_Abstraction.lean)) | The theorem is proved. That it is Einstein's "no parts" is a reading |
| No state of motion | A four-vector that looks the same after a boost along each axis is zero, so an invariant medium has no velocity: `no_invariant_rest_frame` ([`QLF_Aether`](lean/QLF_Aether.lean)) | Proved, classical |
| The same laws in motion | An observer at constant velocity finds the same free law, up to a correction that falls as `(L_P/λ)²`: `diracWalk_boost_covariant` ([`QLF_BoostCovariance`](lean/QLF_BoostCovariance.lean)) | Proved for free propagation in the large; open with interactions |
| Its state is conditioned by matter | A ten-component metric perturbation on the lattice obeys the linearized Einstein equations: `einstein_from_clausius` ([`QLF_LatticeRaychaudhuri`](lean/QLF_LatticeRaychaudhuri.lean), [`GR_From_Delay.md`](GR_From_Delay.md)) | Proved from two premises, a Clausius law at each cell and conservation. The nonlinear theory is open |

**How far this vindicates him.** Einstein's claim was that space has physical qualities and is not a
mere emptiness. In QLF that holds by construction: there is no background space, and what we call space
is the pattern of delays between closures ([`SpaceTime.md`](SpaceTime.md) §4). QLF adds a candidate for
the *nature* of the medium, which he left open. It does not show that this is the only possible medium,
and it has not yet recovered the full general relativity his sentence refers to.

### Completing his relativity

Jim's reading (2026-12-29) is that this *"relates to completing einstein's relativity."* Einstein named
the gap himself. In his *Autobiographical Notes* he observed that special relativity treats measuring rods
and clocks as a separate kind of thing, when strictly they *"would have to be represented as solutions of
the basic equations"* (quoted in [Brown & Pooley](https://arxiv.org/pdf/gr-qc/9908048), §4). A medium made
of closures is a way to fill that gap, because its clocks and lengths are closures too:

| Step | Theorem | Status |
|---|---|---|
| A clock is a repeating closure | `ticks_balanced` | Proved |
| A length is a delay | `distance_eq_delay` | Proved; metric reading is B01 |
| If light moves at `c` in the medium, arms with equal light delay contract by `√(1−v²)`, and a light clock slows by the same factor | `michelson_null_iff_contraction`, `light_clock_slows` ([`QLF_Aether`](lean/QLF_Aether.lean)) | Proved, classical |
| Such rods and clocks read exactly the coordinates of a Lorentz boost | `lorentz_aether_is_boost` | Proved, classical |
| One boost is enough to fix the metric: with the substrate's axis symmetry, a quadratic form that agrees on one boosted tick is Minkowski's | `one_boost_fixes_metric` | Proved |
| Real bodies hold their lengths by light delay | none | Open: needs interactions |
| The full nonlinear field equations | none | Open; linearized under two premises |

The first five rows turn rods and clocks from assumptions into consequences of delay. The last two are
what remains before relativity is complete in this sense.

## 3. The Lorentz-aether argument, and where it stops

James Ellias of Inductica argues for an aether by induction, in the video
[*Lorentz Aether Theory Proven*](https://www.youtube.com/watch?v=84D02XrK7QY) and the essay
[*The Biggest Question Physicists Asking*](https://inductica.substack.com/p/the-biggest-question-physicists-asking)
(25 July 2026). This section uses the essay; the video's argument was not available as text. Its core:

1. Every known physical phenomenon is described by fields.
2. *"A field is a property, and a property must always be a property of something."*
3. So a medium exists everywhere, and fields are its changing properties.

QLF meets this argument at step 3 with a definite "something". Two limits apply.

- **The argument gives a medium, not a rest frame.** Steps 1–3 are equally true of Einstein's
  ether. A rest frame is a further claim, and it costs the medium its
  invariance: only the zero vector is unchanged by a boost along each axis (`no_invariant_rest_frame`).
- **Observation does not decide it.** The essay says so itself: *"Both Einstein's theory and Lorentz's
  theory agree with experimental observations."* The equivalence is discussed in
  [Acuña (2013)](https://philsci-archive.pitt.edu/9871). For lengths and times it is a theorem: Lorentz's
  shortened rods and slowed clocks read exactly the coordinates of Einstein's boost
  (`lorentz_aether_is_boost`). So the null result of Michelson and Morley is
  consistent with Lorentz's aether and is not evidence for it over special relativity.

### The Lorentz-aether postulates, read in QLF

| Postulate | QLF counterpart | Verdict |
|---|---|---|
| A medium fills space | The closure network (C51) | Reading |
| The medium has one rest frame | One step census, drawn in one set of twist axes, singles out the frame of those axes: an event one step away is at least seven steps away after a boost (`step_census_frame_dependent`, [`QLF_RelativityScale`](lean/QLF_RelativityScale.lean)) | The count is proved. That all bodies *share* those axes is not (§4) |
| Light moves at `c` in that frame, whatever its source | `diracWalk_axis_exact`; off the axes the walk is slower by a quadratic amount (`diracWalk_body_bracket`) | Proved for the walk, with that exception |
| Moving clocks slow and moving rods contract | The split of an interval into time and space depends on motion while the interval does not: `split_by_perspective`, `boost_interval` ([`QLF_TimeReversalPerspective`](lean/QLF_TimeReversalPerspective.lean)) | Proved as kinematics; proved for bodies held by equal light delay (`michelson_null_iff_contraction`). That real matter is so held is open |
| Every force transforms as electromagnetism does | Allowed processes are the same in every frame at long wavelength (`process_boost_covariant`, [`QLF_InteractingKinematics`](lean/QLF_InteractingKinematics.lean)). Tree-level scalar and vector contacts are covariant numerically; the one-loop test **failed** ([`Relativity_Principle.md`](Relativity_Principle.md) §6b) | Open |
| The rest frame cannot be detected | The lattice's cubic anisotropy falls as `4/(3L+1)` (`anisotropy_ratio`, `anisotropy_vanishes`), and free propagation is covariant to `(L_P/λ)²` | Proved for free propagation in the large. Near the Planck length it would be detectable in principle |

**On Michelson–Morley.** Lorentz's explanation needs the arms of the apparatus to contract, and arms are
bound matter. The null result holds **exactly when** the arm along the motion is shorter by `√(1−v²)`
(`michelson_null_iff_contraction`). QLF supplies the light between the mirrors, and the contraction for any
body whose lengths are set by light delay. That a real arm is such a body is not derived, so the null
result is *consistent* with QLF and not yet fully explained by it. The size of
the free correction is no obstacle: for micron light `(L_P/λ)²` is far below the `10⁻¹⁸` reached by
[Nagel et al. (2015)](https://www.nature.com/articles/ncomms9174).

## 4. Whose rest frame?

The step count depends on the frame, and that can be read in two ways
([`Everything_Is_Relative.md`](Everything_Is_Relative.md) §3). They are the two aethers of §1.

| | Hypothesis P: one lattice | Hypothesis R: each perspective counts in its own frame (Jim, 2026-11-27) |
|---|---|---|
| Which aether | Lorentz's: one rest frame, hidden at large scale | Einstein's: a medium with no state of motion |
| Two observers in relative motion | One is right about the tick | Each finds the *other's* tick takes at least seven steps; the disagreement is symmetric |
| What experiment would show | A Planck-scale anisotropy fixed to one frame in the sky | No single frame singled out, ever |

QLF's working reading is R, so **the QLF aether is Einstein's, not Lorentz's.** That is a conjecture and
not a theorem. What decides it is whose frame a joint closure counts in when the two bodies are in
relative motion. [`QLF_Aether`](lean/QLF_Aether.lean) now proves four things about that question:

1. **R is consistent and symmetric.** Each perspective reaches its own events in the same number of ways
   (`own_frame_law`), and each needs exactly seven of its own steps for the other's tick
   (`tick_disagreement_symmetric`). Neither count singles out a frame.
2. **The cost of a joint closure is symmetric too.** With the module's integer boost (`γ = 3`), closing one
   open tick across the relative motion takes exactly seven steps, whichever body supplies them
   (`joint_tick_cost`). At relative rest it takes one.
3. **Strict own-frame counting blocks most joint closure at some speeds.** If `γ` is irrational and
   `u = γv` is rational, two histories drawn each in its own frame cancel only if both are already
   balanced on time and along the motion (`incommensurate_no_joint_closure`). At `v = c/√2`, for
   example, a single open gauge twist on one body has no partner on the other (`half_light_example`).
4. **A shared frame always works.** Drawn in one frame, every history can be closed, in the same number of
   steps (`shared_frame_always_closes`).

So R needs one amendment. A gauge twist carries charge, and charges interact at any relative speed. If
joint closure means exact cancellation, a joint closure therefore cannot be counted by each body strictly
in its own frame: **the pair must close in one frame that it shares.** R survives if that frame belongs to
the pair and changes from pair to pair; P is the case where every pair shares the same one. Theorem 3
covers the stated speeds, not every speed.

### Zero free action picks the frame

Jim (2026-12-29): *"in every interaction there must be a frame where the action is equal and opposite. zfa
picks the frame!"* That is the missing rule, and it is a theorem. Give each body an action vector, a time
part and a space part. Then:

| Statement | Theorem |
|---|---|
| Two bodies slower than light have **exactly one** frame in which their spatial actions are equal and opposite | `zfa_picks_frame` |
| Every observer agrees which frame it is, so nothing outside the pair is consulted | `pair_frame_covariant` |
| In that frame a mass-preserving exchange is purely spatial: what one gains and the other loses has no time part | `exchange_purely_spatial` |
| One body with two partners can need two different frames, so the frame belongs to the pair and not to the world | `pairs_need_different_frames` |
| It covers the blocked case: at `c/√2` the pair still has its one frame | `half_light_pair_frame` |

This is the classical centre-of-momentum frame. What is new is its job: it supplies the shared frame that
theorem 3 showed was needed, using only A01's own condition, equal and opposite. With it, Hypothesis R has a
complete rule: **each perspective counts in its own frame, and a pair closes in the frame where its action
balances.** No universal rest frame is used anywhere.

Two exceptions mark the edge of the rule:

- **Light running in parallel has no such frame** (`null_total_no_frame`). Two parallel rays never meet, so
  this need not be an interaction.
- **Full cancellation picks nothing.** If the total is zero on every axis, time included, it is zero in
  every frame (`full_closure_every_frame`). What picks the frame is the balance of the *spatial* action of
  two bodies that go on existing. A completed closure is the same for everyone, as
  [`Everything_Is_Relative.md`](Everything_Is_Relative.md) §2 says.

Three things remain. Reading a body's action vector as its energy and momentum is a bridge. How whole-number
twist histories are drawn in the pair's frame, whose coordinates are generally not whole numbers, is not yet
constructed. And P is not refuted: a universal lattice would also contain these pair frames. R simply no
longer needs one.

## 5. An elastic aether? Comparing with Chantal Roth's model

Chantal Roth's [Elastic Universe](https://elastic-universe.org/the-mechanical-universe-big-picture-guide/)
project models the vacuum as an elastic medium: light is a transverse wave, matter a stable wave
structure, charge a local excess or deficit of volume (an *eigenstrain*), and gravity the refraction of
waves where their speed varies. The site presents its pictures as unfinished, and lists a quantitative
electron and detector models of Bell experiments among its open problems.

No map between the two models exists yet. These are the places to try one, each with the result that
would sink it:

| Elastic model | Nearest QLF object | What is proved in QLF | What would sink the match |
|---|---|---|---|
| Charge as signed volume eigenstrain | Net expansion on the gauge axis, which equals the charge (`netExpansion_eq_charge`, [`QLF_ExpansionCharge`](lean/QLF_ExpansionCharge.lean)) | The equality. That the gauge axis *is* expansion is taken as given there, and it is expansion in time, not volume | No rule turns the gauge count into a spatial volume |
| Magnetic field as circulation | Orientation and enclosed area ([`Magnetism.md`](Magnetism.md)) | See that page | Circulation that fails to vanish on closures where the orientation ledger does |
| Gravity as refraction | Force as the gradient of clock rate (`gravity_is_clock_rate_gradient`, [`QLF_CommonManifestation`](lean/QLF_CommonManifestation.lean)) | For a static field at linear order | Light bending: a clock-rate index alone gives half the observed deflection, so space must contribute the other half |
| Particle as a stable wave structure | A closed history that repeats | `ticks_balanced` | No stable elastic structure carries a two-turn phase like the electron's (`electron_clock_two_turns`) |

**One limit is already known.** If each point of the medium has a definite local state, and separated
detectors respond only to their own surroundings, the CHSH correlation cannot exceed 2
(`chsh_factorizable_le`, [`QLF_PerspectiveLocality`](lean/QLF_PerspectiveLocality.lean)). Nature exceeds
it. A classical elastic solid of that kind therefore cannot be the whole medium, however well it pictures
light and charge. QLF's closures are not bound by that limit, because a shared closure is not a pair of
local states: the substrate measure reaches `2√2` without signalling
([`Substrate_Measure.md`](Substrate_Measure.md)).

## 6. In the registry

- **P51, the step frame fades with scale** (proved): the preferred step frame and its decay.
- **P52, an invariant medium has no state of motion** (proved, classical).
- **P53, joint closure in relative motion needs a shared frame** (proved for the stated speeds).
- **P54, equal light delays contract a moving rod** (proved, classical).
- **P55, zero free action picks the pair's frame** (proved, classical; Jim's rule).
- **C51, the closure network is the medium of fields** (reading): the claim that these theorems describe
  the aether.

C51 is kept apart because Lean can check the other five and cannot check it. By
[`Philosophy.md`](Philosophy.md) §3a rule 4, a claim has physical content only when it changes a count of
ways, and calling the network an aether changes none. C51 gains content when it predicts something: a
field derived from closures, or a decision between P and R. All six are in
[`Principles.md`](Principles.md) and [`Principle_Ladder.md`](Principle_Ladder.md).

## 7. What is open

1. **How twist histories are drawn in the pair's frame** that zero free action picks (§4), and whether nature
   also has one universal lattice.
2. **Interacting covariance**, loops above all. The two prescriptions tried so far gave no covariant loop.
3. **That real bodies hold their lengths by light delay.** Given that, contraction is proved; a full
   Michelson–Morley derivation needs it.
4. **The nonlinear Einstein equations**, the theory Einstein's sentence is about.
5. **A map to the elastic model**, starting with charge (§5).

## Sources

- A. Einstein, *Ether and the Theory of Relativity*, address at the University of Leiden, 5 May 1920:
  [St Andrews](https://mathshistory.st-andrews.ac.uk/Extras/Einstein_ether),
  [Wikisource](https://en.wikisource.org/wiki/Ether_and_the_Theory_of_Relativity).
- J. Ellias (Inductica), [essay](https://inductica.substack.com/p/the-biggest-question-physicists-asking)
  and [video](https://www.youtube.com/watch?v=84D02XrK7QY).
- C. Roth, [Elastic Universe](https://elastic-universe.org/the-mechanical-universe-big-picture-guide/);
  [interview with Inductica](https://www.youtube.com/watch?v=THLV7PRYJGI).
- H. R. Brown and O. Pooley, [*The origin of the spacetime metric*](https://arxiv.org/pdf/gr-qc/9908048),
  quoting Einstein's *Autobiographical Notes*.
- P. Acuña, [*On the Empirical Equivalence Between Special Relativity and Lorentz's Ether Theory*](https://philsci-archive.pitt.edu/9871) (2013).
- M. Nagel et al., [*Direct terrestrial test of Lorentz symmetry in electrodynamics to 10⁻¹⁸*](https://www.nature.com/articles/ncomms9174),
  *Nature Communications* 6, 8174 (2015).
