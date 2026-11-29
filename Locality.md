# Locality in QLF: null intervals, shared closure, perspective boundaries, no signalling

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal
> and opposite quantum logical action with zero free energy, the principle of QLF.

Tracking issue: [#315](https://github.com/rhovision-org/quantum-logical-framework/issues/315).
Lean: [`QLF_LocalityDefinitions`](lean/QLF_LocalityDefinitions.lean) (gates L0, L1) and
[`QLF_PerspectiveLocality`](lean/QLF_PerspectiveLocality.lean) (gates L3, L5). Neither module
uses an axiom. The footprints are in [`QLF_AxiomAudit`](lean/QLF_AxiomAudit.lean) and
[`axiom_footprints.expected.json`](lean/axiom_footprints.expected.json).

The aim is to establish which of Einstein's locality principles follow from QLF, prove those, and
name what is still assumed. Three properties are kept apart until a theorem joins them:
**ZFA** (count balance, hence Pauli closure), **null** (zero Minkowski interval), and **causal
locality** (no influence outside the future cone, and operational no-signalling).

## 1. Result in one paragraph

In **QLF's two-body operator representation** (twists as Pauli matrices on independent tensor
factors, Born weights), locality holds at the level of **local statistics**, for every joint
state, entangled ones included. Whatever one body does, in whatever number of steps and however
those steps interleave with the other body's, the other body's expectations do not change
(`perspective_locality`), and its outcome probabilities, which are real and nonnegative for dichotomic observables and
normalized for unit-norm states (`probT_sum` gives the squared norm in general), do not depend on the remote setting (`no_signalling_typed`). Relative to any finite
complete state `λ` distributed independently of the settings, no factorizable model reproduces
the correlations (`no_factorizable_model`). Correlations come from **outcome dependence** (`singlet_outcome_dependent`) and
reach Tsirelson's `2√2` (`singlet_saturates`). Operationally, parameter independence holds. With the operator state taken as the complete
state, the conjunct of Bell factorization that fails is outcome independence (Jarrett 1984). In
the tick reading of spacetime, a **closure is timelike** (a rest mass) and **null histories never
close**. A shared closure can join two endpoints that are spacelike and that no history joins
(`no_history_connects`). The closure census, used as a global post-selection filter, **signals**
(`census_postselection_signals`), so it is a counterexample to that measure. The joint verdict is
not reconstructible from either body's record
([`QLF_SharedReality`](lean/QLF_SharedReality.lean) `zfa_not_from_one_body`), but that theorem
does not give the distribution of locally accessible records; a census measure whose marginals do
not signal is still owed. A pre-registered census measure, `M1` in
[Substrate_Measure.md](Substrate_Measure.md) ([`QLF_SubstrateMeasure`](lean/QLF_SubstrateMeasure.lean)),
supplies one for free pairs: it weighs every pair of ways by its signed joint-closure value, does
not signal, reaches `2√2`, and equals `probT` on the singlet. It rests on three named inputs (a
square-root normalization, a uniform moment form, and the pair birth), so the substrate measure
`μ_QLF` stays open (§6, issue [#318](https://github.com/rhovision-org/quantum-logical-framework/issues/318)).

## 2. Einstein vindicated, and where

Three notions of locality have to be kept apart, because the proofs reach them differently.

1. **Operational marginal invariance (no-signalling).** Local statistics do not change with
   remote operations or settings. **Proved**, in QLF's two-body operator representation
   (`perspective_locality`, `no_signalling_typed`).
2. **Parameter independence conditional on a complete state `λ`.** This depends on what `λ` is.
   QLF has not specified its complete state. With the operator state as `λ` it holds. For a
   hidden `λ` it is model-dependent: `no_factorizable_model` excludes every finite-`λ` model in
   which parameter and outcome independence both hold, under measurement independence.
   **Not settled.**
3. **Causal or ontic locality.** No physical influence crosses a spacelike gap. **Not
   established.** Operational no-signalling is compatible with ontic nonlocal influence (Bohmian
   mechanics is the standard example), so (1) does not prove (3). In QLF, (3) is a reading.

With that separation, here is what QLF says about Einstein's three positions.

| Einstein | What QLF proves | Verdict |
|---|---|---|
| **No spooky action at a distance.** Born–Einstein letters, 3 March 1947: *spukhafte Fernwirkung* | In the operator representation, nothing done to one body changes the other body's statistics, whatever the entangled state, however many steps, in any interleaving (`perspective_locality`). Remote settings do not shift local probabilities (`no_signalling_typed`). In the tick reading, no history joins the spacelike endpoints of a shared pair (`no_history_connects`) | **Vindicated operationally.** No action at a distance is usable or observable as a signal (notion 1). Whether any ontic influence exists (notion 3) is not settled by these theorems. |
| **Local action.** Einstein, *Quanten-Mechanik und Wirklichkeit*, Dialectica 2, 320 (1948): what is done to S₁ has no immediate effect on S₂ | The same theorems for S₂'s statistics. In the tick reading, every history also stays in its own future cone, one axis step per tick (`tick_causal`), and nullity is Lorentz invariant (`null_lorentz_invariant`) | **Vindicated for local statistics** (notion 1), in the representation and the tick reading. The L2 bridge (why the tick reading is spacetime) is open. |
| **Quantum mechanics is incomplete.** EPR, Phys. Rev. 47, 777 (1935) | QLF treats the Hilbert-space description as a rendering of an underlying history substrate, which agrees with Einstein in stance. The completion Einstein hoped for, local pre-existing values with factorized responses, is excluded: under measurement independence, no such finite-`λ` model reproduces the correlations (`no_factorizable_model`, Bell's result) | **Agrees in stance.** The completion Einstein expected is ruled out by Bell, which QLF respects. |

**What his relativity contributes.** The two halves of a pair leave one event, and each travels a
null leg from it: each leg has zero interval even though time and distance both grow
(`null_legs_from_one_event`, `straight_run_null`). The endpoints are spacelike to each other, and
no history joins them. The common event lies in the past light cone of both endpoints. That
geometry is the setting for no-signalling. It does not explain the correlations. A shared past
event that carries locally factorized values cannot produce Bell-violating correlations under
measurement independence (`no_factorizable_model`). What QLF adds is that the shared closure is
one joint, non-factorizable fact (`shared_closure_not_factorizable`). Whether that joint fact,
read only through each body's own record, yields the quantum statistics without signalling is
issue [#318](https://github.com/rhovision-org/quantum-logical-framework/issues/318). The legs do
not make the endpoints null-separated: their interval is `−4|x|²`.

What Einstein lost was the assumption that a pair has two separate real states, one per body. In
QLF the pair's closure is one joint fact, and neither body's record decides it
(`zfa_not_from_one_body`). Einstein's locality survives as operational no-signalling (notion 1),
and his separability of states does not.

## 3. Vocabulary

| Term | Definition | Where |
|---|---|---|
| Shared closure | `countBalanced (a ++ b)` | [`QLF_LocalityDefinitions`](lean/QLF_LocalityDefinitions.lean) (`ER_EPR_QLF.SharedClosure` in twist form) |
| Prefix reachability | `a <+: b` | [`QLF_ReachableEvent`](lean/QLF_ReachableEvent.lean) |
| Prefix-spacelike | neither is a prefix of the other. This is what [`ER_EPR_QLF`](lean/ER_EPR_QLF.lean) calls `Spacelike` | `PrefixSpacelike` |
| Tick displacement | `(|h|, right−left, up−down, slash−backslash)`: one tick per step, and net spatial displacement | `tick` |
| Interval | `t² − x² − y² − z²` = `Form.interval` = `det` of the Hermitian state | `interval`, `tickForm_interval` |
| Local statistic | expectation of an `A`-observable in the **globally evolved** two-body state | `expect (onA X) (jointFold w *ᵥ ψ)` |
| No-signalling | `A`'s outcome marginal is independent of `B`'s setting | `no_signalling` |

The **tick reading** is the repository's own reading of time as an event count
([`QLF_CausalInterval`](lean/QLF_CausalInterval.lean) `intervalVolume`, the Kitada clock,
and the time axis of [`QLF_LightCone`](lean/QLF_LightCone.lean)). Gauge twists take a tick and
move nowhere. Why this reading is the operational spacetime separation is the **L2 bridge**, and
it is open. The geometric statements in §4 and §5 are about the reading.

## 4. Pre-registered predictions and results

The predictions were frozen in the issue body before the Lean for them was written. All eight
came out as predicted.

| # | Prediction | Result | Theorem |
|---|---|---|---|
| P1 | Every history is in the closed future cone | **holds** | `tick_causal`, `tick_not_spacelike` |
| P2 | A nonempty closure is strictly timelike | **holds** | `closure_timelike` |
| P3 | A straight run is null, with time and space both nonzero (Test A) | **holds** | `straight_run_null` |
| P4 | Pair-born halves close together, their endpoints are spacelike, and no history joins them (Test C) | **holds** | `pair_shared_closure`, `pair_endpoints_spacelike`, `no_history_connects`, `up_down_pair` |
| P5 | Reachable ⇒ causal. The converse fails, and prefix-spacelike ⇏ spacelike | **holds** | `reachable_causal`, `causal_not_reachable`, `prefixSpacelike_not_spacelike` |
| P6 | The census conditioned on Bob's setting signals | **signals** (predicted) | `census_postselection_signals` |
| P7 | Local expectations depend only on the local projection, for every joint state (Tests D, F) | **holds** | `perspective_locality`, `local_expectation_local` |
| P8 | No-signalling holds, and outcome independence fails on the singlet | **holds** | `no_signalling`, `singlet_outcome_dependent`, `locality_profile` |

Added after review (not pre-registered; proofs, not tests): typed probabilities
(`probT_nonneg`, `probT_sum`, `no_signalling_typed`) and the `λ`-relative Bell bound
(`chsh_factorizable_le`, `no_factorizable_model`).

## 5. What each result means, and what it does not

**Closures are massive, light is open.** Under the tick reading, count balance sets the spatial
displacement to zero while the clock advances, so a nonempty closure has interval `|h|² > 0`
(`closure_timelike`). That matches [`QLF_Inertia`](lean/QLF_Inertia.lean): a rest mass is a
closed null circulation. A null history has to move one axis unit per tick in one direction, and
`null_not_closed` shows it never closes. The draft target "radiative ∧ ZFA ⇒ null" therefore has
no nonempty instance. The target that replaces it is that **light is the open half of a shared
closure**: two null halves born at one event that close jointly.

**The signed reading is degenerate.** Read the gauge axis as a signed coordinate
([`QLF_EdgeSign`](lean/QLF_EdgeSign.lean) `position`) and every closure goes to the zero vector
(`zero_displacement_degenerate`). There, "ZFA ⇒ null" holds only because the interval of `0` is
`0`. That map cannot serve as the L2 bridge.

**`ER_EPR_QLF`'s `Spacelike` is an order relation.** The primordial pair `[plus]`, `[minus]` is
prefix-incomparable, and both halves land on the same tick event
(`prefixSpacelike_not_spacelike`). Its `no_ftl_in_epr` is the second conjunct of the
`ERBridge` definition, which is bookkeeping and says nothing about signalling. The signalling
content is in §5 of this doc ("Locality of statistics").

**A shared closure across a spacelike gap.** This is a formal conjugate construction. That physical
pairs are born this way is the separate shared-pair birth posit (PR #219), which no theorem here
assumes or proves. Halves `ts` and `ts.map conj` always close together
(`pair_shared_closure`). When they have moved, their endpoints are separated by `(0, 2x)`, which
is spacelike, and no history has that displacement (`no_history_connects`). So a shared closure
is a relation that no causal history carries. That is the substrate form of "correlation without
a channel". It does **not** make the endpoints null-separated: their interval is `−4|x|² < 0`.

**Locality of statistics.** The global two-body fold factorizes into the bodies' own folds
(`jointFold_factorizes`, from `indexed_factors_commute`), and every twist word folds to a unitary
(`fold_unitary`). `A`'s expectation is defined on the globally evolved state, yet it equals the
initial expectation of `A`'s Heisenberg-evolved observable (`local_expectation_local`). Hence
`perspective_locality`: two global histories with the same `A`-projection give `A` identical
statistics for **every** joint state. The theorem has content because the restriction is not
vacuous: one `B` token flips `B`'s own `σz` expectation from `1` to `−1`
(`perspective_locality_nontrivial`). This strengthens [`QLF_SharedReality`](lean/QLF_SharedReality.lean)
§5, which proved projection invariance for chosen record maps on independent bodies. Here the
statistic comes from an entangled global state. The dynamics is still a product of local
twists on independent tensor factors, so the theorem says nothing yet about interacting ZFA
evolution or a dynamically reconstructed boundary.

**Typed probabilities.** `prob` accepts any matrix and any `α`, so `no_signalling` is a weight
identity. For `Dichotomic` observables (Hermitian, `X² = 1`) and outcomes `±1`, the weights are
real and nonnegative (`probT_nonneg`) and sum to the squared norm `⟨ψ,ψ⟩`, which every history preserves, so they are probabilities for unit-norm `ψ`
(`probT_sum`). `no_signalling_typed` is no-signalling as a probability statement.

**Bell audit.** Bell's factorization is conditional on a complete state `λ`.
`chsh_factorizable_le` proves that every model with a finite space of complete states, `λ`
distributed independently of the settings (measurement independence), and factorized responses
`E(x,y|λ) = a_x(λ) b_y(λ)` with `|a|, |b| ≤ 1`, has `|CHSH| ≤ 2`. The singlet's operator
correlations reach `2√2` ([`QLF_JointClosure`](lean/QLF_JointClosure.lean) `singlet_saturates`),
so `no_factorizable_model`: no such model reproduces them. Given measurement independence,
factorization fails at **every** finite `λ`. Operationally, parameter independence holds
(`no_signalling_typed`). Which conjunct fails at a hidden `λ` depends on the model. Taking the
operator state itself as `λ` (the orthodox completeness reading), it is outcome independence:
`P(+,+) = 0` while `P(+) = P(+) = 1/2` (`singlet_outcome_dependent`). No joint value assignment
exists for `σz` and `σx`, because they anticommute
([`QLF_Tsirelson`](lean/QLF_Tsirelson.lean) `chsh_classical` is the commuting case). **Bell's
theorem is not evaded.** What QLF owes is a statement of its complete state, and that is open.
Finite `Λ` is a restriction of this formalization.

**The census signals.** Count joint closures uniformly, conditioned on the words Bob may use. With
one twist each, both of Bob's settings admit 2 joint closures, but Alice's count for `slash` is `1`
under `z` and `0` under `x` (`census_postselection_signals`). Conditioning on a joint closure is
post-selection on a joint fact. [`QLF_ClockIntervention`](lean/QLF_ClockIntervention.lean)
`record_signals` is the same failure for a naive record. The resolution is not a new rule. The
joint verdict is not a function of either body's record (`zfa_not_from_one_body`), so the
conditioning can only be done where both records meet, inside the common future. That is a
non-reconstructibility result. It does not supply the distribution of Alice's locally accessible
records, so P6 stands as a counterexample to the proposed census measure. That Alice's statistics
before the records meet are the operator-layer ones, which do not signal, is the bridge owed in
issue [#318](https://github.com/rhovision-org/quantum-logical-framework/issues/318).

## 6. Scope and what is open

* **Representation result.** The probabilities in `QLF_PerspectiveLocality` are Born weights on the
  twist operator algebra. A census-level measure that is no-signalling and reproduces these
  correlations has not been constructed. P6 shows that plain uniform counting over joint closures
  is not that measure.
* **Measurement independence** is a modelling input. Settings and state are independent variables
  in every theorem.
* **The substrate measure.** The target is a measure `μ_QLF` over admissible histories, built
  only from what each perspective holds, whose marginals satisfy
  `Σ_B P_μ(A,B|a,b) = P_μ(A|a)` for every remote context while reproducing the quantum
  correlations. P6 shows uniform counting over joint closures is not it. The candidate `M1`
  ([Substrate_Measure.md](Substrate_Measure.md)) meets the four targets on free pairs with
  spatial settings; single-twist settings are classical under it (`alphabet_chsh_le_two`). Its
  normalization, moment form and pair birth are inputs, and interacting histories and multi-twist
  ways are not covered.
* **L2: why the tick reading is spacetime.** This is open. The shared-pair birth posit (PR #219) is
  the physical input to "light is the open half of a shared closure".
* **L2b: from open null strands to completed light interactions.** Only ZFA events occur, so a null
  strand is physical only as part of a completed closure (emission and absorption). Which
  closures realize a light exchange, and that their open legs are the null strands of §5, is an
  open bridge.
* **Complete state.** QLF has not specified its complete state `λ`; the Bell audit above is
  relative to that choice.
* **Accessibility.** The two-body split is given. Where a perspective boundary comes from is open
  ([`Holography_Audit.md`](Holography_Audit.md) §5).
* **L4, L6, L7** are not attempted here. L6 has its ingredients:
  [`QLF_HolographicArea`](lean/QLF_HolographicArea.lean) `pair_local_of_steps` gives range `≤ 2k`
  for pairs of age `k`, and `tick_causal` is its Minkowski form. The premise still to replace in
  [`QLF_LocalAreaLaw`](lean/QLF_LocalAreaLaw.lean) is a pair age bounded independently of the
  region.

## 7. Overclaims to avoid

* "Null means zero distance" (`null_not_zero_time`, `null_not_zero_space`).
* "Shared closure means zero Minkowski separation" (`pair_endpoints_spacelike`).
* "No-signalling is Bell locality" (§5, Bell audit).
* "QLF locality is derived from the closure census" (it is proved in the operator representation; the census measure `M1` reproduces it on free pairs with named inputs, [Substrate_Measure.md](Substrate_Measure.md)).
* "No-signalling proves there is no ontic action at a distance" (§2, notion 3).
* "The shared event explains the correlations" (§2).
* "QLF evades Bell's theorem".
* "`no_ftl_in_epr` proves no-signalling".
