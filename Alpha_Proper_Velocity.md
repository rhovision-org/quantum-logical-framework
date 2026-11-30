# α as a proper velocity? The proposal, checked

Part of the [Quantum Logical Framework (QLF)](README.md). Lean companion:
[`lean/QLF_ProperVelocityAlpha.lean`](lean/QLF_ProperVelocityAlpha.lean) (no axioms). Context:
[Alpha.md](Alpha.md), [Alpha_Residual.md](Alpha_Residual.md) §9q; issues
[#117](https://github.com/rhovision-org/quantum-logical-framework/issues/117) (the α residual) and
[#116](https://github.com/rhovision-org/quantum-logical-framework/issues/116) (derivational rigidity).

## The proposal

Read the census inverse coupling as `c/u`, i.e. `α_u = u/c` with `u` the **proper** velocity of the
hydrogen ground-state electron, rather than `c/v` with `v` the coordinate velocity. With `v = u/√(1+u²)`,

`α⁻¹ = √(α_u⁻² + 1)`.

Applied to the equal-weight census value `137.032002` this gives `137.035651`, which is `0.000348`
below CODATA 2022's `137.035999177(21)` instead of `0.003997`. The proposal also asks for a
resummation cancellation identity, `x∂ₓG / y∂ᵧG = x∂ₓI / y∂ᵧI` for `G = 1/(1 − I)`, and lists
gates P1–P8.

The motivation is model-specific: in the relativistic Bohr–Sommerfeld circular orbit, `γmvr = nħ` and
`γmv²/r = αħc/r²` give `v = αc/n` exactly, so the model's ground-state coordinate speed is `αc` and its
proper speed is `γv = αc/√(1 − α²)`. The quantum ground state has no such trajectory; this is a
semiclassical motivation, not a property of the state.

## What is proved

| Claim | Verdict | Lean |
|---|---|---|
| `137.032002` is the repo's equal-weight value | **Confirmed.** It has the closed form `135 + 8√62/31` | `equalWeight_eq` |
| The transform gives `137.035651`, below CODATA | **Confirmed.** It lies in `(137.03565, 137.03566)` | `transformed_equalWeight_bounds` |
| The transform's form | `(u/√(1+u²))⁻¹ = √(u⁻² + 1)` | `coordOfProper_inv` |
| The size of the correction | **It is the universal `≈ α/2`.** For every `a ≥ 1`, `1/(2a) − 1/(8a³) ≤ √(a²+1) − a ≤ 1/(2a)`. It does not depend on the census | `half_alpha_shift` |
| The opposite reading (census = coordinate) | Lowers `α⁻¹` by at least `1/(2a)` | `reverse_shift` |
| The cancellation identity | **Proved**, in two forms (below) | `marked_words_eq`, `ratio_blind_to_resummation`, `gf_ratio_cancels` |
| Net propagation on a closure | **Zero on every axis** | `closure_net_displacement_zero` |
| Axis-type marking of closures | **Spatial : gauge = 3 : 1 exactly**, on all closures, prime closures, any length | `axis_marks_equal`, `spatial_eq_three_gauge` |

### 1. The arithmetic is right, and the correction does not read the census

`√(a²+1) − a` lies between `1/(2a) − 1/(8a³)` and `1/(2a)` for any `a ≥ 1`. At `a = 137` the shift is
already `0.003650`, giving `137.003650`, the proposal's first table row. At `a = 137.032002` it is
`0.003649`. So the transform adds the same `≈ α/2` to whatever value it is given. Its agreement with
CODATA says that the residual `0.003997` is close to `α/2 = 0.003649`. It says nothing about the
census.

That makes the agreement a look-elsewhere question. The residual is `0.548 α`. Simple `O(α)` terms
with coefficients `±1/4, ±1/3, ±1/2, ±2/3, ±1` are all equally available, and both directions of the
transform are on the table (`reverse_shift`). Among those ten, the nearest to `0.548` is `1/2`, 9 %
off. Under a flat prior on the coefficient in `[−1, 1]`, a set this size lands that close about half
the time. The repo already has a separate after-the-fact reading at the same distance:
[Alpha_Residual.md](Alpha_Residual.md) §9p's frequency weighting gives `137.035691`, `−0.0003`.
This is a toy null, not a significance test: the two readings are not independent trials, and
without a specified selection model their agreement is not something the count predicts. It shows
only that a `0.0003` landing is easy to reach after the fact.

There is also a double-counting risk. The repo attributes the gap between `137.032` and CODATA to
the continuum vacuum-polarisation running ([Alpha.md](Alpha.md) "Bounds on α"). If that holds, an
extra `α/2` counts the same gap twice. CODATA's `α` is defined through `e²` at `q² → 0` and contains no
electron velocity. Hydrogen's relativistic corrections are functions of that `α`
([Dirac_Correction.md](Dirac_Correction.md)), not corrections to it.

### 2. The cancellation identity holds, and it is blind to `w`

A closure factors uniquely into prime closures (`census_irreducible_resummation`). Give each prime `p`
a weight `w(p)` and two additive statistics `s(p)`, `τ(p)`. Over all words of `k` primes,

`Σ_words (∏ w)(Σ s) = k · W^(k−1) · S`, with `W = Σ w`, `S = Σ w·s` (`marked_words_eq`).

So for any multiplicity `m_k` given to `k`-prime compositions up to a finite cutoff, the full census,
primes only, or any partial resummation between them, the two marked totals stand in the prime ratio
`S : T`. `ratio_blind_to_resummation` proves this as a cross-product equality; the literal quotient
needs the nonzero denominators in `ratio_same_for_all_resummations`. The generating-function form,
`x∂ₓG · y∂ᵧI = y∂ᵧG · x∂ₓI` for `G = 1/(1 − I)`, is `gf_ratio_cancels`: the factor `(1 − I)⁻²` divides
out, and the quotient form again needs a nonzero denominator.

Scope. The prime weights are fixed and the multiplicity depends only on the number of primes. An
infinite physical resummation needs convergence and the same factorization. The theorem says nothing
against a preparation-dependent or non-factorizing weight that changes the prime measure itself.

This is the proposal's P4, proved. Its flip side matters for α. The open residual is the question of
*which* partial resummation is physical (the `w` in [Alpha.md](Alpha.md)). A ratio that is the same
for every resummation cannot answer that question. A proper-velocity ratio built this way removes the
resummation ambiguity from itself, and for the same reason it cannot fix the residual.

### 3. The natural markings give `0` and `3`, not `α`

The proposal's `N_s` is net directed propagation. On a closure that is zero on every axis, because a
closure is count-balanced (`closure_net_displacement_zero`). So `N_s` has to be an unsigned count.

The unsigned per-axis step count is the same on every axis for any family of histories that axis
relabelling preserves (`axis_marks_equal`). All closures and prime closures are such families
(`balanced_axisBlind`, `primeClosure_axisBlind`), so spatial : gauge marking gives exactly `3`
(`spatial_eq_three_gauge`). The theorem is about unweighted totals, and it extends to weights invariant
under all four axis permutations (length-only weights, for example). Axis-blind membership does not make
weights axis-blind: at length 2, weighting each spatial word `2` and each gauge word `1` gives `24 : 4`,
a ratio of `6`. The literal ratio `3` also needs a nonempty family of positive length. Exact enumeration agrees: per-axis totals `168` at length 4 and `7680` at
length 6 for all closures, `104` and `4416` for prime closures, equal on all four axes.

So reading the census steps themselves as propagation and clock gives an `O(1)` ratio. The census's
`α` comes from the selectivity factors (`1/16 · 1/4 · 1/2 = 1/128`, plus `3² = 9`,
[`QLF_FineStructureSubstrate`](lean/QLF_FineStructureSubstrate.lean)), not from a ratio of step
counts. A proper-velocity bridge needs a family or weighting that breaks the full four-axis symmetry.
It need not single out a spatial direction: one that keeps the three spatial permutations but treats the
gauge axis differently already breaks it. That is what P1 has to supply. No such family is defined yet.

## Verdict and status

Taxonomy as in the principle ladder ([PR #357](https://github.com/rhovision-org/quantum-logical-framework/pull/357): principle,
what it says about closures, proved, exception or limit, status):

| Principle | About closures | Proved | Exception / limit | Status |
|---|---|---|---|---|
| Marked-ratio cancellation | For additive statistics on prime closures, every resummation of the free monoid has the prime ratio | `ratio_blind_to_resummation`, `gf_ratio_cancels` | Fails when a statistic is not additive under composition; then the failure locates the extra information composites carry | **Derived** (theorem) |
| Axis-blind marking | Any axis-blind family carries equal marks per axis | `axis_marks_equal`, `spatial_eq_three_gauge` | Unweighted totals or fully axis-symmetric weights only; broken by any family or weighting that breaks the four-axis symmetry, including one that only separates gauge from spatial | **Derived** (theorem) |
| Census coupling = proper velocity of the hydrogen ground state | — | Nothing | The correction it buys is the census-independent `≈ α/2`; the natural step-count markings give `0` and `3` | **Undetermined.** A reading with no encoding yet. Not a conjecture of QLF, and not promoted: [promotion by agreement](https://github.com/rhovision-org/quantum-logical-framework/issues/359) needs a substrate theorem, and the only agreement here is after the fact and census-independent |

**Equal-weight value unchanged.** `α⁻¹ = 137.032` (`w = ½`) stays the census prediction, and the
`+0.004` stays open, attributed to the continuum running.

**What would change this.** A definition of the hydrogen electron as a family of closures that is not
axis-blind, with propagation and clock counts fixed *before* computing, whose marked ratio comes out
of order `α`. The cancellation theorem then says only its prime closures matter. If that ratio
reproduced `137.032` as a proper velocity, the transform would follow from the definition rather than
being chosen, and the `α/2` would be a prediction.

## Gates P1–P8

| Gate | Status after this work |
|---|---|
| P1 define clock and propagation counts | Open. Net propagation is zero on closures; unsigned step counts are axis-blind |
| P2 proper velocity from logical delays | Not attempted here. [`QLF_Inertia`](lean/QLF_Inertia.lean)'s light clock is the nearest existing construction |
| P3 marked census resummation | **Proved** (`marked_words_eq`) |
| P4 prime closures fix the ratio | **Proved** (`ratio_blind_to_resummation`), and therefore the ratio does not fix `w` |
| P5 census coupling proper or coordinate | **Undetermined.** Both directions are arithmetic options (`half_alpha_shift`, `reverse_shift`); nothing in the census picks one |
| P6 α with no measured input | Unchanged: `137.032` |
| P7 strong-field transitions (Z ≈ 137 vs 170–173) | Not attempted |
| P8 register predictions | Nothing to register until P1 and P5 are settled |
