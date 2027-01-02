# Why rationalization closes wrong conclusions

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Jim (2026-12-27) asked *"why rationalization closes wrong conclusions in people and llms and the fuzzy
realm of the quantum"*, and added that it relates to memory and entropy.

**The answer in one paragraph.** Closure shows that the two sides balance. It does not show which side
came first. If the support may be made up after the conclusion, every conclusion can be closed, so
closing one tells you nothing. What makes a closure evidence is that the records were fixed before the
conclusion and could have refused it. Once closed, the result keeps no trace of how it was reached.
That lost trace is an entropy, and it is the room a made-up story has to live in.

The proofs are in [`QLF_Rationalization`](lean/QLF_Rationalization.lean), with no QLF axioms. Registry
entries: P44 and P45 (proved) and C49 (people, language models and quantum questions, conjecture) in
[`Principles.md`](Principles.md).

## 1. Free support closes anything

- **Every conclusion has a support that closes it** (`every_conclusion_closes`). In
  [`Big_Ideas.md`](Big_Ideas.md) §5 the same fact is good news: every thesis has its opposite. Here it
  is the trap.
- **So "it can be made to close" is worth nothing.** Whatever the prior, the answer is settled before
  the question is asked, and a settled question carries zero information
  (`free_support_says_nothing`, from P41).

## 2. Fixed records decide

- **The same records close only one ledger** (`fixed_records_decide`). Two conclusions that disagree
  cannot both close with records that were fixed first. With free support, both can.
- **Between the two is an allowance.** If at most `k` steps may be invented, a conclusion closes exactly
  when it misses the records by at most `k` (`allowance_iff`). The allowance is how wrong a conclusion
  may be and still look finished.
- **One invented step is enough** to close some conclusion that the records leave open, whatever the
  records are (`one_invented_twist`).

So a test is a question whose answer was not free. This is the rule QLF applies to itself: an encoding
that cannot fail tests nothing (`vacuous_of_cannot_fail`,
[`QLF_ModelTesting`](lean/QLF_ModelTesting.lean); [`ScientificApproach.md`](ScientificApproach.md)).

## 3. Memory and entropy

An honest account and a rationalization can close the same conclusion. Only a memory of the route tells
them apart, and closure erases the route.

- **The entropy of what was forgotten measures the room for a story.** For a history `X` and a retained
  memory `D X`, the forgotten part is `H(X | D X)`. It is zero exactly when the memory settles the
  history (`forgotten_zero_iff`). Otherwise at least two histories fit the same memory.
- **An account from memory is right at most once per memory** (`accounts_right_le_records`). If a
  million histories share one memory, any fixed way of telling the story from that memory is right about
  one of them.
- **A closed idea forgets its whole route.** All `C(2n,n)` ways of closing a length-`2n` idea leave the
  same record. At equal weight that is `log C(2n,n)` forgotten (`closed_idea_forgets`), and a story of
  how it was reached, told from the result alone, is right for at most one of them
  (`story_of_closed_idea`). For length 32 that is one way in 601,080,390, or 29 bits.

So the bigger the idea, the easier it is to be sincerely wrong about how one came to it. The repair has
a price in the same units. To make every account right, a record must also hold the forgotten entropy
(`chain_rule`, [`QLF_Abstraction`](lean/QLF_Abstraction.lean)). Notes taken along the way are how that
price is paid.

Two neighbours of this result are already in the framework. Forgetting makes room for false memories,
and a completion looks like the memory from the inside (P31,
[`Forgetting_Merges_Perspectives.md`](Forgetting_Merges_Perspectives.md)). A completion then counted as
a record strengthens the belief that produced it, until contradiction is refused (P32,
[`Blind_Spots.md`](Blind_Spots.md)). Rationalization is the step between them: it supplies the closure
that the blind spot then replays.

## 4. The quantum case

Here the wrong story is wrong in principle and not by lack of memory. Take nine observables of two
bodies, each a pair of twist matrices (`σx`, `σy`, `σz` are the spatial twists):

| | | | row product |
|---|---|---|---|
| `σx⊗1` | `1⊗σx` | `σx⊗σx` | `+1` |
| `1⊗σy` | `σy⊗1` | `σy⊗σy` | `+1` |
| `σx⊗σy` | `σy⊗σx` | `σz⊗σz` | `+1` |
| **`+1`** | **`+1`** | **`−1`** | column product |

Each row and each column is one question: its three observables commute (`square_commutes`), and their
product is a definite sign (`square_operators`).

- **Any five of the six questions have a story.** Values fixed in advance for all nine observables
  account for them (`any_five_have_a_story`).
- **All six have none** (`no_story_for_all_six`).

