# Theory of Everything: an index to QLF

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

**Status: draft index (2026-11-11).** This page is the map to read before writing a new QLF document. It
says where each part of the picture lives and how the parts connect. It proves nothing on its own; every
claim below points to the document or Lean module that carries it. The full visual map is the
[flow chart](FlowChart.md) ([clickable version](https://rhovision-org.github.io/quantum-logical-framework/FlowChart.html)).
The principles the map rests on (assumptions, proved structural laws, candidates and bridges, each
with its anchors and status) are registered in [Principles.md](Principles.md).

**Merged formal backbone (12 November 2026).** PR #225 adds the metric-singlet /
lattice-Einstein representational result ([Einstein_Equations.md](Einstein_Equations.md) §6d–§6e);
PR #226 adds [Manifestation.md](Manifestation.md) (orientation, isolation-is-closure,
unbounded closures, `distance_eq_delay`, and the proton as the simplest isolated
imbalance). Both are formal `F` results in the reviewed exact-footprint baseline ([`lean/axiom_footprints.expected.json`](lean/axiom_footprints.expected.json)).
Where a substrate result meets an agreeing comparator it is a promoted principle for that domain,
with its exceptions listed ([Principles.md](Principles.md) §D, [Framing.md](Framing.md) §2a); the map
itself is still not evidence.

**The thesis** (Jim Whitescarver, 2026-11-11):

> The magic of possibilistic quantum logical manifestation is that it manifests unbounded in complexity,
> every possible world and our world, because there exist a priori solutions for orientation and
> isolation, and the promise of quantum computing.

Everything generable exists as possibility. ZFA closure selects what becomes an event. Two solutions
exist before any dynamics: **orientation**, from the top down, because every open history has a
completion fixed by its own imbalance; and **isolation**, from the bottom up, because a closed part is
invisible to everything else. From those two, complexity builds without bound, rung by rung, from the
first distinction to the proton, molecules, life and minds. We only ever see the closures of
interaction; the logical complexity inside them is far larger.

---

## 1. The foundation

| Topic | Read |
|---|---|
| The one conjecture (equal and opposite logical action); QLF as the quantum computer that tests models, equivalent to any solution | [Framing.md](Framing.md), [Principles.md](Principles.md) §A |
| Where QLF came from (events, inverse size, clocks) and the reader's seven-step path to local time, the Planck scale and gravity; the same story as Federated Wiki pages | [Origin_Story.md](Origin_Story.md), [fedwiki/](fedwiki/README.md) |
| The principles rebuilt bottom-up, from equal and opposite action on the eight twists to intelligence, with every proved exception and where each principle applies; abstraction (lost information leaves an abstraction) is proved and placed | [Principle_Ladder.md](Principle_Ladder.md), `QLF_Abstraction` |
| Possibilist ontology; ZFA first, then every way | [Philosophy.md](Philosophy.md) §3a, [possibilist-ontology.md](possibilist-ontology.md) |
| Zero worlds: Müller's algorithmic idealism read in QLF (no world assumed; the a priori census carries no net action; prefix-free measure with a non-closing defect) | [Algorithmic_Idealism_QLF.md](Algorithmic_Idealism_QLF.md) |
| The four ideas together: a priori database, native active inference, strange loops, history selection | [The_Quantum.md](The_Quantum.md) |
| Only logic is assumed; QLF's construction is one model | [Philosophy.md](Philosophy.md) §3d, [UniversalRelativity.md](UniversalRelativity.md) §4b |
| The method: status labels, kill conditions, counting ways | [ScientificApproach.md](ScientificApproach.md), [MostWays_First.md](MostWays_First.md) |
| The eight twists and why eight | [eight-twists-sufficiency.md](eight-twists-sufficiency.md), [HALF-SPIN-ZFA-EMBEDDING.md](HALF-SPIN-ZFA-EMBEDDING.md) |
| Closure is a walk back to the origin of `ℤ⁴`; most of possibility never closes | [Closure_Walk.md](Closure_Walk.md) |
| The substrate evaluates every Boolean function with ZFA-preserving gates; every terminating circuit has a ZFA encoding (bookkeeping, Principles P10) | [Universality.md](Universality.md), [Universe_Quantum_Computer.md](Universe_Quantum_Computer.md) |
| No finite closure is final | [Law_Of_Exceptions.md](Law_Of_Exceptions.md) |
| Timing: listening takes time, closure does not; first shared closure; first-completion counts | [Event_Timing_QLF.md](Event_Timing_QLF.md), [Coincidence_QLF.md](Coincidence_QLF.md), [Closure_Uncertainty_QLF.md](Closure_Uncertainty_QLF.md) (draft programs with finite reference implementations) |
| How much construction a history needs: its assembly index | [Assembly_Index_QLF.md](Assembly_Index_QLF.md) (computed through length 10; Lean open) |
| Learning from one observation: the MrE update, specified and proved | [MrE_Update.md](MrE_Update.md), [MRE.md](MRE.md) |
| Mathematics from the substrate | [Mathematics_From_QLF.md](Mathematics_From_QLF.md), [Category_Theory_QLF.md](Category_Theory_QLF.md) |
| Two-phase / strange-loop bootstrapping; conservative return; primitive event, ρ/QKB and observer layers | [Mathematics_From_QLF.md](Mathematics_From_QLF.md) §2, [Philosophy.md](Philosophy.md) §3d, [Strange_Loops.md](Strange_Loops.md) §2A–§3B, [Quantum_Knowledge_Base.md](Quantum_Knowledge_Base.md) |

## 2. The two a priori solutions

| Solution | What is proved | Where |
|---|---|---|
| **Orientation (top down).** Every history completes to a closure using only itself | the dagger completes every history; a history joined to its mirror closes | [Reversibility.md](Reversibility.md), `QLF_ClosureUnitarity`, `QLF_Discoveries2026` (`mirror_closes`) |
| The shortest completion is the history's distance from closure | *distance equals delay* | [Manifestation.md](Manifestation.md) (`distance_eq_delay`), [`QLF_Manifestation`](lean/QLF_Manifestation.lean) |
| **Isolation (bottom up).** A part is isolated exactly when it is closed | *isolation is closure*; a closed part inserted anywhere costs only a global phase | [Manifestation.md](Manifestation.md) (`isolated_iff_closed`, `closed_insertion_is_phase`), [`QLF_Manifestation`](lean/QLF_Manifestation.lean); [`QLF_ClosureRenewal`](lean/QLF_ClosureRenewal.lean) |
| An open part cannot be hidden | forced sharing | [Discoveries_2026.md](Discoveries_2026.md) §3 |
| Isolation in practice: Markov blankets | blankets at every scale | [Emergent_Markov_Blankets.md](Emergent_Markov_Blankets.md), [Hadrons_Markov_Blankets.md](Hadrons_Markov_Blankets.md), [Primordial_Markov_Blankets.md](Primordial_Markov_Blankets.md) |
| Unbounded complexity | at least `8ⁿ` closures of length `2n`; a prime closure of every even length | [Manifestation.md](Manifestation.md) (`closures_unbounded`, `prime_closure_every_length`), [`QLF_Manifestation`](lean/QLF_Manifestation.lean) |

## 3. The hard problems possibility solves

| Problem | The possibilist answer | Read |
|---|---|---|
| Why this world (fine-tuning) | Every way happens; ours is what closes first and in the most ways | [Philosophy.md](Philosophy.md) §3a, [MostWays_First.md](MostWays_First.md) |
| Measurement | Closure is the event; no collapse postulate | [Measurement_Problem.md](Measurement_Problem.md), [Decoherence.md](Decoherence.md), [Born_Rule.md](Born_Rule.md), [Born_Readout_Criterion.md](Born_Readout_Criterion.md) |
| Isolation, the hard problem of quantum computing | A closed part is shielded up to a global phase | [Crystal_QuantumOS.md](Crystal_QuantumOS.md), [Error_Correction.md](Error_Correction.md), [QuantumOS.md](QuantumOS.md) |
| Orientation without a coordinator | The completion is fixed by the imbalance itself | §2 above, [Spin_QLF.md](Spin_QLF.md) |
| Infinities and singularities | No continuum in a finite region; vorticity is quantized | [TheContinuum.md](TheContinuum.md), [Navier_Stokes_Geometry.md](Navier_Stokes_Geometry.md) |
| Spacetime geometry from every way | Straight is null and closure is rest, with interval `4r(n − r)`; the geodesic is the average way; a frequency gradient bends it toward slower clocks | [Spacetime_Geometry_Of_Ways.md](Spacetime_Geometry_Of_Ways.md) |
| Straight lines | No closure is straight; straight and closed are the two ends of one turning count; the straight line is the average of every way between two points; plane finite-field Kakeya | [Straight_Line_Kakeya.md](Straight_Line_Kakeya.md), [No_Continuum_Conjecture.md](No_Continuum_Conjecture.md) |
| Complexity from nothing | Closures and prime events are unbounded | §2 above, [Genesis.md](Genesis.md) |
| The arrow of time | Construction only adds; no time loops follow from logic | [Reversibility.md](Reversibility.md), [Time.md](Time.md) |
| Teleology in life | Selection is a filter on net action, not an aim | [Evolution.md](Evolution.md) |
| The stability of matter | The proton is the simplest isolated imbalance, and its ways are unbounded | §4 below |

## 4. The ladder: from the first distinction to everything that is

| Rung | Read | Flow chart |
|---|---|---|
| The first distinction and the logical bang | [Genesis.md](Genesis.md), `QLF_LogicalBang` | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |
| Space and time synthesized, event by event | [SpaceTime.md](SpaceTime.md), [Spacetime_Constructor.md](Spacetime_Constructor.md), [spacetime-matter-emergence.md](spacetime-matter-emergence.md) | [1 Space and time](FlowChart.md#1-space-time-and-the-continuum) |
| The constants: the `6 spatial + 2 gauge` split of the eight twists fixes a family, with α the flagship | α⁻¹ ≈ 137: [Alpha.md](Alpha.md), [Alpha_Residual.md](Alpha_Residual.md), [Alpha_Proper_Velocity.md](Alpha_Proper_Velocity.md); weak mixing `sin²θ_W = 3/8` and the Koide `2/3`: [Weak_Force.md](Weak_Force.md), [Lepton_Generations_Fourier.md](Lepton_Generations_Fourier.md) (the mass ratios are open, with a pre-registered attempt in [Lepton_Mass_Ratio_Protocol.md](Lepton_Mass_Ratio_Protocol.md) and its Stage B in [Lepton_Stage_B.md](Lepton_Stage_B.md)); `m_p/m_e = 6π⁵`: [Proton_Resonance_R_e.md](Proton_Resonance_R_e.md); `m_π/m_e ≈ 2/α`: [Pion_QLF.md](Pion_QLF.md); the coupling strengths: [Forces_From_Alpha.md](Forces_From_Alpha.md); the Planck scale and `c`, `ℏ`, `G`: [Planck_Scale.md](Planck_Scale.md), [Per_Qubit_Mass_Quantum.md](Per_Qubit_Mass_Quantum.md), [Gravity_From_Delay.md](Gravity_From_Delay.md); `Ω_Λ ≈ log 2`: [Cosmological_Constant.md](Cosmological_Constant.md); nuclear magic numbers: [Magic_numbers.md](Magic_numbers.md) | [2 Constants](FlowChart.md#2-the-fundamental-constants) |
| The electron: the simplest closure, a plane loop | [Spin_QLF.md](Spin_QLF.md) | [4 Atoms and QED](FlowChart.md#4-atoms-and-qed) |
| **The proton: the simplest isolated imbalance.** No closure shorter than six carries baryon number (the junction winding); the proton word closes at six with baryon number +1, and at least `2ⁿ` histories of length `6 + 2n` carry it | [Proton_Resonance_R_e.md](Proton_Resonance_R_e.md), [SEX.md](SEX.md), `QLF_BaryonWinding`, [Manifestation.md](Manifestation.md) (`proton_simplest_isolated_imbalance`, `proton_ways_unbounded`), [`QLF_Manifestation`](lean/QLF_Manifestation.lean) | [7 Particles](FlowChart.md#7-particles-and-the-standard-model) |
| Particles and the Standard Model | [Standard_Model.md](Standard_Model.md) | [7 Particles](FlowChart.md#7-particles-and-the-standard-model) |
| Three colours from three axes: necessity and existence | [Diversity_Quark_Emergence.md](Diversity_Quark_Emergence.md) | [7 Particles](FlowChart.md#7-particles-and-the-standard-model) |
| Every closure is a colour singlet; the gluon vertex is the Borromean triple; the closing delay is colour-blind | [Colour_Closure.md](Colour_Closure.md) | [7 Particles](FlowChart.md#7-particles-and-the-standard-model) |
| The neutrino word is a vacuum closure; organization, not inventory, carries phase; the shortest handed closures with the half-spin sign are the electron loops | [Vacuum_Correlation.md](Vacuum_Correlation.md) | [7 Particles](FlowChart.md#7-particles-and-the-standard-model) |
| Atoms | [Atomic_Structure_QLF.md](Atomic_Structure_QLF.md) | [4 Atoms and QED](FlowChart.md#4-atoms-and-qed) |
| Molecules: a bond is a shared closure | [Chemistry.md](Chemistry.md) | [11 Chemistry](FlowChart.md#11-chemistry-molecules-and-folding) |
| Chemistry coupled to nuclear closure (open; algebraic gates CH0–CH2 proved) | [Chemical_Fusion.md](Chemical_Fusion.md) | [11 Chemistry](FlowChart.md#11-chemistry-molecules-and-folding) |
| Muon-catalysed fusion economy: measured sticking caps yield below break-even; the closure role is generation-blind, so the lever is stripping the stuck muon | [Muon_Economy.md](Muon_Economy.md) | [11 Chemistry](FlowChart.md#11-chemistry-molecules-and-folding) |
| Periodic environments and nuclear closure (quantum grating; a smooth periodic dressing's lift is bounded by `2πℓ/λ`, conditional) | [Quantum_Grating.md](Quantum_Grating.md) | [11 Chemistry](FlowChart.md#11-chemistry-molecules-and-folding) |
| Free action in the perspective hierarchy: perpetual clocks, focusing, cold fusion (clocks are not sources, proved; energy bridge open) | [Free_Action_Research_Plan.md](Free_Action_Research_Plan.md) | [11 Chemistry](FlowChart.md#11-chemistry-molecules-and-folding) |
| Folding | [Protein_Folding.md](Protein_Folding.md) | [11 Chemistry](FlowChart.md#11-chemistry-molecules-and-folding) |
| Morphogenesis: closure erases the balanced part and the conserved residue differentiates | [Morphogenesis.md](Morphogenesis.md), [`QLF_Morphogenesis`](lean/QLF_Morphogenesis.lean) | [11 Chemistry](FlowChart.md#11-chemistry-molecules-and-folding) |
| Life: generate and select | [Evolution.md](Evolution.md), [Quantum_Biology.md](Quantum_Biology.md), [ZFA_DNA.md](ZFA_DNA.md) | [11 Chemistry](FlowChart.md#11-chemistry-molecules-and-folding) |
| Does diversity compose into advantage? (program #290: a cross-type witness passes; the advantage screens tested so far fail) | [Diversity_Composition_QLF.md](Diversity_Composition_QLF.md), [Diversity_Novel_Outcome_E1.md](Diversity_Novel_Outcome_E1.md), [Diversity_Interface_D3.md](Diversity_Interface_D3.md), [Diversity_Interface_Census_D3.md](Diversity_Interface_Census_D3.md), [Diversity_Continuation_D8c.md](Diversity_Continuation_D8c.md), [Diversity_Advantage_D8c2a.md](Diversity_Advantage_D8c2a.md), [Diversity_Revision_D8c2b.md](Diversity_Revision_D8c2b.md) | [11 Chemistry](FlowChart.md#11-chemistry-molecules-and-folding) |
| Minds and collectives | [Consciousness.md](Consciousness.md), [Forgetting_Merges_Perspectives.md](Forgetting_Merges_Perspectives.md), [Blind_Spots.md](Blind_Spots.md), [Conscious_Update_Rule.md](Conscious_Update_Rule.md), [QLF_as_Intelligence.md](QLF_as_Intelligence.md), [Game_Theory_QLF.md](Game_Theory_QLF.md) | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |
| Regulation, inquiry and societies: only variety absorbs variety, the ledger is the minimal sufficient record, and the social principles built on them | [Requisite_Variety.md](Requisite_Variety.md), [Social_Principles.md](Social_Principles.md), [Viable_System_QLF.md](Viable_System_QLF.md), [Information_Selection.md](Information_Selection.md) | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |
| Learned world models: the latent that can be predicted and checked is the ledger, and a question is worth the entropy of its answer | [JEPA_QLF.md](JEPA_QLF.md) | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |
| Active inference in neuroscience: the free energy of an open history is the surprise of its closing, the next step is weighted by its ways to close, and the ledger is the Markov blanket | [Active_Inference_Neuroscience.md](Active_Inference_Neuroscience.md) | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |
| Why big ideas are slow: a fixed listener can receive a vanishing share of the ways a long idea closes, unless its parts close along the way | [Big_Ideas.md](Big_Ideas.md) | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |
| Why rationalization closes wrong conclusions: free support closes anything, and what was forgotten is the room for a story | [Rationalization.md](Rationalization.md) | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |
| Tests of the conjectures about minds and AI (C46, C48, C49): criteria fixed first, mostly failed so far | [Conjecture_Tests.md](Conjecture_Tests.md) | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |

### 4a. The cooperative-construction spine

[`Cooperative_Construction.md`](Cooperative_Construction.md) adds one organizing spine to this ladder:

```
possibility → uncertainty → entanglement → closure → information → reuse → assembly → new possibility
```

with bottom-up construction and top-down blanket constraint as the two directions. It is an **index,
not an upgrade**: every rung above keeps its own status label, and the no-analogy gate C0 says a
domain joins the spine only when its existing objects instantiate the common definitions or a
pre-registered bridge succeeds. The same document carries the turbulence negative result and the
affect-hypothesis gate. Its §1a now indexes the proved cooperative-closure stack CC0–CC9 in
[`Cooperative_Intelligence.md`](Cooperative_Intelligence.md): consensus without observation is not
evidence, provenance is conserved, parity synthesis is irreducible, the analogical listener has a
proved local contract, the semantic-to-ZFA bridge is scoped, first closure is schedule-relative,
and a fixed per-act count balance cannot see order. These results constrain the rows; they do not
promote any of them.

## 5. Forces and the cosmos

| Reading | Read | Flow chart |
|---|---|---|
| Three gauge forces as one substrate interaction | [Forces_From_Three_Axes.md](Forces_From_Three_Axes.md), [Gluon_Abelian_Control.md](Gluon_Abelian_Control.md) (the non-Abelian vertex only lengthens singlet distance) | [3 Forces](FlowChart.md#3-forces) |
| The relativity principle: what the census proves and what it does not yet | [Relativity_Principle.md](Relativity_Principle.md) | [1 Space and time](FlowChart.md#1-space-time-and-the-continuum) |
| A registered prediction (issue #11): the walk's light speed is exact on its axes and quadratically slower off them, `E_QG,2 = 3 E_P`; RC0, identical perspective records with different closure clocks | [Planck_Dispersion_Prediction.md](Planck_Dispersion_Prediction.md) | [1 Space and time](FlowChart.md#1-space-time-and-the-continuum) |
| The action quantum is universal, temperature-free and does not fix the tick; Planck localization costs the Planck energy, Planck structures fill at most `ρ/ρ_P` of space, and their expected thermal count is negligible below about `T_P/566` | [Action_Quantum_Planck_Localization.md](Action_Quantum_Planck_Localization.md) | [1 Space and time](FlowChart.md#1-space-time-and-the-continuum) |
| Locality: local statistics depend only on local information; closures are timelike; Bell's outcome independence fails, no-signalling holds | [Locality.md](Locality.md) | [1 Space and time](FlowChart.md#1-space-time-and-the-continuum) |
| Substrate measure (issue #318): a census measure on free pairs that does not signal, reaches `2√2` and equals the operator layer's probabilities; single-twist settings are classical; normalization and pair birth are inputs | [Substrate_Measure.md](Substrate_Measure.md) | [Methods and evidence](FlowChart.md#methods-and-evidence-paper-i-v03) |
| Magnetism from orientation | [Magnetism.md](Magnetism.md) (consolidated), [Magnetism_Spatial_Dynamics.md](Magnetism_Spatial_Dynamics.md), [Collective_Electrodynamics.md](Collective_Electrodynamics.md) (orientation proofs: [`QLF_MeadTransaction`](lean/QLF_MeadTransaction.lean), [`QLF_MagneticOrientation`](lean/QLF_MagneticOrientation.lean)) | [3 Forces](FlowChart.md#3-forces) |
| Gravity from balance; distance equals delay | [Gravity_From_Delay.md](Gravity_From_Delay.md), [Gravity.md](Gravity.md), [Quantum_Gravity.md](Quantum_Gravity.md) | [5 Gravity](FlowChart.md#5-gravity-and-gr) |
| The aether: Einstein's medium without a state of motion, read as the closure network; zero free action picks the frame of a pair, and the whole number is the count of twists | [Aether_QLF.md](Aether_QLF.md) | [1 Space and time](FlowChart.md#1-space-time-and-the-continuum) |
| Everything is relative: what a perspective sees is relative, what closes is shared; the preferred step frame is the open limit | [Everything_Is_Relative.md](Everything_Is_Relative.md), [UniversalRelativity.md](UniversalRelativity.md) | [5 Gravity](FlowChart.md#5-gravity-and-gr) |
| Falling into black holes: the horizon is a perspective (the infaller's recedes ahead of them); Kerr dragging is slow for large holes; small holes are gone | [Falling_Into_Black_Holes.md](Falling_Into_Black_Holes.md), [BLACK-HOLES.md](BLACK-HOLES.md) | [5 Gravity](FlowChart.md#5-gravity-and-gr) |
| Accelerating at 1 g: the rocket's own horizon, and leaving Earth's at the redshift limit (about 71 years ship time, when Earth's signals sink into the background) | [Rocket_To_The_Horizon.md](Rocket_To_The_Horizon.md) | [5 Gravity](FlowChart.md#5-gravity-and-gr) |
| Does binding contract space? Tested with both ledgers derived: the orientation ledger does not predict contraction | [Spatial_Response_Derived.md](Spatial_Response_Derived.md) | [5 Gravity](FlowChart.md#5-gravity-and-gr) |
| A toy continuum limit, fluxoids to Regge geometry: rejected as an identification | [Continuum_Limit.md](Continuum_Limit.md), [Stationary_Action.md](Stationary_Action.md) | [5 Gravity](FlowChart.md#5-gravity-and-gr) |
| Gravity propulsion, conditional model: destroy vacuum above, regenerate it below; on a 1-D column a balanced drive's flux stays between its plates; an assumed river profile gives Newton, a point sink does not; flux cancellation needs flow `√(r_s/R)·c`; pole-stack and travelling-grating ledgers (`QLF_PoleDrive`, `QLF_SortingGrating`) with pump → sorted vacuum an unvalidated premise; no craft dynamics, energy budget or vacuum sink | [Vacuum_Drive.md](Vacuum_Drive.md), `QLF_VacuumDrive` | [5 Gravity](FlowChart.md#5-gravity-and-gr) |
| Antigravity first: the antigravity sources are ZFA's handedness ledger, zero on every closure, so antimatter falls like matter under every additive coupling (ALPHA-g agrees) | [Antigravity.md](Antigravity.md), `QLF_Antigravity` | [5 Gravity](FlowChart.md#5-gravity-and-gr) |
| General relativity from closure delay: linearized focusing proved; linearized field equations conditional on a cell Clausius law and conservation; forward-stencil Poisson for the metric potential; Rindler bridge, Newtonian limit and nonlinear GR open | [GR_From_Delay.md](GR_From_Delay.md), `QLF_LatticeRaychaudhuri` | [5 Gravity](FlowChart.md#5-gravity-and-gr) |
| **Metric = singlet; lattice divergence/Einstein equations** | [Einstein_Equations.md](Einstein_Equations.md) §6d–§6e, [Conformal_Comparison.md](Conformal_Comparison.md) (no local rescaling among letter substitutions; C1 in general open), `QLF_MetricSinglet`, `QLF_LatticeDivergence` — formal representational result under explicit premises; physical gravity bridge **open** | [5 Gravity](FlowChart.md#5-gravity-and-gr) |
| Cosmic age/redshift: external CCC+TL benchmark and open QLF clock bridge | [Gupta_CCC_TL.md](Gupta_CCC_TL.md), [Gupta_ClockConventions.md](Gupta_ClockConventions.md), [Gupta_ScaleFree.md](Gupta_ScaleFree.md), [AgeOfUniverse.md](AgeOfUniverse.md) — B-OPEN; substrate tick count N remains open | [6 Cosmology](FlowChart.md#6-cosmology-and-the-dark-sector) |
| Cosmic expansion by delay; dark energy and dark matter | [Cosmological_Constant.md](Cosmological_Constant.md), [DarkMatter.md](DarkMatter.md) | [6 Cosmology](FlowChart.md#6-cosmology-and-the-dark-sector) |
| Holography, stated precisely | [Holography_Audit.md](Holography_Audit.md), [Perspective_Holography_StageC.md](Perspective_Holography_StageC.md) | [8 Quantum gravity](FlowChart.md#8-quantum-gravity--toe-pillars) |

## 6. Boundaries: what is open

| Topic | Read | Flow chart |
|---|---|---|
| Time-reversed clock domains and observational boundary | [Time_Reversed_Clock_Domains.md](Time_Reversed_Clock_Domains.md) — proposed paired-history/antimatter correspondence; B-OPEN | [6 Cosmology](FlowChart.md#6-cosmology-and-the-dark-sector) |
| The time-reversed universe exists by perspective | [Time_Reversed_Universe.md](Time_Reversed_Universe.md) — interval invariant, its split and spacelike order by perspective; all sixteen reversed readings exist inside the one census, handedness distinguishes them, the selection is ours | [6 Cosmology](FlowChart.md#6-cosmology-and-the-dark-sector) |
| The gap registry | [Open_Problems.md](Open_Problems.md) | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |
| Closing bridges: which can close now, and with which tools | [Bridge_Tools.md](Bridge_Tools.md) | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |
| Strange-loop / conservative-return bridge discipline; ρ/QKB and active-inference/bisimulation targets; map ≡ territory | [Strange_Loops.md](Strange_Loops.md), [Map_Is_Territory.md](Map_Is_Territory.md), [rho_correspondence_target.md](verification/strange-loop/rho_correspondence_target.md), [self_knowledge_target.md](verification/strange-loop/self_knowledge_target.md), [Claim_Status.md](Claim_Status.md) | [Methods and evidence](FlowChart.md#methods-and-evidence-paper-i-v03) |
| The six Millennium reformulations, each one bridge axiom | [Millennium.md](Millennium.md) | [9 Millennium](FlowChart.md#9-the-millennium-prize-program) |
| Possibility growth: exact blind search costs every candidate; P vs NP and VP vs VNP; in what sense possibilities are real | [Possibility_Growth.md](Possibility_Growth.md) | [9 Millennium](FlowChart.md#9-the-millennium-prize-program) |
| Dirac's large numbers: closure invariants vs capacity counts; `N₁ ≈ N₂` is an epoch, not a law, so `G` stays fixed | [Large_Numbers_QLF.md](Large_Numbers_QLF.md) | [Methods and evidence](FlowChart.md#methods-and-evidence-paper-i-v03) |
| The universe as a quantum computer: closure-preserving gates compute every Boolean function; quantum power comes from count-weighted Forms, not single histories; closure problems are solved at exactly their imbalance; quiet frequencies and quasicrystals; the entangling gate is open | [Universe_Quantum_Computer.md](Universe_Quantum_Computer.md) | [9 Millennium](FlowChart.md#9-the-millennium-prize-program) |
| Beyond the Standard Model | [Beyond_Standard_Model.md](Beyond_Standard_Model.md) | [10 Beyond the SM](FlowChart.md#10-beyond-the-sm) |
| QFT and renormalization | [Perturbation_Theory_QLF.md](Perturbation_Theory_QLF.md) | [12 QFT](FlowChart.md#12-quantum-field-theory-and-renormalization) |
| Discrete twistors (issue #406): a history's whole incidence family of twistors passes through its starting event iff the history closes; every history twistor is null; helicity comes from the imaginary part of a point; midpoint cells make the signed census reflection-positive (T2); a closure's area Pfaffian (a candidate helicity) is the `E·B` every 3D perspective agrees on up to orientation sign, ±1 at the shortest, zero summed over the vacuum, and invisible to every Pauli-fold observable (`QLF_VacuumHelicity`); the googly problem is open | [Twistors_In_QLF.md](Twistors_In_QLF.md) | [12 QFT](FlowChart.md#12-quantum-field-theory-and-renormalization) |
| Quantum computation: one-qubit gates and CNOT generate every unitary (proved, Lean); the substrate performing them on superposed presence (open) | [Barenco_Universality.md](Barenco_Universality.md) | [Master map](FlowChart.md#master-map--the-substrate-and-its-twelve-domains) |

---

**For other threads writing documents:** place each new document on this index (a rung, a hard problem,
a force, or a boundary), link it from the matching row, and say which a priori solution it rests on. If
it fits no row, the index needs a new row, and that is worth saying in the document itself.

See also: [README.md](README.md), [Introducing_QLF.md](Introducing_QLF.md), [FlowChart.md](FlowChart.md).
