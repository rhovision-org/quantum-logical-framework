# Why big ideas are slow

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Jim (2026-12-27) asked why big ideas are slow.

**The answer in one paragraph.** An idea closes when everything it opened has been answered. How long
that takes is not how much the idea contains. It is how much has to be held open at once. For any
listener with a fixed capacity, almost every way of closing a long idea holds too much open, so the
listener reaches the end with nothing settled. Three things make a big idea quicker: more capacity,
an order that closes parts along the way, and an opponent who supplies the missing opposite.

The proofs are in [`QLF_BigIdeas`](lean/QLF_BigIdeas.lean), with no QLF axioms. Registry entries: P42
and P43 (proved, in the model) and C48 (minds and societies, conjecture) in
[`Principles.md`](Principles.md).

## 1. The model

An idea is a closed history. Its **length** is the number of distinctions it uses. Its **depth** is the
most it holds open at any one point. Depth is also the number of pruning passes the idea takes to close
(`firstPassageAt_iff_maxExcursion`, [`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean)) and the
capacity a listener needs to receive it (`closedAtHorizon_iff_maxExcursion_le`,
[`QLF_ClosureDepthLaw`](lean/QLF_ClosureDepthLaw.lean)). So a slow idea and an idea that is hard to
hold are the same idea, counted two ways.

## 2. Almost every way of closing a long idea is too deep

A balanced history of length `2n` can be written in `C(2n,n)` ways (`all_ways`). The table gives the
share of them that a listener of capacity `R` can close, computed exactly from the recurrence the
theorem uses.

| length `2n` | `R = 1` | `R = 2` | `R = 4` | `R = 8` |
|---|---|---|---|---|
| 8 | 0.23 | 0.77 | 1 | 1 |
| 32 | 0.00011 | 0.048 | 0.57 | 0.99 |
| 128 | 8 × 10⁻¹⁹ | 1 × 10⁻⁷ | 0.0092 | 0.44 |
| 512 | 3 × 10⁻⁷⁶ | 2 × 10⁻³¹ | 8 × 10⁻¹¹ | 0.0025 |

**Theorem** (`bounded_share_tendsto_zero`). For every fixed capacity, that share tends to zero as the
idea grows.

The reason is short. From anywhere inside the listener's window, a run of `2R + 1` steps all in one
direction leaves it. So every run of that length loses at least one way, and a long idea contains many
runs (`bounded_ways_le`).

This counts ways. It does not say a big idea cannot come quickly: a quick way always exists (§4), and
what happens first is what closes first, not what closes in the most ways
([`MostWays_First.md`](MostWays_First.md)).

## 3. Slow to arrive, sudden when it does

A deep idea shows nothing until the end. At every pass before the last it is still open
(`listening_open_before`), and at the last pass it closes whole (`closure_event_atomic`). A listener one
unit short of the depth never hears it at all and has no closure to report. From outside, an idea about
to close and an idea that never will both look unfinished. That is a limit of the listener and not a
verdict on the idea (`budget_failure_undetermined`,
[`QLF_CooperativeLimits`](lean/QLF_CooperativeLimits.lean)).

## 4. Size alone does not make an idea slow

- **Holding open adds.** Keep `k` distinctions open around a depth-`d` idea and the depth is `k + d`
  (`held_open_adds`).
- **Closing as you go does not.** An idea made of parts that each close is only as deep as its deepest
  part, however many parts there are (`closed_parts_max`). A listener who can follow each part can
  follow the whole (`closed_parts_within`).
- **The same content can be quick or slow.** The same `2d` distinctions can be ordered to close in one
  pass or to need all `d` (`long_and_quick`).

This is the exception to the principle, and it is useful. A good explanation of a big idea is a
reordering that lets the listener close something at each step. Ideas whose parts make no sense
separately cannot be taken that way as they stand, and those are the slow ones.

## 5. The dialectical handshake: an idea needs its opposite

An open thesis closes only with a partner that is itself open and carries exactly the opposite ledger
(`dialectic`). Three consequences are proved:

- **The opposite always exists** (`antithesis_exists`), and the least one is exactly as long as the
  thesis is unbalanced. A larger open claim needs a larger answer.
- **Neither side closes alone**, and either may come first.
- **The synthesis folds to a Pauli scalar.** Closure keeps the ledger, not the route
  (`closure_forgets_route`, [`QLF_Abstraction`](lean/QLF_Abstraction.lean)), so the closed result
  does not record who said what.

This is balance and not persuasion. It says what a completing answer must supply, not that an opponent
who disagrees supplies it. A contrary that is not the exact opposite leaves the pair open.

## 6. Three more reasons, proved elsewhere

- **Agreement by everyone is slower than by anyone.** A binding that needs all its members fires at the
  least common multiple of their periods, so never more often than the slowest member
  (`and_binding_count`, [`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean)).
- **An idea that contradicts a settled belief costs more to take in**, and past a listener's budget it is
  refused and leaves no trace ([`Blind_Spots.md`](Blind_Spots.md), P32). Smaller steps can get through
  where the whole could not (`dismantled_in_steps`).
- **Blind search is exponential in length** (`closure_search_lower_bound`,
  [`QLF_PossibilityGrowth`](lean/QLF_PossibilityGrowth.lean)).

## 7. What people have measured

None of these studies tests QLF. They show the question is a real one, and they are where a test of C48
would start.

- Papers that make unusual combinations of earlier work are more likely to end up among the most cited,
  and less likely to look that way in a short window
  ([Wang, Veugelers and Stephan 2017](https://www.nber.org/papers/w22180)).
- Recognition delayed by many years is not exceptional in science; delay runs along a continuous
  spectrum ([Ke, Ferrara, Radicchi and Flammini 2015](https://pmc.ncbi.nlm.nih.gov/articles/PMC4475978)).
- After a star scientist dies, outsiders publish more in that field, and their papers are more likely
  to be highly cited ([Azoulay, Fons-Rosen and Graff Zivin 2019](https://pmc.ncbi.nlm.nih.gov/articles/PMC6814193)).

## 8. What is not claimed

- Passes and capacity are counts, not seconds or years.
- The shares in §2 count each way once. They are not the probability that a mind takes one.
- **C48 (conjecture).** *Ideas in minds and societies are slow for this reason: the time to acceptance
  follows the depth that must be held open, not the length.* It would fail if, with length and
  difficulty of the parts held fixed, reordering an argument to close parts early made no difference to
  how many people follow it or how soon. No such test on people has been run here.
- **What was tested.** In three small language models the prediction failed: at a fixed length, lists
  that held more open were answered better, not worse. A published experiment on 50 code reviewers
  leaned the predicted way without reaching significance. Both are in [`Conjecture_Tests.md`](Conjecture_Tests.md). For people and societies
  C48 stays open.

## See also

- [`Event_Timing_QLF.md`](Event_Timing_QLF.md): listening takes passes, closing does not.
- [`Blind_Spots.md`](Blind_Spots.md): when contradiction is refused.
- [`Cooperative_Intelligence.md`](Cooperative_Intelligence.md): what a group can close that no member can.
- [`JEPA_QLF.md`](JEPA_QLF.md): prediction, checking and inquiry.
- [`AI.md`](AI.md): dialectical synthesis as an architecture.
- [`Consciousness.md`](Consciousness.md): depth and frequency.
