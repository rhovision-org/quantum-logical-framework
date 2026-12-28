# Blind spots: a belief kept for its ease reinforces itself

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Jim (2026-12-24): *"I've been thinking about belief, and wanting to believe things just because it
makes other things easier in spite of having information to the contrary, blind spots actively
reinforced? I am wondering how can that happen in the quantum brain or AI."* And: *"I relate it to
memory loss and hallucination, indistinguishable from real memory."* (Spelling corrected.)

**The answer in one paragraph.** A belief makes another closure easier exactly when counting that
closure as done strengthens the belief. If the mind has forgotten which closures were records and
which were its own completions, nothing it retains marks a completion as its own. If it then counts
its completions as independent records, which the model assumes, each replay multiplies the odds of
the belief. After finitely many replays, contradicting the belief costs
more than the mind can pay in one revision. From then on contrary records are refused, and they leave
no distinction in the modeled belief distribution. The way out is to mark the source, to take the contradiction in smaller steps, or to pool
with a mind that does not share the belief.

The proofs are in [`QLF_BlindSpot`](lean/QLF_BlindSpot.lean), with no axioms. Registry entries: P32
(proved, in the model) and C46 (minds and AI, conjecture) in [`Principles.md`](Principles.md).

## 1. The model

A mind holds a distribution `p` over finitely many possibilities. A belief `B` is a set of them. A
record is the set `C` of possibilities it is compatible with. Taking it in is conditioning on `C`,
which is the least revision that respects the record and costs `−log p(C)`
(`closure_conditioning_minimizes_kl`, [`QLF_ClosureInference`](lean/QLF_ClosureInference.lean)). A
mind has a finite budget `K` for one revision. A record that costs more is not taken in.

Two things are assumed and not derived: the finite budget, and the replay update of §4, in which a
mind counts replays as independent records. §3 proves something weaker than the second: a mind that
keeps only the abstraction has no mark by which to discount a replay.

## 2. Ease is reinforcement (proved)

- `B` makes the closure `C` cheaper **if and only if** counting `C` as closed raises `B`
  (`ease_iff_reinforces`).
- The same condition says `C` is likelier under `B` than under its rivals (`ease_iff_likelier`).

This is the symmetry of Bayes' rule, stated on closures. It says why *wanting* to believe is
dangerous: the beliefs that make other things easier are exactly the ones those things will appear to
confirm.

## 3. A completion cannot be told from a record (proved)

By P31 ([`Forgetting_Merges_Perspectives.md`](Forgetting_Merges_Perspectives.md) §3), once the source
is forgotten, a completion and the memory are one abstraction.

- Any rule that reads only the retained abstraction gives the completion the weight of the memory
  (`replay_weighs_as_record`).
- ZFA closure is already such an abstraction: the routes `[+,−]` and `[−,+]` close alike, and no rule
  on the closed result can tell them apart (`closure_cannot_mark_replay`).
- A record still known to be the *same* record counts once, however often it is recalled
  (`same_record_counts_once`): conditioning twice on one event is conditioning once.

These are statements about provenance, not about independence. Being indistinguishable under what is
retained does not make a replay an independent record. That it is *counted* as one is the assumption
of §4.

## 4. The reinforcement step (proved for the assumed update)

The update is stipulated: each replay is counted as an independent record that favours `B` over its
rivals by a finite factor `r`.

- After `n` replays the odds of `B` are multiplied by `rⁿ` (`replays_mass`).
- For `r > 1` the belief tends to certainty (`replay_tendsto_one`).
- So for **every** budget, and however weakly `B` was first held, finitely many replays make it a
  blind spot (`replay_makes_blind_spot`).
- With §2: a belief `B` that makes a closure `C` easier becomes a blind spot by replaying `C`
  (`ease_makes_blind_spot`). This needs positive mass for `B`, for its complement, and for the part of
  `C` in each, so that `r` is the finite likelihood ratio.
- In the degenerate case, where the rivals have no mass in `C`, the ratio is infinite and no replay is
  needed: taking `C` in once makes `B` certain (`perfect_fit_certain`).

## 5. What a blind spot does (proved)

`B` is a **blind spot** at budget `K` when `1 − p(B) < e^{−K}` (`IsBlindSpot`).

- **Contradiction gets dearer with belief.** A contrary record costs at least `−log(1 − p(B))`
  (`contrary_cost_ge`).
- **Every contradiction is refused** and the mind is left exactly as it was (`blind_spot_refuses`).
- **Refusal forgets.** All contradictions leave the same belief distribution, so it holds no
  distinction between them (`refusal_forgets`). The model leaves the distribution unchanged on refusal
  by definition. A separate record of the refused observation could survive elsewhere, and the theorem
  does not exclude it. This is the *forced closure* reading: the distinction is destroyed, not
  used, which is the bad direction of C40 ([`Information_Selection.md`](Information_Selection.md)).
- **It is permanent.** No sequence of records that confirm or contradict `B` as a whole ever lowers
  it (`blind_spot_permanent`). If the belief is one definite story, that covers every possible record
  (`single_story_permanent`).

The closure being replayed can be a rationalization, a support made to fit the conclusion
([`Rationalization.md`](Rationalization.md), P44).

A blind spot is not the same as an error. A true belief can be held this way. What is lost is the
ability to find out.

## 6. Exceptions and ways out (proved)

Two different updates appear here. The **factor update** is §4's: evidence multiplies the odds and no
budget applies. The **budgeted update** is §5's: a record is taken in whole or refused. That weak
contrary evidence escapes the budget is part of the factor update's assumption, not a theorem about
the budgeted one.

