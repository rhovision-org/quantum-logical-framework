# Magnetism in QLF

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and opposite quantum logical action with zero free energy, the principle of QLF.

This is the one place that collects QLF's work on magnetism. Part 1 says how and why magnetism works, in plain words. Part 2 gives the proofs: which Lean theorem backs each statement, and whether it is **proved**, **bookkeeping** (an identity true for any input, so it changes no count of ways, [`ScientificApproach.md`](ScientificApproach.md) rule 4), a **reading** (an identification we choose), **imported** (taken from standard physics) or **open**. Part 3 is the principle with its known exceptions, and Part 4 maps the older documents this one gathers.

---

## Part 1. How and why magnetism works

### 1. Every event makes space with an orientation

A QLF event is a closure: a short history of twists that returns to where it started. A history that returns traces a loop, and a loop encloses area. Seen along any of the three spatial directions, that area has a sign: the loop went round counter-clockwise or clockwise. Read along the plane's normal, that sign is a direction, **up or down**.

So every event makes a little space, and that space has an orientation. Jim's statement of it (2026-11-11): *"events create space with an orientation."* The three signed areas together are the event's oriented area vector. In continuum physics, the oriented area of a current loop is exactly its **magnetic moment** (`m = ½ ∮ r × dr`). That is the whole seed of magnetism in QLF.

### 2. Like orientations add, opposite orientations cancel

Put events together and their oriented areas add. Repeat an event and its area grows in step: same orientation **synthesizes** space. Follow an event by its mirror image, the same loop run backwards, and the two areas cancel exactly: the pair retraces its own path and leaves nothing. Opposite orientation **annihilates** space.

### 3. Two magnets: like poles make space, unlike poles destroy it

Now take two bodies that exchange joint events across the gap between them. Each joint event pairs one oriented unit from each side. If the two agree, the pair makes two units of space. If they are opposite, it removes two. Summed over every pairing, the space the two bodies make is

> **space made = 2 × (moment of A) × (moment of B)**,

where a body's moment is its number of up units minus its number of down units. Like moments make space between the bodies, which pushes them apart. Opposite moments destroy space between them, which pulls them together. **That is why like poles repel and unlike poles attract.** And it is what two magnets show: the gap between them opens or closes with exactly the sign `2 · m_A · m_B` gives. The proof says which way space changes; the magnets confirm it is the space we see. Together they make this a physical principle (Part 3), not just a counting identity.

A gap that stays the same width is a gap where as many like pairings happen as opposite ones. A held distance is itself balanced: it is a ZFA closure of relative orientation.

### 4. Why most things are not magnets

The vacuum is balanced. For every closure with one orientation there is its mirror with the opposite one, so the vacuum's total orientation is exactly zero. A body with as many ups as downs has zero moment, and a zero moment makes no space against anything. So ordinary matter shows no magnetism: its orientations cancel inside it.

Magnetic order is also rare by count. Of all the ways a body of `n` units can be arranged, the ways with moment near zero are by far the most numerous, and the fully aligned arrangement is a single way in each direction. A magnet is the unusual case where something (an applied field, or coupling between neighbours) tilts the count towards one orientation.

### 4a. Two magnets curve the space between them

Space in QLF is not a stage the magnets sit in. It is made by events, and two magnets change how much of it there is between them: like poles add space to the gap, unlike poles take it away, by `2 · m_A · m_B`. Space that is added or removed in one place and not another is curved space. So two magnets facing each other curve the space between them, with a sign: like poles curve it outward (more space), unlike poles inward (less), and only along the line joining them. Gravity's curvature has one sign and points every way; magnetism's has two signs and one direction ([`Curvature.md`](Curvature.md) §4, §6).

That magnetic fields curve spacetime is established theory: in general relativity a field's energy and stress are sources of curvature, and there are exact solutions built from a magnetic field alone (Melvin 1964). QLF's account says where that curvature comes from: the space the poles' events make and destroy. The amount is proved (`netSpace_allPairings`, `like_poles_expand`, `opposite_poles_destroy`) and its sign agrees with what two magnets do (B04, Part 3). Two things are still open: identifying this ledger with GR's curvature term for term (no curvature tensor has been built from it), and the size of the effect.

### 4b. The clock/space gradient between two magnets, and the force

Space made is delay added (distance equals delay), so the space two magnets make in their gap sets a clock/space gradient across it. The force is that gradient: how much the space in the gap changes when the gap closes by one step.

