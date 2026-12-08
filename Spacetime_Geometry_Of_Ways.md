# Spacetime geometry from every way: the light cone, the geodesic, and curvature from a frequency gradient

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

**The question (Jim, 2026-12-07).** *"How does this relate to spacetime geometry?"* and then
*"Frequency gradient."* and *"Don't forget space-time, geometry."* This page follows
[`Straight_Line_Kakeya.md`](Straight_Line_Kakeya.md) (PR #390), which proved that the straight line
is the average of every way between two points. Here the same ways carry the geometry: a light cone,
geodesics, approached isotropy, a dimension cost, and curvature from a gradient in closure frequency.

**Short answer.** Five pieces, each labelled by status, plus the self-similarity of §5a.

| Geometry | What it is here | Status |
|---|---|---|
| Light cone | Straight = null, closure = rest; the interval `n² − x²` is `4r(n − r)` | **Proved** (`interval_eq`, `null_iff_straight`, `rest_maximizes_interval`, this PR; `straight_line_law`, PR #390) |
| Geodesic | The average of every way between two events is the straight segment | **Proved** (`mean_position_straight`, PR #390) |
| Isotropy | Approached in the large, not exact at the step level | **Proved elsewhere** ([`QLF_RelativityScale`](lean/QLF_RelativityScale.lean)) |
| Dimension | Straight motion in every direction costs a full-dimensional region | Plane finite-field case **proved** (`kakeya_plane`, PR #390); lattice version **conjecture KL** |
| Curvature | A frequency gradient bends the average way toward the slower clocks | **Proved** by counting every timed way (`timed_ways_bend`, this PR); "each tick is a way" is the one reading |

New Lean: [`QLF_FrequencyGradient`](lean/QLF_FrequencyGradient.lean), no axioms.

---

## 1. The discrete light cone

A history of `n` steps has net `ℓ¹` displacement `x` and turning count `r` (steps undone by a step
back), with `x + 2r = n` (`straight_line_law`, [`Straight_Line_Kakeya.md`](Straight_Line_Kakeya.md)
§2). Then

```
n² − x² = 4 r (n − r)                                   (interval_eq)
```

- **Null.** The interval is zero exactly when `r = 0`, a straight history (`null_iff_straight`).
  Under the framework's hypothesis that every step runs at `c` ([`Inertia.md`](Inertia.md)), these are
  the light rays.
- **Rest.** For a fixed number of steps the interval is largest at `x = 0`, a closure
  (`rest_maximizes_interval`). The history that goes nowhere has the most turning, which is the
  substrate form of "a clock at rest ages most".
- **In between** are the massive histories: net speed `x/n = 1 − 2r/n < 1`.

Two cautions. The displacement here is `ℓ¹` on the twist lattice, not Euclidean, so `n² − x²` is a
lattice interval and not the Minkowski one. The Minkowski structure in QLF comes from elsewhere: the
state is a Hermitian `Form` whose determinant is the interval ([`QLF_Minkowski`](lean/QLF_Minkowski.lean)),
and the signed census's momentum symbol has the Minkowski determinant (`symbol_det`,
[`QLF_LorentzSymbol`](lean/QLF_LorentzSymbol.lean)). What this section adds is the light cone's
combinatorial skeleton: null, timelike and rest are counted by one number, the turning.

## 2. The geodesic is the average way

Between two events, fix the steps and take every order of them. The average position after `k` of `n`
steps is exactly `k/n` of the way along the straight segment (`mean_position_straight`, PR #390), and
the ways close in on it like `1/√n` (`mean_sq_visits`). No single way is the geodesic; the geodesic is
what every way adds up to. With a uniform clock rate this is the whole story: every way carries the
same weight (`no_gradient_equal_weight`), so nothing bends. That matches the repository's existing
exception, `uniform_delay_no_gravity` in [`QLF_CommonManifestation`](lean/QLF_CommonManifestation.lean):
a uniform clock rate is not gravity.

## 3. Isotropy is approached, not given

The step-level census has a preferred frame (`step_census_frame_dependent`), and its cubic anisotropy
falls as `4/(3L+1)` (`anisotropy_ratio`, [`QLF_RelativityScale`](lean/QLF_RelativityScale.lean)).
Isotropy is a large-scale property of the ways, as the straight line is. It is Euclidean isotropy, not
boost invariance (`boost_not_euclidean`); see [`Relativity_Principle.md`](Relativity_Principle.md).

## 4. The dimension cost: Kakeya

A region that holds a straight segment in every direction must be full-dimensional. Proved for the
finite-field plane (`kakeya_plane`); stated for the lattice as conjecture KL with a kill condition in
[`Straight_Line_Kakeya.md`](Straight_Line_Kakeya.md) §4. Read geometrically: straight (null) motion
available in every direction costs volume, so a spacetime in which light can go every way is
full-dimensional.

## 5. Curvature from a frequency gradient

**The model.** A way across an `a × (n − a)` box is an ordering of `a` steps along `+x` and `n − a`
along `+y`. Each site carries a weight `g(x, k)`, the site reached at step `k` with `x` steps along
`+x`, and a way is weighted by the product of the weights of the sites it visits
(`weight`).

**Theorem (`gradient_bends_mean`, no axioms).** If the site weight never decreases toward `+x`,
`g(x, k) ≤ g(x+1, k)`, then the weighted average position runs ahead of the straight line at every
step:

```
k · a · Σ_ways W  ≤  n · Σ_ways W · x_k
```

The average way bows toward the larger weight. The proof is a swap: exchanging an adjacent
"up, then right" for "right, then up" moves exactly one visited site one step toward `+x`, so it never
lowers the weight (`weight_swap_ge`). Hence the weighted chance of a right step never increases along
the path (`rightWeight_antitone`), and a non-increasing sequence front-loads its sum (`front_loaded`).
With a uniform weight every way counts the same and the average is the straight line (§2).

**Frequency is delay.** Jim: *"Frequency is delay."* They are one quantity read two ways: a site
whose closures recur every `d` ticks has frequency `1/d` and delay (period) `d`, the `f = 1/t` of
[`ZFAEventDynamics`](lean/ZFAEventDynamics.lean). So the weight is not a choice between two
quantities. The only question is what a way accumulates, and a way spends time at each site it
visits.

**Derived: counting the ticks forces the delay weight.** A site with period `d` can be left at any one
of its `d` ticks. A *timed way* is a way together with, at each site it visits, the tick at which it
leaves (`timedWays`). Count every timed way once, choosing no weight at all. Then each spatial way
appears `∏ d` times, the product of the periods it passes through (`card_timed_fiber`), so the plain
average over every timed way is the delay-weighted average over ways (`timed_sum_eq`). If the period
never decreases toward `+x`, that is, the frequency never increases, the average over every timed way
runs ahead of the straight line (`timed_ways_bend`):

```
k · a · |timed ways|  ≤  n · Σ_timed x_k
```

**Delay is inverse energy, so energy moves from high to low.** Jim: *"Delay is inverse energy. That's
why energy moves from high to low."* A closure that recurs every `d` ticks carries `E = ħ/d`. Near a
mass its delay in far-away ticks is `d₀(1 − φ)`, `φ = Φ/c² < 0`, so a distant observer assigns it
`E₀/(1 − φ) = E₀(1 + φ) + E₀φ²/(1 − φ)` exactly (`delay_energy_expansion`): `E₀ + mΦ` at first order,
Newton's potential energy with `m = E₀/c²`, and the same factor is the gravitational redshift. The
timed-ways weight is the product of delays, that is of inverse energies, so if the closure energy
never increases toward `+x` the average over every timed way runs toward `+x`
(`ways_flow_to_lower_energy`): ways go from high energy to low. Mass density counts closures at
`ħ/d` each, so delay is both the clock (`h_tt`) and the source in the Poisson equation; that makes
the delay identification consistent, not derived (the cell Clausius law stays a premise).

**The average way bends toward lower frequency.** That is the direction gravity bends light: clocks
run slow near a mass (gravitational redshift), and light passing a mass bends toward it (Shapiro
delay, lensing).

**What remains open.** One step is a reading, not derived: that each tick of a site's period is a
distinct way, so time spent at a site multiplies the count. That is possibilism's "every way counts
once" applied to time ([`Philosophy.md`](Philosophy.md) §3a), with time counted in ticks. The
theorem also says nothing about how large the bending is.

**Where the gradient comes from.** In the linearized GR work, the static delay obeys a Poisson
equation (`delay_poisson`, [`QLF_LatticeRaychaudhuri`](lean/QLF_LatticeRaychaudhuri.lean), PR #373), so
a mass sets up a delay gradient pointing toward it. The scope stated in PR #373's review applies: the
linearized field equations follow for a supplied metric perturbation, given cell Clausius and
conservation; identifying that perturbation with closure delay is still open. With that
identification, this theorem says the average way bows toward the mass. Gravity is the gradient, not
the delay: a uniform delay bends nothing (`uniform_delay_no_gravity`), and curvature can exist without
delay (`curvature_without_delay`), both in
[`QLF_CommonManifestation`](lean/QLF_CommonManifestation.lean). See also
[`QLF_GravityFromDelay`](lean/QLF_GravityFromDelay.lean) and
[`QLF_NullTensorReconstruction`](lean/QLF_NullTensorReconstruction.lean).

**And the spectrum.** Each way's zero-frequency part and total energy do not depend on any weight
(`way_dc`, `way_energy`, PR #390), so a gradient cannot change them. What it changes is which ways
dominate the average, and with that the averaged spectrum, which is white only when every way counts
equally (`autocorrelation_flat`). **Conjecture G1:** in a frequency gradient the weighted average
spectrum is no longer flat, and its tilt tracks the gradient, a substrate analogue of gravitational
redshift. Not computed or proved.

## 5a. Energy transfer as free action at a cut

Jim: *"Can we relate this energy transfer to free action?"* Yes, in a scoped form.

- **Nothing is created.** Every way across a box has the same DC part and the same energy
  (`way_dc`, `way_energy`, PR #390); a gradient changes which ways are weighted, never what one way
  carries.
- **A cut sees equal and opposite free action.** Cut a way after `k` of `n` steps. Measured from the
  straight line, the part before the cut is off by `D_k = x_k − k·a/n` and the part after by exactly
  `−D_k` (`cut_free_action_opposite`). That is the shape of `H0` in `QLF_PerspectiveAction`
  ([PR #389](https://github.com/rhovision-org/quantum-logical-framework/pull/389):
  `perspective_action_additive`, `closed_complement_opposite`, `local_nonzero_global_zero`): a
  perspective that cuts sees a residue, the whole sees none. The identity is bookkeeping, because the
  endpoints are fixed.
- **The content is the average.** With no gradient the average cut residue is zero at every cut
  (`mean_position_straight`, PR #390). With a frequency gradient it is non-negative at every cut
  (`gradient_cut_residue_nonneg`), so every perspective cut sees free action of one sign while the
  whole way still balances. Read with "frequency is delay" (§5), the energy transfer toward lower
  frequency is this one-signed residue: the gradient moves where the free action sits, not how much
  energy there is.
- **Open.** `H2` (free action at capacity `R` is the residue of closures deeper than `R`) is not
  computed for weighted ways, and the size of the residue as a function of the gradient is not
  derived.

## 5b. GR's factor of 2: clock and ruler

Light passing the Sun bends by `4GM/(bc²)`, twice the value from slowed clocks alone (Einstein 1911 had
the half, 1915 the whole; measured by Dyson, Eddington and Davidson 1920). In the weak field, in
isotropic gauge, the metric has two equal halves: `g_tt = −(1 + 2Φ)` slows clocks by `d ≈ 1 − Φ`, and
`g_xx = 1 − 2Φ` shrinks rulers by the same factor (PPN `γ = 1`). Light then crosses one coordinate site
in `d` local steps of `d` ticks each, so its coordinate crossing delay is `d²`.

- **Timed ways give the clock half.** The weight of §5 is `∏ d`, the clock alone. That is the Newtonian
  half, the same index of refraction `1 − Φ` as a slowed clock.
- **The ruler half is the same count, squared.** If a way's tick choices at a site are the coordinate
  ticks it spends there, a site that is also `d` local steps long offers `d²`. The weight is then the
  square of the clock-only weight (`weight_pow`), and the average way still bends toward the mass
  (`clock_and_ruler_bend`), both proved.
- **Squaring doubles the bend at first order.** For an exponential delay `r^x`, squaring the delay is
  exactly doubling the gradient (`weight_exp_double`). For any small gradient, the way weight is
  `1 + pεS + O(ε²)` with `S` the sum of the positions the way visits, so the first-order bend is
  proportional to `p`: `p = 2` bends twice as much as `p = 1`. Exact rational computation
  ([`clock_ruler_bend.py`](clock_ruler_bend.py), delay `1 + εx`, boxes up to 12 steps) gives the ratio
  `1.99998` at `ε = 1/1000` and `1.9984` to `1.9998` at `ε = 1/100`.

**The ruler half is forced by the field equations.** That a slow site is also `d` steps long is not a
separate assumption. On the substrate lattice, the linearized field equations
(`einstein_from_clausius`, [`QLF_LatticeRaychaudhuri`](lean/QLF_LatticeRaychaudhuri.lean)) already
give the clock its Poisson equation (`delay_poisson`) from their time-time part. Their spatial part
fixes the ruler ([`QLF_RulerClock`](lean/QLF_RulerClock.lean), no axioms). In isotropic gauge, static,
with a source whose stress is isotropic (dust, or equal pressure on every axis), let `χ = h_tt − h_xx`
be the gap between clock and ruler:

- the mixed equations `G_xy = 0` give `Δ_x Δ_y χ = 0` (`ric_offdiag`, `hessian_scalar`);
- the source's isotropy, `G_xx = G_yy`, gives `Δ_x² χ = Δ_y² χ = Δ_z² χ` (`ric_diag_sub`);
- a lattice field whose second differences form a multiple of the identity everywhere grows
  quadratically unless that multiple is zero, then linearly unless constant, so a bounded gap is
  constant (`bounded_quadratic`, `first_diff_zero`, `clock_ruler_gap_const`);
- if clock and ruler agree far from the source, they agree everywhere: `h_xx = h_tt`, which is
  `γ = 1` (`gamma_one`).

The hypotheses are not empty: every static potential `Φ` solves them, with `h_tt = h_xx = 2Φ` and
source `2∇²Φ` (`fieldEqs_satisfiable`). In counting terms, clocks and rulers are the same closures
because one set of field equations sets both. The clock half comes from the energy along time, the
ruler half from the absence of any preferred spatial direction in the source.

**The deflection, proved** ([`QLF_Deflection`](lean/QLF_Deflection.lean), no axioms). The weak field acts
on light as the index `n = 1 + (1 + γ)GM/(c²r)`: the clock gives `GM/(c²r)`, the ruler `γ` times it.
Its transverse gradient at impact parameter `b` is `(1 + γ)(GM/c²) · b/r³` (`index_gradient`), and the
integral of `b/r³` along the whole ray is exactly `2/b` (`bend_integral`, by the fundamental theorem
of calculus with antiderivative `z/(b r)`). So the deflection is `(1 + γ) · 2GM/(bc²)`
(`deflection_eq`): `4GM/(bc²)` with `γ = 1` (`deflection_gamma_one`), half that with the clock alone
(`deflection_clock_only`). At the solar limb, with IAU 2015 nominal `GM_⊙ = 1.32712440018 × 10²⁰ m³/s²`,
`R_⊙ = 6.957 × 10⁸ m` and the defined `c`, it lies strictly between **1.75″ and 1.76″**
(`solar_limb_deflection`, from Mathlib's `3.1415 < π < 3.1416`); numerically 1.7512″, against 0.8756″
for the clock alone ([`clock_ruler_bend.py`](clock_ruler_bend.py)). Measured: `γ − 1 = (2.1 ± 2.3) × 10⁻⁵`
from the Cassini time delay (Bertotti, Iess and Tortora 2003), and `γ − 1 = (−0.8 ± 1.2) × 10⁻⁴` from
VLBI light deflection (Lambert and Le Poncin-Lafitte 2011).

**Scope.** Linearized, static, isotropic gauge. The field equations hold on the lattice given the
cell Clausius law and conservation, which are hypotheses of `einstein_from_clausius`. Identifying
`h_tt` with closure delay is the open bridge stated there. The deflection is first-order (Born) ray optics,
the bend taken along the undeflected line, exact at order `GM/(bc²)` (about `4 × 10⁻⁶` at the limb), and the forward-stencil Poisson equation still needs a
continuum limit to become Newton's (`delay_poisson`). The equivalence principle alone cannot give
`γ = 1` (Brans–Dicke 1961 obeys it with `γ ≠ 1`); here it comes from the field equations' spatial
part, which Brans–Dicke modifies with its scalar field.

## 5c. The field equations from counting closures

Jim: *"Why is it hard to derive? Everything is a clock space-time interval from a 3D perspective."*
*"Temperature is just the average frequency."* *"How could one closure not be some variable size
interval."* The clock side is not hard: `h_tt` is a clock's delay by definition. What had been a
premise is the **equation** delays obey, which on the lattice rests on a cell Clausius law
(`einstein_from_clausius`). [`QLF_ClausiusFromCounting`](lean/QLF_ClausiusFromCounting.lean) (no
axioms) splits that law into counts of closures.

- Count the closures crossing a one-cell horizon: `N`, each one bit. **`ħ` is action, not energy.**
  Every closure carries one quantum of action at every depth (`closureAction_eq_one`,
  [`QLF_ActionLocalization`](lean/QLF_ActionLocalization.lean)), and a closed closure is a clock,
  not a source (`QLF_PerpetualClock`, PR #389). Jim: *"action doesn't require energy, free action
  only does, by perspective."* Energy appears only where a perspective cuts a closure (`H0`,
  `QLF_PerspectiveAction`, PR #389; `cut_free_action_opposite` here): the horizon is that
  perspective, and the closures it cuts show their action per tick, `Σ ħ/dᵢ`, as heat (delay is
  inverse energy). Closures wholly inside or outside the cell contribute none.
- **Temperature is the average frequency**, the mean energy per bit. Then heat = temperature ×
  entropy is an identity for the crossing closures, whatever their delays (`clausius_identity`).
- Jim: *"The spectrum of frequencies adds up to the number of ways, the number of bits in the
  energy."* Read in bits, this is the identity: the spectrum sums to the energy `E = Σ fᵢ`, and
  dividing by the average frequency gives `N`, one bit per closure, so `E/T = N = log₂(2^N ways)`.
  This count (one bit per closure) is not the timed-ways count of §5 (`∏ dᵢ` tick choices,
  `Σ log dᵢ` bits), which grows as the energy falls and is the one behind "energy moves from high
  to low".
- The cell law is then exactly two counting statements (`cell_clausius_of_counting`, and conversely
  `cellCount_of_clausius`): **(1)** the counted energy is the boost energy flux, at an average
  frequency equal to the cell's Unruh temperature `κ_s/2π`; **(2)** one bit per unit of horizon
  area, `N log 2 = η · focusing`.
- With conservation, the linearized field equations follow from counting (`einstein_from_counting`),
  with coupling `8πG` when one bit is `4G` of area (`einstein_from_counting_8piG`).

**Bits are entanglements.** Jim: *"The number of bits is the number of entanglements."* The entropy a
region shares with its outside is `log 2` per shared pair the cut separates (`cutEntropy`, the von
Neumann entropy for singlets, `cutEntropy_eq_vonNeumann`), and locality bounds it by the area
(`cutEntropy_le_area`). Premise 2 needs equality, and equality holds exactly when every adjacent
pair straddling the cut is entangled (`area_law_saturated_iff`, `cutEntropy_eq_area_iff`). So
premise 2 is one precise statement: **the vacuum entangles every boundary link.**

**Entanglement is the only thing that exists.** Jim: *"We already have entanglement is the only
thing that exists."* What is proved: every closure is a reordering of conjugate pairs
(`closure_is_pairs`, [`QLF_EntanglementPrimacy`](lean/QLF_EntanglementPrimacy.lean)), and what a
chain of bodies shares is exactly what its overlap carries (`shared_iff_overlap`,
[`QLF_SharedReality`](lean/QLF_SharedReality.lean)). Read as "sites are related only by shared
pairs", adjacency **is** entanglement, and then the area law is an equality for every region
(`space_from_entanglement`): `log 2` per boundary link. That is premise 2 on the entanglement graph.
What still stands between it and the field equations is that this graph's boundary count is the
lattice horizon's proper area change (`horizonFocusing`): two descriptions of one area, not yet
identified in Lean.

**The metric from the density of shared pairs.** Jim: *"If the system is quantum logical, how can
anything but entanglement have any effect?"* and *"Every bit is an entanglement."* The flat metric
already is the singlet (`metric_is_singlet`, [`QLF_MetricSinglet`](lean/QLF_MetricSinglet.lean)).
[`QLF_EntanglementMetric`](lean/QLF_EntanglementMetric.lean) (no axioms) builds the site-to-site
perturbation from the local density `n` of shared pairs against the vacuum density `n₀`:
`h_tt = h_xx = −(n − n₀)/n₀` (`entMetric`; isotropic and `γ = 1`, as §5b forces). Then:

- its horizon focusing at every cell is the **entanglement deficit**, `−k_t² ∇²n / n₀`
  (`focusing_entMetric`);
- with one bit per vacuum pair per unit area (`η = n₀ log 2`), premise 2 is exactly
  **bits crossing = −k_t² ∇²n** (`bits_eq_deficit`): each bit crossing a horizon is a shared pair
  leaving the cut;
- the metric solves the lattice field equations with **mass density `ρ = −∇²n / n₀`**
  (`mass_is_deficit`): mass is where the pair density curves.

So on the entanglement metric, the area premise is a statement about counting pairs. Linearized and
static; the metric is *defined* from the pair density, which is the reading "only entanglement has an
effect" (proved for bodies: `endpoints_share_only_constants`).

**Review: the first law of entanglement** (Gemini, relayed by Jim). Two corrections, both accepted.
Defining temperature as the average frequency makes `clausius_identity` an accounting identity, so
all the physical content of the cell law sits in premise 1. And counting maximally entangled pairs
fixes entropy, not temperature: the maximally mixed state's entropy is stationary under every
perturbation, so no finite temperature relates it to an energy change
(`maximally_mixed_no_first_law`); the closure-frequency spectrum has to weight the pairs. The
proposed route is proved in the diagonal (commuting) case in
[`QLF_EntanglementFirstLaw`](lean/QLF_EntanglementFirstLaw.lean) (no axioms): the first law of
entanglement `δS = Σ δᵢ(−log pᵢ)` (`entanglement_first_law`); a Gibbs (modular) form
`−log p = βE + c` gives Clausius `δS = β δE` (`clausius_of_gibbs`) and detailed balance
`pᵢ/pⱼ = e^{−β(Eᵢ−Eⱼ)}` (`detailed_balance`, the operational test of the temperature); and
`β = 2π/κ_s` gives the cell law (`cell_clausius_of_modular`). Premise 1 is now one statement:
**the reduced state of a cell, cut by its horizon perspective, is Gibbs in the closure energies with
`β = 2π/κ_s`**, the lattice analogue of Bisognano–Wichmann (modular flow = boost flow; Bisognano and
Wichmann 1976).

**The Gibbs shape is derived; the `2π` is not.** Of all reduced states a perspective can hold with a
given mean energy, the one realized in the most ways is the Gibbs state (`gibbs_maximizes_entropy`,
the Gibbs inequality): counting ways gives the shape of premise 1 for some `β`. What counting does not
fix is the value. In boost units (energies `E = κ_s Ω`) the premise is `β_boost = 2π`
(`gibbs_boost_units`), which in the continuum is the period of the Euclidean boost angle. QLF has no
Wick rotation ([`QLF_LorentzSymbol`](lean/QLF_LorentzSymbol.lean)), so that argument is not available
as it stands; a substrate route would construct the boost generator on the lattice and show the
closures cut by a horizon are periodic in it with period `2π`. Open.

**Which angle closes: `2π` for closures, `4π` for spinors** (argument relayed by Jim from ChatGPT:
a boost continued to imaginary rapidity is a rotation, a full rotation closes, and if that rotation
generates the reduced horizon state its weight is `e^{−2πK}`). QLF does not need an external Wick
rotation for the first step: `τ = iσ` is already in the algebra. In
[`QLF_ClosurePeriod`](lean/QLF_ClosurePeriod.lean) (no axioms) one complex family
`diag(e^{η/2}, e^{−η/2})` is the boost `boostZ` at real rapidity and the rotation `rotZ(e^{iθ/2})` at
`η = iθ` (`cboost_real`, `cboost_imag`). Closures are conjugate pairs, so they transform as `Form`s,
and the rotation returns every `Form` exactly when `θ ∈ 2πℤ` (`form_closes_iff`); a lone spinor needs
`θ ∈ 4πℤ` (`spinor_closes_iff`). The least positive closing angles are `2π` and `4π`
(`form_least_period`, `spinor_least_period`), and at `2π` the spinor is `−I` (`half_turn_sign`), the
sign a pair cancels. So the `2π` in the Unruh temperature is the one-turn period of a pair, and the
`4π` of the electron clock (`electron_clock_two_turns`) is the period of its half. With period `2π` in
rapidity and rapidity advancing at rate `κ`, `T = κ/2π` (`unruh_of_period`, arithmetic).

What stays open is the third step: that the reduced state a horizon perspective holds is generated by
this rotation, `ρ = e^{−2πK}/Z` with `K` the lattice boost generator. Counting gives the Gibbs shape
(`gibbs_maximizes_entropy`) and the pair algebra gives the period; joining them needs the cut
closures to be the ones periodic in the boost angle, which is the lattice Bisognano–Wichmann theorem.

**Corner transfer matrices from the two-axis census** (next step relayed by Jim from ChatGPT: build
the transfer operator between angular cuts from the signed census and test whether its spectrum is
`e^{−2πK}`). Computed exactly (80-digit arithmetic) in
[`corner_transfer_census.py`](corner_transfer_census.py), which asserts every number below. The census
is the two-axis walk on `ℤ²` with weight `z` per step, signed by the
[`QLF_EdgeSign`](lean/QLF_EdgeSign.lean) amplitudes (π flux through every plaquette) or unsigned. The
horizon is the origin; boundary states are the sites of the four axis rays.

- **Quadrant `C`**: all ways from the `+x` ray to the `+y` ray inside the first quadrant. Unsigned,
  its deep spectrum is exactly geometric: every gap equals `πK(k′)/K(k)` with `k = 4z` (to ten
  digits), the elliptic nome of Baxter's corner transfer matrices. The first gap differs slightly.
- **Four glued quadrants are not the full turn.** `C₄C₃C₂C₁` counts only the ways that cross each
  ray once, in order. The full turn `R`, every way once around from one lip of a cut along the `+x`
  ray to the other, recrossings included, differs from it by 15 % at `z = 0.1` and 60 % at `z = 0.2`.
  So `ρ = C⁴/Tr C⁴` does not hold for the census as stated; `R` is the object to use.
- **The full turn is exactly geometric.** Unsigned, every gap of `R` equals `4πK(k′)/K(k)`, four
  quadrant gaps, so `R ∝ e^{−2π K_b}` with `K_b` an operator of equally spaced spectrum, spacing
  `2K(k′)/K(k)`.
- **Signed census.** The π flux splits `R`'s spectrum into two interleaved geometric ladders. The
  period (two gaps) is exactly `8πK(k′)/K(k)` with `k′ = 1/(1 + 8z²)`, found by fitting at five
  fugacities and confirmed to ten digits at two others. This modulus stays below 1 at the signed critical point
  `z = 1/(2√2)`, so the signed full turn does not go gapless there; why is open.
- **The 2π in the scaling limit.** As `z → 1/4` the unsigned gap times `ln(4√2 ξ)` tends to `2π²`
  (`ξ` the correlation length). That is `2π` times the spacing `π/ℓ` of the continuum boost
  generator on a logarithmic interval of length `ℓ = ln(ξ/a)`, as Bisognano–Wichmann requires.

What this settles and what it does not. The census composes into a transfer operator whose spectrum
is exactly exponential with elliptic spacing, the structure ChatGPT's step 4 asks for, and in the
scaling limit its exponent is `2π` times the boost spectrum. The comparison uses the continuum boost
generator with its log-interval quantization, so it is a consistency check, not an independent lattice
derivation. Deriving `K` from closure-delay dynamics (thin corners of anisotropic delay composed,
`M_N = I − (2π/N)K`) is open: for the single-walk quadrant, corners of different anisotropy do not
commute along the two candidate curves tried (`k = 2(z_x + z_y)`, `k = 4√(z_x z_y)`). Precedent for the
missing step: Yang, Bhattacharyya, Cheng, Hung and Ning (2019) define a boost operator in a discrete
fermionic (Gaussian) tensor network, a Floquet circuit with exactly linear dispersion, and recover the
Unruh effect from it; their bosonic version gives some commutators with the wrong sign. Also open:
`R` is the one-walk kernel; that the reduced state of the cut is built from it is the free-field
reading (Peschel and Eisler 2009), not derived here.

**Variable-size closures.** A closure's interval in far-away coordinates varies with its delay, but
it is one bit, and premise 2 counts the horizon's own proper area change (the focusing of the
perturbed metric). In its own ticks every closure is one tick, which is the reason the ruler follows
the clock (§5b). The variable size is the metric.

**Open.** This is a reduction. Premise 2 holds on the entanglement graph when adjacency is a shared pair
(`space_from_entanglement`); on the entanglement metric it is exactly "bits crossing = entanglement deficit" (`bits_eq_deficit`), with the metric defined from the pair density. QLF proves the area law with locality alone only
as a bound (`cutEntropy_le_area`, [`QLF_HolographicBoundary`](lean/QLF_HolographicBoundary.lean)).
Premise 1 identifies the average closure frequency at a cell horizon with its Unruh temperature.
Linearized only.

## 5d. Boxes at every scale: the self-similarity

Jim: *"Cubes at each frequency sounds almost fractal."* Every step opens a smaller box with the same
far corner, and the ways across a box are the sum of the ways across the boxes one step in
(`ways_recursion`, PR #390). That rule is the same at every scale, so the count pattern repeats:

- **Proved here.** For a two-axis box of side `2^m`, the number of ways `C(2^m, j)` is even for every
  `0 < j < 2^m` (`box_ways_even`): mod 2 only the two straight ways survive. Pascal's triangle mod 2 is
  the Sierpinski triangle, by Lucas's theorem (1878), and in three axes Pascal's pyramid mod 2 is the
  Sierpinski tetrahedron; at each doubling the same pattern reappears.
- **Known, not restated in Lean.** One way, rescaled by `1/√N`, converges to Brownian motion
  (Donsker 1951), whose path has Hausdorff dimension 2 (Taylor 1953). So a single way is fractal, while
  the average of every way is the straight line (§2): the fractal is in each way, the geometry is in
  the average.
- **Related.** [`self_similar_closures.py`](self_similar_closures.py) counts self-similar closures
  (Thue–Morse and its families), and
  [`Category_Theory_QLF.md`](Category_Theory_QLF.md) §3a gives the free-monoid reason self-similarity
  is forced in the census.

---

## 6. Status

| Claim | Status |
|---|---|
| `x + 2r = n` ⟹ interval `n² − x² = 4r(n − r)`; null iff `r = 0`; rest maximizes the interval | **Proved** (`interval_eq`, `null_iff_straight`, `rest_maximizes_interval`) |
| A weight that never decreases toward `+x` bends the weighted average way toward `+x`, at every step | **Proved** (`gradient_bends_mean`, `weight_swap_ge`, `rightWeight_antitone`, `front_loaded`) |
| Uniform weight: every way counts the same, no bending | **Proved** (`no_gradient_equal_weight`); straight average from PR #390 |
| Counting every timed way gives each way the product of its periods: the delay weight is forced, and the average bends toward lower frequency | **Proved** (`card_timed_fiber`, `timed_sum_eq`, `timed_ways_bend`) |
| `E = ħ/d`: far-away energy `E₀/(1 − φ) = E₀(1 + φ) + E₀φ²/(1 − φ)`; ways run toward lower closure energy | **Proved** (`delay_energy_expansion`, `ways_flow_to_lower_energy`); `E = ħ/d` is the Planck relation per closure |
| Each tick of a site's period is a distinct way (time counted in ticks) | **Reading** (possibilism applied to time) |
| Delay gradient sourced by mass through Poisson | Linearized, for a supplied perturbation (PR #373); delay identification **open** |
| Across any cut the residues before and after are equal and opposite | **Proved** (`cut_free_action_opposite`), bookkeeping |
| Under a frequency gradient the weighted average cut residue is non-negative at every cut | **Proved** (`gradient_cut_residue_nonneg`) |
| The capacity residue `H2` for weighted ways | **Open** |
| Entanglement metric `h = −(n − n₀)/n₀`: focusing = entanglement deficit; area premise ⟺ bits crossing = `−k_t²∇²n`; mass density `−∇²n/n₀` | **Proved** (`focusing_entMetric`, `bits_eq_deficit`, `mass_is_deficit`); metric defined from pair density (reading) |
| First law of entanglement; Gibbs form ⟹ Clausius and detailed balance; maximally mixed ⟹ no finite temperature | **Proved**, diagonal case (`entanglement_first_law`, `clausius_of_gibbs`, `detailed_balance`, `maximally_mixed_no_first_law`, `cell_clausius_of_modular`) |
| Most-ways state at fixed mean energy is Gibbs (the shape of premise 1) | **Proved** (`gibbs_maximizes_entropy`) |
| Boost at imaginary rapidity is a rotation (`τ = iσ`); least closing angle is `2π` on pairs (`Form`s), `4π` on spinors | **Proved** (`cboost_imag`, `form_least_period`, `spinor_least_period`, `half_turn_sign`) |
| Two-axis census corner transfer: full-turn spectrum exactly geometric, gap `4πK(k′)/K(k)`, `k = 4z` (unsigned); signed period `8πK(k′)/K(k)`, `k′ = 1/(1+8z²)`; four glued quadrants ≠ full turn | **Exact computation** ([`corner_transfer_census.py`](corner_transfer_census.py)) |
| Scaling limit of that gap = `2π` × continuum boost spectrum | **Exact computation**, consistency check (uses the continuum boost) |
| `β = 2π` in boost units, i.e. `β = 2π/κ_s`: the horizon-cut reduced state is generated by that rotation (lattice Bisognano–Wichmann) | **Open** (`gibbs_boost_units`, `unruh_of_period` state it) |
| Cell Clausius law ⟺ (1) heat is boost energy at average-frequency = Unruh temperature, (2) one bit per unit horizon area; field equations from counting | **Proved** reduction (`clausius_identity`, `cell_clausius_of_counting`, `cellCount_of_clausius`, `einstein_from_counting`); premises (1), (2) **open** |
| At every scale `2^m`, the ways across a non-straight box are even in number (Sierpinski pattern) | **Proved** (`box_ways_even`); Lucas's theorem cited |
| A single way rescaled is Brownian, dimension 2 | Known (Donsker, Taylor), cited |
| G1: a gradient tilts the averaged spectrum (redshift analogue) | **Conjecture** |
| Clock and ruler: crossing delay `d²` weights each way by the square of the clock weight, and the average still bends toward lower frequency | **Proved** (`weight_pow`, `clock_and_ruler_bend`) |
| Squaring an exponential delay doubles its gradient; squared delay doubles the first-order bend | **Proved** (`weight_exp_double`); ratio → 2 by exact computation ([`clock_ruler_bend.py`](clock_ruler_bend.py)) |
| Clock and ruler agree: isotropic gauge, static, isotropic stress, bounded gap vanishing far away ⟹ `h_xx = h_tt` (PPN `γ = 1`) | **Proved** on the lattice (`gamma_one`, `clock_ruler_gap_const`, `hessian_scalar`), given the field equations; hypotheses satisfiable (`fieldEqs_satisfiable`) |
| Deflection `(1 + γ)·2GM/(bc²)`; solar limb strictly between 1.75″ and 1.76″ | **Proved** (`bend_integral`, `deflection_eq`, `solar_limb_deflection`), first-order ray optics |

## References

- A. Einstein, *Erklärung der Perihelbewegung des Merkur aus der allgemeinen Relativitätstheorie*,
  Sitzungsber. Preuss. Akad. Wiss. (1915) 831–839. The full deflection.
- F. W. Dyson, A. S. Eddington, C. Davidson, *A determination of the deflection of light by the Sun's
  gravitational field*, Phil. Trans. R. Soc. A **220** (1920) 291–333.
- C. Brans, R. H. Dicke, *Mach's principle and a relativistic theory of gravitation*, Phys. Rev.
  **124** (1961) 925–935.
- Z. Yang, A. Bhattacharyya, L. Cheng, L.-Y. Hung, S. Ning, *Emergent Lorentz symmetry and the Unruh
  effect in a Lorentzian fermionic tensor network*, Phys. Rev. D 99, 086007 (2019),
  [doi:10.1103/PhysRevD.99.086007](https://doi.org/10.1103/PhysRevD.99.086007).
- R. J. Baxter, *Exactly Solved Models in Statistical Mechanics*, Academic Press, 1982 (corner
  transfer matrices).
- I. Peschel, V. Eisler, *Reduced density matrices and entanglement entropy in free lattice models*,
  J. Phys. A 42, 504003 (2009), [arXiv:0906.1663](https://arxiv.org/abs/0906.1663).
- J. J. Bisognano, E. H. Wichmann, *On the duality condition for quantum fields*, J. Math. Phys.
  **17** (1976) 303–321.
- S. B. Lambert, C. Le Poncin-Lafitte, *Improved determination of γ by VLBI*, Astron. Astrophys.
  **529** (2011) A70.
- B. Bertotti, L. Iess, P. Tortora, *A test of general relativity using radio links with the Cassini
  spacecraft*, Nature **425** (2003) 374–376.
- C. M. Will, *The confrontation between general relativity and experiment*, Living Rev. Relativ.
  **17** (2014) 4.
- A. Einstein, *Über den Einfluß der Schwerkraft auf die Ausbreitung des Lichtes*, Ann. Phys. **35**
  (1911) 898–908: light bending from the gravitational slowing of clocks.
- I. I. Shapiro, *Fourth test of general relativity*, Phys. Rev. Lett. **13** (1964) 789–791: the time
  delay of light passing a mass.
- T. Jacobson, *Thermodynamics of spacetime: the Einstein equation of state*, Phys. Rev. Lett. **75**
  (1995) 1260–1263.
- R. P. Feynman & A. R. Hibbs, *Quantum Mechanics and Path Integrals* (McGraw-Hill, 1965): weighting
  every path, and the classical path as what the weighted sum concentrates on.
- É. Lucas, *Théorie des fonctions numériques simplement périodiques*, Amer. J. Math. **1** (1878)
  184–240 and 289–321: binomial coefficients mod a prime.
- M. D. Donsker, *An invariance principle for certain probability limit theorems*, Mem. Amer. Math.
  Soc. **6** (1951); S. J. Taylor, *The Hausdorff α-dimensional measure of Brownian paths in n-space*,
  Proc. Cambridge Philos. Soc. **49** (1953) 31–39.
- In this repository: [`Straight_Line_Kakeya.md`](Straight_Line_Kakeya.md),
  [`No_Continuum_Conjecture.md`](No_Continuum_Conjecture.md), [`Relativity_Principle.md`](Relativity_Principle.md),
  [`Inertia.md`](Inertia.md), [`Spacetime_Constructor.md`](Spacetime_Constructor.md) (its bodies drift down
  the latency gradient, the visual form of §5).
