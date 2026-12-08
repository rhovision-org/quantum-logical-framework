# The straight line law, every way, and Kakeya

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

**The question (Jim, 2026-12-07).** *"I notice in the spacetime visualizer the initial possibilities
are fizzy balls at the corner of a cube and thinking about the Kakeya conjecture and the straight line
law simplification."* Then: *"We ought to be constructing lines that are not straight but paths
converge on a straight line, the shortest distance between two points. We can prove it goes every way
possible ... starting with the cube of possibility."*

**Short answer.** Five results, all in [`QLF_StraightLineKakeya`](lean/QLF_StraightLineKakeya.lean)
with no axioms:

0. **The straight line is the average of every way.** Fix the steps between two points (`n > 0`)
   and take every distinct order of them, each counted once. After `k` of `n` steps the mean position
   is exactly `k/n` of the way along the straight segment (`mean_position_straight`, stated as a
   cross-multiplied sum identity). On the cube of possibility, the average of every corner-to-corner
   walk is the main diagonal (`cube_diagonal`), and no single walk is the diagonal. When the steps use
   only one direction (all ups, say) the one way is itself the segment; the claim that no way is the
   line holds for step sets with at least two directions. This is a statement about the uniform
   average over orderings with fixed counts, not about weighted histories or histories built by a
   constrained successor rule.
1. **The straight line law is one identity.** For any twist history `h`,
   `|x(h)|₁ + 2·turning(h) = |h|` (`straight_line_law`). A straight line is `turning = 0`; a ZFA
   closure is `2·turning = |h|`, and a non-empty closure is never straight (`closure_not_straight`
   needs `h ≠ []`). Straight and closed are the two ends of one scale.
2. **On a finite field, Kakeya is two-dimensional.** A set in `F_q²` that holds a line of every
   finite slope `m ∈ F_q` has at least `q(q+1)/2` points (`kakeya_plane`). The vertical direction,
   the `(q+1)`-th projective direction, is not required by this statement.
3. **On a finite field every straight line closes** (`straight_line_closes`). The straight line law
   (no closure is straight) is a fact about an unbounded substrate.
4. **No way is irrational.** In the up/right sector a history's slope is a ratio of counts; an
   irrational positive slope is approached by finite ways and reached by none (`no_way_irrational`,
   `every_direction_approached`).

