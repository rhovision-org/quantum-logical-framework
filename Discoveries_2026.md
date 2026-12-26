# The 2026 Discoveries, Read on the [QLF](README.md) Substrate

What QLF already said about each notable physics result of 2026, what can now be proved about it, and
where a result is a test that QLF could fail. The proofs are in
[`lean/QLF_Discoveries2026.lean`](lean/QLF_Discoveries2026.lean) (no axioms). Status labels follow
[`ScientificApproach.md`](ScientificApproach.md) §3.

[Part I](#part-i) takes the twelve segments of Nap Theory's video
[*The Most Insane Physics Discoveries Of 2026 (That You Haven't Heard Of)*](https://youtu.be/NwKzvBN9wh4)
in order. The experimental details in Part I are as the video reports them; the papers it names are
cited. [Part II](#part-ii) covers other 2026 results the video does not. [Part III](#part-iii) adds the
results of late 2026 and lists a selection of [pure QLF results](#p18) of the year.

<a id="part-i"></a>

# Part I — The video's twelve discoveries

| # | Discovery (as reported) | QLF | Status |
|---|---|---|---|
| [V1](#v1) | Antiprotons moved by truck in a trap (BASE-STEP, CERN) | The antiparticle is the time-mirror: same mass, opposite charge and baryon number, for every word | **proved**; CPT null predicted |
| [V2](#v2) | Water as two interconverting liquids | Two closure inventories; the Mpemba stance gains a mechanism | **proved** (two-state density maximum); census to compute |
| [V3](#v3) | Vacuum `ss̄` twins surviving as spin-aligned `ΛΛ̄` (STAR) | A history joined to its mirror always closes; separation decoheres a shared closure | **proved** (closure) |
| [V4](#v4) | Phase singularities outrunning light (Technion) | Pattern features carry no closure, so no signal (`no_ftl_in_epr`); pairs annihilate as closures | **proved** (speed unbounded, no signal) |
| [V5](#v5) | Time crystals: acoustic beads (NYU), 144-qubit sheet (IBM) | Period doubling from `σ² = I`; non-reciprocity is a shared closure with the field | **proved** (single spin) |
| [V6](#v6) | Sodium clusters of 5,000–10,000 atoms in superposition (Vienna) | No collapse threshold below closure; objective collapse predicted absent | **consistent**; null predicted |
| [V7](#v7) | Collapse models imply a jitter in time | Time has a grain (one event), but no collapse-driven random walk | **proved** (bounded grain vs unbounded walk); no jitter predicted |
| [V8](#v8) | Thorium-229 nuclear clocks with feedback loops (TU Wien/PTB, Tsinghua) | `α = 1/(128 + d²)` has no time argument | **proved** (`α` cannot drift); kill condition stated |
| [V9](#v9) | CMS: no quark substructure to 17–37 TeV | A quark is one twist; substructure only at the event scale | **consistent**; null predicted |
| [V10](#v10) | False-vacuum decay on a Rydberg ring (Tsinghua) | An alternating ring closes iff it is even | **proved** |
| [V11](#v11) | Exact "spacetime crystals" of critical collapse (Ecker, Ecker, Grumiller) | Finite information puts a floor under the smallest black hole | **proved** (floor) |
| [V12](#v12) | The Einstein–Rosen bridge as a mirror in time (Gaztañaga et al.) | QLF's bra–ket closure already pairs a forward history with its mirror | **convergence**, proved core |

<a id="v1"></a>

## V1. The antimatter truck — CPT as a theorem about words

**Reported.** On 24 March 2026, CERN's BASE-STEP team drove 92 trapped antiprotons around the site by
truck, the first road transport of usable antimatter. The aim is to move them to a magnetically
quieter lab and improve on BASE's comparisons, which already match the proton's charge-to-mass ratio
to 16 parts per trillion and its magnetic moment to about 1.5 parts per billion.

**QLF.** The antiparticle is the Hermitian conjugate read backwards (`antiparticle`, from
[`QLF_Majorana`](lean/QLF_Majorana.lean)). Section §8 of the module proves, for **every** word:

- `antiparticle_length`: the mirror has the same number of events. A mass read from the word's length,
  or from its count of gauge-fold pairs as in [`Higgs.md`](Higgs.md), therefore cannot tell the two apart.
  A mass read from closure *depth*, the greatest distance a history gets from its start, cannot
  either once the word closes: a count-balanced history and its mirror reach equally deep
  (`mirror_depth_eq`, [`QLF_MirrorDepth`](lean/QLF_MirrorDepth.lean)). For an open word the two depths
  can differ, by at most its distance from closure (`mirror_depth_gap_le`). The bound is attained:
  `++-` stands 1 from closure and reaches 2, its mirror `+--` reaches 1 (`mirror_depth_gap_sharp`).
- `charge3W_antiparticle`: the charge is exactly opposite.
- `junctionBaryon_antiparticle`: the baryon number on the junction is exactly opposite (Part II §1).

So BASE's mirror is structural: QLF has no parameter that could make the proton and antiproton
masses differ. **Prediction:** every BASE comparison stays null at any precision, including the 100×
improvement the transport is meant to enable. **Kill condition:** a reproducible proton–antiproton
mass, charge-to-mass or moment difference. The matter excess itself is a separate, open question
(baryogenesis, magnitude `η_B` open in [`Mysteries_Of_Physics.md`](Mysteries_Of_Physics.md) §3).

<a id="v2"></a>

## V2. Two liquids in every glass

**Reported.** A Stockholm team (*Science*, 26 March 2026) flash-melted glassy ices and probed the
liquid with an X-ray laser, finding a liquid–liquid critical point near 210 K and about 1,000 atm. A
City University of Hong Kong team (*Nature Physics*, 4 June 2026) let unsupervised machine learning
sort simulated water into a dense, disordered structure and a lighter, tetrahedral one that
continually turn into each other.

**QLF.** In [`Chemistry.md`](Chemistry.md) a bond is a shared closure, and water's valence rule gives
its four hydrogen-bond sites. The two structures are then two closure inventories: four shared
closures in a tetrahedron (open, ice-like) or a crowded arrangement with a fifth neighbour
(dense). Room-temperature water, lying beyond the critical point, is a superposition-of-ways: both
inventories happen, weighted by how many ways each closes.

This gives [`Mpemba.md`](Mpemba.md) something it lacked. Its stance is that the Mpemba effect is real
but preparation-specific, because relaxation depends on a hidden census rather than on temperature.
Water's two-structure population is a concrete candidate for that hidden census: two samples at one
temperature can carry different structure fractions. **Open:** a closure census that reproduces the
density maximum near 4 °C, and the prediction it would make for which preparations cool fastest.

**What is proved** (`density_maximum`, `no_anomaly_single`). In the simplest two-state model the open,
low-density fraction falls with temperature, shrinking the volume at rate `k`, while both structures
expand normally (coefficient `β`). If the open structure exists (`k > 0`), the volume has a strict
minimum, so the density a maximum, at `T₀ = k/2β > 0`. Without it (`k ≤ 0`), heating never shrinks
the liquid. So the density maximum *requires* the second structure: Röntgen's 1892 idea in one line.
The model fixes the mechanism, not the 4 °C; that number needs the census.

<a id="v3"></a>

## V3. Twins from the vacuum

**Reported.** STAR at Brookhaven (*Nature*, announced 4 February 2026) found `Λ`–`Λ̄` pairs from proton
collisions with spin correlation of about 18 ± 4%. Pairs emitted close together were fully aligned, as
virtual `ss̄` pairs in the vacuum should be; widely separated pairs lost the alignment.

**QLF.** A vacuum pair is a history joined to its own mirror, and `mirror_closes` proves every such
pair closes, for every word. That is count balance on twist histories, which carries full ZFA via
`count_balanced_pauli_closed`: the twist-level form of `SharedClosure`, which
[`ER_EPR_QLF`](lean/ER_EPR_QLF.lean) states on phase strings. A shared closure *is* entanglement, so the vacuum twins are entangled from birth, not by later interaction. When the
pair's members close separately with their surroundings (more interactions as they separate), the
shared closure is diluted into a larger one. That is decoherence in QLF, and it predicts exactly the
pattern seen: alignment survives when the twins stay close and fades when they spread. The video
notes STAR cannot yet say whether the surviving link is quantum entanglement or classical
correlation. QLF says it starts as entanglement. Whether it still is at the detector is the open part.

<a id="v4"></a>

## V4. Darkness faster than light

**Reported.** A Technion team (*Nature*, April 2026) filmed phase singularities in phonon polaritons
in hexagonal boron nitride at 3 fs resolution. Singularities of opposite twist approached each other,
sped up without limit and annihilated, outrunning light just before meeting, as Nye and Berry
predicted in 1974.

**QLF.** A singularity is a feature of the pattern, not a closure. In QLF only closures carry events,
and `no_ftl_in_epr` already shows that a connection between spacelike ends transmits nothing. So
superluminal singularities break nothing, for the same reason the moon-sweeping laser spot doesn't.
Pair creation and annihilation conserves twist: a vortex with its antivortex is the mirror pair of
V3, and closes (`pairs_balanced`, Part II §6). `vortex_speed_unbounded` proves the
divergence: if two singularities annihilate with separation `κ√s` (`s` the time left), their approach
speed `κ/(2√s)` exceeds every bound, the speed of light included, at some moment before they meet. The
square-root law is the generic local form of a pair annihilation (Nye and Berry); it is assumed here,
not derived from the twist census.

<a id="v5"></a>

## V5. Time crystals

**Reported.** NYU (*Physical Review Letters*, February 2026) levitated two unequal polystyrene beads
in a standing sound wave. Each pushes on the other unequally through scattered sound, and the pair
falls into a self-sustained oscillation. IBM, NIST and Basque Quantum (*Nature Communications*,
January 2026) built a two-dimensional time crystal on 144 qubits.

**QLF.** Two results apply.

- **Period doubling** (`period_doubling`): flip a spin with `σx` once per drive period and it returns
  only every second period, since `σx² = I` but `σx ≠ I`. That is the discrete time crystal's
  signature at the level of one spin. The many-body rigidity that makes the rhythm robust is not
  proved here.
- **Non-reciprocity is a shared closure.** The beads' unequal pushes look like a broken third law
  until the sound's momentum is counted. In QLF that is `countBalanced_append_iff` (Part II §3): the
  beads alone are open, and the field carries exactly the opposite imbalance. Newton's third law holds
  for the closure, not for the visible part of it.

<a id="v6"></a>

## V6. A lump of metal in two places

**Reported.** Vienna (*Nature*, 22 January 2026) showed interference of sodium clusters of 5,000–10,000
atoms (over 170,000 u), reaching a macroscopicity of 15.5, about ten times the previous record.

**QLF.** Superposition is parallel histories, and measurement is closure, with no separate collapse
([`Measurement_Problem.md`](Measurement_Problem.md)). A cluster that closes with nothing on its way
through the interferometer stays in superposition however massive it is. QLF already lists objective
collapse (GRW, CSL, Penrose) among the rivals that larger superpositions should progressively exclude
([`Completeness_Evidence.md`](Completeness_Evidence.md)). **Prediction:** no mass threshold for
interference. Only isolation limits it. **Kill condition:** a reproducible loss of contrast scaling
with mass that no decoherence channel accounts for.

<a id="v7"></a>

## V7. A tremor beneath every second

**Reported.** Bortolotti, Curceanu, Diósi, Manti and Piscicchia (*Physical Review Research*, January
2026) showed that CSL and Diósi–Penrose collapse can be written as random fluctuations of gravity.
Those fluctuations would give every clock an unavoidable jitter, around 10⁻²⁸ s (CSL) or 10⁻³¹ s
(Diósi–Penrose) per year, growing like a random walk.

**QLF.** QLF agrees that time has a grain. Time is synthesized one closure event at a time
([`Time.md`](Time.md)), so it is counted, not continuous. But the grain is a count, not noise. A
clock's elapsed time is an integer number of events, read with an error of at most one event however
long it runs; nothing accumulates. **Prediction:** no collapse-driven clock jitter, consistent with QLF's
no-collapse stance (V6). The two pictures differ in growth: collapse models predict uncertainty
rising like `√t`, QLF a bound that does not grow. Both halves are proved:
`tick_error_bounded` (counted time errs by less than one event, for every duration) and
`random_walk_unbounded` (a jitter `σ√t` exceeds every bound). Neither is measurable with present
clocks, but they disagree about growth, which is what a long-baseline comparison (pulsars against
atomic clocks, as the video suggests) would test.

<a id="v8"></a>

## V8. A clock inside the nucleus

**Reported.** In June 2026, Thorsten Schumm's group at TU Wien (with PTB) and Shiqian Ding's group at
Tsinghua independently locked lasers to the 8.3 eV thorium-229 nuclear transition in calcium fluoride
crystals: the first nuclear clocks. Vienna used theirs straight away to search for ultralight dark
matter and found none. The transition is expected to be thousands of times more sensitive to changes
in `α` than atomic clocks.

**QLF.** Two existing predictions are now tested by the most sensitive instrument there is.

- **No drift of `α`.** `α(d) = 1/(128 + d²)` depends on dimension only, with no time argument
  ([`QLF_FineStructureSubstrate`](lean/QLF_FineStructureSubstrate.lean)). **Kill condition:** any
  confirmed variation of `α` in nuclear-versus-atomic clock comparisons. `no_cosmological_drift_of_alpha`
  (once `True := trivial`) now proves that α changes exactly when the dimension `d` does, and
  `alpha_cannot_drift` proves the continuous form: a continuous history of `α` whose every value is `1/(128 + d²)` for some
  natural `d` is constant. The value set is countable, so it contains no interval for `α` to move
  through. A measured drift would therefore show `α` is not a substrate count.
- **No ultralight dark-matter field.** QLF predicts no dark-matter particle or field (Part II §8), so
  Vienna's null is the expected result.

**Update, December 2026.** The two teams share the Physics World 2026 Breakthrough of the Year
([PTB][pwboty]), and the nuclear clock is also in *Science*'s 2026 top ten ([S&T Daily][sci10]). There
are now three working devices:

| Clock | Instability | What it reports |
|---|---|---|
| TU Wien / PTB ([arXiv:2606.04997][thwien]) | `3·10⁻¹²/√(τ/s)` | no dark-matter oscillation; frequency drift against Yb⁺ of `(2 ± 4)·10⁻¹⁴` per day over about 23 hours, consistent with zero |
| Tsinghua ([arXiv:2606.08870][thtsinghua]) | `5·10⁻¹³/√(τ/s)` | two separately made crystals agree at the `10⁻¹³` level |
| USTC ([arXiv:2610.10056][thustc]) | `1.3·10⁻¹¹/√(τ/s)` | locked for 30 hours; line b reads `12.2 ± 4.1` kHz above Vienna and `7.2 ± 5.3` kHz above JILA |

*What sets the last digits does not matter.* `countable_valued_cannot_drift` proves the same for any
countable set of values, and `history_reading_cannot_drift` for any rule that reads `α` off a finite twist
history, corrections beyond `1/137` included. So a confirmed smooth drift would count against `α` being set
by discrete substrate states at all, not only against the leading formula. Two things are assumed, not
derived: that the measured `α` is such a reading, and that it varies continuously. A sudden jump between
two values is not excluded.

*Status of the prediction.* The first drift number is null, as `alpha_cannot_drift` requires. With a
nuclear sensitivity of `10⁴` it reads `(2 ± 4)·10⁻¹⁸` per day for `ln α`. That is not yet the strongest
limit: Yb⁺ and Sr atomic clocks, compared over years, give `(1.8 ± 2.5)·10⁻¹⁹` per **year**
([arXiv:2301.03433][filzinger]). The nuclear clock's advantage in sensitivity still has to be turned
into running time.

*What does not count against it.* The USTC offsets are differences between crystals and laboratories.
The authors cannot yet separate temperature, lock-point and sample shifts. An offset between two samples
is not a drift. The kill condition above stands as written: a confirmed variation in **time**, seen
against atomic clocks.

<a id="v9"></a>

## V9. Is there anything inside a quark?

**Reported.** CMS (26 March 2026) compared dijet angular distributions from 138 fb⁻¹ at 13 TeV with
the most precise Standard Model predictions and found agreement. Quark compositeness is excluded below
17 or 37 TeV depending on the model. Searches for extra dimensions, quantum black holes, dark-matter
mediators and axion-like particles found nothing.

**QLF.** In the §30 signature a quark is one twist (the down quark adds one gauge twist), and a twist is
a single closure event. QLF's quarks are therefore point-like down to the event scale, the Planck scale,
not some intermediate preon scale. **Prediction:** no compositeness signal at any collider energy. The
other CMS nulls match QLF's predicted absences: no axion, no fundamental dark-matter particle
([`Mysteries_Of_Physics.md`](Mysteries_Of_Physics.md) §6), and no Higgs-sector new physics
([`Higgs.md`](Higgs.md)).

<a id="v10"></a>

## V10. The universe ending in a ring of atoms

**Reported.** Tsinghua (*Physical Review Letters*, 27 March 2026) prepared an even ring of Rydberg
atoms in the higher of two alternating patterns, tilted by site-resolved lasers, and watched it decay
to the lower one through bubble nucleation. The decay rate followed Coleman's exponential dependence
on the inverse tilt. The ring had to be even for the alternating pattern to close.

**QLF.** `ring_closes_iff_even` proves the ring point: an alternating ring is a closure exactly when its
number of sites is even. An odd ring forces a defect somewhere. It is the same parity rule as
contacts at odd sequence separation in [`Protein_Folding.md`](Protein_Folding.md).

On our own vacuum: the Standard Model's metastability comes from running the Higgs quartic up to the
Planck scale ([`Higgs.md`](Higgs.md)), the kind of continuum extrapolation QLF says fails at the event
scale. In QLF the vacuum is the closure, zero free action, and no history has less than zero
imbalance. **Conjecture:** our vacuum is absolutely stable, not metastable. Not testable now, and not
proved here.

<a id="v11"></a>

## V11. Crystals made of spacetime

**Reported.** Christian Ecker, Florian Ecker and Daniel Grumiller (*Physical Review Letters*, May 2026)
found exact formulas for Choptuik's discretely self-similar critical solutions by solving gravity in
the limit of many dimensions and working back. At threshold, the solution repeats on ever smaller
scales; just above it, black-hole mass scales as a power (`γ ≈ 0.37`) of the distance from threshold,
with no lower limit, and the exact threshold hosts a naked singularity.

**QLF.** QLF puts a floor under that. A finite region holds finite information
([`QLF_Realizability`](lean/QLF_Realizability.lean)), so initial data can be tuned only to finite
precision. `critical_mass_floor` proves the consequence: with `B` bits of tuning, the mass is at least
`C·2^{−γB} > 0`. Arbitrarily small black holes and the naked singularity both need infinite tuning,
which no realizable region has. The physical floor is the Planck mass, where a closure becomes its own
horizon ([`Planck_Scale.md`](Planck_Scale.md)). Discrete self-similarity itself is the continuum face
of QLF's self-similar closures ([`self_similar_closures.py`](self_similar_closures.py)), though nothing
here derives the echo period `Δ ≈ 3.44`.

<a id="v12"></a>

## V12. A bridge between two directions of time

**Reported.** Gaztañaga, with Kumar and Marto (*Classical and Quantum Gravity*, January 2026), read the
Einstein–Rosen bridge as a pairing of a forward-in-time and a backward-in-time component of a quantum
field in curved spacetime, not as a tunnel. Information crossing a horizon keeps evolving in the mirror
direction. The video presents it as a debated proposal.

**QLF.** This is the closest convergence in the list, and QLF reached it independently. In
[`BraKetRhoQuCalc`](lean/BraKetRhoQuCalc.lean) a ket is a forward history and a bra its time-reversed
mirror; ZFA balance *is* bra–ket well-typedness. [`Reversibility.md`](Reversibility.md) identifies
time reversal with the Hermitian conjugate. `mirror_closes` now proves the general form: **any history
joined with its time mirror closes**. And [`ER_EPR_QLF`](lean/ER_EPR_QLF.lean) identifies the bridge
with a shared closure. So in QLF the Einstein–Rosen bridge is a closure of a history with its mirror,
which is the temporal reading Gaztañaga proposes. The cosmological claims (a bounce, relic black holes
as dark matter, the CMB parity asymmetry) are theirs, not QLF's.

<a id="part-ii"></a>

# Part II — Other 2026 results

## At a glance

| # | Result (2026) | QLF's prior view | What is new here | Status |
|---|---|---|---|---|
| [1](#p1) | Baryon number carried by a gluon junction (STAR, *Science*) | Baryon number is a 3-axis winding ([`QLF_BaryonWinding`](lean/QLF_BaryonWinding.lean)) | The windowed winding reads the neutron as `B = 0`. Read on the junction, `B = 1` and no flavour change can move it | **proved**, and a correction |
| [2](#p2) | Doubly charmed baryons `Ξcc⁺`, `Ωcc⁺` (LHCb) | `Q = (2/3)N − n_g` ([`QLF_QuarkSignature`](lean/QLF_QuarkSignature.lean)) | The charge ladder `3Q = 6 − 3k` with `B = 1` on every rung; charge is generation-blind | **proved** |
| [3](#p3) | Entangled Z pairs from Higgs decay (ATLAS) | Entanglement is a shared closure ([`ER_EPR_QLF`](lean/ER_EPR_QLF.lean)) | Two histories close together iff their action vectors are opposite on every axis; an open child forces an open partner | **proved** |
| [4](#p4) | Dissipationless 1-D transport (TU Wien) | Conservative logic is free ([`QLF_Fredkin`](lean/QLF_Fredkin.lean)) | Elastic 1-D collisions are permutations: the whole velocity distribution is conserved | **proved** |
| [5](#p5) | Altermagnetism in thin, tunable films | Handedness and count balance ([`QLF_Handedness`](lean/QLF_Handedness.lean)) | The d-wave splitting is the only one that is inversion-even and odd under the axis swap | **proved** |
| [6](#p6) | Quantum Shapiro steps in cold atoms | Vorticity quantised to `±1` per cell ([`Navier_Stokes_Geometry.md`](Navier_Stokes_Geometry.md)) | `n` vortex–antivortex pairs close for every `n`; the step index is a closure count | **proved** (structural) |
| [7](#p7) | IceCube and the 2026 Nobel Prize (Halzen) | Neutrino is Majorana; mixing angles open ([`Beta_Decay_Neutrino_Nature.md`](Beta_Decay_Neutrino_Nature.md)) | μ–τ symmetric mixing sends a `1:2:0` source to exactly `1:1:1` | **proved**, conditional on μ–τ symmetry |
| [8](#p8) | A single unexplained event at LZ | No dark-matter particle ([`DarkMatter.md`](DarkMatter.md)) | Kill condition stated | **test pending** |
| [9](#p9) | `B → Kπμμ` tension, "charming penguins" (LHCb) | No new particles; hadronic sector open | GIM: only mass differences enter; the tension should resolve inside the Standard Model | **proved** (GIM); prediction falsifiable |
| [10](#p10) | Vacuum-enhanced superconductivity in a cavity (NbSe₂) | The Casimir effect as a finite census ([`QLF_Casimir`](lean/QLF_Casimir.lean)) | A passive wall never adds a way to close, nor raises the signed return averaged over the cavity ([`QLF_CavityBound`](lean/QLF_CavityBound.lean)); it can remove the cancellation | walls **proved**; `T_c` an **open bridge** |
| [11](#p11) | A 40-year-old CFT energy ladder measured (Caltech) | Ising exponents tested ([`ising_exponent_test.py`](ising_exponent_test.py)) | Where QLF would have to reproduce it | **open** |
| [12](#p12) | Pair density waves in UTe₂ | Cooper pairs as shared closures ([`Carbon_Superconductivity.md`](Carbon_Superconductivity.md)) | A reading only | **open** |
| [13](#p13) | CCC+TL consistency studies: BBN, rotation curves and clocks | Cosmic tick count N remains open ([`AgeOfUniverse.md`](AgeOfUniverse.md)) | External 2023 age benchmark reproduced; a QLF bridge falsification program is specified | **numerical reference with independent rerun report; B-OPEN** |

<a id="p1"></a>

## 1. The baryon junction — a correction to QLF, and STAR agrees with it

**The result.** STAR at RHIC tracked baryon number and electric charge through collisions. Baryon
number reaches mid-rapidity about twice as often as the stopped valence quarks predict. The paper
argues that baryon number is carried by the Y-shaped gluon junction joining the three quarks, the
Rossi–Veneziano picture, not by the quarks themselves ([*Science* 393, 727 (2026)][star]).

**What QLF had.** [`QLF_BaryonWinding`](lean/QLF_BaryonWinding.lean) defines baryon number as a signed
linking over every 3-twist window: `+1` for a window spanning `x, y, z` cyclically, `−1`
anticyclically, `0` otherwise. A gauge twist has no axis, so any window touching one counts `0`.

**What we found.** QLF's own neutron word, `udd = >^+/+` from
[`QLF_QuarkSignature.nucleon_charges`](lean/QLF_QuarkSignature.lean), has windowed baryon number
**0** (`windowed_neutron_zero`). Each down quark's `+` breaks the windows on either side of it. The
windowed definition is therefore not a baryon number for the full quark signature. It is one only for
words with no interleaved gauge twists, which is how it was calibrated (`baryon_proton` uses `>^/`).

**The fix, and what it proves.** Read the winding on the **junction**, the spatial projection of the
word with every gauge twist removed:

- `junction_nucleons`: proton and neutron both have `B = 1`.
- `junction_insert_gauge`: inserting a gauge twist anywhere leaves junction baryon number unchanged,
  for every word. A W emission or a `u ↔ d` conversion cannot move it. `junction_beta_decay` is the
  instance `n → p`.
- `junction_antiproton`: the antibaryon has `B = −1`, so dagger-oddness survives the projection.

**Migrated.** `junctionBaryon` is now QLF's baryon number, defined in
[`QLF_BaryonWinding`](lean/QLF_BaryonWinding.lean) beside the windowed winding it refines, and
`QLF_Baryogenesis` and `QLF_QuantumBlackHole` state their results on it. On gauge-free words the two
agree (`junctionBaryon_eq_of_noGauge`), so no earlier calibration changed. The windowed sum remains
the geometric winding (`circulation`, `perpChirality`).

So in QLF baryon number lives on the three-axis skeleton, and the flavour and charge twists hang off it
without touching it. That is the substrate form of STAR's claim, which QLF reached independently: the
carrier is the junction, not the valence flavours. A spatial twist carries both colour axis and
direction, so the junction is not "glue without quarks". It is the colour structure with flavour
stripped off, the part of the word that `QLF_ColourFlux` already treats as colour.

**What it does not settle.** STAR's evidence is a stopping excess in collisions. QLF has no transport
model to predict the factor of two, so this is agreement on the carrier, not on the number.

<a id="p2"></a>

## 2. Doubly charmed baryons — the charge is blind to generation

**The result.** LHCb's Run 3 detector observed `Ξcc⁺ (ccd)` above 7σ, its first new particle
([arXiv:2603.28456][xicc]). In September it reported `Ωcc⁺ (ccs)` at 8.7σ ([arXiv:2609.21921][omcc]).

**What QLF proves.** The §30 signature gives charge and colour, not generation. A charm quark has the
up quark's word, and generation lives in the fold depth ([`QLF_QuarkMass`](lean/QLF_QuarkMass.lean)).
With one up-type quark per colour axis and `k` down-type conversions:

- `baryon_charge_ladder`: `3Q = 6 − 3k` for every `k`. So `Ξcc⁺⁺` and `Δ⁺⁺` have `+2`; `Ξcc⁺`, `Ωcc⁺`
  and `p` have `+1`; `n` has `0`; `Ω⁻` and `Δ⁻` have `−1`.
- `baryon_ladder_junction`: every rung is one baryon on the junction (from §1).
- `doubly_charmed`: the LHCb states' charges and baryon numbers, decided.

This is a consistency check that QLF passes, not a prediction. Any quark model gets these charges. What
it shows is that the 2026 states need nothing the signature lacks, and that the §1 correction is what
gives them `B = 1`.

<a id="p3"></a>

## 3. Entangled Z bosons — a shared closure forces anti-correlation

**The result.** ATLAS measured spin correlations in `H → ZZ* → 4ℓ` and rejected a non-entangled
alternative at about 4.7σ: the first entanglement measured between massive vector bosons
([arXiv:2603.26463][atlas]).

**What QLF had.** [`ER_EPR_QLF`](lean/ER_EPR_QLF.lean): two histories are entangled iff their joint
history closes (`SharedClosure`, stated on phase strings). The theorems below are its twist-level form:
they prove count balance, which carries full ZFA by `count_balanced_pauli_closed`.

**What QLF proves.**

- `countBalanced_append_iff`: two histories close together iff their signed action vectors are
  **exactly opposite on every axis**. That is perfect anti-correlation, which a spin-0 parent imposes
  on its products.
- `forced_sharing`: if the parent closes and one child does not close by itself, the other cannot
  either. The closure is irreducibly shared, not a product of two closures.
- `vector_pair_shared`: an explicit witness with two open vector words that close only together.

**Scope.** The witness words are illustrative. QLF has no derived Z-boson word, and the theorem says
nothing about the measured *degree* of entanglement (the 4.7σ figure is a statistic of a specific
non-entangled alternative). What it says is that a closed parent leaves its products no way to be
separately closed, so "the Higgs's Z bosons are entangled" is structural in QLF, not a surprise.

<a id="p4"></a>

## 4. A quantum Newton's cradle — conservative logic in mechanical form

**The result.** TU Wien confined rubidium atoms to a one-dimensional line. Energy and mass flowed
through it with diffusion practically absent, even after many collisions ([TU Wien][tuwien]).

**What QLF had.** [`QLF_Fredkin`](lean/QLF_Fredkin.lean): a conservative gate is a permutation, so it
preserves the twist multiset and costs nothing. Only retained garbage costs `log 2` per bit.

**What QLF proves.** An equal-mass elastic collision in one dimension exchanges the two velocities
(momentum and energy conservation leave no other outcome). Modelled as `collide`:

- `collide_perm`, `run_perm`: any sequence of collisions is a permutation of the initial velocities.
- `run_count`: **the whole velocity distribution is invariant.** The gas cannot relax to a thermal
  distribution it did not start in.
- `run_conserved`: every additive charge `Σ f(vᵢ)` is conserved, including momentum, energy and every
  higher power, so there are infinitely many conservation laws, the signature of integrability.
- `collide_involutive`: each collision undoes itself. Nothing is merged, so by the Fredkin ledger
  nothing is paid, and there is no dissipation.

**Scope.** The real gas is quantum (Lieb–Liniger) and only near-integrable. The theorem is the
classical skeleton: it explains why diffusion vanishes and why thermalisation needs something to break
the permutation structure (unequal masses, a transverse degree of freedom, three-body collisions).
The bound on how fast weak breaking thermalises is not derived here.

<a id="p5"></a>

## 5. Altermagnetism — the d-wave pattern is forced

**The result.** Several 2026 groups reported altermagnetic spin splitting in thin and tunable
materials. Examples are tuned RuO₂ (Minnesota, *PNAS*) and layered Co₁/₄TaSe₂ (UCF). An altermagnet has
zero net magnetisation, like an antiferromagnet, but its bands are spin-split, like a ferromagnet's
([UMN][umn], [APS 2026][aps-alt]).

**What QLF proves.** Put the splitting on the twist alphabet as `altSplit` (`+1` along `x`, `−1` along
`y`, `0` elsewhere):

- `alt_compensated`, `alt_nonzero`: zero net moment, yet a nonzero split.
- `alt_inversion_even`: unchanged under `k → −k` (conjugation keeps the axis).
- `alt_swap_odd`: reversed by the `x ↔ y` swap, the 90° rotation that, combined with a spin flip, is
  an altermagnet's defining symmetry.
- `dwave_forced`: **any** splitting that is inversion-even and odd under the swap is a multiple of
  `altSplit`. The swap alone forces the off-plane and gauge directions to zero. So given the symmetry,
  the d-wave pattern is the only option, not one choice among several.
- `uniform_not_swap_odd`: a ferromagnetic (uniform) splitting cannot carry the symmetry.

This is QLF's count-balance versus order distinction on a magnet. Count balance (zero net moment) does
not mean nothing is there: the structure lives in *how* the balance is arranged across axes.

<a id="p6"></a>

## 6. Quantum Shapiro steps — the step index counts closures

**The result.** Two teams (LENS/Florence with Fermi gases, Kaiserslautern with a BEC) drove a moving
barrier through a cold-atom Josephson junction and saw quantised Shapiro steps. In the Florence account,
each step corresponds to a definite number of vortex–antivortex pairs nucleated per drive cycle
([Physics World][shapiro]).

**What QLF proves.** A vortex is the closed plaquette `^<v>` and an antivortex its conjugate.

- `pairs_balanced`: `n` pairs form a count-balanced (closed) history **for every `n`**: zero net
  circulation per cycle, however high the step.
- `pairs_length`: the step index is recoverable as a count, `n` pairs being `8n` twists.

The physics is that the chemical-potential step `Δμ = n·hν` is quantised because `n` counts closures.
The proof is structural and modest: it shows the pair picture is consistent at every step, not that the
drive selects step `n`.

<a id="p7"></a>

## 7. IceCube and the 2026 Nobel Prize — what μ–τ symmetry would buy

**The result.** Francis Halzen received the 2026 Nobel Prize for IceCube and its discovery of
high-energy neutrinos of astrophysical origin ([Nobel press release][nobel]). IceCube's flavour
composition at Earth is consistent with `1 : 1 : 1`.

**What QLF has.** The neutrino is Majorana ([`QLF_Majorana`](lean/QLF_Majorana.lean)), and there are
exactly three angles and one CP phase. The angle **values** are open
([`Standard_Model.md`](Standard_Model.md) §4.2).

**What QLF proves.** `flavour_ratio_mu_tau`: for **any** doubly stochastic weights `w α i = |U_αi|²`
whose μ and τ rows agree, the oscillation-averaged transfer carries a pion-decay source `1 : 2 : 0`
to **exactly** `1 : 1 : 1`. No angle values enter; only the μ–τ equality does.

**What it means for QLF.** The theorem states exactly what a derivation of μ–τ symmetry would buy:
exact `1 : 1 : 1` at the source-to-Earth level, with departures at the size of `θ₂₃ − 45°` and `θ₁₃`.
QLF reads generations as the three spatial axes ([`QLF_Generations`](lean/QLF_Generations.lean)),
and an axis-swap symmetry between two of them would be μ–τ symmetry, but that is a conjecture. With the
measured angles, μ–τ symmetry is broken at a few percent, below IceCube's present flavour resolution.

<a id="p8"></a>

## 8. LZ's single event — a test QLF could fail

**The result.** On 1 September 2026 LUX-ZEPLIN reported one nuclear-recoil event that known
backgrounds explain poorly. Reports put it near 2.6σ, implying a WIMP mass of at least about
200 GeV if real. The collaboration was explicit that one event is not a discovery ([Berkeley Lab][lz]).

**QLF's position.** [`Mysteries_Of_Physics.md`](Mysteries_Of_Physics.md) §6 lists *a fundamental
dark-matter particle* as **predicted absent**. Dark matter is denser logic near masses, and the radial
acceleration relation is derived and benchmarked retrospectively on SPARC ([`DarkMatter.md`](DarkMatter.md)).

**Kill condition, stated before the data.** If LZ, XENONnT or PandaX confirm a WIMP-like recoil signal
at ≥ 5σ, with a spectrum and rate that a single dark-matter mass fits across detectors, the "no
dark-matter particle" null is **falsified**. QLF's derived RAR would survive only as a description of
the baryonic sector beside a real particle. One event at 2.6σ moves nothing. It is recorded here so the
outcome cannot be rationalised after the fact.

**Status, 24 December 2026.** Unchanged. We found no published background explanation and no second
event. Theory preprints offer new-physics readings, for example atmospheric neutrinos up-scattering
into a new heavy particle ([arXiv:2609.04185][lznu]).

<a id="p9"></a>

## 9. The B-meson tension — a prediction of no new particle

**The result.** An analysis of `B → Kπμμ` disagrees with the Standard Model, and the tension is tied
to "charming penguins": charm-loop contributions that are hard to compute ([Phys.org][penguin]).

**QLF's position, as a falsifiable null.** QLF predicts no supersymmetric partners, no axion and no
fundamental dark-matter particle ([`Mysteries_Of_Physics.md`](Mysteries_Of_Physics.md) §6). The same
economy predicts no Z′ or leptoquark behind flavour anomalies. CKM unitarity is closure
([`QLF_CKM`](lean/QLF_CKM.lean)), and the hadronic sector is QLF's open frontier, the same frontier as
muon `g − 2` ([`g_minus_2.md`](g_minus_2.md)). `gim_shift` and `gim_degenerate` prove the
GIM mechanism in QLF's unitarity-as-closure form: if the CKM factors of a flavour-changing loop sum to
zero, the loop depends only on mass differences and vanishes for degenerate masses. What survives in
`b → s` is the top term and the charm term, and the charm term is exactly the hadronically uncertain
"charming penguin". **Prediction:** the tension resolves within the Standard Model as the charm-loop
contribution is pinned down. **Kill condition:** a 5σ deviation in a
clean channel (one with negligible charm-loop contamination, such as `B_s → μμ` or lepton-universality
ratios) that a new mediator fits.

<a id="p10"></a>

## 10. Vacuum-enhanced superconductivity — a reading, and the disputed point

**The result.** A USTC team put six-layer NbSe₂ in a terahertz "dark" cavity and saw `T_c` rise by up to
5.4%, with a resonant enhancement when the cavity mode matched the superconducting fluctuations
([*Nature* 2026][nbse2]). A theory preprint argues that within minimal cavity electrodynamics, vacuum
fluctuations in a passive cavity can only *suppress* `T_c` ([arXiv:2608.14784][nogo]).

**The QLF reading.** [`QLF_Casimir`](lean/QLF_Casimir.lean) treats a cavity as a finite census:
the walls change which closures exist, and the force is a finite difference of censuses. In QLF's terms
a cavity changes how many ways a closure can happen, so it can change which closure happens first.
Whether that raises or lowers `T_c` is a sign the census would have to compute. The no-go preprint says
the minimal-coupling sign is negative, so a QLF account of the enhancement would have to come from
outside minimal coupling, where the experiment's own resonance points.

**What is proved about passive walls.** Take a wall to be a set of forbidden sites on the closure walk
that changes nothing else ([`QLF_CavityWalls`](lean/QLF_CavityWalls.lean),
[`QLF_CavityBound`](lean/QLF_CavityBound.lean)). At each return length `2m`:

- **It never adds a way to close** (`waysIn_le_ways`).
- **It can remove exactly the cancellation.** Call a site *silent* when two or more of its three spatial
  coordinates are odd. The signed amplitude between a silent site and the origin is zero at every length
  (`amp_silent_zero`), so closing any or all silent sites leaves the signed census exactly unchanged
  (`ampIn_eq_amp`). With all of them closed, every surviving closure has the same phase
  (`ampIn_eq_waysIn`). So `|A_{2m}|` *is* a number of histories, the closures that never visit a silent
  site: `8, 120, 2144, 41896, …` out of `8, 168, 5120, 190120, …`
  (`signed_census_counts_quiet_closures`).
- **No finite cavity gains on average.** Whatever its shape, the signed returns `|A|` summed over its
  sites are at most what the same number of sites have in free space (`cavity_average_le_free`).
- **No wall raises the growth rate.** Between any two sites the gain over the free return is at most the
  polynomial factor `2(2m+1)⁴` (`cavity_gain_polynomial`).

Whether some wall could raise the return at one single site is not decided. None did in
[`cavity_walls.py`](cavity_walls.py): all 1,288 one-site walls and a search over thousands of shapes, to
length 12.

So in this model a passive cavity can raise the *coherent share* of the closures, up to all of them, but
not the average signed return itself. That is on the side of the no-go preprint, and it says where an
enhancement would have to come from: a cavity that does more than forbid sites (a resonant one adds
phases or closures of its own), or a `T_c` that follows the share rather than the total. Which of these a
real cavity does is the open bridge; no `T_c` is derived here.

<a id="p11"></a>

## 11. The conformal energy ladder — where QLF would have to reproduce it

**The result.** Caltech's Endres group used chains of strontium Rydberg atoms as a quantum simulator
and measured the energy ladders of two conformal field theories. Theory had predicted the rungs' fixed
ratios about 40 years earlier, but no experiment had measured them ([ScienceDaily][cft]).

**QLF's position.** QLF claims that continuum field theory is a rendering of the finite census
([`TheContinuum.md`](TheContinuum.md)). A CFT's scaling dimensions are universal numbers, so the
rendering claim implies they are census data. The Ising exponent test
([`ising_exponent_test.py`](ising_exponent_test.py)) is the nearest existing work. The measured ratios
are now a target: a closure census of the critical chain should give the Ising tower (`0, 1/8, 1`) in
the stated ratios. Until it does, this is **open**.

<a id="p12"></a>

## 12. Pair density waves in UTe₂ — a reading only

A July 2026 *PNAS* paper finds charge-density-wave peaks in UTe₂ that track a pair density wave coupled to
uniform superconductivity ([arXiv:2603.08688][pdw]), while a hard X-ray study sees no bulk CDW
signature ([NIST][nist]). In QLF a Cooper pair is a shared closure
([`Carbon_Superconductivity.md`](Carbon_Superconductivity.md)), and a pair density wave is a pair whose
closure balances over a wavelength rather than at each site. That is a reading, not a result, and the
experimental picture is itself unsettled.

<a id="p13"></a>

## 13. CCC+TL in 2026 — a test program for the age/redshift bridge

**Reported.** Gupta and Samaras published a conditional BBN consistency study in [Universe 12(7), 193](https://doi.org/10.3390/universe12070193), 26 June 2026, highlighted by the [University of Ottawa on 6 November](https://www.uottawa.ca/faculty-science/news-all/theory-predicting-older-universe-without-dark-matter-dark-energy-passes-key-cosmological). The light-element result relies on matched expansion, interaction and neutron-decay scalings. It is a model consistency test, not a measurement that the universe is 26.7 Gyr old; that age comes from Gupta's 2023 model.

The 2026 [SPARC paper](https://arxiv.org/abs/2608.11575v1) uses inverse reconstruction with a fitted turn-off density per galaxy. The [chronometer paper](https://arxiv.org/abs/2606.27391v1) and [pulse-stretch paper](https://arxiv.org/abs/2609.10582v1) introduce phenomenological calibration/stretch proposals. Each needs a separate operational test; these publications do not automatically close one another's assumptions.

**QLF's prior position.** [AgeOfUniverse.md](AgeOfUniverse.md) leaves N undetermined and uses H0 calibration. Its finite-positive-age theorem does not determine a numerical cosmic age. QLF's [SPARC benchmark](SPARC.md) is a forward RAR calculation with declared global inputs, a different task from the inverse CCC comparison.

**Work in this repository.** [Gupta_CCC_TL.md](Gupta_CCC_TL.md) reproduces the external 2023 age equations with published fitted inputs: 26.6672, 5.8325 and 3.4633 Gyr at observed z=0,10,20, within the frozen abstract-precision tolerance. The present-age hundredth in Table 1 is unresolved: a [follow-up audit](verification/gupta-clock-conventions/README.md) excludes parameter rounding and records a rounded megaparsec constant as an unconfirmed candidate. The [execution record](verification/gupta-ccc-tl/README.md) identifies the self-run scope; nine clock/redshift algebraic statements have passed Lean CI with exact axiom footprints. These statements do not select a physical clock map or promote an empirical QLF result.

**What can fail.** A selected QLF clock/redshift map must preserve finite clock records and independently select its evolution and scale. Compare ages only after fixing the same operational clock. A scoped invariant obstruction rejects that map; absent selection leaves it underdetermined. Matched SPARC and 2026 BBN/clock tests remain unexecuted. Status: external numerical reference established at self-run scope; QLF bridge **B-OPEN**.

<a id="part-iii"></a>

# Part III — Late 2026

Results that appeared, or were widely recognised, after Parts I and II were written. The nuclear-clock
news is under [V8](#v8), and the LZ status under [§8](#p8).

| # | Result (late 2026) | QLF's prior view | What is new here | Status |
|---|---|---|---|---|
| [14](#p14) | Past values of two conjugate quadratures inferred below the Heisenberg bound (Shanxi, Fudan, Copenhagen) | A closure is read from both ends; the bound is on a one-ended state | The scope of the bound: prediction, not retrodiction | **consistency**; a reading |
| [15](#p15) | X(2370) as a glueball-dominated particle (BESIII) | Every closure is a colour singlet; three gluons meet as a Borromean triple | A gluon triple joined to its mirror closes with `B = 0` and `Q = 0`; the word cannot yet tell gluons from quarks | **proved** (closure); identification **open** |
| [16](#p16) | One-positron quantum cyclotron (Northwestern) | The antiparticle is the time-mirror | A second, sharper CPT test for V1's theorem | null predicted; **test pending** |
| [17](#p17) | Superconductivity onset near 270 K in La–Sc–H (Mainz/Hamburg, Jilin) | Cooper pairs as shared closures | What a closure account would have to compute | **open** |
| [18](#p18) | Pure QLF results: theorems, not experiments | n/a | Each with its module, pull request and status | **proved**, with scope |

<a id="p14"></a>

## 14. Retrodiction below the Heisenberg bound — what the bound is about

**The result.** Li, Duan, Jia, Mølmer and Xiao ([arXiv:2611.08104][retro], November 2026) continuously
and weakly monitored a spin oscillator of `5.17 × 10¹⁰` rubidium atoms. Using the measurement record from
both before and after a moment, they inferred the values of two non-commuting quadratures at that moment.
The product of the two spreads was `1.01 ± 0.15` dB below the Heisenberg bound, for over 1.4 hours. With
the earlier record alone, the spreads were at best at the standard quantum limit. A 2020 experiment had
shown the same effect with pulsed measurements ([*Nature Communications* 11, 5658][retro2020]).

The authors are careful about what this means. These are conditional estimates of past outcomes, not joint
projective measurements, so quantum mechanics is not violated. The Heisenberg relation bounds how well a
state **predicts** two incompatible outcomes. It never bounded how well a past outcome can be inferred
once later data are in.

**The QLF reading.** The method pairs a state carried forward from the past with an effect carried back
from the future. In QLF a ket is a forward history and a bra its mirror
([`BraKetRhoQuCalc`](lean/BraKetRhoQuCalc.lean)), and a closed history can be read from either end:
every reversed reading of the census is the census (`every_reading_is_the_census`,
[`QLF_TimeReversalPerspective`](lean/QLF_TimeReversalPerspective.lean)). An open history has one end
fixed, and the bound applies to it. A history held at both ends has more fixed, so its middle has less
freedom. That agrees with the experiment. The size of the reduction is not derived here.

**Kill condition.** A reproducible product below the bound from the earlier record **alone**. This would
break standard quantum mechanics as well as QLF, so passing it does not favour QLF over the standard
theory.

The one-sided and two-sided forms of the bound are proved in
[`QLF_TwoSidedUncertainty`](lean/QLF_TwoSidedUncertainty.lean) and explained in
[`UncertaintyPrinciple.md`](UncertaintyPrinciple.md) §3b.

<a id="p15"></a>

## 15. A particle made of glue? — X(2370)

**The result.** BESIII reported at ICHEP on 5 August 2026 that the dominant constituent of `X(2370)` is
the lightest pseudoscalar glueball ([IHEP][glueihep], [arXiv:2607.20366][gluebes]). The evidence is
cumulative:

- its quantum numbers are `0⁻⁺`, above 9.8σ (2024);
- its mass, `2395 ± 11 (+26/−94)` MeV in the 2024 analysis, matches a lattice prediction of `2395 ± 14` MeV
  for a pseudoscalar glueball ([CERN Courier][gluecourier]);
- the decay to `K*(892)K̄` is absent, as expected of a flavour singlet: the signal is 0.1σ, with an upper
  limit.

The result is in the 2026 top tens of both *Science* ([S&T Daily][sci10]) and Physics World
([Xinhua][pw10]).

**It is not settled.** Zhang, Wan and Qiao argue that being a flavour singlet does not single out a
glueball: a hybrid, a tetraquark and a three-gluon glueball all fit, and the hybrid fits the decay ratios
best ([arXiv:2609.05908][gluedoubt]). The CERN Courier reports a `ΣΣ̄` molecule proposal too, and notes that the
continuum lattice spectrum it is compared with leaves out quarks.

**What QLF has.** Every closure is a colour singlet (`closure_is_colour_singlet`), and three spatial gluons
meet exactly when they form a Borromean triple, one twist on each axis with a common orientation
(`spatial_vertex_iff_borromean`, [`QLF_ColourClosure`](lean/QLF_ColourClosure.lean)). Gluons therefore
carry **spatial** twists. The gauge twists `+` and `−` are colour-trivial (`colourVec_gauge`,
[`QLF_QuarkSignature`](lean/QLF_QuarkSignature.lean)), so a glueball is not a pure-gauge-twist history.

**What is proved.** `borromean_mirror_neutral`: each of the twelve Borromean triples, joined to its
mirror, is a closure of six spatial twists with baryon number 0 and charge 0. So the substrate has closed,
neutral histories built only from the three-gluon vertex.

**What is open.** The same letters `>^/` are the junction of a baryon (`baryon_proton`). A QLF word does not yet
say whether its spatial twists are gluons or valence quarks, so QLF cannot tell a glueball from a hybrid or a
tetraquark. That is exactly the question in dispute at BESIII. Nor does QLF derive the `0⁻⁺` assignment or
the mass. [`YangMills_MassGap_QLF.md`](YangMills_MassGap_QLF.md) §7 sets out what a derived glueball mass
would need. **Kill condition:** a free, colour-charged state, which `colour_charged_not_closed` excludes.
Standard QCD excludes it too.

<a id="p16"></a>

## 16. One positron, held for a month

**The result.** Gabrielse's group at Northwestern held a single positron in a Penning trap and resolved its
lowest quantum states: the first one-positron quantum cyclotron ([*Phys. Rev. Lett.* 137, 173001][positron],
21 October 2026; [arXiv:2605.08147][positronarxiv]). **They have not yet measured its magnetic moment this
way.** The aim is one part in `10¹³`, matching the electron, which would test CPT in leptons more than 30
times better than before.

**QLF.** This is [V1](#v1) again with leptons. The positron's word is the electron's time-mirror, with the
same length and opposite charge, for every word (`antiparticle_length`, `charge3W_antiparticle`,
[`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean)). QLF has no parameter that could separate their
magnetic moments. **Prediction, stated before the measurement:** the moments are equal in size and opposite
in sign, at any precision. **Kill condition:** a reproducible difference in size. The Standard Model
makes the same prediction, so agreement would not favour QLF over it.

<a id="p17"></a>

## 17. Superconductivity near the ice point, under pressure

**The result.** Three papers in *Nature* on 16 December 2026 report superconductivity in lanthanum–scandium
hydrides at about two million atmospheres and above:

- Du et al. (Max Planck, Mainz and Hamburg): onset between −15 and −6 °C, about 258–267 K, in four samples
  ([MPG][lasc-mpg], [*Nature*][lasc-du]);
- Wu et al. (Jilin): onset at about 270 K, falling when hydrogen is replaced by deuterium
  ([*Nature*][lasc-wu]);
- Song et al. (Jilin): above 270 K, sometimes persisting to about 287 K ([*Nature*][lasc-song]).

Per-team details are from the Max Planck release and [Science News][lasc-sn]. We could not open the *Nature*
papers themselves.

**Caveats.** All three teams saw a magnetic field lower the transition, but nobody has shown the Meissner
effect, which is very hard with samples this small. The samples contain several crystal phases, and which
one superconducts is unknown. Earlier, another group made seven attempts at the predicted compound
`LaSc₂H₂₄` and saw no superconductivity between 245 and 300 K ([arXiv:2605.29985][lasc-null]).

**QLF.** A Cooper pair is a shared closure ([`Carbon_Superconductivity.md`](Carbon_Superconductivity.md)).
The isotope shift points to pairing through the hydrogen lattice's vibrations, the conventional
mechanism, and nothing here needs more. It is tempting to say that pressure packs shared
closures more densely and so raises `T_c`. QLF has not derived that. It has no `T_c` for any material, and
its simplest guess for the pairing energy, one `log 2` per pair, already failed for layered carbon (§15a there). What would make
this a result is a pairing census for a hydrogen cage that gives the sign and size of the isotope shift
without fitting them. **Open.**

<a id="p18"></a>

## 18. Pure QLF results of 2026

These are theorems, not experiments, and a selection rather than a full list. Each module is described in
[`lean/README.md`](lean/README.md), and the principles with their status are in
[`Principles.md`](Principles.md).

Status uses the codes of [`Claim_Status.md`](Claim_Status.md), which sit under the two axes of
[`ScientificApproach.md`](ScientificApproach.md) §3:

- **`F`**: proved in Lean, with its axiom footprint reviewed in
  [`QLF_AxiomAudit`](lean/QLF_AxiomAudit.lean). None of these uses a QLF axiom.
- **`N`**: a reproducible computation.
- **`B-OPEN`**: the step from the theorem to the world is not yet derived.

An `F` is a fact about the mathematics. It is not evidence about nature by itself.

**The substrate**

| Result | What is proved | Status | What it does not say | Where |
|---|---|---|---|---|
| **Possibility grows exponentially, and blind search pays for it** | `16ⁿ ≤ (2n+1)² · #closures(2n)` (`closures_exponential`); an exact search for an arbitrary property must query every candidate (`search_must_query_all`, `closure_search_lower_bound`), and choosing the queries at random does not escape it: for any finite family of seeds, each making at most `k` queries on the empty instance and never erring on it, some single closure is found by at most a fraction `k(2n+1)²/16ⁿ` of the seeds (`randomized_worst_witness`, `closure_randomized_search`) | `F` | It is a black-box query bound, so it does not settle P vs NP. The randomized part covers searches with no false positives on the empty instance, not every randomized algorithm | [`QLF_PossibilityGrowth`](lean/QLF_PossibilityGrowth.lean), [`Possibility_Growth.md`](Possibility_Growth.md); [#319](https://github.com/rhovision-org/quantum-logical-framework/pull/319), [#420](https://github.com/rhovision-org/quantum-logical-framework/pull/420) |
| **At least a quarter of possibility never closes** | Extend a history by uniformly chosen twists: at least a quarter of the total weight never closes (`at_least_quarter_never_closes`) | `F` for the 25 % lower bound only; `N` for the limiting share, about 80.7 % | That *most* never closes is the numerical value, not the theorem. It is a weight on histories, not a physical probability | [`QLF_FirstReturn`](lean/QLF_FirstReturn.lean), [`Closure_Walk.md`](Closure_Walk.md); [#158](https://github.com/rhovision-org/quantum-logical-framework/pull/158), [#160](https://github.com/rhovision-org/quantum-logical-framework/pull/160) |
| **The signed count of closures never cancels** | Add up the phases `±1` of every closure of length `2m`, `m ≥ 1`. The total has sign exactly `(−1)^m` and size at least 8 (`signed_census_floor`, `signed_census_ne_zero`), because nothing can cancel the eight histories that go straight out: each is the only way to its endpoint (`filter_straight`). An exact formula with only positive terms (`signed_census_formula`) gives the growth: `\|A_{2m}\|^{1/m} → (2+2√3)² ≈ 29.86` (`signed_census_growth`), while the total's share of all ways to close tends to zero (`coherent_share_tendsto_zero`) | `F` for the sign, the floor, the formula and the rate; `N` for the `1/L²` in front | It is a property of the model, not evidence about nature. Odd lengths have no closures, and the empty history counts 1 | [`QLF_SignedCensusSign`](lean/QLF_SignedCensusSign.lean), [`QLF_SignedCensusGrowth`](lean/QLF_SignedCensusGrowth.lean), [`No_Continuum_Conjecture.md`](No_Continuum_Conjecture.md) §4; [#450](https://github.com/rhovision-org/quantum-logical-framework/pull/450) |
| **The signed census is a count of histories** | Closures through a *silent* site (two or more odd spatial coordinates) cancel exactly, and all the others share one phase, so `\|A_{2m}\|` is the number of closures that never visit one (`signed_census_counts_quiet_closures`). A wall on those sites changes nothing in the signed total (`ampIn_eq_amp`). A wall of any shape never adds a way (`waysIn_le_ways`), never raises the growth rate (`cavity_gain_polynomial`), and gains nothing on average over a finite cavity (`cavity_average_le_free`) | `F`; that no wall raises the return at any single site is `N`, to length 12 | A wall is a set of forbidden sites. That a laboratory cavity is one is `B-OPEN` | [`QLF_CavityWalls`](lean/QLF_CavityWalls.lean), [`QLF_CavityBound`](lean/QLF_CavityBound.lean), [§10](#p10) |
| **A closed history and its mirror reach equally deep** | Depth is the greatest distance from the start. It is the same for a count-balanced history and its time-mirror (`mirror_depth_eq`); for an open one the two differ by at most its distance from closure (`mirror_depth_gap_le`), and that bound is attained at every size (`mirror_depth_gap_sharp`) | `F` | That a mass is read from depth is a reading | [`QLF_MirrorDepth`](lean/QLF_MirrorDepth.lean), [V1](#v1) |

**Quantum mechanics**

| Result | What is proved | Status | What it does not say | Where |
|---|---|---|---|---|
| **The tensor product is derived** | If the relative order of two bodies' events makes no difference, their joint fold factors through `M ⊗ M` in exactly one way (`composite_is_tensor`) | `F` | Assumes each body has its own twist algebra and that joint folds multiply | [`QLF_TensorFromClosure`](lean/QLF_TensorFromClosure.lean), [`The_QLF_State_Space.md`](The_QLF_State_Space.md); [#219](https://github.com/rhovision-org/quantum-logical-framework/pull/219) |
| **The substrate's operations are quantum-universal** | One-qubit gates and CNOT build every unitary exactly (`universality`); on presence strands, native closure operations approximate every unitary as closely as wanted, up to a global scalar (`native_universal`) | `F` | No device, and no bound on how many operations it takes. The first theorem is Barenco et al. (1995), here machine-checked | [`QLF_Barenco`](lean/QLF_Barenco.lean), [`QLF_NativeUniversality`](lean/QLF_NativeUniversality.lean), [`Barenco_Universality.md`](Barenco_Universality.md); [#325](https://github.com/rhovision-org/quantum-logical-framework/pull/325), [#334](https://github.com/rhovision-org/quantum-logical-framework/pull/334) |
| **Local statistics do not signal, and no local hidden model fits** | What one body measures does not depend on the other's setting (`no_signalling_typed`), yet no finite factorizable model gives the singlet's correlations (`no_factorizable_model`). A signed count of joint closures reaches the same `2√2` (`two_way_chsh`) | `F`; that nature uses this count is `B-OPEN` | The first two are standard quantum results in QLF's two-body representation. The count covers free pairs, and its square-root normalization is an input | [`QLF_PerspectiveLocality`](lean/QLF_PerspectiveLocality.lean), [`QLF_SubstrateMeasure`](lean/QLF_SubstrateMeasure.lean), [`Locality.md`](Locality.md), [`Substrate_Measure.md`](Substrate_Measure.md); [#317](https://github.com/rhovision-org/quantum-logical-framework/pull/317), [#353](https://github.com/rhovision-org/quantum-logical-framework/pull/353) |
| **The uncertainty bound is one-sided** | The standard relation limits what one preparation predicts. For *retrodiction* between two boundaries, with Gaussian variances all positive, the fused product is below each one-sided product (`two_sided_product_lt`), and below `1/4` when either boundary has the minimum product `1/4` (`two_sided_below_bound`). For the count alone, on words of length `n` that close (when some do), requiring closure at the end sharpens the count after `k` steps, `1 < k ≤ n` (`closure_sharpens_count`) | `F` for these conditional statements; the two-boundary rule on the substrate, and a joint count–phase result for the signed census, are `B-OPEN` | No state beats the one-preparation relation. Two noisy boundaries can stay above the bound (`two_sided_can_exceed_bound`). The two-boundary rule is standard quantum mechanics, taken as input. See [§14](#p14) | [`QLF_TwoSidedUncertainty`](lean/QLF_TwoSidedUncertainty.lean), [`UncertaintyPrinciple.md`](UncertaintyPrinciple.md) §3b; [#448](https://github.com/rhovision-org/quantum-logical-framework/pull/448) |

**Space, time and gravity**

| Result | What is proved | Status | What it does not say | Where |
|---|---|---|---|---|
| **An area law from locality** | If shared pairs reach at most `d` steps, a ball of radius `R` cuts at most `4d(2d+1)³(2R+1)²` of them (`local_area_law`); the lattice sphere has exactly `4R² + 2` sites for `R ≥ 1` (`sphere3_card`), and one at `R = 0` (`sphere3_card_zero`) | `F`; that this sphere is a physical horizon is `B-OPEN` | Locality is a premise, and at most one shared pair is counted per pair of sites | [`QLF_LocalAreaLaw`](lean/QLF_LocalAreaLaw.lean), [`QLF_SphereCount`](lean/QLF_SphereCount.lean), [`Holography_Audit.md`](Holography_Audit.md); [#220](https://github.com/rhovision-org/quantum-logical-framework/pull/220), [#316](https://github.com/rhovision-org/quantum-logical-framework/pull/316) |
| **Linearized field equations from horizon equilibrium** | On the lattice, horizon focusing equals the curvature term exactly in the horizon's own gauge (`horizon_raychaudhuri`), and a heat balance on each cell plus conservation gives the linearized Einstein equations (`einstein_from_clausius`) | `F`; the heat balance is a hypothesis, `B-OPEN` | Linearized only. Full general relativity is not derived | [`QLF_LatticeRaychaudhuri`](lean/QLF_LatticeRaychaudhuri.lean), [`GR_From_Delay.md`](GR_From_Delay.md); [#373](https://github.com/rhovision-org/quantum-logical-framework/pull/373) |
| **The horizon belongs to the perspective** | On standard general relativity: the infaller's own horizon recedes ahead of them (`infaller_horizon_lt_position`), standing still or escaping is possible exactly outside `r_s` (`static_exists_iff`, `escape_possible_iff_radius`), a spinning hole drags its horizon at no more than `1/(2M)` (`horizonOmega_le`), and half a hole's mass has an eighth of its lifetime (`last_half_eighth`, from Hawking's `M³` law, which is imported) | `F`; the QLF reading is `B-OPEN` | That the infaller never reaches a horizon at all is a QLF conjecture; general relativity gives a finite crossing time (`fall_time_finite`) | [`QLF_BlackHoleInfall`](lean/QLF_BlackHoleInfall.lean), [`Falling_Into_Black_Holes.md`](Falling_Into_Black_Holes.md); [#326](https://github.com/rhovision-org/quantum-logical-framework/pull/326) |
| **Accelerating away has a horizon too** | At constant `g`, signals sent from Earth after time `c/g` never arrive (`earth_signal_reaches_iff`), and Earth fades past any redshift limit `N` at ship time `(c/g)·ln N` (`redshift_limit_iff`) | `F` | Special relativity, proved; the choice of `N` is a reading | [`QLF_RelativisticRocket`](lean/QLF_RelativisticRocket.lean), [`Rocket_To_The_Horizon.md`](Rocket_To_The_Horizon.md); [#326](https://github.com/rhovision-org/quantum-logical-framework/pull/326) |
| **A closure is a twistor family through its own origin** | A history is count-balanced exactly when its twistor has `ω = 0` for every spinor (`closed_iff_omega_zero`) | `F`; the geometry of twistor space is `B-OPEN` | Being null does not single out closures: every history's twistor is null (`history_twistor_null`) | [`QLF_DiscreteTwistor`](lean/QLF_DiscreteTwistor.lean), [`Twistors_In_QLF.md`](Twistors_In_QLF.md); [#407](https://github.com/rhovision-org/quantum-logical-framework/pull/407) |

**Information and minds**

| Result | What is proved | Status | What it does not say | Where |
|---|---|---|---|---|
| **Only variety absorbs variety** | A regulator that closes every disturbance needs at least as many responses as there are disturbance ledgers (`perfect_regulation_needs_variety`), and that many is enough (`requisite_variety_tight`) | `F` | Ashby's law (1956), with regulation read as equal and opposite action | [`QLF_RequisiteVariety`](lean/QLF_RequisiteVariety.lean), [`Requisite_Variety.md`](Requisite_Variety.md); [#366](https://github.com/rhovision-org/quantum-logical-framework/pull/366) |
| **Forgetting merges perspectives** | Two perspectives merge exactly when what they forget is their difference (`merges_iff_forgets`), and shared forgetting never separates them (`forgetting_never_separates`) | `F`; dreams as completions is a conjecture (C45) | Elementary mathematics about records, not a finding about brains | [`QLF_ForgettingMerge`](lean/QLF_ForgettingMerge.lean), [`Forgetting_Merges_Perspectives.md`](Forgetting_Merges_Perspectives.md); [#413](https://github.com/rhovision-org/quantum-logical-framework/pull/413) |
| **A belief kept for its ease reinforces itself** | Take a normalized distribution that gives the belief positive mass. If each replay counts as fresh evidence, multiplying its odds by a fixed `r > 1`, it becomes a blind spot after finitely many (`replay_makes_blind_spot`). Then no sequence of records that each contain the whole belief or exclude all of it lowers it (`blind_spot_permanent`) | `F` in the model; minds and AI are a conjecture (C46) | Records that cut across the belief are not covered, and can dismantle it (`dismantled_in_steps`). The finite budget and the counting of replays are assumed | [`QLF_BlindSpot`](lean/QLF_BlindSpot.lean), [`Blind_Spots.md`](Blind_Spots.md); [#447](https://github.com/rhovision-org/quantum-logical-framework/pull/447) |

[`Everything_Is_Relative.md`](Everything_Is_Relative.md) draws the two horizon results together.

**Proposals, not results.** Two related programmes are open and are listed here only so they are not
mistaken for discoveries:

- **Low-energy fusion.** None of the gates CF0–CF7 in [`Fusion.md`](Fusion.md) §3d is derived, so QLF has no
  fusion rate or branching ratio.
- **Density-dependent hadron unfolding** ([#377](https://github.com/rhovision-org/quantum-logical-framework/issues/377)).
  [`QLF_EffectiveHadron`](lean/QLF_EffectiveHadron.lean) proves model-level bookkeeping, such as baryon
  number surviving the unfolding (`unfolding_preserves_baryon_charge`). That real protons do this is a
  conjecture, with its tests still to run ([`Quarks.md`](Quarks.md),
  [`Open_Problems.md`](Open_Problems.md#qm-dis--density-dependent-hadron-unfolding-issue-377)).

<a id="p19"></a>

## 19. Not yet covered

Later 2026 results go here, each with a source before a reading is written. Sources found, no reading yet:

- a family of three all-charm tetraquarks, `X(6600)`, `X(6900)` and `X(7100)` (CMS, [arXiv:2602.02252][cms4c]);
- coherent control of a polariton time crystal in a semiconductor microcavity
  ([*Phys. Rev. Lett.* 137, 256902][polariton]);
- a fibre interface to an average of 155 individually addressable atoms ([arXiv:2603.21812][fibre]).

## Sources

- Nap Theory, *The Most Insane Physics Discoveries Of 2026 (That You Haven't Heard Of)* — [YouTube](https://youtu.be/NwKzvBN9wh4). Part I's experimental details and the papers named there are as reported in the video.

- STAR Collaboration, "Tracking the baryon number with nuclear collisions", *Science* 393, 727 (2026) — [Rice University news][star]
- LHCb, "Observation of the doubly charmed baryon Ξcc⁺ with the LHCb Run 3 detector" — [arXiv:2603.28456][xicc]; Ωcc⁺ — [arXiv:2609.21921][omcc]
- ATLAS, Z-boson pair entanglement in Higgs decays — [arXiv:2603.26463][atlas]
- TU Wien, "When quantum gases refuse to follow the rules" — [press release][tuwien]
- Altermagnetism: [University of Minnesota][umn]; [APS March Meeting 2026][aps-alt]
- Shapiro steps in ultracold gases — [Physics World][shapiro]
- Nobel Prize in Physics 2026 — [press release][nobel]
- LZ — [Berkeley Lab news, 1 Sept 2026][lz]
- `B → Kπμμ` tension — [Phys.org][penguin]
- Vacuum-enhanced superconductivity in NbSe₂ — [*Nature*][nbse2]; no-go preprint — [arXiv:2608.14784][nogo]
- Conformal ladder — [ScienceDaily][cft]
- UTe₂ pair density wave — [arXiv:2603.08688][pdw]; bulk X-ray null — [NIST][nist]
- Nuclear clocks: [PTB release on the Physics World award][pwboty]; [TU Wien/PTB][thwien]; [Tsinghua][thtsinghua]; [USTC][thustc]; atomic-clock limit on `α` drift — [Filzinger et al. 2023][filzinger]
- *Science* 2026 top ten — [Science and Technology Daily, in Chinese][sci10]; Physics World 2026 top ten — [Xinhua, in Chinese][pw10]
- LZ event as neutrino up-scattering (preprint) — [arXiv:2609.04185][lznu]
- Retrodiction — [Li et al., arXiv:2611.08104][retro]; [Bao et al., *Nature Communications* 11, 5658 (2020)][retro2020]
- X(2370) — [IHEP][glueihep]; [BESIII, arXiv:2607.20366][gluebes]; [CERN Courier][gluecourier]; dissent — [Zhang, Wan and Qiao, arXiv:2609.05908][gluedoubt]
- One-positron quantum cyclotron — [Myers et al., PRL 137, 173001][positron]; [arXiv:2605.08147][positronarxiv]
- La–Sc–H — [Max Planck Society][lasc-mpg]; *Nature*: [Du et al.][lasc-du], [Wu et al.][lasc-wu], [Song et al.][lasc-song]; [Science News][lasc-sn]; null synthesis — [Semenok et al., arXiv:2605.29985][lasc-null]

[star]: https://news.rice.edu/news/2026/scientists-uncover-new-clue-how-protons-maintain-their-identity
[xicc]: https://arxiv.org/abs/2603.28456
[omcc]: https://arxiv.org/abs/2609.21921
[atlas]: https://arxiv.org/abs/2603.26463
[tuwien]: https://www.tuwien.at/en/tu-wien/news/press-releases/news/wenn-quantengase-sich-nicht-an-die-regeln-halten
[umn]: https://cse.umn.edu/college/news/tuning-nonmagnetic-material-reveals-hidden-magnetic-state
[aps-alt]: https://meetings-archive.aps.org/smt/2026/mar-p38/7/
[shapiro]: https://physicsworld.com/a/shapiro-steps-spotted-in-ultracold-bosonic-and-fermionic-gases/
[nobel]: https://www.nobelprize.org/prizes/physics/2026/press-release/
[lz]: https://newscenter.lbl.gov/2026/09/01/lz-sees-surprising-result-in-search-for-dark-matter/
[penguin]: https://phys.org/news/2026-04-lhc-decay-anomaly-reveals-standard.html
[nbse2]: https://www.nature.com/articles/s41586-026-11037-x
[nogo]: https://arxiv.org/abs/2608.14784
[cft]: https://www.sciencedaily.com/releases/2026/09/260928100554.htm
[pdw]: https://arxiv.org/abs/2603.08688
[nist]: https://www.nist.gov/node/1866511
[pwboty]: https://www.eurekalert.org/news-releases/1156505
[sci10]: https://www.stdaily.com/web/gdxw/2026-12/18/content_631723.html
[pw10]: https://www.news.cn/tech/20261214/5883b8c5a489471cb92f6e14fa1753ac/c.html
[thwien]: https://arxiv.org/abs/2606.04997
[thtsinghua]: https://arxiv.org/abs/2606.08870
[thustc]: https://arxiv.org/abs/2610.10056
[filzinger]: https://arxiv.org/abs/2301.03433
[lznu]: https://arxiv.org/abs/2609.04185
[retro]: https://arxiv.org/abs/2611.08104
[retro2020]: https://www.nature.com/articles/s41467-020-19495-1
[glueihep]: https://english.ihep.cas.cn/nw/han/y26/202608/t20260804_1186878.html
[gluebes]: https://arxiv.org/abs/2607.20366
[gluecourier]: https://cerncourier.com/a/a-case-for-pure-glue/
[gluedoubt]: https://arxiv.org/abs/2609.05908
[positron]: https://journals.aps.org/prl/abstract/10.1103/gbkc-6nlj
[positronarxiv]: https://arxiv.org/abs/2605.08147
[lasc-mpg]: https://www.mpg.de/27158329/superconductivity-in-high-pressure-hydrides-confirmed-near-the-ice-point
[lasc-du]: https://www.nature.com/articles/s41586-026-11367-w
[lasc-wu]: https://www.nature.com/articles/s41586-026-11437-z
[lasc-song]: https://www.nature.com/articles/s41586-026-11438-y
[lasc-sn]: https://www.sciencenews.org/article/superconductor-zero-degrees-celsius
[lasc-null]: https://arxiv.org/abs/2605.29985
[cms4c]: https://arxiv.org/abs/2602.02252
[polariton]: https://journals.aps.org/prl/abstract/10.1103/44jl-1b99
[fibre]: https://arxiv.org/abs/2603.21812
