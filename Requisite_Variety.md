# Requisite variety, sufficient records and the limits of inquiry

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

This page proves three foundational principles that the social principles in
[`Social_Principles.md`](Social_Principles.md) are built on. All three are in
[`QLF_RequisiteVariety`](lean/QLF_RequisiteVariety.lean), with no axioms. Their registry entries are
P27–P29 in [`Principles.md`](Principles.md), and they sit on rungs 4 and 9 of
[`Principle_Ladder.md`](Principle_Ladder.md).

The starting point is one theorem that is already proved. A response `r` absorbs a disturbance `d`
exactly when `d ++ r` closes, and that happens exactly when the two signed ledgers cancel:
`A(d) + A(r) = 0` (`regulation_iff_closure`, from `query_answer_iff_closure` in
[`QLF_ClosureInference`](lean/QLF_ClosureInference.lean)). Equal and opposite action is the
whole content. Everything below follows from it, together with finite counting.

## 1. Requisite variety (P27)

Ashby (1956, *An Introduction to Cybernetics*, ch. 11) stated the law of requisite variety: *only
variety can absorb variety*. If outcomes are produced from disturbances and responses, and for each
response different disturbances give different outcomes, then

`|D| ≤ |outcomes| · |responses|`.

The counting is Ashby's. Here it is proved in finite form (`ashby_law`, `variety_bound`), and perfect
regulation, where every disturbance is held to one goal, needs `|responses| ≥ |D|`
(`perfect_regulation_needs_variety`).

On closures, the outcome is the residual ledger `A(d) + A(r)`. That residual and the response together
determine `A(d)`, so for **every** regulator, with no hypothesis at all,

`|ledgers of D| ≤ |residual ledgers| · |responses used|` (`ashby_on_closures`).

| Result | Theorem |
|---|---|
| A regulator that closes every disturbance uses at least as many responses as there are disturbance ledgers | `requisite_variety_from_balance` |
| The bound is tight: the ledger regulator `d ↦ wordOf(−A(d))` closes everything with exactly that many | `requisite_variety_tight`, `ledger_regulator_closes` |
| A response is at least as long as the ℓ¹ norm of the ledger it absorbs | `response_length_ge` |

**Exceptions and limits.**

- **The variety that counts is the ledger, not the disturbance.** `^>` and `>^` are different
  disturbances, but `v<` absorbs both (`one_response_absorbs_two_disturbances`). Abstraction (P26)
  lowers the requisite variety to the number of classes that matter.
- **Composition supplies variety, and length pays for it.** Eight primitive twists regulate every
  ledger, because the responses are composed. The cost moves into length: absorbing a ledger of norm
  `n` takes at least `n` twists (`response_length_ge`; compare P14, distance equals delay). So
  requisite variety becomes requisite capacity.
- **Phase is not regulated here.** Regulation in this module means count balance. A goal that
  includes the Pauli phase asks for more, since one inventory can fold to opposite phases (P24). That
  stronger form is open.
- **No successor rule.** The words here are unrestricted count-balanced words. They do not enforce
  the runtime successor rule of [`QLF_Agency`](lean/QLF_Agency.lean) (no twist directly followed by its
  conjugate). In this model a single `^` is absorbed by `v`, but `^v` violates that rule. This is a
  scope boundary, not a contradiction: under the rule the response set changes, and the bounds
  would have to be restated for it. The same holds for P29's closure queries.

## 2. Sufficient abstraction (P28)

The abstraction theorem (P26) says that lost information leaves an abstraction. This section says
which abstractions are **useful**: those that keep what predicts. It is the deterministic case of the
information bottleneck (Tishby, Pereira and Bialek, 1999).

For a record `D` and an observable `O` under any measure `p`, define the predictive loss as
`H(D, O) − H(D)`, which is the conditional entropy `H(O | D)` (`predictiveLoss_eq_condEntropy`).

| Result | Theorem |
|---|---|
| Data processing: a record never predicts better than the history it abstracts | `predictive_loss_nonneg` |
| The loss is zero exactly when `O` descends through `D` on the support | `abstraction_preserves_predictive_information_iff` |
| An invariant loses nothing under any measure; forgetting a relevant distinction always costs | `invariant_preserves_predictive_information`, `forgetting_relevant_distinction_costs` |
| The signed ledger predicts every closure query with no loss, although it forgets the route | `ledger_sufficient_for_closure` |
| On a fully supported family (every history has positive mass), a record predicts every closure query losslessly exactly when it refines the ledger | `ledger_minimal_sufficient` |
| Relabeling by an injective map does not change entropy | `entropy_pushforward_injective` |

So **the ledger is the minimal sufficient statistic of closure**, under full support. Without full
support the "only if" fails globally: if all the mass sits on one history, a constant record loses
nothing about any query, yet it does not separate two histories with different ledgers. What survives
is refinement on the histories of positive mass, which is what
`abstraction_preserves_predictive_information_iff` states. Closure forgets the route
(`closure_forgets_route`), and nothing that closure can ask about is lost by forgetting it. *Useful
forgetting* in this exact sense is a theorem. Reading it as "intelligence grows by forgetting what does
not matter" is a reading.

**Exceptions and limits.** Relevance is relative to the observable: the same record can be sufficient
for one `O` and lossy for another. The stochastic bottleneck (trading `I(T;X)` against `I(T;Y)`) is
not formalized. Neither is the general fact that conditioning on more cannot raise entropy. Only the
deterministic cases are proved.

## 3. The limits of inquiry (P29)

[`QLF_ClosureInference`](lean/QLF_ClosureInference.lean) §5 already proves that an experiment is a
query and that a further record refines what can be told apart
(`query_refinement_distinguishes_models`). This section adds two bounds.

| Result | Theorem |
|---|---|
| Phase-blind closure queries tell two histories apart exactly when their ledgers differ | `closure_queries_see_exactly_ledger` |
| An adaptive yes/no inquiry of depth `k` separates at most `2^k` classes | `Inquiry.inquiry_bound` |
| So identifying `N` models needs depth at least `log₂ N` | `Inquiry.identification_needs_depth` |

The second result is Ashby's law in reverse: the variety of answers must match the variety of models.
Adaptivity, meaning choosing each question from the previous answers, does not beat `2^k`.

**Exceptions and limits.** Models that agree on every admissible query stay *undetermined*, not
impossible ([`Framing.md`](Framing.md) §4). Closure queries without phase cannot see the route.
Phase-sensitive tests see more: the gauge twist on one body passes every phase-blind test
(`phase_is_needed`, [`QLF_ObservationalEquivalence`](lean/QLF_ObservationalEquivalence.lean)).
What one question is expected to tell is the entropy of its answer (P41, `inquiryValue_eq`,
[`QLF_LatentPrediction`](lean/QLF_LatentPrediction.lean)); optimal design over sequences of questions is not formalized. Reading this as *science is
the universe interrogating itself* is a reading.

Related: [`Social_Principles.md`](Social_Principles.md) · [`Viable_System_QLF.md`](Viable_System_QLF.md) · [`Principle_Ladder.md`](Principle_Ladder.md) ·
[`Principles.md`](Principles.md) · [`ScientificApproach.md`](ScientificApproach.md)
