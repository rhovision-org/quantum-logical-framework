# Twistors in QLF

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and opposite quantum logical action with zero free energy, the principle of QLF.

Tracking issue: [#406](https://github.com/rhovision-org/quantum-logical-framework/issues/406).
Lean: [`QLF_DiscreteTwistor`](lean/QLF_DiscreteTwistor.lean) (package T1, no QLF-specific axioms).

Penrose's twistors replace spacetime points with light rays. QLF replaces them with closures. Issue
#406 proposes that the two are the same move at two resolutions: that QLF's twist histories supply
discrete twistors, and that the continuum incidence relation is a rendering of ZFA. This document
records what package T1 proved when that proposal was tested, and what the later packages need.

## 1. The dictionary that holds

A twistor is a pair of 2-spinors `Z = (ω, π)`. It is incident with a spacetime point `x` when
`ω = i x π`, where `x` is the 2×2 Hermitian matrix of the point. Its norm
`Z·Z̄ = ⟨ω,π⟩ + ⟨π,ω⟩` has signature `(2,2)` and equals twice its helicity `s`.

QLF already has the points. A twist history's net displacement in `ℤ^{1,3}` is a `Form`, and
`Form.toMatrix` puts time on the identity and space on the Pauli matrices, which is exactly the
matrix `x^{AA'}` of twistor theory ([`QLF_LorentzSymbol`](lean/QLF_LorentzSymbol.lean),
[`QLF_Minkowski`](lean/QLF_Minkowski.lean)). So a history `w` and a spinor `π` give a twistor
`(i x_w π, π)`, incident with the point the history reaches. `histForm_det` checks that the integer
interval of the displacement is the determinant of that matrix.

| Twistor object | QLF object | Status |
|---|---|---|
| Spacetime point `x^{AA'}` | Net displacement `Form` of a history | Proved (`histForm`, `histForm_det`) |
| Incidence `ω = i x π` | The twistor `(i x_w π, π)` of a history | Definition |
| Incidence family through the origin (`ω = 0` for **every** `π`) | A count-balanced history (a ZFA closure) | Proved, equivalent (`closed_iff_omega_zero`); one spinor is not enough (`one_spinor_not_enough`) |
| Real light ray (null twistor) | Every history's twistor | Proved (`history_twistor_null`) |
| Helicity `s = ½ Z·Z̄` | Imaginary part of a complex point | Proved (`helicity_of_complex_point`); its QLF carrier is open |
| Nonzero null direction | A gauge twist paired with a spatial twist | Proved: 24 of the 64 ordered two-twist words (`null_pairs_card`), reaching 12 distinct vectors (`null_pair_vectors_card`) |
| `ω ↦ −ω` | Twist conjugation `Twist.conj` on a history | Proved (`conj_history_omega`); history twistors have helicity 0 |
| Twistor `(ω, π)` as a pair of half-closures | The composite #406 proposed | Open: T1 builds `π` freely and factors through net displacement |

## 2. Two proposed readings, tested

Issue #406 proposed that **a null twistor is an exact ZFA closure** and that **helicity is the
residual twist deficit** of an unclosed history. T1 tested both. Neither holds as stated, and each
has a replacement that does.

**Null twistors.** A twistor incident with a real point is null (`incident_null`; this is the
elementary half of the Klein correspondence). Every history's displacement is real, so every history
twistor is null, closed or not (`history_twistor_null`). Nullness therefore cannot pick out
closures, and the reading is *impossible* as stated.

What closure does pick out is the point. A history is count-balanced (`#^=#v`, `#<=#>`, `#/=#\`,
`#+=#−`) exactly when its net displacement is zero (`countBalanced_iff_disp_zero`), and so exactly
when its twistor has `ω = 0` for every spinor `π` (`closed_iff_omega_zero`). In twistor language: a
closure is a history whose whole incidence family passes through the event it started from. The
universal quantifier matters. The unbalanced history `+/` has displacement `(1,0,0,1)` and matrix
`diag(2,0)`, so the nonzero spinor `(0,1)` gives `ω = 0` anyway (`one_spinor_not_enough`). For a
geometric reading as light rays, take `π ≠ 0`: `π = 0` gives the zero twistor, not a projective
light ray. Projectivization is left to T5. Pauli closure then
follows from count balance by `count_balanced_pauli_closed`
([`QLF_TwistAlphabet`](lean/QLF_TwistAlphabet.lean)), so this is the full ZFA condition. The verdict
for "closure ↔ twistor through the starting event" is *equivalent*.

**Helicity.** For a complex point `x + i y` (both parts real), the twistor `ω = i(x + iy)π` has
helicity `−π† y π` (`helicity_of_complex_point`). The real part contributes nothing. An unclosed
residual is a real displacement, so it carries helicity zero, and "helicity = residual deficit" is
*impossible* as stated. Helicity lives in the imaginary part of the point. Which QLF object carries
that imaginary part is open. One candidate is the generator reading `τ = iσ` of
[`BraKetRhoQuCalc`](lean/BraKetRhoQuCalc.lean), which already multiplies the spatial axes by `i`; it
is a candidate only, with no theorem behind it.

**Integer helicity.** A twistor whose components are Gaussian integers (in `ℤ[i]`) has integer
helicity (`gaussian_helicity_int`), so it never carries `s = ±½`
(`gaussian_no_half_helicity`, `gaussian_no_neg_half_helicity`). This is a statement about
coordinate representatives under the present convention. Scaling both spinors by `λ` scales the
helicity by `|λ|²`, so helicity is not a number on projective twistor space until a normalization is
fixed, and the result is not a physical exclusion of spin-½. Half-integer values need representatives
outside `ℤ[i]`. The null
directions themselves do not force that: by direct computation (not in Lean), every one of the 24
shortest null words has a displacement that factors as `±ππ†` with a Gaussian spinor, for example `(1, 1)` for
`(1, 1, 0, 0)`, `(1, i)` for `(1, 0, 1, 0)` and `(1 + i, 0)` for `(1, 0, 0, 1)`. So the obstruction
to `s = ±½` sits in `ω`, not in the light rays. The issue's hope that helicity becomes "a discrete
integer" is half right: on Gaussian-coordinate representatives it is an integer, and that excludes `±½` for those representatives.

## 3. Null directions on the lattice

No single twist is null: gauge twists are timelike and spatial twists spacelike
(`no_single_twist_null`). A two-twist word has zero interval exactly when it is a conjugate pair (zero
displacement, the apex of the cone, and a closure) or pairs one gauge twist with one spatial twist
(`null_pair_iff`). The second kind are the shortest nonzero null displacements: 24 of the 64 ordered
words (`null_pairs_card`). The two orders of a pair have the same displacement, so they reach 12
distinct vectors, two time signs times six spatial signs (`null_pair_vectors_card`), or 6 lines if
opposite vectors are identified. They are the real light rays a discrete twistor can describe at the shortest
scale. This is the position-space partner of the momentum-space light cone
`symbol_light_cone` in [`QLF_LorentzSymbol`](lean/QLF_LorentzSymbol.lean), where reading the zeros
as propagation remains a labelled assumption (the kinetic reading).

## 4. Chirality and the googly problem

Every twist has a conjugate, and conjugating a whole history reverses its displacement, so its
twistor goes from `(ω, π)` to `(−ω, π)` (`conj_history_omega`). Reversing `ω` reverses helicity
for general twistor data (`helicity_neg`, `conj_defect_helicity`). That is as far as it goes.
Every history twistor has helicity zero, so `conj_history_omega` relates two helicity-zero twistors,
and the defect `δ` in `conj_defect_helicity` is supplied from outside. Whether the alphabet carries
both nonzero helicity sectors needs a history-derived imaginary carrier (§2) and its law under
conjugation, and both are open.

Penrose's googly problem asks for both helicities of the graviton in one *holomorphic* twistor
description ([Atiyah, Dunajski and Mason 2017](https://arxiv.org/abs/1704.07464) review it). The
twist alphabet has no complex structure on twistor space, so the result above does not touch the
holomorphic half of the problem. The issue's suggestion that chiral symmetry of the alphabet resolves
the googly problem remains a conjecture, and it needs T5's rendering of `ℂℙ³` before it can be stated
precisely.

## 5. What T1 does not do

The construction factors through a history's net displacement and accepts any complex spinor `π`.
It does not build a spinor from a pair of half-closures, the composite twistor #406 proposed, and it
does not distinguish two histories with the same displacement. Both are open.

## 6. What T1 changes for the later packages

* **T2 (discrete amplituhedron positivity).** Done in §8: midpoint cells tile the signed census and
  each cell is positive. The positive-geometry seed was the `C(2n,n)` census of
  [#151](https://github.com/rhovision-org/quantum-logical-framework/issues/151). The `G2` root cone of
  [Octonion_G2_Unification.md](Octonion_G2_Unification.md) §4 is a positive geometry but, as that
  document records, not directly the ZFA-hedron.
* **T3 (hidden zeros).** Build on [#207](https://github.com/rhovision-org/quantum-logical-framework/issues/207)'s
  existing work: [`QLF_HiddenZeros`](lean/QLF_HiddenZeros.lean),
  [Hidden_Zeros_Closure.md](Hidden_Zeros_Closure.md) and [Curve_Covers_QLF.md](Curve_Covers_QLF.md).
  Recorded there: weighting closure decompositions by their multiplicity destroys the six- and
  seven-point zeros, so multiplicity is not a weight inside amplitudes.
* **T4 (discrete BCFW).** BCFW shifts spinors along a null direction. T1 supplies the 12 shortest
  lattice null vectors (§3), but the shift is complex, so T4 also needs the imaginary carrier of §2.
* **T5 (momentum-twistor rendering).** The continuum map stays B-OPEN. T1 shows what it must
  preserve: closure as incidence with the origin, and helicity as the imaginary part.
* **T6 (perspective as twistor-line change).** Open; depends on #376.

## 7. Kill conditions

From issue #406, unchanged: (i) discrete ZFA cells produce a sign flip or gap in the positive sector;
(ii) a hidden zero appears that is not a structural closure obstruction; (iii) residual chiral
asymmetry survives balanced pairs at the gravity level. T1 adds no kill condition and triggers none.
The two readings of §2 were proposals, and their replacements are the result.

## 8. T2: discrete positivity

Lean: [`QLF_ZFAHedron`](lean/QLF_ZFAHedron.lean) (no QLF-specific axioms). Numerics:
[`zfa_hedron_census.py`](zfa_hedron_census.py). The statement and kill condition below were
committed before the proof (9d7f41f).

**Registered target.** The signed closure census `A_{2n}` sums the Pauli fold of every closed
history of length `2n`; each fold is `±I` (`count_balanced_pauli_closed`). The amplituhedron's
positivity says the canonical form is positive inside the geometry and that triangulations tile it
without overlap. The discrete statement: split each closed history at its midpoint `x` (its
displacement after `n` steps). These cells tile the closed histories with no gap and no overlap, and
each cell contributes `S_x S_x†`, where `S_x` is the summed fold of the length-`n` histories that
reach `x`. Kill condition: the identity fails for some `n`, or some `(−1)^n A_{2n}` is not positive.

**Result: the target holds.**

| Statement | Lean | Status |
|---|---|---|
| The matrix census is the integer `A_{2n}` times `I` | `census_eq_int` | Proved |
| The second half of a closed history is the reversed conjugate of a history reaching the midpoint, and it folds to `(−1)^n` times the adjoint | `fold_rc`, `sum_words_add` | Proved |
| Midpoint tiling: `(−1)^n A_{2n} I = Σ_x S_x S_x†` | `census_reflection` | Proved |
| Every cell, hence `(−1)^n` times the census, is positive semidefinite (reflection positivity) | `census_psd` | Proved |
| `1 ≤ (−1)^n A_{2n}` for every `n`; the cell of the straight history `+ⁿ` is exactly `I` | `signedCensus_pos`, `cell_axis` | Proved |
| Individual histories flip sign (`^>v<` folds to `−I` at `n = 2`) | `history_sign_flips` | Proved |

`A_{2n} = −8, 120, −2144, 41896, −868608` for `n = 1..5` (computed). The sign alternates as
`(−1)^n`, and the size is never zero.

**What this says.** Positivity in the closure census is a property of cells, not of histories. A
stronger, per-history reading of kill condition (i) of #406 is refuted: 24 of the 168 closures of
length 4, and 1488 of the 5120 of length 6, fold opposite to `(−1)^n` (computed). The registered
cell-level condition is not triggered: grouped by midpoint, every cell is positive. The reason is reflection: a closed history is a path out to `x` followed by the reversed
conjugate of a path out to `x`, and the reversed conjugate is the Hermitian adjoint up to `(−1)^n`.
This is a finite analogue of reflection positivity: positivity of the midpoint Gram sum of this one
census. Osterwalder–Schrader reflection positivity is a statement about a reflection kernel over all
positive-time observables, and neither that kernel nor the reconstruction assumptions are established
here. What is proved is the finite census statement, with no assumption. It is not yet a statement about scattering
amplitudes; that needs the rendering map of T5.

**Observed, not proved.** Some cells are exactly zero (present midpoints whose summed fold cancels,
as distinct from midpoints no history reaches): 12 of 33 midpoints at `n = 2`, 32 of 96 at
`n = 3`, 100 of 225 at `n = 4`. The first ones are the midpoints `(0, ±1, ±1, 0)` and the like,
where the two orders of two different spatial twists cancel because the Pauli matrices
anticommute. These are zeros of census cells, not amplitude zeros; whether they relate to the hidden zeros of T3
is open.

**Scope.** This is the census of closed histories graded by length, not the amplituhedron's
canonical form on a Grassmannian. The midpoint tiling is one triangulation. Whether other cuts give
positive cells is not addressed.

## 9. T4 step 1: on-shell recursion of the closure amplitude (registered 2026-12-14, before the run)

Script: [`bcfw_closure.py`](bcfw_closure.py).

**Setup.** The closure amplitude of [Hidden_Zeros_Closure.md](Hidden_Zeros_Closure.md) §1 (weight W0)
sums, over complete closure decompositions of an `n`-step closed history, the product of `1/X` over
its sub-closures. It is the planar `Tr(φ³)` amplitude. The kinematics are the Gaussian-integer
spinor momenta of [Hidden_Zeros_Closure.md](Hidden_Zeros_Closure.md) §9: `p_k = λ_k λ̃_kᵀ` with
entries in `ℤ[i]`, the same lattice spinors as T1. The direct value is computed by the Berends–Giele
recursion, which is the sum over decompositions. BCFW shifts two non-adjacent legs `i, j` by
`λ̃_i → λ̃_i + z λ̃_j`, `λ_j → λ_j − z λ_i`. This keeps every momentum null and the total zero, and
for `z ∈ ℚ(i)` it keeps the data Gaussian-rational. Each planar channel separating `i` from `j` has a
pole at `z_I = −P_I²/(∂_z P_I²)`, and the recursion is `A_n = Σ_I A_L(z_I) · A_R(z_I) / P_I²`.

| | Prediction | Kill condition |
|---|---|---|
| **B1** | On generic `ℤ[i]` points, BCFW reproduces the direct closure amplitude exactly for `n = 4..8`, for every non-adjacent shift pair tested, with BCFW also used for the sub-amplitudes. | Any mismatch at a point where no `X` or `P_I²` vanishes. |
| **B2** | Every pole `z_I` and intermediate value is a finite Gaussian rational. Singular points (some `z_I` undefined or a sub-amplitude propagator zero) are under 1 % of generic points. | More than 1 %. |
| **B3** | No term saving for this scalar amplitude: the fully expanded BCFW term count is at least the number of decompositions (Catalan). | BCFW needs fewer terms. That would be a saving, and it would be reported as one. |

What a pass means, stated now: B1 is known for `Tr(φ³)` (every decomposition contains a chord
separating two non-adjacent legs, so `A(z) → 0` as `z → ∞`; Feng, Zhang and Zhou,
[arXiv:2504.14215](https://arxiv.org/abs/2504.14215)). A pass shows that on-shell recursion runs
exactly inside QLF's lattice kinematics with finite intermediate values, which is #207 G2's
requirement 5 for this amplitude. It does not derive gluon kinematics, and B3 says where any
simplification would have to come from (step 2).

**Review correction (Aria, PR #409): the data are Gaussian-rational, not Gaussian-integer.** The
sampler ([`hidden_zero_spinors.py`](hidden_zero_spinors.py) `generic_point`) draws every `λ` and all
but two `λ̃` in `ℤ[i]`, then solves momentum conservation for the last two `λ̃`, which divides by an
angle bracket. Those two are in `ℚ(i)` in general. So every result in §9 and §9d is exact arithmetic
on Gaussian-rational external data, not on integer lattice data. Little-group rescaling
`(λ, λ̃) → (tλ, t⁻¹λ̃)` leaves each momentum unchanged, so it cannot clear a momentum's denominators.
A common scaling of all momenta can, with the amplitude's mass-dimension factor; that has not been
done.

### 9a. Results (after the registration commit)

Run with `python3 bcfw_closure.py --max-n 8 --points 20` (exact Gaussian-rational arithmetic, about
five minutes). The script is fail-closed since the review: it reports requested, drawn, rejected,
evaluated and singular counts, gives B1, B2 and B3 programmatic verdicts, prints INCONCLUSIVE and
exits 2 if planned coverage is not reached, and exits 1 on any FAIL. **The term column below is
wrong** (second review, Aria): it divided the number of three-point leaf calls by `n − 2`, which is
not the number of expanded summands. The corrected count is in the note after the table.

| `n` | Points | Singular | BCFW = direct | Shift pairs per point | BCFW terms (expanded) | Decompositions |
|---|---|---|---|---|---|---|
| 4 | 20 | 0 | 20/20 | 2 | 2 | 2 |
| 5 | 20 | 0 | 20/20 | 5 | 6 | 5 |
| 6 | 20 | 0 | 20/20 | 9 | 25 | 14 |
| 7 | 20 | 0 | 20/20 | 14 | 100 | 42 |
| 8 | 20 | 0 | 20/20 | 20 | 416 | 132 |

**Corrected term count.** The fully expanded BCFW sum, before any cancellation, has one summand
per product of three-point leaves: `T(3) = 1` and `T(n; i, j) = Σ_I T(L_I)·T(R_I)` over the channels,
with the sub-amplitudes shifted on `(0, 2)` as in the script (`expanded_terms`, with regression
fixtures `T(4) = 2`, `T(5) = 8`). Over all shift pairs tested it ranges `2, 8, 40–44, 224–256,
1344–1632` at `n = 4..8`, against `2, 5, 14, 42, 132` decompositions; at the first shift pair at
`n = 8` it is 1,344, not 416. Aria computed the same numbers independently. B3's conclusion, no term
saving, stands and is stronger: the expanded recursion has about ten times as many summands as the
decomposition sum at eight points. The rerun reproduced every other count (0 rejected draws, 0
singular, `20/20` at each `n`).

**B1 passes.** BCFW, applied recursively down to three points, reproduces the closure amplitude
exactly at all 100 points and for every non-adjacent shift pair.

**B2 passes.** No point was singular. Every pole and every intermediate value was a finite Gaussian
rational, so on-shell recursion runs inside QLF's lattice kinematics with no divergent intermediate
quantity. That is #207 G2's requirement 5, for this amplitude.

**B3 passes, which means no simplification.** Expanded BCFW needs more terms than the closure
decompositions it reproduces (1,344 to 1,632 against 132 at eight points, corrected count; the first run's 416 was a wrong metric). For the scalar closure amplitude,
summing decompositions directly is the cheaper route. BCFW's known savings are for gluon helicity
amplitudes, and QLF has not derived gluon kinematics (#207 G2b). So twistor recursion does not yet
simplify a QLF prediction. What it would take is in §9b.

### 9b. What step 2 would need

The textbook route is that BCFW gluing of the three-point gluon amplitudes `⟨12⟩³/(⟨23⟩⟨31⟩)` and
its conjugate generates every Parke–Taylor MHV amplitude. Running that on `ℤ[i]` spinors adds nothing
from QLF by itself: the three-point amplitude is fixed by Lorentz symmetry and little-group scaling
once the helicities are given. QLF content would need the helicities to come from closures, and T1
left that open (helicity lives in the imaginary part of a point, and QLF's carrier for it is not
identified). Jim asked for both: the lattice run (§9c) and the carrier (§10).

### 9c. Gluon recursion on lattice spinors (registered before the run)

Script: [`bcfw_gluon.py`](bcfw_gluon.py). Three-point amplitudes as above, internal legs summed over
both helicities, adjacent shifts avoiding the `(−,+)` case. One sign convention (the anti-MHV
three-point sign) is calibrated at four points on one point and then frozen.

| | Prediction | Kill condition |
|---|---|---|
| **G1** | Every MHV configuration (two negative helicities) at `n = 4..7` equals Parke–Taylor `⟨ab⟩⁴/(⟨12⟩⋯⟨n1⟩)` exactly on generic `ℤ[i]` points. | Any mismatch at a non-singular point. |
| **G2** | For every helicity configuration at `n = 5..7` (NMHV included, and the configurations that must vanish), all allowed adjacent shifts give the same value. | Any shift dependence. |

A pass shows that QLF's lattice spinors carry the full tree-level gluon recursion exactly. It is
standard Yang–Mills, put in through the three-point amplitudes, not derived from closures.

### 9d. Gluon recursion results

**Registered run: G1 FAIL, G2 FAIL.** With the rule as registered (adjacent shifts avoiding
`(h_i, h_j) = (−,+)`), 10 points per `n`:

| n | G1 MHV matches | G2 shift-independent |
|---|---|---|
| 4 | 20/60 | |
| 5 | 20/100 | 60/160 |
| 6 | 20/150 | 70/320 |
| 7 | 10/210 | 80/640 |

No singular points. The configurations that matched were exactly those whose chosen shift was
valid. In this script's convention, `λ̃_i → λ̃_i + zλ̃_j`, `λ_j → λ_j − zλ_i`, the shift that does
not vanish at large `z` is `(+,−)`, not `(−,+)`: the registration named the wrong one.

**Post hoc rerun (rule corrected to avoid `(+,−)`, nothing else changed): G1 PASS, G2 PASS.**
Same seed and points: MHV `60/60, 100/100, 150/150, 210/210` at `n = 4..7`, and shift
independence `160/160, 320/320, 640/640` at `n = 5..7`, no singular points. This is a corrected
implementation, not a registered pass.

**After review (Aria, PR #409).** [`bcfw_gluon.py`](bcfw_gluon.py) is now fail-closed (planned,
evaluated and singular counts; INCONCLUSIVE with exit 2 on incomplete coverage; exit 1 on FAIL), and
`--rule registered` reproduces the registered rule. Three corrections to the accounting above:

* The G2 counts above included the sectors with fewer than two minus or two plus helicities. The
  code sets those to zero before any recursion, so they were shift-independent by convention and
  tested nothing. Without them, G2 covers `100, 250, 560` configurations at `n = 5..7`. Under the
  registered rule all of those are shift-dependent (`0/100, 0/250, 0/560`): the registered run's 60,
  70 and 80 "passes" were exactly the convention-zero sectors. Under the corrected rule all pass.
* A three-point amplitude whose denominator vanished used to return zero. It now returns zero only
  when every bracket of that branch vanishes (the branch is not supported by that kinematics) and
  raises a singular point otherwise.
* The evaluations were 520 (G1) and 1,120 (G2, with the convention sectors), 1,640 in all, not
  "1,340 configurations"; with the convention sectors removed they are 520 and 910.

Rerun on the original seed: G1 `520/520`, G2 `910/910`, 0 singular. **Held-out seed 9406** (sign
convention frozen): G1 `60/60, 100/100, 150/150, 206/206` with 4 singular points at `n = 7`, G2
`100/100, 250/250, 560/560`. A post hoc parity check G3 (`A(λ̃, λ, −h) = A(λ, λ̃, h)`; my first
guess of a `(−1)ⁿ` sign was wrong at `n = 5`) passes `6/6, 20/20, 50/50, 112/112` on both seeds.
Parity is nearly built in here, because the two three-point amplitudes are each other's mirror with
sign `+1`, so G3 checks the recursion's bookkeeping more than the physics. Shift independence is
not an independent NMHV oracle, and no independent NMHV benchmark has been run.

**Second review (Aria).** Remaining fail-closed gaps are closed:
* The anti-MHV sign is now a recorded constant, `+1`. It is checked on its own calibration stream,
  not recalibrated on each test seed, so "frozen" is enforced by the program.
* Every planned point is evaluated on every configuration. A point that is singular for any
  configuration is discarded and redrawn, counted, within a budget of one discard per planned point;
  beyond that the run is INCONCLUSIVE.
* Parke–Taylor zero denominators, and three-point kinematics where both bracket sets vanish, are
  singular rather than zero. Invalid ranges are rejected, and sampler rejections are bounded and
  reported.

Rerun under these rules (all exact):

| Run | G1 (n = 4..7) | G2 (n = 5..7) | G3 parity | Singular points redrawn |
|---|---|---|---|---|
| Corrected rule, seed 4062 | `60/60, 100/100, 150/150, 210/210` | `100/100, 250/250, 560/560` | all pass | 2 (both at `n = 5`) |
| Corrected rule, held-out seed 9406 | `60/60, 100/100, 150/150, 210/210` | `100/100, 250/250, 560/560` | all pass | 1 (`n = 5`) |
| Registered rule, seed 4062 | `20/60, 20/100, 20/150, 10/210` | `0/100, 0/250, 0/560` | not run | 2 |

The singular points at `n = 5` are new under the stricter rules. Before, a degenerate three-point
factor was silently zero.

What it shows: tree-level gluon recursion runs exactly on QLF's Gaussian-rational spinor data,
NMHV included. What it does not show: anything new about QLF. The three-point amplitudes and their helicities were put in. The step that would
make this QLF's own is the helicity carrier (§10).

## 10. Helicity carrier: what every 3D perspective agrees on (registered before the run)

T1 left one gap: helicity `−π†yπ` needs the imaginary part `y` of a complex point, and no closure
object was known to supply it. Jim's lead: consider every 3D perspective on the 4D rejoining.

A closure is a closed walk on `ℤ⁴` (axes: gauge, x, y, z). It rejoins, so its displacement is zero,
but it still encloses an oriented area in each of the six coordinate planes, `A_ab` (the Lévy area,
an integer for a closed axis-step walk). That is a bivector. A 3D perspective picks one axis as
time. It then reads the bivector as two 3-vectors: `E` (areas in the planes containing the time
axis) and `B` (areas in the three planes that do not). Each perspective sees a different `E` and
`B`, and so a different imaginary part of `F = E + iB` (Riemann–Silberstein). One number survives
every choice: `E·B = ±Pf(A)`, with `Pf(A) = A₀₁A₂₃ − A₀₂A₁₃ + A₀₃A₁₂`. It is odd under a mirror,
even under time reversal (reversing the walk negates `A`), integer-valued, and nonzero only for a
closure that uses all four axes. These are the transformation properties of helicity, and of T1's
Gaussian twistors, whose helicity is an integer.

**Candidate:** the helicity of a closure is `Pf(A)`, the one part of its enclosed area that every
3D perspective agrees on. `B` in a chosen perspective is the candidate for `y`.

*Review note (Aria, PR #409), narrowing the registration text above:* `Pf` is not the only quantity
every perspective agrees on. `|E|² + |B|²`, the total squared area, is another (`norm_agree`). `Pf`
is the shared quantity that a mirror negates, so it is the one that can carry handedness. The
mirror-even invariant cannot.

Script: [`helicity_carrier.py`](helicity_carrier.py), all closures of length ≤ 8.

| | Prediction | Kill condition |
|---|---|---|
| **H0** | `E·B = ±Pf(A)` in each of the four perspectives, the sign fixed by the perspective. | Any mismatch. This is an algebraic identity, so it checks the code, not QLF. |
| **H1** | No closure shorter than 8 has `Pf ≠ 0`; at length 8 some do. | A shorter one, or none at 8. The first half is structural (four axes need eight steps). |
| **H2** | At length 8 the most common nonzero `\|Pf\|` (the mode) is 1: the shortest helicity-carrying closures are mostly helicity ±1, like a photon. | The mode is not 1. |
| **H3** | `Pf` and `−Pf` occur equally often at every length. | Any asymmetry. Forced by mirror symmetry, so this also checks the code. |

Measured without a prediction: the signed census (fold sign) restricted to `Pf ≠ 0`, which bears on
whether the histories that change sign are the helicity-carrying ones.

Not tested here: that `B` is T1's `y`, that is, that a closure's twistor built from `x + iB` has
helicity `Pf`. The spinor map from a bivector to `y` is the next step if H2 passes.

### 10a. Helicity carrier results

**H0, H1, H2, H3 all PASS** (run to length 10; the predictions were registered for length 8).

| length | closures | Pf = ±1 (each) | Pf = ±2 (each) | signed census, Pf ≠ 0 | full signed census `A_n` |
|---|---|---|---|---|---|
| 2, 4, 6 | 8, 168, 5120 | 0 | 0 | 0 | −8, 120, −2144 |
| 8 | 190,120 | 4,032 | 0 | −1,920 | 41,896 |
| 10 | 7,939,008 | 449,280 | 69,120 | +176,640 | −868,608 |

What it shows:

* Every 3D perspective sees a different `E` and `B`, and all of them agree on `E·B` (H0).
* The shortest helicity-carrying closures (length 8) all have helicity exactly ±1, equally often:
  the photon's values, with no 0 and no ±2 among them.
* Helicity ±2 first appears at length 10, about one sixth as often as ±1 there.
* In both lengths measured, the helicity-carrying sector at ±1 has the opposite sign to the full
  signed census (−1,920 against +41,896; +184,320 against −868,608). This was measured, not predicted.
  At length 10 the ±2 sector has the census's own sign.

What it does not show: that `B` is T1's imaginary part `y`, so that a closure's twistor built from
`x + iB` has helicity `Pf`. Nor does it show that the ±1 closures are photons. The values match;
the identification is a reading until the spinor map is built.

### 10b. Proved: the vacuum has no net action, area or helicity; perspectives agree only on helicity

Jim's reading (2026-12-14): *"absolute vacuum, no action. From this cube inaction is perceived as
action only by perspective interaction."* [`QLF_VacuumHelicity`](lean/QLF_VacuumHelicity.lean),
with no QLF-specific axioms (its footprints are Lean's `propext`, `Classical.choice` and
`Quot.sound`), proves the parts of it that are statements about closures. Here "the vacuum" means all
closures of a given length together:

| Theorem | Statement |
|---|---|
| `vacuum_net_action` | Every closure rejoins: zero net displacement on every axis. |
| `vacuum_net_area` | Summed over the vacuum, the area in every plane is zero. |
| `vacuum_net_helicity` | Summed over the vacuum, the helicity is zero. |
| `perspective_agree` | In each of the four 3D perspectives, `E·B = (−1)^t Pf`: all agree on a closure's helicity. |
| `perspectives_differ` | The `E` (and `B`) a perspective sees differ between perspectives on the same closure. |
| `helicity_needs_four_axes` | A closure that never moves along some axis has helicity zero. |
| `helicity_one_witness` | `+>-<^/v\` closes with helicity one. |

So the vacuum taken whole is inaction three times over (no action, no area, no helicity). A single
closure has a definite area Pfaffian, the candidate helicity, that every perspective shares up to
its orientation sign. Its field, the split into `E` and
`B`, exists only from a perspective. The census of §10a adds what the theorems do not: the shortest
helicity-carrying closures have length 8 and helicity ±1 only.

The vanishing sums come from a mirror symmetry of the closure set. That is the proof, and it is
also the limit: they hold for any set closed under a mirror, so they do not by themselves single out
QLF's vacuum. The physical identification (that `E`, `B` are electromagnetic fields and the
helicity-one closures are photons) stays a reading.

The four perspectives are four cuts of one a priori possibility ball (the `ℓ¹` ball of reachable
events) into a causal diamond, the diamond of [MultiParticle.md](MultiParticle.md) §1. Interleaving
two closures is that document's shared closure of intersecting diamonds, and §10d shows that count
is blind to relative helicity.

### 10c. Relative helicity: a joint count (registered before the run)

Jim: *"the count is only relative!"* By §10b, no count unchanged by a single mirror can see a
closure's helicity: mirrors along the time axis and along a space axis together balance every split.
The product of two closures' helicities survives every mirror, so it is the first place helicity can
change a count.

Joint count: for two helicity-carrying closures `w₁`, `w₂` of length 8, `S(w₁, w₂)` is the signed
census of their `C(16, 8) = 12,870` interleavings (each folds to `±I`). That is, it counts the ways
the two closures share one history, with phase. Script: [`helicity_coupling.py`](helicity_coupling.py),
3,000 random same-helicity pairs and 3,000 opposite-helicity pairs (seed 4064), each pair sharing its
first closure.

| | Question | Decision rule |
|---|---|---|
| **J1** | Does the mean of `S` differ between same-helicity and opposite-helicity pairs? | Couples if `\|z\| > 5`; no coupling seen if `\|z\| < 2`; otherwise undetermined. |

No direction is predicted. A coupling would make helicity a relative count, with physical content
by the rule that a claim must change a count. No coupling would mean this joint count is blind to it
too.

### 10d. Relative helicity result: no coupling, and why it is forced

**J1: no coupling seen.** Mean `S` is 33.55 for same-helicity pairs and 30.97 for opposite-helicity
pairs (standard deviations about 204), a difference of 2.59 with `z = 0.49` by the registered
independent-samples formula, and `z = 0.50` by the paired differences the design actually calls for
(each pair shares its first closure).

The null is forced, which the registration did not foresee. A mirror along the gauge axis (`+ ↔ −`)
applied to one partner only flips that partner's helicity. It changes no fold sign: gauge twists
fold as `±I`, and a closure has as many `+` as `−`. So `S(w₁, w₂) = S(w₁, mirror₀ w₂)` for every
pair. The script now runs this as a regression: `S(a, b) = S(a, mirror₀ b)` in 3,000 of 3,000
sampled pairs, with `Pf(mirror₀ b) = −Pf(b)` in all. It exits nonzero on any mismatch. The same holds for any
fold-based count over any number of closures with mirror-preserving weights, so **no Pauli-fold
observable sees the candidate helicity**. An observer-dependent weight that breaks the mirror could;
a handed reference is necessary for that, not sufficient for a physical helicity measurement.
Proved in [`QLF_VacuumHelicity`](lean/QLF_VacuumHelicity.lean), with no QLF-specific axioms:
`fold_blind_to_helicity` (on a closure, the gauge mirror keeps the Pauli fold and negates the helicity)
and `census_helicity_split` (the matrix census of closures of any length splits equally between
positive and negative helicity). The joint form is `joint_fold_blind`: in any interleaving of two
histories, gauge-mirroring only the partner's letters keeps the Pauli fold whenever the partner
closes, and negates the partner's helicity. So J1's null is a theorem: any signed count over
interleavings, `S` included, is identical for a partner and its opposite-helicity mirror, in
distribution and not only in mean. More generally, `mirror_invariant_blind`: any quantity that a
single mirror leaves unchanged totals the same over both helicities. A count that sees helicity
must change under every mirror, so it must carry a handedness of its own: helicity is measured only
relative to a handed reference, as a polarizer is.

What this says about the carrier: the fold treats the gauge axis as a phase, a scalar. Helicity
needs the gauge axis read as a direction, a time axis that a perspective chooses. That is Jim's
"action only by perspective interaction" in exact form. In the Hilbert-space image (the fold) the
helicity is absent, and it appears only when a perspective takes the gauge axis as geometry. A count
that sees helicity has to come from that perspective's geometry (areas, crossings, first passages
along the gauge axis), not from phases.

## References

* R. Penrose, "Twistor algebra", J. Math. Phys. 8 (1967) 345.
* M. Atiyah, M. Dunajski, L. Mason, "Twistor theory at fifty: from contour integrals to twistor
  strings", [arXiv:1704.07464](https://arxiv.org/abs/1704.07464).
* N. Arkani-Hamed, J. Trnka, "The Amplituhedron", JHEP 10 (2014) 030,
  [arXiv:1312.2007](https://arxiv.org/abs/1312.2007).
* N. Arkani-Hamed, Q. Cao, J. Dong, C. Figueiredo, S. He, "Hidden zeros for particle/string
  amplitudes and the unity of colored scalars, pions and gluons", JHEP 10 (2024) 231,
  [arXiv:2312.16282](https://arxiv.org/abs/2312.16282).
* R. Britto, F. Cachazo, B. Feng, E. Witten, "Direct proof of tree-level recursion relation in
  Yang–Mills theory", Phys. Rev. Lett. 94 (2005) 181602,
  [hep-th/0501052](https://arxiv.org/abs/hep-th/0501052).
* K. A. Meissner, R. Penrose, "The Physics of Conformal Cyclic Cosmology",
  [arXiv:2503.24263](https://arxiv.org/abs/2503.24263).

See also: [Theory_Of_Everything.md](Theory_Of_Everything.md) §6,
[TheContinuum.md](TheContinuum.md), [Colour_Closure.md](Colour_Closure.md),
[Forces_From_Three_Axes.md](Forces_From_Three_Axes.md).
