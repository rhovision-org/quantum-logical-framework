# Information selection: what creates information for others prevails, in a model

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Jim (2026-11-30): *"what's good for society eventually will triumph and what is bad will die"*;
*"what creates information is good, what destroys it is bad"*; *"intelligence is the creation of
information."* This page states what of that is proved, in which model, and where it fails. Lean:
[`QLF_InformationSelection`](lean/QLF_InformationSelection.lean), no axioms. Registry row C40 in
[`Principles.md`](Principles.md); ladder rung §8a of [`Principle_Ladder.md`](Principle_Ladder.md);
it extends the social rung of [`Social_Principles.md`](Social_Principles.md). No new law is added.

## 1. Why good has to be defined first

If *good* meant *what survives*, "good triumphs" would be true by definition and say nothing. So good
is defined by what a structure does to others, and persistence is computed afterwards.

**Information** here means the number of **distinguishable closures accessible to others**: the
outcomes their closures can tell apart. It does not mean the number of raw distinctions stored. The
choice is forced, not taste:

- every closure forgets its route (`closure_not_injective`, P26e in
  [`QLF_Abstraction`](lean/QLF_Abstraction.lean)), so if information meant raw distinctions, every
  closure would destroy some and nothing could be good;
- forgetting a distinction that no closure tests leaves the accessible options unchanged
  (`forgetting_untested_keeps_options`) while the raw count falls (`useful_forgetting_witness`).

This settles the tension with useful forgetting (P26, P28): abstraction loses raw distinctions and
keeps exactly what is relevant (`abstraction_preserves_predictive_information_iff`,
[`QLF_RequisiteVariety`](lean/QLF_RequisiteVariety.lean)). Forgetting is bad only when it removes an
option someone's closure tests. **Creating information** is then opening closures others can make;
**destroying it** is removing them.

**Intelligence.** *Intelligence is the creation of information* agrees with C16 (intelligence is the
capacity to synthesize new closures) and C17 (agency is changing the multiplicity of accessible
closures), with one difference that matters below: C17 counts a structure's own options, while
*good* counts the options it opens for others. An agent that enlarges its own options by removing
others' is intelligent in the C17 sense and bad in this one. That is the targeted-harm exception of
§2, and it is why "intelligence prevails" and "good prevails" are the same claim only when the
intelligence is cooperative.

**Active inference** (Jim, 2026-11-30: *"information creation is active inference"*). A reading,
not a theorem. What is proved about active inference here is selection: a closure revises a prior by
minimum relative entropy (`closure_conditioning_minimizes_kl`,
[`QLF_ClosureInference`](lean/QLF_ClosureInference.lean)), and in games Nash equilibrium is closure
(`nash_iff_closure`, C18). That *narrows* the agent's possibilities: it creates information for the
agent by closing. C40 counts the other side, the closures that act opens for others. The two coincide
only for the joint part of a closure, which is the model's `r`. No identity with Friston's free
energy is claimed (CC5: magnitudes match, `no_constant_identity`).

Every closure is inference (`closure_infers_complement`). There is no chooser (Jim, 2026-11-30:
*"there is never a choice. Active inference is foundational"*): *active* means only that a history's
own organization changes the multiplicity of the closures it can reach, as `^+^` and `^^+` carry the
same twists and reach one and two completions (`organization_changes_closure_multiplicity`, C17). Read
this way active inference is ZFA's own action, every closure selecting its complement, so it is
foundational as a reading of the one conjecture, not a second premise. Jim: *"the listener selects a
history and that history, if it closes, is active inference."* What selects is the listener's
capacity, not a choice: for histories with a balanced projected walk, gauge twists included, a listener of capacity `R`
receives exactly those whose excursion stays within `R` (`listener_horizon_twists`, from
`closedAtHorizon_iff_maxExcursion_le`). That theorem's `NoGauge` hypothesis excludes only the unsigned
gauge symbol of the binary string, which blocks cancellation; the gauge twists `+` and `−` project to
signed phases like every other axis, so no twist history contains it (`noGauge_twist_projection`).
The statement is about the projected walk, which is blind to axis (`binary_projection_blind`). And, for a prior positive on the closure-compatible set `C` with
`p(C) > 0` (normalized, for the information reading), conditioning on what closes is the unique
minimum-relative-entropy revision (`closure_conditioning_minimizes_kl`). A forced closure, with one
admissible completion, involves no selection among admissible completions, so it is not active
inference. That is not the same as gaining no information: learning compatibility gains `−log p(C)`,
which is zero only when `p(C) = 1`, not whenever `|C| = 1` (a uniform prior over two candidates with
one compatible gains `log 2`).
Without the successor rule organization changes nothing (`unrestricted_no_advantage`), and the policy
in [`QLF_Agency`](lean/QLF_Agency.lean) is still supplied by the modeller; deriving it from the
network's own closures is open.

## 2. The joint-closure model

A structure opens `c` closures for others and removes `h` from them each round. A fraction `r` of
every closure it opens or removes is a joint closure it takes part in itself. That every closure has
two complementary sides is proved (`closure_is_cooperative`,
[`QLF_CulturalExistence`](lean/QLF_CulturalExistence.lean)); what fraction of them include a given
structure as a party is the model's parameter `r`. The rest of what it opens spills to everyone
equally. Its persistence weight is

`w = base + spill + r·(c − h) − harm`,

with `harm` the closures others remove from it.

