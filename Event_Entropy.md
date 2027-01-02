# What an event forgets: entropy, memory and probability at the macro level

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Jim (2027-01-02) asked for "event entropy and memory generalization and probability the macro level",
with priority to collective intelligence and information theory.

**The answer in one paragraph.** An event can happen in many ways, and it does not record which. The
logarithm of that number is the event's entropy. The same number does three jobs. It sets how likely
the event is, it is what the event forgets, and it is how much further a memory of events reaches than a
memory of histories. Forgetting the right things is therefore what makes the large scale predictable
and what lets a memory apply to something it has never met. A group gets the same benefit, faster, when
its members bring independent experience to one shared abstraction.

The proofs are in [`QLF_EventEntropy`](lean/QLF_EventEntropy.lean), with no QLF axioms. Registry entries:
P64 to P67 (proved) and C53 (minds and societies, conjecture) in [`Principles.md`](Principles.md).

## 1. The entropy of one event

Let a record `D` turn each history into an event. If `W` of `M` equally likely histories give the event,
then it **tells** `log(M/W)` and **forgets** `log W`.

- **The two always add to the same total**, `log M`, for every single event (`told_add_forgotten`). The
  average of this over events is the chain rule already proved in
  [`QLF_RecordForgetting`](lean/QLF_RecordForgetting.lean).
- **Odds are entropy differences.** The odds of two events are `exp(S₁ − S₂)` (`macro_odds`). So the
  likelier event is the one that tells less and forgets more (`likelier_forgets_more`).
- **Forgetting further never lowers it** (`event_entropy_grows`), and independent events add
  (`independent_events_add`).

This is Boltzmann's count, read one event at a time. What QLF supplies is the record: closure is an event
that erases its route ([`Entropy.md`](Entropy.md), P26e in [`Principle_Ladder.md`](Principle_Ladder.md)).

## 2. A closure tells a logarithm and forgets the rest

Take all `8^L` twist histories of length `L = 2n` at equal weight. The event is that the history closes.

**What closing tells lies between `log((L+1)(L+2)/4)` and `4 log(L+1)` nats, out of `L log 8`**
(`closure_told_bounds`). Its share of the history therefore tends to zero
(`closure_share_told_tendsto_zero`).

| Length `L` | Lower bound | Exact | Upper bound | Whole history | Share told |
|---|---|---|---|---|---|
| 2 | 1.10 | 2.08 | 4.39 | 4.2 | 50 % |
| 16 | 4.34 | 5.82 | 11.33 | 33.3 | 17 % |
| 100 | 7.85 | 9.43 | 18.46 | 207.9 | 4.5 % |

The upper bound has a short reason. Cut a history in half. The halves close when their ledgers are
opposite, and there are at most `(2n+1)⁴` ledgers for `8ⁿ` halves, so many halves must share one
(`closure_ways_lower`). The same smallness of the ledger does the work in §4.

## 3. Probability at the macro level

Repeat an event `n` times independently, with any fixed weights.