This is the Peres–Mermin square (Peres, *Phys. Lett. A* 151 (1990) 107; Mermin, *Phys. Rev. Lett.* 65
(1990) 3373; [summary](https://mathworld.wolfram.com/Peres-MerminSquare.html)). The framework also has
the Kochen–Specker theorem in eighteen directions (`no_choice_fixed_in_advance`,
[`QLF_QuantumComputer`](lean/QLF_QuantumComputer.lean)).

A value supplied for a question nobody asked is a rationalization. It can agree with everything that was
asked and still have no place in a whole. In the QLF reading nothing was forgotten here, because there
was no closure to remember. Before a closure the possibilities are all there; "which one was it really?"
has an answer only where a closure made one.

## 5. One shape, three cases

| | What is fixed | What is supplied afterwards | Where it shows |
|---|---|---|---|
| **People** | The choice or belief | Reasons, without access to the route | Reasons given for a choice never made |
| **Language models** | The answer the input favours | An explanation that ends at that answer | Opposite answers to one question, each well argued |
| **Quantum** | The questions that were asked | Values for those that were not | Every part closes and the whole does not |

In all three the parts close one at a time. The error appears only when they have to close **together**:
with the earlier records, with the opposite question, or with the sixth line of the square.

The table is a comparison of structure. It does not say that people or language models use quantum
amplitudes. Nothing in §1 to §3 needs any.

**What has been measured** (retrospective; none of these studies tests QLF):

- People often failed to notice that they had been handed the face they did *not* choose, and gave
  reasons for choosing it (Johansson, Hall, Sikström and Olsson, *Science* 2005,
  [PubMed](https://pubmed.ncbi.nlm.nih.gov/16210542/)). The broader literature on motivated reasoning is
  cited in [`Blind_Spots.md`](Blind_Spots.md) §8.
- Language models pushed towards a wrong answer by a feature of the prompt wrote explanations for that
  answer and did not mention the feature; accuracy fell by as much as 36 % on 13 tasks (Turpin et al.
  2023, [arXiv:2305.04388](https://arxiv.org/abs/2305.04388v2)).
- Asked separately whether X is bigger than Y and whether Y is bigger than X, models sometimes argue for
  the same answer to both. The rates reported run from 13 % down to 0.04 %, lowest in models trained to
  reason (Arcuschin et al., [arXiv:2503.08679](https://arxiv.org/abs/2503.08679v4)). The opposite
  question is a joint closure the first answer did not have to face.

## 6. What to do about it

Each remedy follows from a theorem above, in the model:

1. **Fix the records before the conclusion** (§2). Write down what would refuse it.
2. **Keep the route while it is being made** (§3). It cannot be recovered from the result.
3. **Count the invented steps** (§2). An explanation is worth less the more of it had to be supplied.
4. **Ask the opposite question separately, then close the two together** (§5).
5. **Say "not asked"** where nothing was asked (§4). *Undetermined* is one of QLF's five verdicts.

For AI this puts the check outside the writer: a peer generates, and a verifier with records the peer did
not write returns the verdict ([`AI.md`](AI.md)).

## 7. Exceptions and what is not claimed

- **A supplied reason can be true.** One of the `C(2n,n)` stories is the right one. Supplying a reason late is weak evidence, not proof of error.
- **Completion is also discovery.** Finding what would close an open question is how problems are solved.
  It becomes rationalization when the completion is counted as a record.
- **Fixed records can be wrong too.** §2 says they decide, not that they are true.
- **Equal weights in §3 are a choice.** Other weights give a smaller entropy.
- **C49 (conjecture).** *In people and language models, wrong conclusions close because the support is
  free and the route is forgotten.* It would fail if requiring the records first, or keeping the route,
  did not lower the rate of well-argued wrong conclusions at equal effort.
- **What was tested.** In three small language models, writing facts first did not help: a wrong answer
  proposed afterwards was accepted more often than one the model had to argue for. Showing
  the facts beside a wrong answer helped in one model of three. In people, those who said they remembered a judgment were pulled toward
  hindsight as much as those who only knew it. So the remedies in §6 are not supported by these tests.
  Details and limits are in [`Conjecture_Tests.md`](Conjecture_Tests.md).

## See also

- [`Event_Entropy.md`](Event_Entropy.md): the useful side of the same forgetting.
- [`Big_Ideas.md`](Big_Ideas.md): why a true idea can be slow, where a false one is quick to patch.
- [`Blind_Spots.md`](Blind_Spots.md), [`Forgetting_Merges_Perspectives.md`](Forgetting_Merges_Perspectives.md),
  [`JEPA_QLF.md`](JEPA_QLF.md), [`Social_Principles.md`](Social_Principles.md).
