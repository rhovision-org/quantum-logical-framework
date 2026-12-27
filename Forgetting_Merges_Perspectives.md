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

**When a completion is counted as a record.** A belief that makes other closures easier can then
reinforce itself until contradictions are refused: P32, [`Blind_Spots.md`](Blind_Spots.md). The entropy of
what was forgotten measures the room a made-up account has: P45, [`Rationalization.md`](Rationalization.md) §3.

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
  separate. §6a narrows this: chains still merge, and projection onto a shared gist is common.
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

## 6a. The conjecture tests, run

Jim asked to run the conjecture proofs (2026-12-19). The provable parts are in
[`QLF_CommonForgetting`](lean/QLF_CommonForgetting.lean), with no axioms. The empirical parts were
checked against published results. The comparison is **retrospective**, made from the papers'
reported findings, not a new analysis of their data.

### Proved

- **Idiosyncratic forgetting still merges, through chains.** For any family of forgettings, one per
  person, the memories joined by a chain of single forgettings (`Linked`) form the finest
  abstraction that every person's forgetting refines (`common_coarsening_iff`,
  `common_abstraction_factors`, `commonAbstract_eq_iff`). Two memories can be linked although no
  single person identifies them (`chain_merges_without_common_step`). So §4's exception is
  narrower than it looked: people who forget differently still meet, at exactly the level a chain
  reaches. That is the forgetting counterpart of a relay in C13.
- **Detail loss keeps the gist.** With memories split into gist and detail, every completion under
  detail loss keeps the gist (`detail_loss_keeps_gist`), a completion that changes the gist is
  excluded (`gist_violation_excluded`), and the detail is free to vary (`detail_loss_varies_detail`).
  When the gist is lost too, completions can vary the gist (`gist_loss_varies_gist`).
- **A shared gist makes forgetting common.** People who forget by projecting onto one shared gist are
  merged exactly when their gists agree (`shared_gist_merges`), so P31 applies to them.

### Test 1: do false memories keep the gist and vary the lost details?

| Domain | Finding | Verdict |
|---|---|---|
| Healthy aging | Older adults falsely recognize new pictures from studied categories more than young adults do, relying on gist (Koutstaal & Schacter, *J. Mem. Lang.* 37 (1997) 555–583, [pdf](https://sites.harvard.edu/schacter-memory/files/2022/09/Gist-Based-False-Recognition-of-Pictures-in-Older-and-Younger-Adults.pdf)). Episodic recall declines more with age than semantic recall (Piolino et al., *Memory* 10 (2002) 239–257, [PubMed 12097209](https://pubmed.ncbi.nlm.nih.gov/12097209/)) | **Holds**: the errors keep the gist and the detail goes first |
| Spontaneous confabulation | Confabulators recognize targets as well as other amnesic patients but take items from earlier runs as current (Schnider & Ptak, *Nat. Neurosci.* 2 (1999) 677–681, [nn0799_677](https://www.nature.com/articles/nn0799_677)) | **Holds** in temporal form: real content, lost *when* |
| Alzheimer's disease | After one exposure, patients show *less* gist-based false recognition than healthy older adults; the gist itself is poorly formed (Budson et al., *Neuropsychology* 14 (2000) 277–287, [pdf](https://sites.harvard.edu/schacter-memory/files/2022/09/budson2000.pdf); 15 (2001) 230–243, [pdf](https://sites.harvard.edu/schacter-memory/files/2022/09/budson2001.pdf)) | **Exception**: the forgetting is not detail-only, so the gist is not protected (`gist_loss_varies_gist`) |
| Fantastic confabulation | Kopelman's spontaneous type includes bizarre content that does not fit the patient's past (Kopelman 1987) | **Exception**: these are not completions of detail-only loss (`gist_violation_excluded`) |

**Verdict: restricted.** False memories keep the gist and vary the lost detail where the gist is
intact: in healthy aging and in temporal-context confabulation. The claim fails as stated in
Alzheimer's disease, where the gist degrades too, and in fantastic confabulation. Each exception
restricts the domain; neither refutes the structure, which predicts both once gist loss is admitted.

### Test 2: does aging forget in common?

Aging loses episodic detail before semantic content (Piolino et al. 2002), which is projection onto
gist. By `shared_gist_merges`, projection onto a *shared* gist is common forgetting. Whether
different people's gist vocabularies are shared is **not tested**. Where they differ,
`chain_merges_without_common_step` still gives merging through chains. **Verdict: structure proved;
the sharing of gist across people is open.**

### Test 3: are dreams completions?

Dreams rarely replay whole episodes. They carry fragments of recent episodes mixed with remote and
semantic material (Fosse, Fosse, Hobson & Stickgold, *J. Cogn. Neurosci.* 15 (2003) 1–9,
[doi:10.1162/089892903321107774](https://doi.org/10.1162/089892903321107774)). That agrees with a
completion of a retained abstraction rather than a replay of a record. **Verdict: retrospective
agreement; the reading is not derived.**

## 7. Scope

Everything in §2–§5 is elementary mathematics about functions, as P26 is, and the QLF content is in
the derived instances. Records are deterministic. The measure in §5 is arbitrary, and nothing here
models how a brain stores or loses memories.