| Way out | Update | What is proved |
|---|---|---|
| **Mark the source** | Factor | A replay counted at factor 1, as one's own, changes nothing (`marked_replay_neutral`) |
| **Steady weak evidence** | Factor | A round of replay `r` and weak contrary evidence `c` acts as one factor `c·r` (`round_factor`). Below 1, the belief tends to zero (`erosion_tendsto_zero`) |
| **Bounded replay** | Factor | If the product of all factors stays below a fixed bound, belief stays short of certainty and a large enough budget is never overrun (`fading_replay_bounded`). Factors that merely decrease are not enough: `1 + 1/n` decreases to 1 and its product is unbounded |
| **Smaller steps** | Budgeted | A belief with parts can be dismantled in affordable steps although the direct contradiction is refused (`dismantled_in_steps`) |
| **Another perspective** | Budgeted | A pool of `n` minds pays at most `log n` more for a record than its most open member (`pooled_cost_le`), so it can accept what a member refuses (`pool_sees_blind_spot`) |

The last one fails for copies: a pool of clones is the clone, blind spot included
(`clones_share_blind_spot`). That is the echo chamber of C34 and C37
([`Social_Principles.md`](Social_Principles.md)). It is the difference between perspectives that
helps, not their number.

## 7. Minds and AI (C46, conjecture)

That human minds and trained models work this way is a conjecture. The comparisons below are
**retrospective**, made from the published findings and not from a new analysis. None of them measures
`K` or `r`, and none has a calibrated map from its response scale to the odds in the model. So they can
agree or disagree in direction only.

| Part of the model | Published finding | Verdict |
|---|---|---|
| Replays are counted as records (§3) | Repeating a misleading suggestion makes people more likely to say, with confidence, that they saw the event (Zaragoza & Mitchell, *Psychol. Sci.* 7 (1996), [doi](https://doi.org/10.1111/j.1467-9280.1996.tb00377.x)) | Agrees |
| Repetition raises belief (§4) | The illusory truth effect, first reported by Hasher et al. in 1977. The gain is logarithmic: the second exposure adds most, and by about nine it is nearly flat (Hassan & Barber, *Cogn. Res.* 6:38 (2021), [PMC8116821](https://pmc.ncbi.nlm.nih.gov/articles/PMC8116821)) | Direction agrees. The flattening is in rated truth, not in odds, so it does not decide between a constant and a decreasing `r`. Whether the product of factors is bounded in people (`fading_replay_bounded`) is a separate hypothesis, untested |
| Contradiction leaves the belief unchanged (§5) | Across five experiments and 52 issues, no correction made people believe the false claim more, and people generally accepted the facts (Wood & Porter, *Political Behavior*, [doi](https://doi.org/10.1007/s11109-018-9443-y)) | Agrees that contradiction does not itself reinforce. **Restricts the domain**: most beliefs tested were not blind spots |
| A model trained on its own output (§4) | Training on model-generated data loses the tails of the original distribution (Shumailov et al., *Nature* 631 (2024) 755–759, [record](https://ora.ox.ac.uk/objects/uuid:fa1155e9-c2ff-436a-8391-455b622f4e64)) | Agrees |
| Real records kept in the mix (§6) | Collapse is avoided when synthetic data is added to the real data instead of replacing it (Gerstgrasser et al., [arXiv:2404.01413](https://arxiv.org/abs/2404.01413)) | Agrees with the exception |
| The easy answer is rewarded (§2) | Assistants trained on human preferences tend to match the user's stated view, and preference models sometimes prefer that to the correct answer (Sharma et al., [arXiv:2310.13548](https://arxiv.org/abs/2310.13548)) | Consistent; the ease here is the training reward, not `−log p` |

**A test the conjecture could fail.** Give a language model a weakly held claim and have it
generate supporting items. Feed them back in two arms: labelled as its own output, and unlabelled.
After each round, offer the same contrary document and record whether the answer changes. The model
predicts that the unlabelled arm refuses the document after some number of rounds and the labelled arm
does not. If the two arms behave alike, source marking is not what matters, and C46 fails for that
model.

**Result: it failed in all three models tested** ([`Conjecture_Tests.md`](Conjecture_Tests.md), L4). With six self-written supports, almost no
claim survived one contrary record, marked or not. Replay raised belief in two models and lowered it in
the third, and marking did not halve the rise by the registered margin in either of the first two. The
test ran one round within a prompt, not repeated rounds and not training.

**Is it quantum?** No amplitudes are used here. Nothing in the result is special to a quantum brain,
and it does not need one. It applies to anything that conditions on records with a finite budget and
can lose their source.

## 8. Earlier work

The pieces have a long literature. Motivated reasoning is Kunda's (*Psychol. Bull.* 108 (1990)
480–498, [PubMed](https://pubmed.ncbi.nlm.nih.gov/2270237/)). Rabin and Schrag (*Q. J. Econ.* 114
(1999) 37–82, [abstract](https://ideas.repec.org/a/oup/qjecon/v114y1999i1p37-82..html)) model a mind
that reads new information as supporting what it already holds, and show that it can become nearly
certain of a false hypothesis even with infinite information. This page adds the link to closure:
ease and reinforcement are one condition, the refusal threshold is the relative-entropy cost of a
closure, and the replay is available because closure forgets its route.

## 9. Scope

Possibilities are finite, records are sets, and replay enters as a likelihood factor. The prior is an
input. The substrate does not yet supply the measure (B09 and
[#318](https://github.com/rhovision-org/quantum-logical-framework/issues/318)), and the budget `K` is
not derived from a listening capacity (P17). Deriving `K` from capacity is the next open step.
