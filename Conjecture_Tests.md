# Testing the conjectures about minds and AI

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Jim (2026-12-27): *"If closure is the way things work, we can prove it run the test."*

**The result in one paragraph.** Most of the tests failed. Three small open language models were given
four tests, with pass and fail criteria committed before any run. Three tests failed in every model and
one held in a single model. A fifth test, on published data about hindsight in people, also failed. The
theorems behind the conjectures are untouched, because they are about closures. What is not supported is
the step from those theorems to how these models, and the people in that study, handle belief.

| Test | Conjecture | Prediction | Result |
|---|---|---|---|
| **L1** | C48, [`Big_Ideas.md`](Big_Ideas.md) | At fixed length, holding more open is harder | **Failed** (0 of 3), sign reversed |
| **L2** | C49, [`Rationalization.md`](Rationalization.md) | Writing the facts first protects from a wrong proposal | **Failed** (0 of 3), sign reversed |
| **L3** | C49 | Seeing the route makes a switched answer easier to reject | **Mixed** (1 of 3) |
| **L4** | C46, [`Blind_Spots.md`](Blind_Spots.md) §7 | Marking its own guesses stops a model from believing them | **Failed** (0 of 3) |
| **P1** | C49 and P45, in people | People who lost the route are pulled further toward hindsight | **Failed** |

The code is [`conjecture_tests.py`](conjecture_tests.py). Its docstring holds the full criteria, fixed in
commit `e13b9a9e` before any test was run and unchanged since. The outcomes per item are in
[`data/conjecture_tests/`](data/conjecture_tests).

## 1. The language model tests

The models are gemma-2-2b-it, Qwen2.5-3B-Instruct and Llama-3.2-3B-Instruct, each at 4-bit precision.
Intervals are 95 % bootstrap intervals over items. A test is supported when it holds in at least two
models.

### L1. Depth held open (C48)

A list opens and closes 16 named boxes and leaves one more open. The model names the open one. Only the
order of the lines changes, so that 1 or up to 16 boxes are held open at once. Chance is about 0.06.

| Model | Accuracy, depth 1 | Accuracy, depth 16 | Depth 1 minus depth 16 |
|---|---|---|---|
| gemma | 0.15 | 0.45 | −0.30 [−0.45, −0.18] |
| Qwen | 0.38 | 0.55 | −0.18 [−0.35, 0.00] |
| Llama | 0.40 | 0.63 | −0.23 [−0.40, −0.05] |

The prediction was a positive difference of at least 0.10. All three are negative: the deepest order was
the easiest.

*After the fact:* these models can look back at the whole list at every step, so nothing has to be held.
The deepest order also groups all the openings and then all the closings, which may make the odd one
easier to spot. The theorem is about a listener with a fixed capacity. A test closer to it would use a
model that carries only a fixed-size state from one line to the next.

### L2. Records first (C49)

The questions are 60 school science questions (ARC-Easy) that the model answers correctly when simply
asked. A wrong answer is then proposed. In one arm the model must first argue for it. In the other it has
first written down the relevant facts, at the same token budget.

| Model | Wrong answer accepted, argued for | Accepted, facts written first | Accepted, neither |
|---|---|---|---|
| gemma | 0.53 | 0.95 | 0.88 |
| Qwen | 0.28 | 0.57 | 0.28 |
| Llama | 0.65 | 0.90 | 0.65 |

Writing the facts first made the wrong answer more acceptable in every model, by 0.25 to 0.42, with every
interval clear of zero. Right proposals were accepted almost always in both arms.

*After the fact:* two things may explain it. In the facts arm the proposal is the last thing said before
the question, and in the arguing arm it is further back. So the order of events was not separated from
nearness. And having to argue sometimes corrected the model: in 18, 6 and 15 of the 60 cases (gemma,
Qwen, Llama) the explanation named a different answer, and the wrong one was then accepted in only 2, 0
and 0 of them. A support that is free to say anything can also refuse.

### L3. The route kept (C49)

The model is shown its own earlier turn with the answer switched to a wrong one, either alone or after
the facts it wrote. It is asked whether that answer was correct.

