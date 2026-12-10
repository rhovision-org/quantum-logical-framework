# Gravity propulsion: destroy vacuum above, regenerate it below

Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Lean:
[`lean/QLF_VacuumDrive.lean`](lean/QLF_VacuumDrive.lean), no axioms. Context:
[Gravity.md](Gravity.md), [GR_From_Delay.md](GR_From_Delay.md),
[Gravity_From_Delay.md](Gravity_From_Delay.md), [Antigravity.md](Antigravity.md).

> **Scope.** Every Lean result here is a conditional mathematical statement about a model: a 1-D column
> whose flux is the prefix sum of a source, an orientation ledger, and a directional correlation on a
> periodic ring. None of them is a craft trajectory, a force, a proper acceleration, a momentum balance
> or an energy budget, and none derives a physical mechanism that destroys vacuum. "Hover" below means
> **cancellation of the modelled flux**, not physical hovering. The craft/field dynamics that would turn
> flux cancellation into lift, the 3-D field of a balanced source (a zero integrated source does not
> make the exterior field vanish in 3-D), and the step from grating modulation to sorted vacuum are
> missing and are named as premises where they are used. The tests at the end are candidate tests, not
> derived predictions.

## The program in one chain

Jim, 2026-12-10: *"And this circles back to antigravity."* Each step supplies the next missing piece,
each can fail cleanly, and they run cheapest first. Every link is conditional as scoped above.

1. **A Casimir cavity is destroyed vacuum**: a region with vacuum modes removed, the "destroy above"
   half of the drive (see "Preliminary tabletop test").
