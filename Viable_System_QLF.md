# The Viable System Model as closure of ledgers

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Stafford Beer's Viable System Model (VSM) describes any organization that can keep itself going by five
systems, an audit line, an alarm channel and recursion (*Brain of the Firm* 1972; *The Heart of
Enterprise* 1979; *Diagnosing the System for Organizations* 1985). It is built on Ashby's law of requisite
variety, which QLF already has as a statement about closures (P27,
[`Requisite_Variety.md`](Requisite_Variety.md)). [eshbi](https://eshbi.social/about), by Arseny Krasikov,
writes the VSM down as a data protocol on the AT Protocol. This page maps both onto QLF and proves the part
that is about balance.

The model and its variety arguments are Beer's; the counting is Ashby's. What QLF adds is one reading,
*to regulate is to close*, and the theorems that follow from it. They are in
[`QLF_ViableSystem`](lean/QLF_ViableSystem.lean), with no QLF axioms. Registry entries: P46–P50 (proved) and
C50 (conjecture) in [`Principles.md`](Principles.md). Tracking issue:
[#457](https://github.com/rhovision-org/quantum-logical-framework/issues/457).

**Scope, stated once.** A theorem here is about the model: disturbances and responses are twist histories,
and `A(w)`, the *ledger* of `w`, is its net action on the four axes. It says something about a real
organization only when that organization is encoded as closures by an encoding that could fail
([`Framing.md`](Framing.md) §2a). Until then each reading is a conjecture supported by a theorem.

## 1. The map

| VSM | In eshbi (draft v0.2) | On closures | What is proved |
|---|---|---|---|
| **System 1**, operations | `s1Units`; each unit is itself a holon | Each unit closes its own disturbances | A centre needs as many joint responses as the *product* of the units' varieties, autonomous units the *sum* (§2) |
| **System 2**, coordination (eshbi: *cohesion*) | `cohesion.handover`, then `cohesion.coord` naming one `writer` | A shared imbalance is corrected once | With `k` full correctors it closes iff `k = 1` (§3) |
| **System 3**, control (eshbi: *coherence*) | `coherence.command`, `coherence.resourceBargain` | The metasystem absorbs what the units leave | It must carry exactly the opposite of the summed residual; two layers multiply their varieties (§4) |
| **System 3\***, audit | `s3star.audit` | Reported ledgers are checked against actual ones | When reports sum to zero, an audit certifies the whole iff it reaches every unit (§5) |
| **Algedonic channel** | `algedonic.signal`, "never attenuated" | Every open unit is heard | A size threshold misses nothing iff it is zero (§5) |
| **System 4**, anticipation | `anticipation.signal`, anticipated environments | Part of the response is prepared early | How much preparation a correctly forecast disturbance needs, and what a forecast must get right (§6) |
| **System 5**, policy (eshbi: *beliefs*) | `beliefs.directive`, `policies.policy` | Demands with different ledgers need a choice | No single response meets both (§6) |
| **Recursion** | `s1Units` and `partOf` | Histories nested in histories | Every whole closes iff every level balances its own part (§7) |

Related principles already in the registry: C34 (pooled diversity), C35 (subsidiarity), C36 (releasing
constraints), C37 (copies add no information), C38 (synthesis) in
[`Social_Principles.md`](Social_Principles.md), and the cooperative closure results in
[`Cooperative_Intelligence.md`](Cooperative_Intelligence.md).

## 2. System 1: how many responses autonomy saves (P46)

Let unit `i` face disturbances with `kᵢ` different ledgers.

- A centre that sees everything and issues a joint response closing *each* unit, for every combination of
  disturbances, needs at least `k₁·k₂·…·kₙ` joint responses (`central_regulation_cost`).
- Units that answer their own disturbances need `kᵢ` responses each (`local_regulation_cost`).
- With `n` units facing `k` ledgers each, that is at least `kⁿ` against `n·k` (`autonomy_gap`). Ten units
  with four ledgers each: over a million joint responses, or forty.

This is Beer's argument for autonomy, as a count on closures. It compares
how many distinct joint responses occur with the sizes of the local repertoires added up. It is not a lower
bound on what a centre must store or compute: a centre that factorizes its response unit by unit can hold the
same local repertoires. The count also has an exception. A centre that only has
to close the *total* can do with less, because one unit's excess can cancel another's (§4).

## 3. System 2: one imbalance, one correction (P47)

Suppose `k` units see the same open ledger and each corrects the whole of it, round after round. Each round
multiplies the ledger by `1 − k` (`netAction_correct_iterate`). So:

| Correctors | What happens |
|---|---|
| 0 | nothing changes |
| **1** | **closed in one round** |
| 2 | the imbalance flips sign every round and never shrinks (`two_correctors_oscillate`) |
| 3 or more | it grows by the factor `k − 1` every round (`l1_correct_iterate`) |

An open ledger is closed after one or more rounds iff exactly one unit corrects
(`single_corrector_iff`). This is the oscillation Beer gives System 2 to damp, and it appears although every
unit acts correctly on what it sees. eshbi's rule, that units hand a contested setting to System 2 and it
names one writer, puts `k = 1`.

The exception: one writer is sufficient, not necessary. Units that split the correction close it whenever
their shares add up to the opposite of the imbalance (`metasystem_absorbs_residual`). A one-off correction by
two units in turn also works when the second looks after the first has acted; the theorem is about units that
act on the same view.

**Shared budgets.** The same care applies to resource bargains. In eshbi a unit can have an allowance
`amount` and an `extra` it may use while one of its indicators is out of tolerance, and `reserve` is defined
as the limit less every allowance in force. Whatever set of units is in trouble, use stays within the limit
iff all allowances **and all extras** fit in it (`allowances_safe_iff`). A non-negative `reserve` that leaves
the extras out does not guarantee this: with limit 10 and two units at `4 + 3`, the reserve is 2 and use can
reach 14 (`reserve_not_enough`). Exceeding the limit needs the units to be in trouble together, which is
what one shared cause produces. This follows the draft's text; the reference software was not tested.

## 4. System 3: the whole (P47)

- **Absorb the residual.** Units and metasystem close together iff the metasystem's response carries the
  opposite of the units' summed ledger, and it is at least as long as that sum is large
  (`metasystem_absorbs_residual`). Units that close themselves leave it nothing to do
  (`units_closed_whole_closed`).
- **Layers multiply.** If local and metasystem responses together close every disturbance, the disturbance
  ledgers number at most the product of the two repertoires (`layered_requisite_variety`). A small
  metasystem is enough when the units absorb most of the variety.
- **The whole is not the parts.** A whole can close with *every* unit open
  (`whole_closed_every_unit_open`). Read one way it is synergy: what one unit lacks another has. Read the
  other way it is a warning, taken up next.

## 5. Audit and alarm: what a report can certify (P48)

- **Totals hide.** Since a closed whole can consist of open units, a balanced total says nothing about any
  unit.
- **Partial audit does not certify.** Let the units report ledgers that sum to zero. Knowing that the
  reports of some units are true guarantees that the whole closes iff those units are *all* of them
  (`audit_certifies_iff`). An occasional System 3\* audit can catch a false report; it can never certify the
  whole.
- **Alarms cannot be filtered by size.** A channel that passes only imbalances larger than `θ` passes every
  open unit iff `θ = 0` (`threshold_sound_iff_zero`), and units each off by one step, below any positive
  threshold, add up to an imbalance of any size (`silent_units_loud_whole`).

So the rule that the algedonic channel is never attenuated is not only prudence: in this model it is the
only size threshold that misses nothing. The cost is that everything is passed. A filter on something other
than size is not covered.

## 6. Anticipation and policy (P49)

**System 4.** Take a disturbance `d` whose ledger is known or correctly forecast. It can be closed with at most `P` steps prepared in advance and at most `T`
steps after it arrives iff `‖A(d)‖₁ ≤ P + T` (`anticipation_iff`). When the ledger is larger than the time
left, preparation is the only way to close. The bound is not a strategy for an unknown disturbance, because the
prepared part is chosen for the given `d`. With one step prepared and none after, `^` and `v` each meet the
bound, yet no one prepared response closes both (`one_response_two_demands`). A prepared response closes iff the forecast had the right
*ledger*; the history may have been forecast wrongly, and a wrong ledger leaves exactly the difference
(`forecast_closes_iff`).

**System 5.** If the present and the future make demands with different ledgers, no single response meets
both (`policy_needed`, `one_response_two_demands`). Something has to choose between them or compose them. The
theorem shows that a choice or a composition is needed. It does not say who makes it, and here it is supplied
from outside.

## 7. Recursion (P50)

A holon has its own level, meaning its environment and its metasystem's answers, and parts that are holons.

- **Every level balances itself.** Every whole in the nest closes iff every level balances its own part
  (`every_whole_closes_iff_every_level`), at any depth. A parent owes nothing to parts that are closed, and
  cannot be closed by them.
- **The top can mislead.** The outermost whole can close while a part of it does not
  (`outer_closed_part_open`), so viability has to be checked at each level.
- **Identity survives exchange.** In a closed whole, one part can be replaced by another iff the two have the
  same ledger, whatever is inside them (`exchange_part_iff`). Compare `tradition_survives_turnover`
  ([`QLF_CulturalExistence`](lean/QLF_CulturalExistence.lean)).

## 8. What a closure check would add to eshbi

eshbi verifies who signed a record, under what authority, on which channel, and in what order. Its
self-model flags structural gaps: a vacant role, a dead channel, an unacknowledged alarm. It does not check
that what was committed *balances*. A signed set of commitments can be authentic, authorized and unmet.

| eshbi has | QLF would add | Theorem |
|---|---|---|
| A decision of class `commitment`, signed by a unit | Commitments written as needs and offers close iff they are met | `encode_closes_iff_met` ([`QLF_CooperativeBridge`](lean/QLF_CooperativeBridge.lean)) |
| "Any party holding the same events MUST get the same view" | Checkers that decide balance agree, and listeners in different frames get one verdict | `verifiers_agree`; `observers_agree` ([`QLF_MultiObserver`](lean/QLF_MultiObserver.lean)) |
| `reserve` | The check of §3 with the extras included | `allowances_safe_iff` |
| Notes and agreements repeated across channels | A copy adds no support | `copy_adds_no_support` ([`QLF_CooperativeClosure`](lean/QLF_CooperativeClosure.lean)) |

Limits of such a check, also proved. One ledger holds four kinds of need, so more kinds take more ledgers. It
does not see the order of acts (`no_act_encoding_sees_order`). A certificate that only restates someone's
verdict carries that verdict and nothing more (`verdict_certificate_is_the_bit`). Listeners that agree can
all miss a closure deeper than their capacity (`group_of_listeners_misses`,
[`QLF_CooperativeLimits`](lean/QLF_CooperativeLimits.lean)). And no check of balance shows that a report is
true (§5). No such verifier has been built for eshbi.

## 9. Not proved

- **C50 (conjecture).** *Organizations stay viable when, and because, they have these functions at every
  level.* This is Beer's claim that the five systems are necessary and sufficient. The theorems show that
  each function repairs a failure that occurs without it in the model. They do not show that the list is
  complete, or that real organizations fail in these ways.
- **Beer's axioms of management and the law of cohesion.** These equate the varieties of different systems.
  `metasystem_absorbs_residual` is a ledger analogue of the first axiom, not the axiom.
- **An endogenous System 5.** A policy that arises from the network's own closures is open, as in
  [`Social_Principles.md`](Social_Principles.md).
- **Phase.** Everything here is count balance. A goal that includes the phase asks for more (P24).
- **Delay and partial correction.** §3 has units that correct fully and at once. Lags and gains between 0 and
  1 are standard control theory and are not treated.

**Proposed gate for C50**, to be frozen in its own commit before any log is read: take the signed log of a
running holon; for each setting that several units write, count the reversals before and after System 2 names
one writer. If naming a writer does not reduce reversals beyond the spread between settings, the reading of
§3 is rejected for that holon. The theorems stand either way.

## Sources

- S. Beer, *Brain of the Firm* (1972); *The Heart of Enterprise* (1979); *Diagnosing the System for
  Organizations* (1985). Summary consulted:
  [Viable system model](https://en.wikipedia.org/wiki/Viable_system_model).
- W. R. Ashby, *An Introduction to Cybernetics* (1956), ch. 11.
- eshbi specification suite, draft v0.2, read 2026-12-27:
  [overview](https://eshbi.social/docs), [structure](https://eshbi.social/docs/spec/core-structure),
  [comms](https://eshbi.social/docs/spec/core-comms), [decisions](https://eshbi.social/docs/spec/ext-decisions),
  [reentry](https://eshbi.social/docs/spec/ext-reentry). The suite says that it is not ready for production
  use and that any part may change.

Related: [`Requisite_Variety.md`](Requisite_Variety.md) · [`Social_Principles.md`](Social_Principles.md) ·
[`Cooperative_Intelligence.md`](Cooperative_Intelligence.md) · [`QuantumOS.md`](QuantumOS.md) ·
[`Principle_Ladder.md`](Principle_Ladder.md) · [`Principles.md`](Principles.md)