| Result | Theorem | What it says |
|---|---|---|
| Advantage identity | `advantage_eq` | `w₁ − w₂ = r·(net₁ − net₂) − (harm₁ − harm₂)`. Bookkeeping in a linear model |
| Creators outpersist | `creators_outpersist_iff` | With untargeted harm and `r > 0`, more net creation for others is strictly more persistence, and conversely |
| Free riders keep pace | `free_rider_keeps_pace` | With `r = 0` nothing a structure does to others changes its own weight |
| Targeted harm can win | `targeted_harm_wins_iff`, `targeted_harm_witness` | A destroyer whose removals fall on a creator outpersists it exactly when `r·c < (1 − r)·h` (witness: base `3`, `r = ½`, `c = 1`, `h = 2`, positive weights `3/2` and `2`) |
| Joint closure defeats targeted harm | `joint_closure_defeats_targeted_harm` | At `r = 1`, removing a closure removes it from the remover too, so harm costs both sides equally and any creation wins |

These results order **weights**; they do not make weights positive or say whether anything survives.
The linear weight and `r` are assumptions of the model, and `create`/`destroy` are not yet derived
from transitions of the accessible sets counted in §1.

So the claim needs `r > 0`: the creator must be a party to some of what it creates. That is Hamilton's
condition (1964) in another form: a benefit spread uniformly over everyone gives its producer no
relative advantage, which is the public-goods problem. QLF's contribution is the reason `r` is not
zero by default: a closure is joint, so whoever opens one with a partner is a party to it.

## 3. "Eventually"

Under multiplicative persistence with fixed weights `0 < w₂ < w₁` and positive starting masses, a
structure with the larger weight takes a share tending to one, however rare it starts
(`stronger_share_tendsto_one`). This is **relative** selection, not absolute persistence. A weight
below one sends a mass to zero while its share still tends to one
(`mass_vanishes_of_weight_lt_one`): with `r = ½`, `base + spill = 0.4`, a creator with `c = 1` and a
destroyer with `h = 0.5` have weights `0.9` and `0.15`, so the creator wins the whole share while both
masses vanish. With both weights above one, the losing structure still grows in absolute mass. There is no time bound: for every horizon a
starting mass exists so small that the stronger structure is still outweighed then
(`no_uniform_horizon`). The time to prevail grows with rarity and shrinks with the advantage; the
proof gives a limit, not a schedule.

## 4. "Bad will die"

A shared pool of accessible closures that loses more than it gains each round is empty within its
starting size (`net_destruction_exhausts`, `net_destruction_extinct`); one that gains more than it
loses grows without bound (`net_creation_grows`). A structure needs an accessible closure to persist,
so a population whose net effect destroys information dies, destroyers included, in a bounded number
of rounds. That sentence is a **model interpretation**: the theorem is pool exhaustion for fixed
natural-number gain and loss, and dying needs the extra premise that persistence requires an
accessible closure, with the net loss continuing. The pool is not formally coupled to mass or share.

That is the absolute statement, and its limit is the free rider. A destroyer inside a population of
creators lives on what the creators open and does not die this way. It loses **share** (§2, §3) when
`r > 0` and harm is untargeted; it can win locally when its harm is targeted and `r·c < (1 − r)·h`.

## 5. The principle, with its exceptions

| ID | Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|---|
| C40 | **What creates information for others prevails** | In the joint-closure model, structures that open more accessible closures for others than they remove outpersist those that remove more, and take the whole share in the limit; a population that removes more than it opens exhausts its closures | `creators_outpersist_iff`, `stronger_share_tendsto_one`, `net_destruction_extinct`, `net_creation_grows`, `joint_closure_defeats_targeted_harm`; information as accessible closures, not raw distinctions (`forgetting_untested_keeps_options`) | (a) `r = 0`: free riders keep pace (`free_rider_keeps_pace`). (b) Targeted harm wins locally when `r·c < (1 − r)·h` (`targeted_harm_wins_iff`). (c) *Eventually* is unbounded (`no_uniform_horizon`). (d) Raw-distinction loss is not bad: useful forgetting keeps every tested option (P26, P28). (e) A destroyer carried by creators does not die absolutely; it loses share | Proved in the model (relative selection under fixed positive weights; extinction an interpretation of pool exhaustion); social reading a conjecture |

## 6. What is not proved

- That any real society satisfies the model, the value of `r` in it, or that a linear weight is the
  right one. Encoding a society as closures, by an encoding that could fail, and comparing is the
  test ([`Framing.md`](Framing.md) §2a).
- A derivation of `r` from the closure network itself. `closure_is_cooperative` gives two sides to
  every closure, not which structures are those sides.
- Phases. The model counts closures; whether signed amplitudes cancel the advantage, as they cancel
  the most diverse completions (`diverse_completions_cancel`), is open.
- Mutation and invasion: a population where conduct changes over time.

**Proposed pre-registration gate for the social reading** (not frozen; the room protocol is not
yet written). The prediction is comparative, so the test must be: among structures with **ordered
net creation**, common base and spill, matched harm received, and `r > 0`, the one with lower net
creation does not hold or grow its share against the one with higher net creation over a window
fixed in advance. A net destroyer holding its share is not by itself a counterexample, since the
others may destroy more (`−1` beats `−2`). Before any data is read, the protocol must fix: the
observation window; how openings and removals are counted, including closures that overlap two
members; how `r` is estimated (the fraction of a member's openings and removals that close jointly
with that member is an approximation); and a quantitative rejection threshold. In a
[`QuantumOS.md`](QuantumOS.md) room, a member's participation share (fraction of closures it takes
part in) is an observable; the model's multiplicative mass is not, and the map between them is part
of the protocol.

Related: [`Social_Principles.md`](Social_Principles.md) ·
[`Requisite_Variety.md`](Requisite_Variety.md) ·
[`Cooperative_Intelligence.md`](Cooperative_Intelligence.md) ·
[`Game_Theory_QLF.md`](Game_Theory_QLF.md) · [`Principle_Ladder.md`](Principle_Ladder.md) ·
[`Principles.md`](Principles.md)