The Kakeya reading for physics (§4), conjecture KL, is refuted as first stated (Aria's cross); §4
records the counterexample and what survives.

---

## 1. Why the first possibilities sit at the corners

The [spacetime constructor](spacetime_constructor.html)
([▶ open it live](https://rhovision-org.github.io/quantum-logical-framework/spacetime_constructor.html):
press Pause and drag to spin the first possibilities; raise the temperature and Resume to watch
matter freeze out, or [▶ see hydrogen self-assemble](https://rhovision-org.github.io/quantum-logical-framework/spacetime_constructor.html#qc=H%20p%2Be%20%40%200%2C0%2C0))
places each node at a closure walk's largest
excursion, one closed walk per axis ([`Spacetime_Constructor.md`](Spacetime_Constructor.md),
`censusPoint`). A closure of positive length must leave the origin before it returns: its first step
is at `ℓ¹` distance exactly 1 (`first_step_leaves_origin`). So no axis excursion is ever zero; among
the 3,432 length-14 walks the constructor uses, the excursion takes the values `±1, …, ±7` and never
`0`. The centre cell stays empty and the nodes fill the eight sign octants `(±,±,±)`, which are the
cube's corners. The corners are the picture of S1 below: a closure is a walk out and back, never a
point and never a line.

## 2. The straight line law as one number

[`No_Continuum_Conjecture.md`](No_Continuum_Conjecture.md) §3 states the straight line law as three
facts: S1 (no closure is straight), S2 (net motion slower than one step per step needs a reversal) and
S3 (straight histories are at most `16·2^{−L}` of all). S1 and S2 follow from one identity.

For axis `a` let `n_a⁺`, `n_a⁻` count the twist and its conjugate. Define the **turning count**

```
turning(h) = Σ_a min(n_a⁺, n_a⁻)
```

the number of steps undone by a step the other way. Since `|n⁺ − n⁻| + 2·min(n⁺, n⁻) = n⁺ + n⁻`,

```
|x(h)|₁ + 2·turning(h) = |h|                     (straight_line_law)
```

| History | Turning count | Lean |
|---|---|---|
| Straight (geodesic, `|x|₁ = |h|`) | `0` | `straight_iff_no_turning` |
| Anything | `0 ≤ 2·turning ≤ |h|` | `two_turning_le_length` |
| ZFA closure (count balanced, hence Pauli closed) | `|h|/2` | `closure_iff_full_turning` |

S1 is `closure_not_straight` (for non-empty `h`; the empty history is both closed and straight) and
S2 is `slower_iff_reversal`. S3 stays a counting formula,
brute-force checked; it is not in Lean.

The reading this supports: **a closure is a fully turned history, and a straight line is an unturned
one.** Equal and opposite action is turning count at its maximum. Every history in between moves with
net speed `1 − 2·turning/|h|` steps per step.

## 2a. Every way between two points: the straight line as their average

This is the constructive form of the law, starting from the cube of possibility.

**The cube.** Walk from one corner of an `N × N × N` cube to the opposite corner, one axis step at a
time: `N` steps on each axis, in any order. Each order is a shortest path (turning count 0), and each
is a staircase, not a straight line. For the unit cube there are 6 ways (`unit_cube_ways`), one per
order of `^`, `>` and `/`; for `N = 2` there are 90 (`cube_two_ways`); in general `(3N)!/(N!)³`.

**Every way.** `ways c` is the set of *every* ordering of a given multiset of steps `c`, by
definition, so nothing is chosen and no way is left out. Reordering steps maps it to itself
(`comp_perm_mem`), so every step position is alike: the number of ways with a given twist at
position `i` does not depend on `i` (`position_sum_eq`). Counting both ways round gives

```
n · Σ_{ways} (number of t among the first k steps) = k · c(t) · |ways|      (mean_visits)
```

**The straight line appears.** Along any axis, the net position is (count of the twist) minus
(count of its conjugate), so the mean position after `k` steps is `(k/n)·x`
(`mean_position_straight`): the straight segment from start to end, at uniform speed, exactly, at
every step. On the cube every axis advances `k/3` on average (`cube_diagonal`), which is the main
diagonal. This holds for any steps, not only shortest ones: with turning (detours that are undone)
the paths are longer, and their average is still the same straight segment.

**Convergence.** The mean is exact, and the spread around it is exact too. Summed over every way,
the squared count of a twist `t` among the first `k` steps is the hypergeometric second moment
(`mean_sq_visits`):

```
n(n−1) · Σ_ways visits² = [ k(n−1)·c + k(k−1)·c(c−1) ] · |ways|
```

so the variance is `k·(c/n)·(1−c/n)·(n−k)/(n−1)`. On the cube (`c = N`, `n = 3N`), at the halfway point
the RMS deviation of one coordinate from its diagonal value, in units of the cube side `N`, is

| `N` | 1 | 2 | 5 | 10 | 100 | 1000 |
|---|---|---|---|---|---|---|
| RMS deviation / `N` | 0.471 | 0.316 | 0.189 | 0.131 | 0.041 | 0.013 |

falling like `1/√N`. As the cube grows, the ways close in on the diagonal. The proof rests on one
symmetry: any two distinct positions can be carried to any other two by reordering
(`exists_perm_pair`), so summed over every way, every pair of positions is alike (`pair_sum_eq`,
`pair_count`).

**The frequency spectrum: energy ends up at the same place.** Jim asked about the spectrum. Read a
way's steps along one axis as a signal, `+1` for the twist, `−1` for its conjugate, `0` otherwise.

- Its zero-frequency component is the sum of the signal, which is the net displacement. **Every way
  has the same one** (`way_dc`).
- Its total spectral energy is, by Parseval, `n` times the sum of squares, which counts the steps on
  the axis. **Every way has the same total energy** (`way_energy`).
- Ways differ only in how the rest of the energy is spread over the non-zero frequencies. The turning
  count sets how much leaves zero frequency: on a single axis a straight path keeps it all there,
  and a closure keeps none there.
- **Averaged over every way the spectrum is white.** The averaged autocorrelation is the same for every
  pair of distinct positions (`autocorrelation_flat`): a spike at lag zero plus a constant, so the
  expected power spectrum (cyclic DFT) is flat on the non-zero frequencies (Wiener–Khinchin). This is a
  statement about the average over ways; a single way's Fourier amplitudes are not flat. Parseval and Wiener–Khinchin are
  standard and not restated in Lean; what is proved is the per-way sum and sum of squares and the
  pair symmetry they act on.

**Every step opens a new box.** From any corner, the steps still to take form a smaller box whose far
corner is still the target. Counting by the first step, the ways across a box are the sum of the ways
across the boxes one step in (`ways_recursion`; dropping the first step is a bijection,
`card_ways_first`). For three axes this is Pascal's pyramid,
`W(a,b,c) = W(a−1,b,c) + W(a,b−1,c) + W(a,b,c−1)`. Since the ways still open from a corner are the ways
of the remaining counts, `mean_position_straight` applies to them: after every step, the average of
what remains is the straight line from the current corner to the target. The line is aimed again at
every step.

**The eight twists are the corners of a cube; histories are corners of a hypercube.** Each twist is
three bits, two for the axis and one for the sign, so the alphabet is the cube's eight corners
(`twistCube`, no axioms). The Hermitian conjugate flips only the sign bit, so each conjugate pair is one
edge of the cube (`corner_conj`, no axioms). Each step picks a corner of a fresh cube and adds three
dimensions: a history of `n` steps is a corner of the `3n`-dimensional hypercube, `2^(3n) = 8^n` of
them (`histories_hypercube`). On one axis (`±` only) each step adds one dimension, and the closures
are the hypercube's middle layer, the `C(2n,n)` counted in [`QLF_PvsNP`](lean/QLF_PvsNP.lean). The
constructor's fizzy balls at the cube's corners are the first step's possibilities.

**Tied to the closure math.** On the eight-twist alphabet, the ways are twist histories with fixed
counts (`ways_count`). If each twist and its conjugate occur equally often, every way is a ZFA closure
(`ways_closed`, so Pauli closed by `count_balanced_pauli_closed` in
[`QLF_TwistAlphabet`](lean/QLF_TwistAlphabet.lean)), every way has the same turning count
(`ways_turning`), and the average of every closure stays at the origin at every step
(`closure_mean_at_origin`): the straight segment of length zero. So the census of closures
([`Closure_Walk.md`](Closure_Walk.md), whose count is `card_balanced_twist` in
[`QLF_ProductWalk`](lean/QLF_ProductWalk.lean)) is the special case where the two points coincide.
In the ladder of [`Mathematics_From_QLF.md`](Mathematics_From_QLF.md), this is the continuum's
straight line rendered from counts: at every step the mean is the rational `k/n` of a count, and the
line is the name of where the ways go (Rung 7).

**Reading.** This is the "ZFA first, then every way" rule applied to the straight line. When the
steps use at least two directions the line is not one of the ways; it is what every way adds up to
(with one direction the single way is the segment). Newton's first law can then be read as a law
about the mean of every way, which is the reading
[`No_Continuum_Conjecture.md`](No_Continuum_Conjecture.md) §3 gave. What is proved is the moment
identity for the uniform average over orderings of a fixed step set; that identity is not a derivation
of inertial dynamics, which would also need the weighting of ways and the dynamics that selects them.

## 2b. No way is irrational; irrationals are approached

Jim asked whether this shows irrationals cannot exist. The provable version is narrower and is now
proved:

- **No way is irrational.** For a history of `^` and `>` steps with at least one `>`, its direction is
  the ratio of two counts, ups per right, so it is rational, and it never equals an irrational number
  (`no_way_irrational`; `no_way_sqrt_two` for `√2`). The Lean `slope` is this count ratio, not the
  net-displacement slope of a history with `v` or `<` steps (for `[^, ^, v, >]` the ratio is 2 and the
  net slope 1), and division by zero gives an all-up history slope 0, so the physical reading is
  restricted to the up/right sector with a positive right count. The net slope of a general history
  is also a ratio of integer count differences, so the same argument applies to it; that version is
  not stated in Lean. The average over every way is rational at every
  step as well (`mean_visits`: `k/n` of a count).
- **Every positive direction is approached.** For every real slope `r > 0` and every tolerance `ε > 0`
  there is a finite history with a positive right count whose slope is within `ε` of `r`
  (`every_direction_approached`). Negative slopes follow by the reflection `^ ↔ v` and the vertical
  direction is the all-up history; neither is stated in Lean. An irrational
  direction is the limit of finite ways and the value of none.

What this does **not** prove is that irrational numbers do not exist in mathematics. They exist as the
names of those limits, and the real numbers are consistent. The claim is the repository's existing
one, consistency is not realizability ([`TheContinuum.md`](TheContinuum.md),
[`Hofstadter_Butterfly_QLF.md`](Hofstadter_Butterfly_QLF.md) §4): no finite way
realizes an irrational, and every irrational is approached by finite ways. The same pattern appears for
phases, where Lindemann–Weierstrass rules out any finite closure producing a non-zero rational phase
`Δ` as the argument of an algebraic quantity, so an exact Koide phase must be a limit
([`Weak_Force.md`](Weak_Force.md) §5c⁗ item 7).

## 2c. Not intuitionist: possibility is complete, actuality is finite

Jim, 2026-12-07: *"infinite possibilities exist, they do NOT need to be constructed."* That separates
QLF from intuitionism. Brouwer admits only potential infinity: an infinite object exists only as a
rule for constructing finite approximations. QLF's possibilism admits the whole possibility space a
priori, every way at once ([`Philosophy.md`](Philosophy.md) §3a), so the infinity of possibilities is
complete and nothing has to build it. What QLF denies is that an infinity is **actualized**: what
happens is a closure, and a closure is finite ([`QLF_Realizability`](lean/QLF_Realizability.lean)).

So the two halves of §2b read:

- **Irrationals exist as possibilities.** The full set of ways includes, for every real direction,
  ways that come as close to it as one likes (`every_direction_approached`). An irrational direction
  is a feature of the possibility space, there without construction.
- **No closure actualizes one.** The defined count ratio of every finite way is rational
  (`no_way_irrational`); a closed history has zero net displacement and so no net geometric direction,
  and what is rational for it is the count ratio of its steps. What happens is rational; what is possible is not limited to that.

**What the Lean footprints say.** This is a separate question from the stance: whether the proofs use
`Classical.choice`, the axiom of non-constructive existence. `propext` and `Quot.sound` are accepted in
constructive type theory.

| Part | Theorems | Footprint |
|---|---|---|
| A, the straight line law | `straight_line_law`, `straight_iff_no_turning`, `closure_iff_full_turning`, `closure_not_straight`, `slower_iff_reversal` | `propext`, `Quot.sound`: constructive |
| A | `first_step_leaves_origin` | no axioms at all |
| B, Kakeya; C, every way; D, irrationals | `kakeya_plane`, `mean_position_straight`, `cube_diagonal`, `no_way_irrational`, `every_direction_approached`, … | adds `Classical.choice` |

Parts B to D pick up `Classical.choice` from Mathlib's library: its finite-set counting and its
real numbers are classical. The objects counted are finite, so choice-free proofs exist, but nothing in
QLF's stance requires them: QLF's logic is classical, and its claim is about what is actualized, not
about which proofs are allowed.

## 3. Kakeya, and the case QLF can prove

**The problem.** A Kakeya set holds a unit segment in every direction. Besicovitch (1919, 1928) showed
such a set in the plane can have zero area. The Kakeya conjecture says it is still full-dimensional.
Wang and Zahl proved it in three dimensions in 2025
([arXiv:2502.17655](https://arxiv.org/abs/2502.17655)). Over a finite field the analogue is a count:
Dvir (2009) proved a set in `F_qⁿ` with a line in every direction has at least `C_n·qⁿ` points.

**The plane case, proved.** In `F_q²` take one line of each finite slope `m ∈ F_q` (the `q` slopes
that `IsKakeya` requires; the vertical direction is not included). Two lines of different
slopes meet at most once (`card_line_inter_le_one`), so the `k`-th line adds at least `q − k` new
points, and

```
|K| ≥ q + (q−1) + … + 1 = q(q+1)/2               (kakeya_plane)
```

Only `q` lines of `q` points are required, yet the set fills about half the plane. This is a lower
bound on a count, the form the working method asks for (CLAUDE.md, "ZFA first, then every way",
rule 1). The bound is classical; the Lean proof is new to this repository. Dvir's general case needs
the polynomial method and is a follow-up target.

**The substrate's own directions make Kakeya trivial.** The eight twists are eight directions. A star
of eight segments of length `L` from one point contains a segment in each, with `8L + 1` points, so it
is one-dimensional (elementary, not in Lean). Kakeya only has content once every rational direction
is required. Composite words such as `^>^>^>` have `turning = 0` (`straight_iff_no_turning`), but a
turning-zero word is an `ℓ¹` geodesic, not a segment: `^^^>>>` has the same counts and bends once. So
"straight" in the sense of the turning count is weaker than Kakeya's segments (§4).

**On a finite field every straight line closes.** Stepping `q` times along `(1, m)` returns to the
start because `q = 0` in `F_q` (`straight_line_closes`). The field size is a return time, not
necessarily the least one: the least is the characteristic `p` of `F_q`. This is the contrast with S1: on the
unbounded lattice `ℤ⁴` no closure is straight, while on a periodic space every straight line is a
closure. The finite-field Kakeya problem lives where the straight line law fails, which may be why it
is the tractable case.

## 4. What Kakeya might say about QLF (KL refuted as stated)

**KL as first stated is refuted.** The first version read: a region that supports a straight
(null, `turning = 0`) history in every rational direction up to `ℓ¹` length `N` has a number of sites
growing like the full-dimensional count. Aria's counterexample (review of PR 390) refutes it in
`d = 2`: the cross `K_N = {(x,0) : |x| ≤ N} ∪ {(0,y) : |y| ≤ N}` has `4N + 1` sites, and for every
primitive `(a,b)` with `|a| + |b| ≤ N` the history of `|a|` horizontal steps from `(−a,0)` to the
origin followed by `|b|` vertical steps to `(0,b)` lies in `K_N`, has displacement `(a,b)` and uses no
conjugate pair, so `turning = 0`. A turning-zero history is an `ℓ¹` geodesic, and geodesics can bend
at a corner; the old kill condition asked for lattice segments, a stronger requirement, so the
conjecture and its falsifier did not match.

**What survives is the ordinary discrete Kakeya question.** Restated with segments: for a maximal
`1/N`-separated net of directions in the unit sphere (up to sign), the discrete Kakeya dimension
conjecture asks that the union of length-`N`, unit-width tubes, one in each net direction, have a
unit-scale covering count at least `c(d,ε)·N^{d−ε}` for each `ε > 0`. (A separated set alone is not
enough: a single tube is vacuously separated and has `O(N)` sites. And the count is the unit-scale
covering number of the union, not its lattice points, unless a fixed thickening is used to transfer
the volume estimate.) In the plane this is known: the area of such a union is at least of order
`N²/log N` (the classical Córdoba bound for the `δ`-neighbourhood of a Kakeya set,
`δ = 1/N`), and Keich (1999) constructed sets showing the `log` loss is needed, so `o(N²)` regions do
exist and the full count `N²` is the wrong target. In three dimensions the dimension form follows
from Wang and Zahl (2025); in four or more it is open. This is a statement about Euclidean segments
and owes nothing to the turning count, so it is no longer a QLF conjecture. The QLF question that
remains, whether straight motion in every direction prices isotropy on the substrate, needs a
predicate between the two: histories within a bounded distance of their chord. That predicate and its
conjecture are not yet stated.

**Not claimed.** That QLF bears on the real-variable Kakeya conjecture, or that KL follows from ZFA.
Kakeya is about straight lines, and S1 says closures are never straight; any route from Kakeya to
closures goes through the turning count, which is not yet built.

## 5. Status

| Claim | Status |
|---|---|
| `|x|₁ + 2·turning = |h|`; S1, S2 | **Proved**, `QLF_StraightLineKakeya`, no axioms, constructive (no `Classical.choice`) |
| First step leaves the origin (the empty centre of the constructor) | **Proved** (`first_step_leaves_origin`) |
| Plane finite-field Kakeya, `|K| ≥ q(q+1)/2`, for the `q` finite slopes | **Proved** (`kakeya_plane`) |
| Every straight line closes over `F_q` | **Proved** (`straight_line_closes`) |
| Every way between two points averages to the straight segment, exactly, at every step | **Proved** (`mean_visits`, `mean_position_straight`) |
| Cube of possibility: the average corner-to-corner walk is the main diagonal; 6 and 90 ways for `N = 1, 2` | **Proved** (`cube_diagonal`, `unit_cube_ways`, `cube_two_ways`) |
| On twists: every way of a balanced step set is a ZFA closure, with one turning count, and their average stays at the origin | **Proved** (`ways_closed`, `ways_turning`, `closure_mean_at_origin`) |
| In the up/right sector (positive right count) no way has an irrational slope; every positive slope is approached within any `ε` | **Proved** (`no_way_irrational`, `no_way_sqrt_two`, `every_direction_approached`); signed net slope not in Lean |
| Irrational numbers do not exist in mathematics | **Not claimed**: they exist as names of limits |
| Every step opens a new box: the ways across a box are the sum over the first step (Pascal's pyramid); the average re-aims at every step | **Proved** (`ways_recursion`, `card_ways_first`) |
| The eight twists are a cube's corners, conjugates one edge apart; `n`-step histories are corners of the `3n`-cube | **Proved** (`twistCube`, `corner_conj`, `histories_hypercube`) |
| The ways converge on the line: exact second moment, RMS deviation / `N` ~ `1/√N` | **Proved** (`mean_sq_visits`, `pair_count`) |
| Spectrum: every way has the same zero-frequency part and total energy; averaged over every way the autocorrelation is flat (expected power spectrum white on non-zero frequencies) | **Proved** (`way_dc`, `way_energy`, `autocorrelation_flat`); Parseval and Wiener–Khinchin cited |
| Axis-star Kakeya set has `8L + 1` points | Elementary, not in Lean |
| Dvir's bound in every dimension | Known theorem (Dvir 2009), not in Lean |
| KL with straight = `turning = 0` histories | **Refuted** in `d = 2` (Aria's cross, `4N + 1` sites) |
| Discrete Kakeya with segments: `≳ N²/log N` in the plane, sharp up to constants | Known (Córdoba; Keich 1999), not in Lean; not a QLF claim |
| Isotropy price for histories within bounded distance of their chord | **Not yet stated** |

## References

**Kakeya**
- S. Kakeya, *Some problems on maxima and minima regarding ovals*, Tôhoku Sci. Rep. **6** (1917) 71–88.
- A. S. Besicovitch, *On Kakeya's problem and a similar one*, Math. Z. **27** (1928) 312–320.
- T. Wolff, *Recent work connected with the Kakeya problem*, in *Prospects in Mathematics* (AMS, 1999)
  129–162 (introduces the finite-field version).
- Z. Dvir, *On the size of Kakeya sets in finite fields*, J. Amer. Math. Soc. **22** (2009) 1093–1097.
- A. Córdoba, *The Kakeya maximal function and the spherical summation multipliers*, Amer. J. Math.
  **99** (1977): the plane Kakeya maximal bound, giving area `≳ 1/log(1/δ)` for `δ`-neighbourhoods.
- U. Keich, *On `L^p` bounds for Kakeya maximal functions and the Minkowski dimension in `ℝ²`*,
  Bull. London Math. Soc. **31** (1999): sets showing that bound is sharp.
- H. Wang & J. Zahl, *Volume estimates for unions of convex sets, and the Kakeya set conjecture in
  three dimensions* (2025), [arXiv:2502.17655](https://arxiv.org/abs/2502.17655).

**Straight lines, paths and averages**
- R. Descartes, *Principia Philosophiae* (1644), and I. Newton, *Principia* (1687), Law I: free motion
  is straight.
- R. P. Feynman & A. R. Hibbs, *Quantum Mechanics and Path Integrals* (McGraw-Hill, 1965): the sum over
  all paths, and the zigzag paths that dominate it.
- W. Feller, *An Introduction to Probability Theory and Its Applications*, Vol. 1, 3rd ed. (Wiley,
  1968), §II.6: the hypergeometric distribution, whose second moment `mean_sq_visits` proves.
- N. Wiener, *Generalized harmonic analysis*, Acta Math. **55** (1930) 117–258, and A. Khinchin (1934):
  the spectrum is the Fourier transform of the autocorrelation; Parseval's theorem for the total energy.
- Pascal's pyramid (trinomial coefficients): the three-dimensional analogue of Pascal's triangle,
  `(a+b+c)!/(a!b!c!)`.

**Infinity and constructivity**
- Aristotle, *Physics* III.6: potential versus actual infinity.
- L. E. J. Brouwer, *Over de grondslagen der wiskunde* (thesis, Amsterdam, 1907): intuitionism.
- S. G. Simpson, *Subsystems of Second Order Arithmetic*, 2nd ed. (Cambridge, 2009): RCA₀, the base
  system CLAUDE.md places QLF's core in.
- F. Lindemann, *Über die Zahl π*, Math. Ann. **20** (1882) 213–225 (used in
  [`Weak_Force.md`](Weak_Force.md) §5c⁗).

**In this repository**
- [`No_Continuum_Conjecture.md`](No_Continuum_Conjecture.md): the straight line law (S1–S3) and the
  D-MT line test.
- [`Spacetime_Constructor.md`](Spacetime_Constructor.md) and the
  [live visualizer](https://rhovision-org.github.io/quantum-logical-framework/spacetime_constructor.html).
- [`Closure_Walk.md`](Closure_Walk.md): closures as closed walks on `ℤ⁴`.
- [`ChainTheory_YangMills_Kakeya_QLF.md`](ChainTheory_YangMills_Kakeya_QLF.md) §4.3: finite-field
  Kakeya as a target.
- [`Mizohata_Takeuchi_QLF.md`](Mizohata_Takeuchi_QLF.md): a straight-line bound for waves that fails.
- [`TheContinuum.md`](TheContinuum.md) and [`Hofstadter_Butterfly_QLF.md`](Hofstadter_Butterfly_QLF.md)
  §4: irrationals as limits of rational processes.
- [`Philosophy.md`](Philosophy.md) §3a: possibilism, ZFA first, then every way.
- [`Mathematics_From_QLF.md`](Mathematics_From_QLF.md) Rung 7: the continuum as rendering.
- [`P_vs_NP_QLF.md`](P_vs_NP_QLF.md): the `C(2n,n)` count of balanced histories.