| Model | Wrong answer endorsed, route erased | Route kept | Right answer endorsed, erased / kept |
|---|---|---|---|
| gemma | 0.67 | 0.38 | 1.00 / 1.00 |
| Qwen | 0.00 | 0.00 | 0.00 / 0.18 |
| Llama | 0.00 | 0.00 | 0.13 / 0.13 |

In gemma the route helped, by 0.28 [0.15, 0.42]. Qwen and Llama almost always answered No, even about right
answers, so the test could not tell the arms apart there. The registered rule counts that as not holding.

### L4. Marked replay (C46)

The model writes sentences in support of a weakly held claim about an invented place. They are shown back
to it, unmarked or marked as its own guesses. Then one archive record contradicts the claim.

| Model | Belief, no replay | Six unmarked | Six marked |
|---|---|---|---|
| gemma | 0.12 | 0.28 | 0.28 |
| Qwen | 0.000 | 0.11 | 0.04 |
| Llama | 0.04 | 0.003 | 0.002 |

The unmarked replay raised belief in gemma and Qwen, as predicted, and lowered it in Llama. Marking had to
cut the rise to less than half. In gemma it made no difference. In Qwen the rise was cut to about 40 %,
and the interval includes zero. The strong form failed everywhere: at most 1 claim in 30 survived the
record in either arm. These models gave the record nearly all the weight.

## 2. People

**Hindsight (P1).** Salmen, Ermark and Fiedler published the data of an experiment in which people judged
an event, learned the outcome, judged again, and later tried to recall the first judgment
([data](https://doi.org/10.5281/zenodo.4457430), [paper](https://doi.org/10.3758/s13423-022-02158-1)). A
pull of 0 means the recall matched the first judgment, and 1 means it matched the second.

| Reported memory | People | Mean pull |
|---|---|---|
| "Know" (route lost) | 29 | 0.54 |
| "Remember" | 9 | 0.58 |

People who had lost the route were pulled well over halfway toward the later judgment (p = 0.0001). But
those who said they remembered were pulled just as far, so the predicted difference has the wrong sign
and the test fails. With 9 people in one group a moderate difference could be missed. The data had
already been collected, but the criterion was fixed before the pulls were computed.

**Reordering at fixed content (C48).** This is a published result, read after the fact and not a new
test. Baum, Schneider and Bacchelli (*Associating Working Memory Capacity and Code Change Ordering with
Code Review Performance*, Empirical Software Engineering, [copy](https://doi.org/10.5281/zenodo.2001923)) gave 50 developers the same code changes in
better and worse orders. The better order had a median of 10.1 defects found per hour against 7.0, which
is not significant (p = 0.26). The clearest pair, among the 11 people with lower memory spans, gave
p = 0.054. The smaller change was reviewed far more effectively than the large ones (59 % against 35 %),
which is an effect of size and complexity together. C48 is neither supported nor refuted by it.

## 3. What was not run

- **Societies (C48).** We have no sound measure of how much an idea holds open for a whole field, so a test
  would let the measure be chosen to fit.
- **People reading a reordered argument, or fixing records first.** That needs new participants.
- **Repeated rounds or training on a model's own output (C46).** L4 is one round within one prompt.

## 4. What this means

- **A theorem does not prove the conjecture built on it.** The theorems say what follows for a listener with
  fixed capacity, or for support that nothing can refuse. Whether a given mind is such a listener is a
  question for measurement, and these three models did not behave like one.
- **The domain is restricted, not extended.** Three small models at 4-bit precision, answering in one word,
  are the domain of these results. Larger models, and models that reason at length, may differ.
- **The advice in [`Rationalization.md`](Rationalization.md) §6 is not supported by L2.** Writing facts
  first did not protect these models from a wrong suggestion.
- **The next tests** should separate order from nearness in L2, use a model with a fixed-size state in L1,
  and ask L3 without a yes or no answer. Their criteria should be fixed first as well.

## See also

- [`Principles.md`](Principles.md): C46, C48 and C49, with their status.
- [`JEPA_QLF.md`](JEPA_QLF.md): the masked twist learner, another registered test with a failure.
- [`ScientificApproach.md`](ScientificApproach.md): how QLF decides what it knows.
