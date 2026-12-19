# Forgetting merges perspectives onto shared abstractions

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Jim (2026-12-19): *"when we lose specific memories we retain an abstraction that feeds
dreams/fantasies. Aging connects us at an abstract level when we have memory loss."* And: *"people
with dementia fill in details with false memories."*

This page states what of that is proved and what is conjecture. The proofs are in
[`QLF_ForgettingMerge`](lean/QLF_ForgettingMerge.lean), with no axioms. They build on the
abstraction principle P26 ([`QLF_Abstraction`](lean/QLF_Abstraction.lean),
[`Principle_Ladder.md`](Principle_Ladder.md) §4). Registry entries: P31 (proved) and C45
(conjecture) in [`Principles.md`](Principles.md).

## 1. The setting

A perspective holds a history `x`. Its specific memory is a record `D x`. Forgetting is a further
record `g` applied to the memory, so what the perspective keeps is the abstraction `g (D x)`. By P26
that abstraction is a class of histories, and it keeps exactly the properties that are invariant
under what was forgotten.

## 2. Forgetting merges perspectives (proved)

Two perspectives **merge** under `g` when their memories differ and `g` forgets that difference
(`Merges`, `merges_iff_forgets`).

- **Forgetting never separates.** Perspectives that share a memory share its abstraction
  (`forgetting_never_separates`).
- **A merge leaves common ground.** The two specific abstractions stay distinct while the coarser one
  is shared (`merge_leaves_shared_abstraction`), and merged perspectives agree on every property that
  survived (`merged_agree`).
- **In a population, the number of distinct abstractions can only fall** under a common forgetting
  (`forgetting_reduces_kinds`). It stays the same exactly when no two members merge
  (`kinds_eq_iff_no_merge`) and falls exactly when some two do (`kinds_lt_iff_merge`).
- **Each member's kin can only grow.** The kin of a member are the others who share its abstraction
  (`kin_grows`, `kin_card_grows`), and forgetting everything leaves at most one abstraction
  (`total_forgetting_one_kind`).

**Derived instance (A01).** Remembered exactly, the routes `[+,−]` and `[−,+]` are distinct. The ZFA
filter forgets the difference, so the two merge at closure (`routes_merge_at_closure`), and a
population of the two holds fewer abstractions after closure than before (`closure_reduces_kinds`).
Closure itself is the first forgetting that merges histories.

## 3. Dreams and fantasies as completions (proved)

The **completions** of an abstraction are the histories it cannot tell from the one remembered
(`Completions`). Reading: a dream or fantasy built on a retained abstraction is a fresh completion of
it.

- **The memory is one completion among others** (`memory_is_completion`).
- **Forgetting only adds completions** (`completions_grow`), and a merge adds the merged history as a
  new one (`merge_adds_completion`). The more that is forgotten, the more material a fantasy has.
- **From the inside, a completion and the memory are one abstraction**
  (`completion_indistinguishable`). The abstraction holds no mark that says which completion was
  real.
- **A fantasy is constrained by what was kept and free in what was lost.** Every completion keeps
  every property that survived (`completion_keeps_invariants`). A completion can differ from the
  memory in a property exactly when that property did not survive (`fantasy_varies_iff_not_descends`).

**Derived instances.** Every completion of a ZFA closure carries the closure's ledger
(`closure_completion_keeps_ledger`). Under the binary projection, some completion carries a
different colour from its memory (`binary_completion_varies_colour`), because colour does not
survive that projection (`binary_abstraction_forgets_colour`).

**Known data: confabulation.** Jim's observation matches a well-documented clinical finding. People
with memory disorders, in dementia and in Korsakoff's syndrome, fill gaps with false memories that
they hold sincerely: see Kopelman, *Two types of confabulation*, J. Neurol. Neurosurg. Psychiatry
50 (1987) 1482–1487 ([PMC1032561](https://pmc.ncbi.nlm.nih.gov/articles/PMC1032561)), and Schnider,
*Spontaneous confabulation and the adaptation of thought to ongoing reality*, Nat. Rev. Neurosci. 4
(2003) 662–671 ([nrn1193](https://www.nature.com/articles/nrn1193)). This is the human form of
`completion_indistinguishable`: once the particulars are gone, a supplied completion cannot be told
from the memory by the abstraction alone. It is an agreement with the reading, not a proof of it.
The theorem also says what a confabulation should keep, namely whatever survived. Whether clinical
confabulations preserve the retained gist and vary only the lost details is a test the data could
fail, and it has not been run here.

**Open thought.** A completion that is not yet closed against the world is an open thought in the
sense of the Thought row of [`Principle_Ladder.md`](Principle_Ladder.md) §11: it changes which
continuations close (`thought_changes_continuations_iff_open`,
[`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean)), and a closed one does not
(`closed_thought_invisible`). The Feeling row's `words_forget_completions` is the same pattern from
the other side: one record, many completions. Dreams as internally sourced closures are discussed in
[`Open_Eternal_Mind.md`](Open_Eternal_Mind.md) §3.

## 4. The exception: idiosyncratic forgetting

Merging needs a **common** forgetting. Two perspectives with the same memory, each forgetting in its
own way, can end up with different abstractions (`idiosyncratic_forgetting_separates`). They meet
again only at a common coarsening of both forgettings (`common_coarsening_remerges`). So "forgetting
connects us" is not a consequence of forgetting. It holds for the part of forgetting that people
share.

## 5. The cost

A merge destroys information. For any measure, the information in the specific memories splits into
the information in their abstraction and the uncertainty about which memory each abstraction came
from (`merge_cost`, the chain rule of P26 applied to the merge), and the shared abstraction never
carries more than the memories it merged (`merge_entropy_le`). By C40
([`Information_Selection.md`](Information_Selection.md)) destroying information is the bad direction.
The connection is a real side effect of a loss, and it does not make the loss free. Useful forgetting,
which drops only what no closure tests, is the exception C40 already records
(`forgetting_untested_keeps_options`).

## 6. What is conjecture (C45)

- **Aging forgets in common.** That age-related memory loss is a coarsening shared across people, so
  that §2 applies, is a conjecture. §4 shows it is a real hypothesis: without it, forgetting can
  separate.
- **Dreams draw on completions.** That dreams and fantasies are completions of retained abstractions
  is a reading. Confabulation is supporting data.
- **Merging is common ground, not communication.** Two perspectives in one class agree on what
  survived. That is not a joint closure between them, and by C13 (`shared_iff_overlap`,
  [`QLF_SharedReality`](lean/QLF_SharedReality.lean)) only a joint closure or communication makes an
  event a fact for both. "Aging connects us" in the sense of shared ground is supported by §2; in the
  sense of interaction it is not claimed.
- **The self is a retained abstraction.** The Continuity-of-self row of the consciousness rung
  (`invariant_survives_renewals`) makes the self an invariant that survives renewal. Whether memory
  loss leaves the self as a coarser shared abstraction is open.

## 7. Scope

Everything in §2–§5 is elementary mathematics about functions, as P26 is, and the QLF content is in
the derived instances. Records are deterministic. The measure in §5 is arbitrary, and nothing here
models how a brain stores or loses memories.
