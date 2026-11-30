# Social principles: collective intelligence rather than collective stupidity

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Jim (2026-11-30): *"the aim is humanity acting with collective intelligence rather than collective
stupidity."* This page is the social rung that the foundations build toward. No new law is added.
Each principle below is a theorem in a stated model, derived from ZFA through
[`Requisite_Variety.md`](Requisite_Variety.md) (requisite variety, sufficient records, the limits of
inquiry), the abstraction principle P26, and the cooperative-closure stack in
[`Cooperative_Intelligence.md`](Cooperative_Intelligence.md). Each has its exception proved beside it.
The Lean module is [`QLF_SocialPrinciples`](lean/QLF_SocialPrinciples.lean), with no axioms. The
registry rows are C34–C38 in [`Principles.md`](Principles.md), and the ladder rung is §8a of
[`Principle_Ladder.md`](Principle_Ladder.md).

**Scope, stated once.** A theorem here is about the model: members as repertoires of closing
contributions, obligations as ledgers, records as functions. It becomes a statement about a real
society only when that society is encoded as closures by an encoding that could fail, and the
encoding is compared with what happens ([`Framing.md`](Framing.md) §2a, §4). Until then, the social
reading of each row is a **conjecture supported by a theorem**, labelled as such.

## What was already proved

The survey Jim posted listed these as addressed. Checked against the repository:

| Principle | Where | Theorem |
|---|---|---|
| Consensus without observation carries no information | [`QLF_CooperativeClosure`](lean/QLF_CooperativeClosure.lean) | `consensus_fallacy`, `unobserved_consensus_world_free`, `observed_consensus_sound` |
| Copying adds no independent support | same | `copy_adds_no_support`, `support_replicate_le` |
| Irreducible synthesis: parity needs everyone | same | `parity_resolves_iff`, `parity_irreducible` |
| Echo chambers resolve nothing a single member could not | same | `echo_chamber_blind` |
| Traditions survive complete turnover | [`QLF_CulturalExistence`](lean/QLF_CulturalExistence.lean) | `tradition_survives_turnover` |
| Every closure is cooperative | same | `closure_is_cooperative` |
| Welfare is reached by making the closure joint | [`QLF_PotentialGames`](lean/QLF_PotentialGames.lean) | `welfare_game_potential` |

## The five new principles

| ID | Principle | Stated on closures | What is proved | Exception or limit | Status |
|---|---|---|---|---|---|
| C34 | **Diversity is necessary for collective regulation** | A collective that closes every disturbance from its members' pooled repertoires needs as many distinct responses as there are disturbance ledgers | `requisite_variety_cooperation` (pool ≥ ledgers; pool ≤ sum of repertoires); `clones_add_no_variety`, `clone_collective_bound` (identical members pool to one repertoire); `diversity_regulates_what_no_member_can` (`v` and `<` together absorb `^` and `>`; neither alone can) | Variety counts ledgers, not people or opinions: members who differ only in ways no disturbance tests add nothing (P27, `one_response_absorbs_two_disturbances`). Diversity is necessary, not sufficient: the right responses must be in the pool | Proved in the model; social reading a conjecture |
| C35 | **Subsidiarity** | Every capable coalition contains an inclusion-minimal capable one, so an obligation can be closed by a part no part of which suffices | `minimal_capable_coalition` (no monotonicity assumed) | An irreducible obligation has no local resolution: for parity the only capable coalition is everyone (`irreducible_obligation_needs_everyone`). Minimal coalitions need not be unique (`minimal_coalition_not_unique`). Minimal membership is not minimal cost; a cost theorem is open | Proved (existence); social reading a conjecture |
| C36 | **Forgiveness is constraint release** | Dropping remembered constraints on a fixed candidate set never shrinks the cooperative options, and strictly expands them exactly when some option was blocked only by the released constraints | `constraint_release_expands_cooperation`, `forgiveness_enables_new_option` | What a release admits is exactly what a released constraint excluded (`released_options_were_excluded`). If that constraint guarded against exploitation, the release admits the exploitation (`unsafe_forgetting_admits`). Forgiveness that keeps accountability releases the grudge and keeps the safeguard | Proved, elementary; social reading a conjecture |
| C37 | **Replication adds no information** | Extending a collective record by any function of itself (repetition, summary, re-broadcast) leaves the uncertainty about every fact unchanged: `H(Y \| R, f R) = H(Y \| R)` | `replication_adds_no_information`, the Shannon form of `copy_adds_no_support` | One independent observation can remove what no volume of repetition can (`independent_evidence_can_resolve`). Measures of unresolved obligations, wasted effort and lost cooperation, which a full social entropy would need, are not defined | Proved; social reading a conjecture |
| C38 | **Synthesis exceeds selection among fixed alternatives** | If an obligation's ledger has ℓ¹ norm at least 2, no single contribution closes it, yet a composition does | `synthesis_exceeds_fixed_alternatives`, `synthesis_example` (`^>` is closed by neither `v` nor `<` alone, and by `v<`) | This changes the question Arrow's theorem (1951) answers, aggregating preferences over fixed alternatives, into constructing a new one. It does not contradict Arrow. Whether synthesis is available depends on the contributions: it is not guaranteed | Proved; governance reading a conjecture |

