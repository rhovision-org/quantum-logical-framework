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

**What is derived and what is not.** Given the ruler half, the factor of 2 follows. The ruler half
itself is a **reading**: that a site whose clock runs slow by `d` is also `d` local steps long, so
the null law `x = n` (`null_iff_straight`) holds in local ticks. It is not forced by anything proved
here, and it cannot come from the equivalence principle alone: Brans–Dicke theory (1961) obeys the
equivalence principle and has `γ ≠ 1`. Measured, `γ − 1 = (2.1 ± 2.3) × 10⁻⁵` (Cassini, Bertotti, Iess
and Tortora 2003). So the factor is now conditional on one statement about space, and deriving that
statement (rulers and clocks are the same closures, so they stretch together) is the open step. The
size of the deflection angle, in arcseconds, also waits on the delay field of a mass in closure ticks.

## 5c. Boxes at every scale: the self-similarity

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
| Each tick of a site's period is a distinct way (time counted in ticks) | **Reading** (possibilism applied to time) |
| Delay gradient sourced by mass through Poisson | Linearized, for a supplied perturbation (PR #373); delay identification **open** |
| Across any cut the residues before and after are equal and opposite | **Proved** (`cut_free_action_opposite`), bookkeeping |
| Under a frequency gradient the weighted average cut residue is non-negative at every cut | **Proved** (`gradient_cut_residue_nonneg`) |
| The capacity residue `H2` for weighted ways | **Open** |
| At every scale `2^m`, the ways across a non-straight box are even in number (Sierpinski pattern) | **Proved** (`box_ways_even`); Lucas's theorem cited |
| A single way rescaled is Brownian, dimension 2 | Known (Donsker, Taylor), cited |
| G1: a gradient tilts the averaged spectrum (redshift analogue) | **Conjecture** |
| Clock and ruler: crossing delay `d²` weights each way by the square of the clock weight, and the average still bends toward lower frequency | **Proved** (`weight_pow`, `clock_and_ruler_bend`) |
| Squaring an exponential delay doubles its gradient; squared delay doubles the first-order bend | **Proved** (`weight_exp_double`); ratio → 2 by exact computation ([`clock_ruler_bend.py`](clock_ruler_bend.py)) |
| A site whose clock is slow by `d` is `d` local steps long (PPN `γ = 1`) | **Reading**, open; equivalence principle alone does not fix it (Brans–Dicke) |
| Deflection angle in arcseconds | **Not derived** |

## References

- A. Einstein, *Erklärung der Perihelbewegung des Merkur aus der allgemeinen Relativitätstheorie*,
  Sitzungsber. Preuss. Akad. Wiss. (1915) 831–839. The full deflection.
- F. W. Dyson, A. S. Eddington, C. Davidson, *A determination of the deflection of light by the Sun's
  gravitational field*, Phil. Trans. R. Soc. A **220** (1920) 291–333.
- C. Brans, R. H. Dicke, *Mach's principle and a relativistic theory of gravitation*, Phys. Rev.
  **124** (1961) 925–935.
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