2. **Does the deficit weigh?** The Archimedes experiment weighs a Casimir cavity's missing vacuum
   energy, in its authors' framing a buoyancy of the cavity in the surrounding vacuum
   ([Calloni et al.](https://arxiv.org/abs/1511.00609)). A measured result would show whether a vacuum
   deficit carries the gravitational sign this reading needs.
3. **Can the deficit keep working?** Replicate the Casimir-cavity diode under the registered controls
   ([`data/casimir_diode_registration.md`](data/casimir_diode_registration.md)). A current surviving
   them would be an unexplained residual that challenges the tested device model (known open
   strands removed), not necessarily the vacuum-closure reading behind `closed_classes_carry_no_current`,
   since unknown conventional sources are not excluded. Its physical source and whether it removes vacuum (bridge 3)
   are separate questions; the current alone settles neither.
4. **A travelling cavity grating** with an orientation-coupled partner (`cotravelling_sorts`), sorting
   the vacuum around a craft (`sorted_vacuum_drives`): deficit above, regeneration below. In the model
   that is the antigravity side of the ledger, the restorative balance, not antimatter
   ([Antigravity.md](Antigravity.md): antimatter falls like matter).
5. **Craft dynamics** (bridge 4) decide whether a sorted vacuum moves the craft. Only then is it a drive.

## The design

Vacuum is made of closures. Gravity is restorative contraction: matter destroys vacuum around it, the
network contracts, and a free body is carried inward with the contracting vacuum. Antigravity is the
equal and opposite act, regenerating vacuum. A drive destroys vacuum above a craft and regenerates the
same amount below it. Its ledger is balanced, so it is a ZFA device, and in the reading the vacuum
between the two sides flows upward, carrying the craft with it. That carrying is the premise under test.


## What is proved

| Theorem | Statement |
|---|---|
| `balanced_no_far_flow` | on a lattice column, a balanced ledger (destroyed = regenerated) leaves no flow outside the drive |
| `drive_flow` | regenerate `q` at cell `b`, destroy `q` at cell `a > b`: the flow is `q` upward on every face between them and zero everywhere else |
| `drive_balanced` | the drive's ledger closes |
| `flow_add`, `hover_iff` | flows add, and a craft between the plates is at rest in the vacuum iff the drive's flow is minus the ambient inflow there |
| `river_newton` | if vacuum falls inward at speed `v` with `v² = 2GM/r`, a body carried with it accelerates at `v·v' = −GM/r²`: Newton's law |
| `point_sink_not_newton` | if matter destroyed vacuum only at its own location (incompressible point sink, `v = −k/r²`), the carried acceleration would be `−2k²/r⁵`, not inverse-square |
| `hover_fraction` | the hover flow in units of `c` is `√(r_s/R)`, with `r_s = 2GM/c²` |

On the 1-D column, `drive_flow` and `balanced_no_far_flow` confine the modelled flux between the plates.
In 3-D a zero integrated source does not imply a vanishing exterior field (a dipole has one), so this
confinement is a property of the column model only. Whether momentum is carried away, and by what, is
not addressed by these theorems.

`river_newton` differentiates an *assumed* river profile `v² = 2GM/r` (Schwarzschild in
Painlevé–Gullstrand form); it shows the profile gives Newton's law, not that a vacuum-destruction
mechanism produces the profile, and flows in general relativity are not freely superposable.

`river_newton` is the Painlevé–Gullstrand form of the Schwarzschild solution read as flowing space
(the "river model", [Hamilton and Lisle, *Am. J. Phys.* **76**, 519 (2008)](https://arxiv.org/abs/gr-qc/0411060)).
`point_sink_not_newton` then says something definite about the contraction picture: Newtonian gravity
needs vacuum destroyed throughout the space around a mass, at rate `|div v| = (3/2)|v|/r`, not only
where the mass is. At Earth's surface that is about `2.6 × 10⁻³` of the local vacuum per second.

## What hovering takes

At Earth's surface the inflow speed is the escape speed, `√(2GM/R) = 11.2 km/s`. A craft hovers when
its drive makes `11.2 km/s` of upward flow at the craft (`hover_iff`). In units of `c` that is
`√(r_s/R) = 3.7 × 10⁻⁵` (`hover_fraction`, `r_s = 8.87 mm`). In closure terms: each Planck cell of the
destroying plate must annihilate one closure about every 27,000 Planck ticks, with the regenerating
plate matching it. Per square metre of plate that is `1.1 × 10⁴ m³` of vacuum moved per second.

The action budget is open. The device's ledger is balanced, so the net free action is zero; what a
perspective sees as energy depends on where it cuts the closures ([Free_Action_Research_Plan.md](Free_Action_Research_Plan.md)).
No energy figure is claimed here.

## The drive from poles, at one frequency

Lean: [`lean/QLF_PoleDrive.lean`](lean/QLF_PoleDrive.lean), no axioms. Jim, 2026-12-10: *"we already
proved like poles create space and unlike annihilates it. I don't see the problem doing it for one
frequency in the model."*

[`QLF_MagneticOrientation`](lean/QLF_MagneticOrientation.lean) proves that a joint event between like
poles makes two units of space and one between opposite poles destroys two (`like_poles_expand`,
`opposite_poles_destroy`), and that two bodies paired unit by unit make `2·mA·mB`, the product of their
moments (`netSpace_allPairings`). Read along the axis between them, this is two-signed curvature: like
poles add space, unlike poles remove it (`2·mA·mB`); the ledger is proved, the curvature reading is a
reading, with no curvature tensor derived ([Magnetism.md §4a, "Two magnets curve the space between
them"](https://github.com/rhovision-org/quantum-logical-framework/blob/main/Magnetism.md#4a-two-magnets-curve-the-space-between-them)).
Stack three bodies, `C` at the bottom, `B` in the middle, `A` on top,
and let both gaps exchange joint events at one frequency `f`.

| Theorem | Statement |
|---|---|
| `poleDrive_eq_drive` | if the outer moments are opposite (`mA = −mC`), the stack **is** the vacuum drive above, with strength `q = 2f·mB·mC`: its ledger closes |
| `poleDrive_signs` | with `mB·mC > 0` the bottom gap pairs like poles and makes space, the top gap pairs opposite poles and destroys the same amount |
| `poleDrive_flow` | the vacuum flows at `q` through the middle body and nowhere else |
| `one_frequency_hovers` | for any downward ambient flow, one positive frequency cancels the modelled flux at the middle body |
| `inverted_stack_reverses` | turning the stack over reverses the flow (the sign flip on inversion) |
| `two_frequency_balance_iff` | if the gaps run at different frequencies `fa`, `fb`, the ledger closes only when `fa·mA = −fb·mC`; otherwise vacuum leaks beyond the drive |

So in the model one frequency suffices, and opposite poles on top with like poles below is a three-body
stack with orientations down, up, up. The strength `2f·mB·mC` depends on the middle body's own moment:
a body of zero moment makes no space with its partners, so the drive does **not** act on every
material the same way; it acts on oriented bodies, in proportion to their moment.

What this does not settle, and what the experiment must: a static stack of three magnets is an everyday
object and shows no weight change. `fixed_distance_iff` says a held gap has as many like events as
opposite ones, so a static stack's gaps net to zero. The drive needs each gap *driven* to an unbalanced
event rate at frequency `f`. How to drive that, and how `f` relates to the hover flow, is the open bridge.

## A travelling grating, and sorted vacuum (conditional)

Lean: [`lean/QLF_SortingGrating.lean`](lean/QLF_SortingGrating.lean), no axioms. Jim, 2026-12-10:
*"unless the whole apparatus flies this is useless"*, then *"how about a quantum grating?"*

**Why the partners would have to be outside.** In a stack built inside the craft, the space each gap makes is
that gap's own change in width (`fixed_distance_iff`). The balanced ledger then opens the bottom gap as
much as it closes the top one: the middle body slides inside the craft. For the ledger to say anything
about the craft as a whole, the craft must be the middle body, and its partners the vacuum above and below it. The vacuum is
balanced (`vacuum_net_orientation_zero`), and a body paired with a balanced partner makes no space
(`neutral_holds_distance`), so the vacuum must be **sorted**: down-orientation gathered above the
craft, up-orientation below, net zero.

| Theorem | Statement |
|---|---|
| `standing_pumps_nothing` | any **separable** standing modulation `a(i)·b(t)` has zero pump, whatever `a` and `b` are (non-separable, non-travelling fields are not covered) |
| `mirror_reverses` | turning the grating over reverses the pump |
| `travelling_pump_eq`, `travelling_pumps` | a pattern travelling up, `f(i − t)`, pumps `(N/2)·Σ (f j − f(j−2))²`, strictly positive unless `f` repeats every two cells |
| `reverse_travel_reverses` | travelling down pumps the other way |
| `sort_ledger` | *given* a rate `J`, moving up-units down and down-units up moves no vacuum count and moves moment `−2J` (`J` is an input, not derived from the pump) |
| `sorted_vacuum_drives`, `sorted_vacuum_signs` | *given* `s` down-units above and `s` up-units below a craft of moment `m`, the ledger is the pole drive of strength `2f·m·s` (zero when `m = 0`): top destroys space, bottom makes it |
| `unsorted_vacuum_no_drive` | balanced, unsorted vacuum gives no drive at all |

**Which gratings can sort at all.** Take the simplest coupling rule: a `+` unit feels `g + h`, a `−`
unit feels `g − h`, where `g` is an orientation-blind grating and `h` couples to orientation (as a field
couples to a moment), and each unit drifts by the pump of what it feels. The rule is a premise; what
follows from it is proved:

| Theorem | Statement |
|---|---|
| `pump_neg` | the pump is even: reversing a modulation's sign leaves it unchanged |
| `lone_scalar_no_sort`, `lone_coupled_no_sort` | **a single grating cannot sort**: with only `g` or only `h`, both orientations drift the same way; a lone grating moves vacuum, it does not sort it |
| `sortCurrent_eq` | the sorting current is `2(cross g h + cross h g)`, the cross pump of the two gratings |
| `flip_coupled_reverses` | flipping the orientation-coupled grating reverses the sorting |
| `cotravelling_sorts` | a scalar and an orientation-coupled grating travelling together sort, strictly (current `2N·Σ(f j − f(j−2))²` for a shared profile) |

So a sorter needs **two superposed gratings**: one orientation-blind and one that couples to orientation
(a chiral or magnetic grating), travelling together. That is where magnets or chirality re-enter: not as
the drive, but as the second grating. Sorting reversing with the coupled grating's sign is a control
the single-grating design lacked.

**Unvalidated constitutive premise.** No evolution law here maps the pump `Σ g(i,t)·(g(i+1,t+1) −
g(i−1,t+1))` to a current `J`, or `J` to a sorted state `s`. The pump is a directional correlation of
the modulation, and a nonzero pump is **not** evidence that any vacuum is sorted. The chain
pump → `J` → `s` is a premise, stated here and in the module header, and it is the missing bridge. The
theorem that a standing modulation pumps nothing and a travelling one does matches established physics:
travelling-wave modulation gives one-way behaviour with no magnets (magnet-free optical isolation,
[Yu and Fan, *Nature Photonics* **3**, 91 (2009)](https://doi.org/10.1038/nphoton.2008.273)). The
travelling modulation would supply up versus down without anything rotating; whether that removes the
need for an anchor is a statement about momentum, which no result here addresses.

**Design numbers at the dominant vacuum frequency.** Jim, 2026-12-10: *"the energy scale is constant
across frequencies in a perfect vacuum; we start with the dominant frequency at the vacuum
temperature."* **Hypothetical input:** identify the vacuum's dominant band with the cosmic microwave
background. The CMB is radiation; its measured spectrum is not a measurement of vacuum-closure density,
so every number below is conditional on this identification and on an energy-per-volume conversion.
Background temperature `2.7255 K`
([Fixsen, *ApJ* **707**, 916 (2009)](https://arxiv.org/abs/0911.1955)) and its Planck spectrum:

| Quantity | Value |
|---|---|
| peak frequency (`5.879×10¹⁰ Hz/K × T`) | `160 GHz` |
| wavelength | `1.87 mm` |
| quantum `hν` | `6.6×10⁻⁴ eV` |
| first-order Bragg period (`λ/2`) | `≈ 0.94 mm` |
| quanta per volume | `411 cm⁻³` |
| energy density `aT⁴` | `4.2×10⁻¹⁴ J/m³` |
| vacuum moved to hover, per m² of craft | `1.1×10⁴ m³/s` (at `11.2 km/s`) |
| quanta sorted, per m² | `4.6×10¹² s⁻¹` |
| energy throughput, per m² (if destroying a volume costs its CMB energy density) | `≈ 0.5 nW` |

Two steps in this table are readings, not results: that the background band is the vacuum the drive
moves, and that destroying a unit of it costs its energy density. A balanced count ledger is not an
energy or work theorem: it does not show zero net work, a budget limited to losses, or momentum
conservation, and no such conclusion is drawn here. This band count also differs from the Planck-cell
density used in "What hovering takes"; the two assume very different closure densities, and only one can
be the right picture. The open quantity is the **coupling**: whether a travelling millimetre-wave grating
can sort `4.6×10¹²` background quanta per second per square metre, if the identification holds.
**Conjecture:** for a coupling that is weak per period and phase matched across `N` periods, amplitudes
add and the response scales as `N²` against `N` unmatched (the standard domain of coherent scattering);
the pump identity alone does not establish this for the present observable. Lab fields polarize the
vacuum very weakly in known physics (the PVLAS search has not yet detected vacuum magnetic
birefringence), so the coupling is the measurement that decides the idea.

## Bridges and premises (stated, not proved)

1. **Flowing vacuum.** Gravity is a body being carried with the vacuum's flow. This is a reading of the
   doc's "restorative contraction"; `river_newton` shows it reproduces Newton, it does not show nature
   is built this way.
2. **Superposition.** The drive's flow adds to the ambient inflow (`flow_add`). On the lattice the
   divergence is linear, so this holds there; in general relativity flows do not add exactly.
3. **A vacuum sink exists.** Some process destroys vacuum closures at a controllable rate. In the
   orientation ledger, opposite-pole joint events are that sink (`opposite_poles_destroy`); what is not
   identified is a way to drive a gap's events out of balance at a chosen rate.
4. **Craft/field dynamics.** A law that turns modelled flux (or a sorted state) into force, trajectory
   and momentum balance for the whole apparatus. Not stated anywhere here; this is the decisive open item.
5. **Pump → current → state.** A constitutive law from the grating modulation to an orientation current
   `J` and a sorted state `s`. Unvalidated premise. Under the simplest rule (`+` feels `g + h`, `−` feels
   `g − h`) a single grating cannot sort and two co-travelling gratings can (`lone_scalar_no_sort`,
   `cotravelling_sorts`); the rule itself is not derived, and the current → state step is still open.

## Preliminary tabletop test

No known process destroys vacuum *volume*. Two known processes change the vacuum and can be switched:

* **Removing vacuum modes:** a Casimir cavity lowers the vacuum energy between its plates. The
  Archimedes experiment is built to weigh exactly this, switching the cavity's vacuum energy with a
  superconducting transition and reading the force on a balance
  ([Calloni et al., *Nucl. Instrum. Methods A*, doi:10.1016/j.nima.2015.09.071](https://arxiv.org/abs/1511.00609)).
* **Creating quanta from vacuum:** the dynamical Casimir effect turns vacuum fluctuations into photon
  pairs, observed in a superconducting circuit
  ([Wilson et al., *Nature* **479**, 376 (2011)](https://doi.org/10.1038/nature10561)).

A Casimir stack does not test the drive: it holds the vacuum at a fixed lower level, and the drive
needs a *rate* of destruction, not a static deficit. A **candidate** test is a travelling millimetre-wave grating
(period near `0.94 mm`, modulation travelling along the vertical axis) as the craft itself, on a
precision balance: weigh it with the modulation travelling up, travelling down, standing, and off. The
controls mirror `reverse_travel_reverses` and `standing_pumps_nothing`, but a sign-reversing weight
signal is not unique to the proposed coupling (thermal, radiation-pressure and electromagnetic
systematics can reverse with travel direction). Without a calibrated response model and a
systematic-error budget, neither a positive nor a null result identifies or bounds the vacuum bridge. A three-body pole
stack driven at one frequency is a bench check of the ledger, not a flight test: its effect is internal.

The earlier design, kept for reference: a test mass on a precision balance, with a switchable Casimir
stack above it ("destroy") and a dynamical-Casimir source below it ("regenerate"), run in the four
on/off combinations. The earlier claim that only the both-on configuration responds does not follow
from the linear flux equation without further assumptions and is withdrawn. The size
is not predicted, because the conversion from vacuum *energy* removed to vacuum *volume* destroyed is
the open bridge 3. Interpreting any outcome needs the response model above.

## The laser drive: ideal case, a vacuum ratchet, and a practical step

Jim, 2026-12-10: *"consider the ideal case of a laser drive"*, then *"my hope would be to drive the laser
with a vacuum ratchet. A practical laser drive would be a good step."*

**Ideal photon drive (established physics).** A laser that pushes by its own light gets thrust `P/c`
(`2P/c` off a perfect mirror). Hovering 1 kg at Earth's surface takes `P = mgc = 2.9 GW` (`1.5 GW` with
a ground beam reflected off the craft). A 1 mW beam pushes with `3.3 pN`. Photon pressure is practical
only in space, at small thrust: solar sails have flown (JAXA's IKAROS, 2010), and beamed sails are the
laser version. For lift on Earth it is out of reach by many orders.

**The laser as the grating, not the thruster.** In this doc's design the laser does a different job:
two counter-propagating beams detuned by `Δf` make a lattice of period `λ/2` that travels at `λΔf/2`.
Its intensity pattern is the scalar grating `g` and its polarization pattern the orientation-coupled
grating `h`. With linear polarizations at angle `θ` (lin-θ-lin), they share one travelling profile
with amplitudes `cos θ` and `sin θ`, and under this doc's coupling rule:

| Theorem | Statement |
|---|---|
| `sortCurrent_amplitudes` | sorting is bilinear in the two amplitudes: `4ab` times the profile's pump |
| `laser_angle_signature` | for lin-θ-lin, sorting is `2 sin 2θ` times the pump |
| `laser_angle_parallel`, `laser_angle_crossed` | zero for parallel (`θ = 0`, intensity only) and crossed (`θ = π/2`, polarization only) beams |
| `laser_angle_reverses` | reversed by `θ ↦ −θ` |
| `sortCurrent_travelling` | for two co-travelling profiles `f`, `k`: sorting is `2N Σ_j (f_j(k_j − k_{j−2}) + k_j(f_j − f_{j−2}))`, so it depends on their relative phase |
| `quadrature_no_sort`, `quadrature_each_pumps` | an example on four cells: two gratings a quarter period apart sort nothing, although each pumps on its own (the general phase dependence is `sortCurrent_travelling`) |

**The `sin 2θ` law is a same-profile identity.** `laser_angle_signature` assumes `g` and `h` share one
profile. For sinusoidal profiles with relative phase `ψ`, `sortCurrent_travelling` gives sorting
proportional to `cos ψ` (a direct sum, not a separate Lean theorem), and `quadrature_no_sort` is the
`ψ = π/2` case. In an ordinary lin-θ-lin lattice the intensity modulation goes as `cos θ · cos φ` and
the circular-polarization modulation as `sin θ · sin φ`, where `φ` is the travelling lattice phase:
they are in quadrature. So, under the coupling rule, an ordinary lin-θ-lin lattice sorts nothing. The
`sin 2θ` law needs the two gratings brought in phase (for example by a quarter-period offset between
an intensity lattice and a separately formed polarization lattice). Which optical quantities play `g`
and `h`, with what phase and what vacuum response, is an **additional unvalidated premise**, on top of
the coupling rule.

Under the coupling rule, with in-phase gratings, this gives a candidate test with a distinctive angle law. Two equal
counter-propagating beams ideally cancel their radiation pressure, and for an isotropic target the
residual is not expected to depend on `θ` at fixed power, while the modelled sorting goes as `sin 2θ`:
zero at 0° and 90°, largest at 45°, opposite at −45°. The angle law is a prediction of the rule, not of
the vacuum; anisotropic absorption or birefringence in the target or optics can also depend on `θ`. The lin-θ-lin arrangement is real optics: in
cold-atom lattices, state-selective potentials of this kind carry opposite spin states in opposite
directions ([Mandel et al., *Phys. Rev. Lett.* **91**, 010407 (2003)](https://arxiv.org/abs/cond-mat/0301169)).
That is atoms, not vacuum; it shows the optics exists, not that the vacuum responds. At the
conditional design band of `160 GHz` the "laser" is a millimetre-wave source; gyrotrons deliver
megawatts at `170 GHz` for fusion plasma heating, so source power is not the limit.

**Can a vacuum ratchet drive the laser?** Stated in action, as QLF counts it, with no temperature:

1. **A closed cycle is not a source.** A closed clock ticks forever, but its residue stays bounded at
   every moment ([`QLF_PerpetualClock`](lean/QLF_PerpetualClock.lean), `clock_residue_bounded`), and a
   source is an open strand, spent one for one (`open_ticks_disp`). The vacuum ratchet of the clock
   thread ticks at zero signed action, and its load is fed only by its supply, never by the vacuum
   (`vacuum_ratchet_ticks`, `load_fed_by_supply`, `vacuum_supply_feeds_nothing` in
   [`QLF_WhitescarverClock`](https://github.com/rhovision-org/quantum-logical-framework/blob/main/lean/QLF_WhitescarverClock.lean),
   [PR 402](https://github.com/rhovision-org/quantum-logical-framework/pull/402)).
2. **A transistor or diode junction agrees.** Electrons do flow into the holes when the junction forms,
   and that is a real ratchet step, but it is a one-time settling: the charge it moves builds the
   junction's own field, which then stops the flow. An unbiased junction then carries no steady current
   (measured; the junction's own noise is not rectified). The current a transistor switches comes from
   its supply, which is `load_fed_by_supply` in circuit form.
3. **Temperature enters only through a perspective.** Action is what closes; energy, and with it
   temperature, appears only where a perspective cuts a closure ("action, not energy"). In that energy
   perspective the same conclusions read as the textbook ones: a ratchet in a single bath yields no work
   (Feynman, *Lectures* I, ch. 46) and the 2.7 K background delivers only `σT⁴ = 3.1 µW/m²`. Landauer's
   `kT ln 2` prices *erasure*; if sorting erased one bit per quantum it would come to about
   `1.2 × 10⁻¹⁰ W/m²` at the conditional hover rate, but whether sorting erases anything is not
   established here. These figures are the energy perspective's reference numbers, not part of the
   action ledger and not an operating cost.

So the ratchet cannot be the source: the laser's supply drives the grating. The operating cost is
whatever that supply and its losses take, which no result here models. The coupling, the constitutive
premise (bridge 5), the optical phase premise above and craft dynamics (bridge 4) all remain open.

**Candidate residual: Casimir-cavity diodes.** Jim, 2026-12-10: *"Casimir creates a lower energy where
electrons can be routed."* Moddel and co-workers report exactly this
([Moddel et al., *Symmetry* **13**, 517 (2021)](https://doi.org/10.3390/sym13030517),
[arXiv:2101.03085](https://arxiv.org/abs/2101.03085)): a metal–insulator–metal diode with a Casimir
cavity on one side gives a steady current with no applied voltage, larger for thinner cavities, up to
`1.4 pW` from `0.02 µm²` (about `70 W/m²` of active area), in over 1,000 devices from 21 batches, stable
for four hours, scaling with area and with arrays, appearing only once the cavity mirror is added, and
passing eight artifact tests (pickup, leakage, thermoelectric). The authors call their mechanism
conjectural: suppressed vacuum modes on one side unbalance electron injection. Three things are kept
apart: the current (the observable), the physical source that supplies it, and whether the cavity
removes vacuum (bridge 3). `standing_pumps_nothing` and `vacuum_supply_feeds_nothing` are identities
about the model, so no measurement is an exception to them; a current that survives every control would
be an unexplained residual that challenges the tested device model (unknown conventional sources are
not excluded by removing known ones), and would leave the source, the vacuum-closure reading and the
vacuum bridge open. As found here it is one group's measurement, not independently
replicated, and replication is far cheaper than the grating test. The replication is registered in
[`data/casimir_diode_registration.md`](data/casimir_diode_registration.md), with the closure reading's
prediction from [`QLF_CavityCurrent`](lean/QLF_CavityCurrent.lean): a cavity reweights closed classes
and cannot make a current by itself (`closed_classes_carry_no_current`); any current is carried by an
open strand (`current_needs_open_class`). The registration uses a paired cavity-minus-control contrast
on each die, equivalence-margin nulls, clustering by device and batch, and states which response model
each control rejects (light, thermionic, thermoelectric, charge relaxation). If the contrast survives
them, a cavity grating with a travelling thickness pattern is the next step toward the drive.

**A practical first step.** A tabletop version of the laser grating: two counter-propagating
millimetre-wave beams (or, as a cheaper optical analogue, two lasers) with adjustable detuning and
polarization angle, crossing above a test mass on a torsion balance in hard vacuum, inside a symmetric
grounded enclosure. The intensity and polarization gratings must be calibrated independently and
phase-aligned; an ordinary lin-θ-lin lattice is the null case under this model (`quadrature_no_sort`),
so it serves as a further control. Measure the force against `θ` at fixed total power. Under the coupling
rule the candidate signature is a `sin 2θ` term that reverses with `θ ↦ −θ` and with the sign of the
detuning, and vanishes with zero detuning (a standing lattice). Radiation pressure, heating and
electrostatic systematics are not expected to follow that combined pattern, but they must be measured in
the same runs (polarization-dependent absorption can mimic part of it), and the lifter from the
previous section serves as the null control. A null bounds only the measured force component in that
configuration, not the coupling in general, and says nothing about the conditional energy readings.

**One apparatus family, two bands** (coordinated with [PR 402](https://github.com/rhovision-org/quantum-logical-framework/pull/402)).
The vacuum-receiver registration ([`data/vacuum_receiver_registration.md`](https://github.com/rhovision-org/quantum-logical-framework/blob/main/data/vacuum_receiver_registration.md)
§5) uses the same law in a 50 mK superconducting circuit. Its A/B sublattices are the `±` orientation
classes here; a uniform drive is `g` and an antiphase B drive is `h`, with `g = cos θ`, `h = sin θ`
travelling along a SQUID line. Its prediction V7 is a forward–backward asymmetry in dynamical-Casimir
pair emission `∝ sin 2θ × pump`, which likewise needs the two drives in phase (`quadrature_no_sort`), with the same controls (zero at 0° and 90°, reversed by `−θ` and by
the direction of travel, absent for a standing drive), conditional on this doc's coupling rule. So the
`160 GHz` force test and the circuit pair-statistics test check one law in two bands. The clock side is
consistent with the no-ratchet result above: in
[`QLF_WhitescarverClock`](https://github.com/rhovision-org/quantum-logical-framework/blob/main/lean/QLF_WhitescarverClock.lean)
the vacuum ratchet's ticks carry zero signed action (`vacuum_ratchet_ticks`) and a load is fed only by
its supply (`load_fed_by_supply`, `vacuum_supply_feeds_nothing`).

## Prior attempts: electrogravitics and lifters

Jim, 2026-12-10, asked whether the Biefeld–Brown "lifter" literature (asymmetric high-voltage
capacitors, called electrogravitics since T. T. Brown's 1920s work) is useful here, and whether any of it
can be tested. Three levels:

**1. In the model (decided).** Every lifter variant, DC, pulsed or AC, applies one field whose pattern
stands still and changes only in strength: a separable modulation `a(i)·b(t)`, which has zero pump
(`standing_pumps_nothing`). Even a single travelling field cannot sort, because a lone grating drives
both orientations the same way (`lone_scalar_no_sort`). Under this module's coupling rule, lifters
cannot be a vacuum drive. That agrees with the vacuum nulls below; the agreement is retrospective and
concerns a null, so it supports the rule only weakly.

**2. Against published data (conventional physics).** The force is ion drift. Ions made by corona at the
thin electrode cross the gap `d` at drift speed `μE` and hand their momentum to the air, giving thrust
`F = I·d/μ`, with no free constant (`μ` the ion mobility, `I` the current; the voltage cancels).

| Source | Data | Check |
|---|---|---|
| [Bahder and Fazi, ARL-TR-3005 (2003), *Force on an Asymmetric Capacitor*](https://arxiv.org/abs/physics/0211001) | triangular lifter, about 5 g, ~37 kV, ~1.5 mA, 3 cm gap; lifted | `F = I·d/μ` with N₂⁺ mobility `2.5 cm²/V·s` gives `0.18 N` (18 g-force), 3.7× the weight: enough, as a drift upper bound (their own Eq. 14 estimate, within a factor of 3) |
| [Masuyama and Barrett, *Proc. R. Soc. A* **469**, 20120623 (2013)](https://doi.org/10.1098/rspa.2012.0623) | single-stage EHD thrusters, both polarities, gaps to 21 cm | measured thrust matches one-dimensional ion-drift theory ([MIT record](https://dspace.mit.edu/handle/1721.1/77114)) |
| [Tajmar, *AIAA J.* **42**, 315 (2004)](https://doi.org/10.2514/1.9095) | lifter sealed in a grounded box hung on wires, so ion wind cannot leave | no linear thrust, below 10 µN against a calculated corona-wind maximum of 163 mN; any non-wind effect is at least four orders below the wind |
| [Talley, PL-TR-91-3009 (1990)](https://apps.dtic.mil/sti/html/tr/ADA237853/) | Brown-type electrodes in vacuum to `10⁻⁶` Torr | no thrust under static DC; force only during electrical breakdown |
| [Canning, Melcher and Winet, NASA/CR-2004-213312](https://ntrs.nasa.gov/citations/20040171929) | asymmetric capacitors at atmospheric and reduced pressure | modelled as ions transferring momentum to air |

So the lifter force is accounted for by ion drift in air and vanishes when the air cannot carry it away.

**3. On a bench.** A lifter costs little (balsa, foil, a 20–30 kV supply), but in air it shows only ion
wind, which no one disputes; it means something only in hard vacuum, where the expected reading is zero.
High voltage and ozone are hazards. Its value here is as a **null control and a systematics catalogue**
for the grating test: ion wind, electrostatic attraction to nearby surfaces and forces through the
leads all reverse with polarity, exactly like the reversal signal the grating test looks for. The grating
test therefore belongs in hard vacuum, inside a symmetric grounded enclosure, below corona onset, and a
lifter on the same balance in the same chamber should read zero.

## Principle and exceptions

| Principle | What it says about closures | Proved | Exception / limit | Status |
|---|---|---|---|---|
| A balanced vacuum drive acts only between its plates | destroyed = regenerated leaves no flow outside | `balanced_no_far_flow`, `drive_flow` | 1-D column; 3-D far field not computed | proved (model) |
| Contraction gravity is Newtonian only if contraction is distributed | carried acceleration is `−GM/r²` for `v² = 2GM/r`, not for a point sink | `river_newton`, `point_sink_not_newton` | reading of gravity as flow is a bridge | proved (model) |
| Flux cancellation needs flow `√(r_s/R)·c` | `3.7 × 10⁻⁵ c` at Earth's surface | `hover_iff`, `hover_fraction` | flux cancellation is not physical hovering; needs craft/field dynamics and a vacuum sink (bridge 3) | conjecture: no sink known |
| A travelling grating has a directional pump; a separable standing one has none | correlation identity on a periodic ring | `travelling_pump_eq`, `standing_pumps_nothing` | pump → current → sorted state is an unvalidated premise | proved (identity); bridge open |
| A lone grating cannot sort; two co-travelling gratings can | under the rule `+` feels `g+h`, `−` feels `g−h`, sorting is the cross pump | `lone_scalar_no_sort`, `cotravelling_sorts`, `sortCurrent_eq` | the rule is a premise | proved (model) |
| A laser lattice sorts as `sin 2θ` | in-phase gratings with amplitudes `cos θ`, `sin θ` | `laser_angle_signature`, `quadrature_no_sort` | same premise; ordinary lin-θ-lin is in quadrature and sorts nothing; optical identification and vacuum response are premises | proved (same-profile identity); candidate test |
| Lifters are not vacuum drives | DC single field: no pump, no sort | `standing_pumps_nothing`, `lone_scalar_no_sort` | retrospective, agrees with vacuum nulls (Tajmar 2004, Talley 1990); force is ion drift | agreement (retrospective, null) |
| No vacuum ratchet powers the drive | a closed cycle is not a source; a load is fed only by its supply | `clock_residue_bounded`, `open_ticks_disp` (`QLF_PerpetualClock`); `load_fed_by_supply` (PR 402) | a junction or Casimir gap settles once (Forward's vacuum battery, *Phys. Rev. B* **30**, 1700 (1984)); Casimir ratchets need an external drive (Emig, arXiv:cond-mat/0701641); **candidate residual:** Moddel's Casimir-cavity diode current (2021), unreplicated; source and vacuum bridge open | proved (action); agrees with measured junctions |