- **One pole.** A pole's events spread over shells around it. On the lattice the shell at distance `R` has exactly `4R² + 2` sites, so the share per site falls as `1/R²`.
- **One magnet.** A magnet is a balanced pair of poles (no monopole). Seen from a distance the two nearly cancel, and what is left falls as `1/R³`.
- **Two magnets.** Here `m_A` and `m_B` are the strengths of the two poles that face each other across the gap. A second magnet in the first one's field makes `2 · m_A · m_B` times the first magnet's residue of space. As the gap closes, that space changes by an amount that falls as `1/R⁴`, with the sign of `m_A · m_B`. Like poles gain space as they approach, so they are pushed apart. Unlike poles lose it, so they are pulled together. Two bar magnets end to end, pointing the same way, face north to south: unlike facing poles, so they attract, as they do. Turn one round and they face north to north, and repel.

Those three powers, `1/R²`, `1/R³` and `1/R⁴`, are the pole, dipole and coaxial dipole–dipole laws of magnetostatics, reached here by counting lattice sites ([`QLF_MagnetGradient`](lean/QLF_MagnetGradient.lean), §2.2a). The premise is that a pole's events spread evenly over each shell. The step from a gradient of space to a push on the magnet is the reading that differential delay is force, the same reading [`GR_From_Delay.md`](GR_From_Delay.md) uses for gravity.

### 5. What is left when orientation cancels

Between balanced bodies the orientation term is exactly zero, but the number of pairings is still the product of the two sizes. That orientation-blind count has the form of Newton's numerator. Jim's line is *"magnetism from orientation, gravity from balance, cosmic expansion by delay."* That the count is gravity is a **reading**, not a theorem (§2.4 below).

### 6. Why magnetic field lines have no ends

Oriented area only ever comes from closed loops. On the lattice, the fluxes through the six faces of any cube cancel, and the total flux through any closed surface is zero. So there is no isolated north or south pole: no magnetic monopole.

### 7. Where magnetism sits in a particle

A spin-½ particle in QLF is a twist and its partner folding to `−I`. Its spin has two independent parts: a chiral part tied to motion, whose handedness is electric charge, and a flat up/down part that does not change when the motion reverses. The flat part is the magnetic moment, the thing a Stern–Gerlach magnet sorts. Two like spins cannot share a state (exclusion); an up and a down close together into a singlet (`(−I)(−I) = +I`).

### 8. Electric and magnetic, and light

Spatial planes that include time are the electric planes; planes between two space directions are the magnetic ones. With three space directions there are three of each, and only with three. A light-like (massless) closure splits its action exactly evenly between them, which is `|E| = c|B|`. A changing flux through a loop drives a circulation around it, and a flux that returns to its start drives none: Faraday's law as a closure.

### 9. Magnetic materials

A body is a list of up and down units, so magnetic classes are counts: a **ferromagnet** has all units aligned, an **antiferromagnet** alternates, a **ferrimagnet** has two unequal opposite sublattices, and a **paramagnet** has no order and is the most numerous class. A **magnon** is one flipped unit.

**Paramagnetism: alignment by an outside field.** Left alone, a paramagnet's units point every way, and because the arrangements with moment near zero are by far the most numerous, its moment averages to zero. A field tilts the vacuum: a unit along the field exchanges photons at rate `e^{βh}`, one against it at `e^{−βh}`. Counting every arrangement with those weights gives the average moment `n · tanh(βh)`. It grows with the field, falls with temperature, and saturates at `n`. In a weak field `tanh(βh) ≈ βh`, so the moment goes as field over temperature, which is Curie's law. Turn the field off and the tilt goes, so the moment goes too. Each unit flipped against the field is one magnon, and one exchanged photon is one magnon.

**Ferromagnetism: alignment with no outside field.** Iron stays magnetized with no field applied. Each atom's "field" is its neighbours, so what decides is the sign of the neighbour pairing, like or opposite. Given a sign that favours like pairs, a chain still never orders, because a wall between domains can sit anywhere and walls always win. A plane orders when it is cold enough, because walls cost more than they gain. So spontaneous order needs no outside field. It needs only the neighbour sign, and deriving that sign from closure counts is the open independent test (§10).

### 10. What QLF does not yet explain