## How they fit together

The five rows are one fact seen from five sides. Equal and opposite action makes every obligation a
ledger to be cancelled. So:

- the variety a collective must hold is the variety of ledgers it faces (C34);
- some ledgers can be cancelled by a small part of the collective, and some only by all of it (C35);
- remembered constraints cut down which cancellations are allowed, and releasing them restores
  exactly what they excluded (C36);
- copying a record changes no ledger, so it cannot answer anything new (C37);
- composing contributions reaches ledgers that no single contribution reaches (C38).

The central social claim in Jim's survey is *a society becomes more intelligent not by making its
members think alike, but by increasing their capacity to synthesize their differences.* Its two
halves now have theorems behind them. Clones add no variety (`clones_add_no_variety`), and composition
closes what selection cannot (`synthesis_exceeds_fixed_alternatives`). The sentence as a whole stays a
conjecture about societies until a society is encoded and compared.

## Not yet proved

These are registered as open, with the gate each one needs.

| Principle | Gate |
|---|---|
| Comparative advantage | A model where specialization strictly enlarges the pooled repertoire under a budget |
| Social capital | Past closures lowering the cost of future ones, as a theorem about a cost measure |
| Fairness | A distribution measure over who takes part in closures, and a theorem about it |
| Freedom and power | Freedom as one participant's accessible closures, power as the change one participant makes to another's; extends C17 |
| Institutional persistence | Beyond `tradition_survives_turnover`: identity as an abstraction preserved under the replacement of every constituent closure |
| Social resilience | Redundant responses keeping C34's bound after members leave (C21) |
| Incentive compatibility | Private and collective objectives sharing a potential; `welfare_game_potential` is the start |
| Self-governance (Ostrom, *Governing the Commons*, 1990) | A rule arising from the network's own closures rather than from the modeller: the endogenous controller of the ladder's plan item 8 |
| Social entropy | Measures of unresolved obligations and lost cooperative capacity beyond Shannon entropy |

## The experiment

[`QuantumOS.md`](QuantumOS.md) rooms can test these rows without changing them: count needs closed,
obligations closed locally rather than escalated, recovery when a member leaves, and independent
contributions combined, rather than agreement or message volume. Each test should be pre-registered
with its kill condition before data is read ([`ScientificApproach.md`](ScientificApproach.md)).

Related: [`Requisite_Variety.md`](Requisite_Variety.md) · [`Cooperative_Intelligence.md`](Cooperative_Intelligence.md) ·
[`Game_Theory_QLF.md`](Game_Theory_QLF.md) · [`Memetics_QLF.md`](Memetics_QLF.md) ·
[`Principle_Ladder.md`](Principle_Ladder.md) · [`Principles.md`](Principles.md)