- **Averages settle.** The runs whose average misses its mean by `ε` or more weigh at most
  `variance/(nε²)` (`macro_law`, Chebyshev's inequality).
- **So frequencies become facts.** The frequency of an event settles on its weight, with the miss bounded
  by `1/(4nε²)` (`macro_frequency`). A macro probability is a count that no longer depends on which
  histories happened.
- **Equal and opposite action is the macro norm.** With all twists equally likely, the net action per step
  along each axis settles on zero (`macro_balance`).

The last point needs care. Almost every long history is *nearly* balanced per step, yet histories that
balance *exactly* become rare: their share is at most `4/((L+1)(L+2))` (`returnWeight_le`,
[`QLF_PolyaTransience`](lean/QLF_PolyaTransience.lean)). So balance on the large scale is what nearly every
way gives and is no evidence of closure. Closure is the exact statement, and it is the selective one.

**The exception is copying.** If all `n` events are one event repeated, the frequency is `0` or `1` at every
size (`copied_events_do_not_average`). Size does not make a macro law. Independence does.

## 4. Why a memory that forgets can generalize

A memory meets `N` independent events and keeps, for each, its class and an answer. Then a new event comes.

- **Few classes, little that is new.** With `K` classes, the chance that the new event falls in a class not
  met before is at most `K/(N+1)`, whatever the weights are (`unseen_le`).
- **Then one learner is enough.** Answer as the matching memory did. If the answer depends only on the
  class, the error is at most `K/(N+1)` (`memory_generalizes`). The learner is told neither the rule nor the
  weights.
- **A memory that forgets nothing recognizes almost nothing.** With `M` equally likely histories kept whole,
  a new one has been met before with chance at most `N/M` (`rote_unseen_ge`). On a class it has not met, any answer can
  be wrong: some rule fits all the experience and contradicts it (`unseen_undetermined`).
- **The gain is the event entropy.** If every event has entropy `S`, then `K = M e^(−S)`
  (`unseen_le_entropy`). Each nat forgotten divides the experience needed by `e`.

**The ledger is such a memory.** Histories of length `L` have at most `(2L+1)⁴` ledgers. Every question the
ledger settles is learned with error at most `(2L+1)⁴/(N+1)`, for any weights (`ledger_generalizes`).
Whether a history will close with a given continuation is one of those questions
(`closure_is_ledger_question`). Whole histories of length 16 number `8^16 ≈ 2.8 × 10¹⁴`; their ledgers number
at most 1,185,921.

**Forgetting the wrong thing does lasting harm.** If the memory merges two events that need different
answers, every learner errs with at least the smaller of their weights, and no amount of experience helps
(`overgeneralizes`). That is the structure of a stereotype. The rule for what may be forgotten is the
one in P26b and P28: a distinction may go exactly when the answer does not depend on it.

## 5. Collective intelligence

A group of `m` members with `N` experiences each, sharing what they keep, meets an unseen class with chance
at most `K/(mN+1)` (`pooled_memory`). Three conditions carry the result, and each one fails on its own:

| Condition | If it fails | Proof |
|---|---|---|
| **Independent experience** | `m` copies of one member's experience meet exactly the classes one member met | `copied_memory`, `copied_events_do_not_average` |
| **A common abstraction** | Members who forget in different ways can end with different classes, and their records do not add up | `idiosyncratic_forgetting_separates` ([`Forgetting_Merges_Perspectives.md`](Forgetting_Merges_Perspectives.md)) |
| **An abstraction that keeps what matters** | The group shares a permanent error, however large it is | `overgeneralizes` |

So diversity belongs in the experience, and agreement belongs in the vocabulary. The third row is where
dissent earns its place: pooling cannot find an error that the shared abstraction itself contains, and a
member who kept the lost distinction can.

## 6. What is known, and what is conjecture

The mathematics of §1, §3 and §4 is standard. The missing-mass bound goes back to Good (1953); Berend and
Kontorovich ([arXiv:1111.2328](https://arxiv.org/abs/1111.2328)) give the sharper `K/(eN)`.

**C53 (conjecture).** *Minds and societies generalize by keeping event classes and losing routes, and their
reach grows with the entropy forgotten.* Retrospective context, none of it a test of QLF:

- Richards and Frankland (*Neuron* 2017) argue that forgetting detail is what lets memory generalize, and
  compare it with regularization ([summary](https://www.eurekalert.org/news-releases/795978)).
- Sun, Advani, Spruston, Saxe and Fitzgerald (*Nature Neuroscience* 2023) model memory transfer between
  brain systems and propose that "memories only consolidate when it aids generalization"
  ([paper](https://pmc.ncbi.nlm.nih.gov/articles/PMC10400413)). That matches the boundary in §4 between
  forgetting that helps and forgetting that harms.
- Lorenz, Rauhut, Schweitzer and Helbing (*PNAS* 2011, 144 people) found that "even mild social influence
  can undermine the wisdom of crowd effect" ([paper](https://pmc.ncbi.nlm.nih.gov/articles/PMC3107299)). That
  agrees with the copying exception.

**A test that could fail.** Teach people or models a rule on items of fixed length, once where the rule
depends on a feature with few classes and once with many, at equal numbers of examples. C53 predicts that
error on new items follows the number of classes and not the number of distinct items. It fails if item
count predicts error better. It has not been run. Earlier tests of conjectures of this kind mostly failed
([`Conjecture_Tests.md`](Conjecture_Tests.md)).

## 7. Exceptions and limits

- **Weights and independence are inputs.** §1 and §2 use equal weights. §3 and §4 allow any weights, but the
  new event must be drawn like the old ones. If the world changes, the bound says nothing.
- **Counts carry no phase.** Nothing here concerns amplitudes. The macro laws are about frequencies of
  events that have closed, not about interference between ways that have not.
- **The bound in §4 is an upper bound.** A rote memory can also do better than chance if it is allowed to
  compare histories. Comparing by what they share is already an abstraction.
- **The abstraction is supplied.** §4 says which memories generalize. It does not say how a mind or a network
  finds one. [`JEPA_QLF.md`](JEPA_QLF.md) reports a learner that did not fully find the ledger.
- **Information here is not meaning.** The entropy of an event counts ways. It does not rank events by worth
  ([`Information_Selection.md`](Information_Selection.md)).

## See also

- [`Entropy.md`](Entropy.md), [`Information_Physics.md`](Information_Physics.md): the other entropies in the
  framework.
- [`Rationalization.md`](Rationalization.md): the same forgotten entropy as the room for a made-up story.
- [`Requisite_Variety.md`](Requisite_Variety.md), [`Social_Principles.md`](Social_Principles.md): why variety
  has to come from different members.