- **Off the axis.** The force law is proved for two magnets on a common axis (end to end, either way round). The off-axis angular pattern, and two magnets side by side, are not covered.
- **Force from space, per event.** Between two magnets the space contracting and expanding is observed: unlike poles close the gap and like poles open it, the sign `2 · m_A · m_B` gives. That agreement is what promotes the principle (Part 3). What is not proved is the step-by-step version: when the gap is derived from the same twist steps, the per-event ledger predicts the **opposite** on average (exception E1), so the observed behaviour comes from which events happen, not from every step alike.
- **The action is imported.** Attraction and repulsion of flux quanta follow once magnetic action is quadratic in flux, as Maxwell's is. QLF has not derived that quadratic form.
- **The neighbour sign (first census done, §2.8b).** Exclusion alone always favours opposite neighbours, so it cannot make iron. Adding each atom's own preference for like alignment (Hund's rule) gives opposite exactly at a half-filled shell and like otherwise, which matches chromium and manganese (opposite) and iron, cobalt and nickel (like). That agreement is retrospective, and the within-atom like-preference is an input, not derived.
- **Permanence.** Two steps make a permanent magnet. (1) Order survives with no field: in the plane wall cost is bounded and walls lose when cold (`plane_walls_lose`), the first half of Peierls' argument; the contour map that gives one direction across the whole sample is not proved. Binary up/down matters here: two orientations can order in a plane, a freely turning spin cannot (Mermin–Wagner). (2) Memory, **now proved**: reversing a region needs a wall around it, and in the plane that wall grows with the region (`w ≥ 4√n`), while on a chain it is always two walls. So a large planar magnet keeps the direction a field left it, and a chain forgets. Coercive field values and pinning are not proved.
- **Strength and distance laws.** No neighbour coupling constant `J` is derived, the falloff laws rest on an even-spread premise and give powers and bounds, not the SI prefactor (§4b), and the plane's long-range order needs a contour map that is not proved.

---

## Part 2. The proofs

Modules are in [`lean/`](lean/). None of the modules below adds an axiom.

### 2.1 Oriented space: synthesis and annihilation

