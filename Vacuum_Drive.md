# Gravity propulsion: destroy vacuum above, regenerate it below

Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Lean:
[`lean/QLF_VacuumDrive.lean`](lean/QLF_VacuumDrive.lean), no axioms. Context:
[Gravity.md](Gravity.md), [GR_From_Delay.md](GR_From_Delay.md),
[Gravity_From_Delay.md](Gravity_From_Delay.md), [Antigravity.md](Antigravity.md).

## The design

Vacuum is made of closures. Gravity is restorative contraction: matter destroys vacuum around it, the
network contracts, and a free body is carried inward with the contracting vacuum. Antigravity is the
equal and opposite act, regenerating vacuum. A drive destroys vacuum above a craft and regenerates the
same amount below it. Its ledger is balanced, so it is a ZFA device, and the vacuum between the two
sides flows upward, carrying the craft with it.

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

A consequence of `drive_flow` and `balanced_no_far_flow` for a craft: the drive's effect is confined
between its plates (on the column, nothing leaks outside), because the ledger closes inside the device.
Whether momentum is carried away, and by what, is not addressed by these theorems.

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
moments (`netSpace_allPairings`). Stack three bodies, `C` at the bottom, `B` in the middle, `A` on top,
and let both gaps exchange joint events at one frequency `f`.

| Theorem | Statement |
|---|---|
| `poleDrive_eq_drive` | if the outer moments are opposite (`mA = −mC`), the stack **is** the vacuum drive above, with strength `q = 2f·mB·mC`: its ledger closes |
| `poleDrive_signs` | with `mB·mC > 0` the bottom gap pairs like poles and makes space, the top gap pairs opposite poles and destroys the same amount |
| `poleDrive_flow` | the vacuum flows at `q` through the middle body and nowhere else |
| `one_frequency_hovers` | for any downward ambient flow, one positive frequency makes the middle body hover |
| `inverted_stack_reverses` | turning the stack over reverses the flow (the sign flip on inversion) |
| `two_frequency_balance_iff` | if the gaps run at different frequencies `fa`, `fb`, the ledger closes only when `fa·mA = −fb·mC`; otherwise vacuum leaks beyond the drive |

So in the model one frequency suffices, and opposite poles on top with like poles below is a three-body
stack with orientations down, up, up. Space made in the ledger is space, not a frequency band, so the
middle body is carried whatever it is made of; the drive acts on every material the same way.

What this does not settle, and what the experiment must: a static stack of three magnets is an everyday
object and shows no weight change. `fixed_distance_iff` says a held gap has as many like events as
opposite ones, so a static stack's gaps net to zero. The drive needs each gap *driven* to an unbalanced
event rate at frequency `f`. How to drive that, and how `f` relates to the hover flow, is the open bridge.

## Bridges and premises (stated, not proved)

1. **Flowing vacuum.** Gravity is a body being carried with the vacuum's flow. This is a reading of the
   doc's "restorative contraction"; `river_newton` shows it reproduces Newton, it does not show nature
   is built this way.
2. **Superposition.** The drive's flow adds to the ambient inflow (`flow_add`). On the lattice the
   divergence is linear, so this holds there; in general relativity flows do not add exactly.
3. **A vacuum sink exists.** Some process destroys vacuum closures at a controllable rate. In the
   orientation ledger, opposite-pole joint events are that sink (`opposite_poles_destroy`); what is not
   identified is a way to drive a gap's events out of balance at a chosen rate. This is the decisive
   open item.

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
needs a *rate* of destruction, not a static deficit. The test should be the pole stack of the section
above, with the gaps driven at one frequency: measure the middle body's weight with the drive on and
off, with the stack inverted (the flow should reverse, `inverted_stack_reverses`), and with the outer
moments unequal (vacuum should leak and the effect change, `two_frequency_balance_iff`).

The earlier design, kept for reference: a test mass on a precision balance, with a switchable Casimir
stack above it ("destroy") and a dynamical-Casimir source below it ("regenerate"), run in the four
on/off combinations. The drive
predicts a weight change only in the configuration with both on, and with the sign of lift. The size
is not predicted, because the conversion from vacuum *energy* removed to vacuum *volume* destroyed is
the open bridge 3. A null at the balance's sensitivity bounds that conversion; a correlated weight
change in the both-on configuration would be the first evidence for it.

## Principle and exceptions

| Principle | What it says about closures | Proved | Exception / limit | Status |
|---|---|---|---|---|
| A balanced vacuum drive acts only between its plates | destroyed = regenerated leaves no flow outside | `balanced_no_far_flow`, `drive_flow` | 1-D column; 3-D far field not computed | proved (model) |
| Contraction gravity is Newtonian only if contraction is distributed | carried acceleration is `−GM/r²` for `v² = 2GM/r`, not for a point sink | `river_newton`, `point_sink_not_newton` | reading of gravity as flow is a bridge | proved (model) |
| Hover needs flow `√(r_s/R)·c` | `3.7 × 10⁻⁵ c` at Earth's surface | `hover_iff`, `hover_fraction` | needs a vacuum sink (bridge 3) | conjecture: no sink known |