[`QLF_MagneticOrientation`](lean/QLF_MagneticOrientation.lean) §1–§5, built on [`QLF_PlaquetteArea`](lean/QLF_PlaquetteArea.lean) (`projArea`, the three signed shadows; `holonomy_eq_projected_areas`, the closure's phase is the parity of their sum) and [`QLF_HandedLoops`](lean/QLF_HandedLoops.lean) (`mirror`).

| Statement | Theorem | Status |
|---|---|---|
| Shadows of closures add | `projArea_append` | proved; bookkeeping |
| The mirror has opposite orientation on every plane | `projArea_mirror` | proved; bookkeeping |
| An event followed by its mirror returns, closes, has zero area on all planes and trivial holonomy | `annihilation`, `mirror_pair_annihilates` | proved; bookkeeping |
| An event repeated `k` times encloses `k` times its area | `synthesis` | proved; bookkeeping |
| Joining areas `A`, `B` changes the squared area by `2AB` | `joint_square`, `joint_cost_pos_iff`, `joint_release_iff`, `joint_events` | proved; bookkeeping |
| Worked case: two clockwise squares give `−2`; a square and its mirror give `0` | `square_area`, `square_pair` | proved |
| Oriented area is the magnetic moment | (none) | reading |

### 2.2 Poles: fixed distance, like and unlike

[`QLF_MagneticOrientation`](lean/QLF_MagneticOrientation.lean) §6–§7.

| Statement | Theorem | Status |
|---|---|---|
| A joint event makes `+2` (like) or `−2` (opposite) | `jointSpace_eq`, `jointSpace_eq_mul` | proved |
| Net space `= 2 × (#like − #opposite)` | `netSpace_eq` | proved |
| A distance is fixed iff like and opposite pairings are equal | `fixed_distance_iff` | proved |
| Like poles make `2n`; opposite poles remove `2n` | `like_poles_expand`, `opposite_poles_destroy` | proved |
| A fixed distance is a balanced (ZFA) string of relative orientations | `fixed_distance_is_balanced` | proved |
| Two bodies make `2 · m_A · m_B` | `netSpace_allPairings` | proved |
| Number of pairings is `n_A · n_B`, whatever the orientations | `allPairings_length` | proved |
| A neutral body makes no space against anything | `neutral_holds_distance` | proved |
| Like moments expand, opposite destroy | `bodies_expand_iff`, `bodies_destroy_iff` | proved |
| Carrying orientation round a bend keeps balance | `bending_preserves_balance`, `transport_pair` | proved |
| The space between poles is the running sum of joint terms | (none) | reading |
| Same-sense flux quanta repel, opposite attract and annihilate (type-II vortices) | uses `joint_cost_pos_iff`, `annihilation` | conditional on an **imported** quadratic action |

### 2.2a Gradient and force: the falloff laws

[`QLF_MagnetGradient`](lean/QLF_MagnetGradient.lean), built on `sphere3_card` ([`QLF_SphereCount`](lean/QLF_SphereCount.lean): the `ℓ¹` shell of radius `R ≥ 1` has `4R² + 2` sites). Premise: a pole's flux spreads evenly over each shell.

| Statement | Theorem | Status |
|---|---|---|
| Every shell carries the whole flux | `shell_flux_conserved` | proved, given the premise |
| A pole's density lies between `Q/(6R²)` and `Q/(4R²)` | `pole_inverse_square` | proved: `1/R²` |
| A magnet (`+Q`, `−Q` one step apart) leaves `4Q(2R+1)/((4R²+2)(4(R+1)²+2))` on its axis | `dipole_axis_eq` | proved |
| That residue lies between `Q/(18R³)` and `3Q/(4R³)`, and falls with distance | `dipole_inverse_cube`, `dipole_gradient_falls` | proved: `1/R³` |
| The force between two coaxial magnets is `2 · mA · mB` times the second difference of the shell density | `pairForce_eq`, `secondDiff_eq` | proved |
| It has the sign of `mA · mB`: like repel, unlike attract | `pairForce_sign` | proved |
| Its size lies between `\|mA mB\|/(10R⁴)` and `4\|mA mB\|/R⁴` | `secondDiff_inverse_fourth`, `pairForce_inverse_fourth` | proved: `1/R⁴`, the coaxial dipole–dipole law of magnetostatics (agreement in the power, retrospective) |
| The gradient of space is a force on the magnet | (none) | reading: distance equals delay, differential delay is force |

`QLF_GravityFromDelay.newton_exponent` defines the exponent as `d − 1`. The site count above is what actually carries the `1/R²`.

### 2.3 The balanced vacuum and the census

[`QLF_MagneticOrientation`](lean/QLF_MagneticOrientation.lean) §9–§10. These are genuine counts.

| Statement | Theorem | Status |
|---|---|---|
| As many closures of length `L` enclose area `A` as `−A` | `closure_area_symmetric` | proved; a count |
| The vacuum's total oriented area is zero at every length | `vacuum_net_orientation_zero` | proved; a count |
| Every axis gets the same number of steps over all closures | `census_axis_blind` | proved; a count |
| Census delay weights give PPN `γ = 1` | `censusGamma_eq_one`, `gauge_steps_pos` | proved, given the reading that an axis's delay weight is its census share; the phase-weighted census gives `γ ≈ 0.56–0.62`, excluded by Cassini ([`ppn_gamma_census.py`](ppn_gamma_census.py)) |

### 2.4 Gravity from balance

The orientation-blind count `n_A · n_B` between balanced bodies (`allPairings_length`, `neutral_holds_distance`) is read as gravity. That is a **reading**, `B-OPEN`, with no physical return map from oriented area to curvature ([`Collective_Electrodynamics.md`](Collective_Electrodynamics.md) §7a). The gravity work itself is in [`Gravity_From_Delay.md`](Gravity_From_Delay.md) and [`Curvature.md`](Curvature.md).

### 2.5 No monopoles

| Statement | Theorem | Status |
|---|---|---|
| On any cube the six faces' fluxes cancel (discrete `dF = 0`): no monopoles and Faraday's law | `bianchi`, `torus_bianchi` ([`QLF_LatticeGauge`](lean/QLF_LatticeGauge.lean)) | proved; an identity of the links (Wilson 1974) |
| Total flux through a closed lattice plane is zero | `total_plaquette_zero` | proved |
| Field strength is oriented and gauge invariant | `plaquette_antisymm`, `plaquette_invariant`, `pure_gauge_no_field` | proved |
| A ZFA-closed event has zero net spatial twist count, so `divB = 0` | `no_magnetic_monopoles` ([`ZFAEventDynamics`](lean/ZFAEventDynamics.lean)) | proved; bookkeeping (closure forces each count to zero) |
| The substrate's own fold sign puts flux π through every mixed spatial plaquette, none through electric ones | `plaquette_yx`, `plaquette_gauge` ([`QLF_EdgeSign`](lean/QLF_EdgeSign.lean)) | proved |

**Two meanings of `B`.** [`Maxwell.md`](Maxwell.md) and [`ZFAEventDynamics`](lean/ZFAEventDynamics.lean) define `B_x = count(>) − count(<)` on one history. That count is also the history's momentum on that axis, and it vanishes on every closure, so `no_magnetic_monopoles` says only that closures are balanced. The flux picture (plaquettes, oriented area) is the one that carries magnetic moments and the Bianchi identity. New work should use the flux picture.

### 2.6 Spin and the magnetic moment

[`QLF_Spin`](lean/QLF_Spin.lean), [`Spin_QLF.md`](Spin_QLF.md) §10.

| Statement | Theorem | Status |
|---|---|---|
| One Hermitian pair folds to `−I` (the 360° sign) | `fold_up_down` | proved |
| Like spins exclude | `like_spin_excludes` (= `pauli_exclusion`, [`PauliExclusion`](lean/PauliExclusion.lean)) | proved |
| Opposite spins close as a singlet, `(−I)(−I) = +I` | `opposite_spin_singlet_closes` | proved |
| The flat spin component is unchanged when motion reverses | `flat_independent_of_motion` | proved, by `rfl` on a naming definition |
| The flat component **is** the magnetic moment | `magneticMoment` | naming definition (reading) |
| Bare `g = 2`; Schwinger `a_e = α/2π` | `bare_g_factor`, `a_e_QLF_eq_schwinger` ([`QLF_GMinusTwo`](lean/QLF_GMinusTwo.lean)) | definitions; the Schwinger factor is **imported** and the identity is arithmetic on them ([`g_minus_2.md`](g_minus_2.md)) |

### 2.7 Electric and magnetic halves, and Faraday

[`QLF_MeadTransaction`](lean/QLF_MeadTransaction.lean), [`Collective_Electrodynamics.md`](Collective_Electrodynamics.md) §6; [`QLF_MaxwellCurl`](lean/QLF_MaxwellCurl.lean), [`Maxwell.md`](Maxwell.md).

| Statement | Theorem | Status |
|---|---|---|
| Electric planes equal magnetic planes only for three spatial axes | `electric_eq_magnetic_iff` | proved |
| A transverse mode splits action evenly iff it is null | `equal_split_iff_null` | proved |
| A massless closure gives `|E| = c|B|` | `closure_equal_split`, `pair_closure_equal_split` | proved |
| A shared pair `t ⊗ t†` builds a transverse polarization | `shared_pair_halves`, `pair_polarization_transverse`, `shared_pair_transverse` | proved |
| Faraday, local form | `faraday_local` | definitional (`rfl`): EMF is defined as minus the flux change |
| Faraday, integral form; a closed flux cycle drives no net EMF | `faraday_integral`, `faraday_closed_cycle` | proved; telescoping (bookkeeping) |
| Ampère–Maxwell, integral form | `ampere_integral` | proved; telescoping (bookkeeping) |
| Magnetic field energy is non-negative and bounded by the total | `magnetic_nonneg` ([`QLF_FieldEnergy`](lean/QLF_FieldEnergy.lean)), [`QLF_Courant`](lean/QLF_Courant.lean) | proved |
| A current's circulation `∮B·dl = μ₀I` | [`electricity_demo.py`](electricity_demo.py), [`Electricity.md`](Electricity.md) §1a | numerical check of the continuum law |

### 2.8 Magnetic materials

[`QLF_MagneticOrientation`](lean/QLF_MagneticOrientation.lean) §11–§18, written up in [`Collective_Electrodynamics.md`](Collective_Electrodynamics.md) §6.

| Statement | Theorem | Status |
|---|---|---|
| Moment `= 2·#up − n`, bounded by `n`; maximal iff all aligned | `moment_eq`, `abs_moment_le`, `moment_eq_length_iff` | proved |
| Antiferromagnet: neighbours opposite, moment `0` or one unit | `alt_neighbours_opposite`, `moment_alt` | proved |
| Ferrimagnet moment `n₁ − n₂` | `moment_ferri` | proved |
| Ways with `k` ups is `C(n, k)` | `waysWithUps_eq_choose` | proved; a count |
| The paramagnet is the mode; the ferromagnet is one way each direction | `paramagnet_most_ways`, `ferromagnet_one_way` | proved; a count |
| A magnon lowers the moment by one unit; `C(n, k)` ways for `k` magnons | `magnon_lowers_moment`, `waysWithMagnons_eq_choose`, `one_magnon_ways` | proved; a count |
| Over every way the moment sums to zero, its square to `n · 2ⁿ` | `sum_moment_bodies`, `sum_moment_sq_bodies` | proved; a count |
| Symmetric vacuum gives zero moment; a tilted one gives `n · tanh(βh)` (paramagnet) | `symmetric_vacuum_zero_moment`, `tilted_average_tanh` | proved; the exchange weights `e^{±βh}` are an input |
| Weak field: moment `≈ nβh`, Curie's `1/T` law | small-`x` limit of `tanh x`, standard calculus | not in Lean; agrees with Curie (1895) for dilute paramagnets |
| One exchanged photon is one magnon; occupancy `n/(e^{2βh} + 1)` | `weight_eq_magnons`, `flip_weight`, `magnon_occupancy` | proved, same input |
| A chain always has walls at finite temperature | `chain_partition`, `chain_walls`, `chain_has_walls` | proved |
| In the plane, wall weight is bounded and loses when cold (`x ≤ 1/12`) | `nbWalks_length`, `plane_wall_weight`, `plane_walls_lose` | proved; the contour map from this to long-range order is **open** |
| The magnon is a wave with energy `2 − 2cos k`, zero at `k = 0`, at most `k²` | `magnon_mode`, `magnon_ring_modes`, `magnon_zero_mode`, `magnon_dispersion` | proved |

### 2.8a Memory: why a magnet keeps its direction

[`QLF_MagnetMemory`](lean/QLF_MagnetMemory.lean). Reversing a region turns every bond across its edge into a wall, and each wall costs a factor `x` of the weight (§2.8).

| Statement | Theorem | Status |
|---|---|---|
| Reversing a chain segment makes exactly two walls, whatever its length | `chain_reversal_walls`, `chain_reversal_weight` | proved: a chain has no memory |
| Every occupied row and column has two ends: `w ≥ 2(rows + columns)` | `walls_ge_rows_add_cols` | proved |
| A region fits in its box: `n ≤ rows × columns` | `card_le_rows_mul_cols` | proved |
| **Reversing a plane region of `n` units makes `w` walls with `16n ≤ w²`** | `plane_reversal_barrier` | proved; the isoperimetric bound on `ℤ²` in its simplest form |
| With `0 ≤ x ≤ 1`, the reversed region weighs at most `x^m` whenever `m² ≤ 16n` | `barrier_weight`, `plane_reversal_weight` | proved; that like neighbours are favoured (`x < 1`) is the neighbour-sign input |

### 2.8b The neighbour sign: a first census

[`neighbour_sign_census.py`](neighbour_sign_census.py), output [`data/neighbour_sign_census.json`](data/neighbour_sign_census.json). Two neighbouring atoms, each a shell of 5 positions × 2 orientations holding `N` units in its maximally aligned ground state. A neighbour event moves one unit to an empty slot of the same orientation on the other atom. Count the events for the like-aligned pair and for the opposite pair, every ground state enumerated, exact integers.

| Rule | What counts | Result |
|---|---|---|
| R0 | every move exclusion allows | opposite wins at every `N` from 1 to 9 (e.g. `N = 6`: 200 like, 1000 opposite). **Exclusion alone cannot make a ferromagnet** |
| R1 | only moves that leave both atoms maximally aligned (each atom keeps its own like-preference) | opposite only at `N = 5` (0 like, 50 opposite); like at every other `N` from 1 to 9; `N = 0, 10` undetermined |

Free-atom `3d` counts: Cr 5, Mn 5, Fe 6, Co 7, Ni 8. R1 gives opposite, opposite, like, like, like, which is the measured pattern (Cr and Mn antiferromagnetic, Fe, Co, Ni ferromagnetic).

**Status.** R1 agrees with the five metals, but the agreement is **retrospective** and R1 was written after R0 failed, so this is not a blind test. R1 is the textbook kinetic-exchange argument with Hund's rule (Anderson 1959; Goodenough 1955, Kanamori 1959), here as a count. The within-atom like-preference is an **input**: that like units on one atom keep apart (`like_spin_excludes`) is proved, that this lowers their cost is the reading of §3. **Exceptions:** R1 says like for `N = 1–4`, but Sc, Ti and V are not magnetic. R1 gives a sign, not whether order forms; that needs a magnitude (band width), which is not here. Whether the metal's `d` count or the free atom's should be used is a further choice; R1's sign is the same for any `N` from 6 to 9. A blind test needs cases whose answer was not known when the rule was fixed.

### 2.9 Applications

| Topic | Where | Status |
|---|---|---|
| **Altermagnets**: zero net moment, split bands; any inversion-even, swap-odd splitting is d-wave | `dwave_forced`, `alt_compensated`, `uniform_not_swap_odd` ([`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean), [`Discoveries_2026.md`](Discoveries_2026.md) §5) | proved, given the symmetry |
| **Hofstadter butterfly**: the fold sign is flux `φ = 1/2` per plaquette; colour transport is `φ = 1/3` | [`Hofstadter_Butterfly_QLF.md`](Hofstadter_Butterfly_QLF.md), [`hofstadter_closure.py`](hofstadter_closure.py) | exact computation to `L ≤ 20`, pre-registered |
| **Fluxoid and Aharonov–Bohm**: one ZFA loop has holonomy π, fitting the `h/2e` fluxoid | [`Collective_Electrodynamics.md`](Collective_Electrodynamics.md) §1–§3 | reading on proved holonomy |
| **Hyperfine 21 cm line and an α route**: like-spin exclusion expands, singlet contracts; `α_QLF = 1/128 · (1 + 9/128)⁻¹ = 1/137` | [`Magnetism_Spatial_Dynamics.md`](Magnetism_Spatial_Dynamics.md) §5–§6, [`QLF_FineStructureSubstrate`](lean/QLF_FineStructureSubstrate.lean), [`magnetism_spatial_dynamics_demo.py`](magnetism_spatial_dynamics_demo.py) | the Lean content is rational arithmetic on named factors; the factors are readings. Current α status: [`Alpha.md`](Alpha.md) |
| **Radical-pair magnetoreception** | [`Quantum_Biology.md`](Quantum_Biology.md) | survey; QLF reading, no new theorem |
| **Gravity propulsion from poles** (three-body pole stack, travelling sorting grating) | [PR #400](https://github.com/rhovision-org/quantum-logical-framework/pull/400): `QLF_PoleDrive`, `QLF_SortingGrating`, `Vacuum_Drive.md` | in progress and conditional; builds on `netSpace_allPairings` and `fixed_distance_iff`. A static held stack shows no effect (`fixed_distance_iff`), and a balanced vacuum gives no drive, so the gap must be driven. Up/down from handedness times spin sense is the magnetochiral pattern (Rikken & Raupach, *Nature* **390**, 493 (1997)) |

---

## Part 3. Principle and known exceptions

**Principle (B04, [`Principles.md`](Principles.md)).** Like orientation makes space, opposite orientation destroys it, and two bodies make `2 · m_A · m_B`. Substrate anchor: `like_poles_expand`, `opposite_poles_destroy`, `netSpace_allPairings`. **Promoted for the supported statement.** The registry marks it *retrospective* only because magnets were observed long before the theorem was written; a retrospective agreement promotes exactly as a predicted one does. The supported statement: two magnets facing across a gap move apart when their poles are alike and together when they are unlike, the sign of `2 · m_A · m_B` with the space made read as the gap (Gilbert, *De Magnete*, 1600). The broader identification, that binding contracts space in general, is reused elsewhere untested; there is no distance law ([`Principle_Ladder.md`](Principle_Ladder.md), [`Framing.md`](Framing.md) §2a).

**Known exceptions and limits.**

- **E1. Per-event displacement.** With both ledgers derived from the same steps, opposite steps push bodies apart fastest on average (mean growth of `|r|²` is `4`) and like steps never change the separation (`unit_symmetric_mean`, `opposite_pushes_apart`, `orthogonal_brings_closer` in [`QLF_SpatialResponseDerived`](lean/QLF_SpatialResponseDerived.lean); [`Spatial_Response_Derived.md`](Spatial_Response_Derived.md)). So the orientation ledger alone carries no contraction law. Attraction needs a selection (first closure, joint closure) that is not yet shown.
- **E2. Off-axis geometry.** The force law covers magnets on a common axis only (`QLF_MagnetGradient`); side-by-side and other angles are not covered.
- **E3. Static stacks.** A held gap is balanced (`fixed_distance_iff`), so a static arrangement makes no net space ([PR #400](https://github.com/rhovision-org/quantum-logical-framework/pull/400)).
- **E4. One dimension.** A chain does not order at finite temperature (`chain_has_walls`).

---

## Part 4. Where the earlier documents fit

| Document | What it holds |
|---|---|
| [`Collective_Electrodynamics.md`](Collective_Electrodynamics.md) §6–§7 | The fullest earlier write-up: Mead's transaction, electric/magnetic halves, oriented area, poles, classes, magnons, claim grades |
| [`Magnetism_Spatial_Dynamics.md`](Magnetism_Spatial_Dynamics.md) | Earlier scoping doc: exclusion expands, singlet contracts, `B` as a gradient of vacuum spin bias; hyperfine and the α route |
| [`Curvature.md`](Curvature.md) §4, §6 | Magnetism as two-signed, one-axis curvature, beside isotropic gravity and de Sitter |
| [`Maxwell.md`](Maxwell.md), [`Experimental_Consistency.md`](Experimental_Consistency.md) §4.1 | `∇·B = 0` and the curl laws |
| [`Electricity.md`](Electricity.md) §1a | Current as the source of `B` |
| [`Spin_QLF.md`](Spin_QLF.md) §10 | Flat spin axis as the magnetic moment |
| [`g_minus_2.md`](g_minus_2.md) | `g = 2` and the anomaly |
| [`Spatial_Response_Derived.md`](Spatial_Response_Derived.md) | Exception E1 |
| [`Theory_Of_Everything.md`](Theory_Of_Everything.md) | The rung "Magnetism from orientation" |

Lean modules: [`QLF_MagneticOrientation`](lean/QLF_MagneticOrientation.lean), [`QLF_PlaquetteArea`](lean/QLF_PlaquetteArea.lean), [`QLF_EdgeSign`](lean/QLF_EdgeSign.lean), [`QLF_LatticeGauge`](lean/QLF_LatticeGauge.lean), [`QLF_MeadTransaction`](lean/QLF_MeadTransaction.lean), [`QLF_MaxwellCurl`](lean/QLF_MaxwellCurl.lean), [`QLF_FieldEnergy`](lean/QLF_FieldEnergy.lean), [`QLF_Spin`](lean/QLF_Spin.lean), [`QLF_GMinusTwo`](lean/QLF_GMinusTwo.lean), [`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean), [`QLF_SpatialResponseDerived`](lean/QLF_SpatialResponseDerived.lean), [`ZFAEventDynamics`](lean/ZFAEventDynamics.lean). The full module list is in [`lean/README.md`](lean/README.md).

## References

- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D **10**, 2445 (1974): link phases, plaquettes, the lattice Bianchi identity.
- G. L. J. A. Rikken & E. Raupach, *Observation of magneto-chiral dichroism*, Nature **390**, 493 (1997), [doi:10.1038/37323](https://doi.org/10.1038/37323).
- B. Bertotti, L. Iess & P. Tortora, *A test of general relativity using radio links with the Cassini spacecraft*, Nature **425**, 374 (2003).
- W. Gilbert, *De Magnete* (London, 1600): like poles repel, unlike attract.
- P. W. Anderson, *New approach to the theory of superexchange interactions*, Phys. Rev. **115**, 2 (1959).
- J. B. Goodenough, *Theory of the role of covalence in the perovskite-type manganites*, Phys. Rev. **100**, 564 (1955); J. Kanamori, *Superexchange interaction and symmetry properties of electron orbitals*, J. Phys. Chem. Solids **10**, 87 (1959).
- P. Curie, *Propriétés magnétiques des corps à diverses températures*, Ann. Chim. Phys. **5**, 289 (1895): paramagnetic susceptibility falls as `1/T`.
- M. A. Melvin, *Pure magnetic and electric geons*, Phys. Lett. **8**, 65 (1964): a static spacetime curved by a magnetic field alone.
- W. Gerlach & O. Stern, Z. Phys. **9**, 349 (1922).
