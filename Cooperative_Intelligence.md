# Cooperative Intelligence — what closes beyond any one participant

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

**Status.** Gates CC0, CC3 and CC2/CC6 are **proved** in Lean, with no axioms, in
[`lean/QLF_CooperativeClosure.lean`](lean/QLF_CooperativeClosure.lean). Gate CC1 (the analogical
listener) is **proved** in [`lean/QLF_AnalogicalListener.lean`](lean/QLF_AnalogicalListener.lean), no
axioms. CC4, CC7, CC9 and competing listeners are proved in
[`lean/QLF_CooperativeBridge.lean`](lean/QLF_CooperativeBridge.lean), and CC5 and CC8 in
[`lean/QLF_CooperativeLimits.lean`](lean/QLF_CooperativeLimits.lean), no axioms. CC4 holds on one
declared domain (exact one-for-one balance of needs and offers) and is proved impossible for
order-sensitive semantics under fixed per-act encodings. CC5 is a match in magnitude only, at one
located point, and a constant identity is refuted. Both stay open bridges beyond those
scopes (§5). Nothing here claims that QLF closure *is* semantic or empirical truth.

The program is a joint one with [Quantum-OS](https://github.com/rhovision-org/quantum-os): QLF states
and proves the closure conditions; Quantum-OS would instantiate them among humans and agents and test
them. In the framing of [Framing.md](Framing.md), QLF is the quantum computer that tests models, and
ZFA is its one well-supported conjecture. A cooperative protocol is one more model to test. Every
statement below is one of the four kinds of [Framing.md](Framing.md) §2: derived (a Lean theorem), a
known fact (A10–A14 in [Principles.md](Principles.md); none is used here), a bridge, or a reading.
Each verdict is one of the five of [Framing.md](Framing.md) §4: necessary, possible, impossible,
equivalent or undetermined.

| Gate | Kind | Verdict |
|---|---|---|
| CC0 consensus fallacy | Derived | **Impossible**: consensus with no observation among its sources cannot discriminate the world. **Possible**: a unanimous, consistent false consensus, for every `n`. |
| CC3 provenance | Derived | **Necessary**: origins and support are invariant under repetition, replay and copying. |
| CC2/CC6 synthesis | Derived | **Necessary**: parity needs every holder. **Possible**: an `n`-party irreducible ZFA closure. |
| CC1 analogical listener | Derived | **Necessary**: extension keeps mappings, closure carries the relation, an inconsistent branch stays inconsistent under every extension. **Impossible**: closing with an obligation open. |
| CC4 semantic → ZFA | Bridge, scoped | **Equivalent** to exact one-for-one balance of needs and offers per kind; a surplus offer does not close, so this is not fulfilment or commitment. **Impossible**: any fixed per-act encoding checked by count balance that must see order. **Undetermined** elsewhere. |
| CC5 free action vs free energy | Bridge, scoped | **Magnitude match** only: full resolution of one bit from a uniform prior changes free energy by `log 2` in size, and the decrement is the move away from resolution. **Impossible**: a constant identity over beliefs. Other models **undetermined**. |
| CC7 first closure | Derived | **Necessary**: the final verdict is schedule invariant, and a first closure stays first in every extension. **Impossible**: a permutation-invariant function giving the first balanced prefix. |
| Competing listeners | Derived | **Possible**: the race winner changes with the schedule. **Necessary**: a balanced whole balances every listener's view (not a closure for a listener that hears nothing), and covering views, each balanced, balance the whole. |
| CC8 hierarchy | Derived | **Necessary**: every level of a parity hierarchy is irreducible. **Impossible**: a finite group of capacity-bounded listeners that hears every closure. |
| CC9 certificates | Derived (bookkeeping) | **Necessary**: verifiers agree. A certificate built from an external Boolean carries that bit and nothing more. |

---

## 1. The target, stated so it can fail

> **Separately held information can resolve a question that no proper part of it resolves, and
> agreement is neither necessary nor sufficient for that resolution.**

Two conditions keep this from being empty.

1. **The parts are fixed before the answer is seen.** Without that, the statement is trivially true of
   every closure: any closed word splits after its first twist into two open pieces (CO0,
   [`QLF_CoincidenceTrivial`](lean/QLF_CoincidenceTrivial.lean) `co0_trivial_split`,
   [Coincidence_QLF.md](Coincidence_QLF.md) §4). Every theorem below fixes the holders first.
2. **"Resolves" is defined independently of closure.** Here it means *determines the answer*: agreement
   on what the coalition holds forces agreement on the answer. That is information, not ZFA. Linking the
   two is CC4 (§5a).

Four kinds of closure are kept apart throughout. **Social** closure is agreement. **Logical** closure is
satisfying stated obligations (for QLF, a ZFA verdict). **Empirical** closure is surviving
independently specified observation. **Constructive** closure is realizing a possibility by action.
Mass hysteria is the worked case of the first without the third.

---

## 2. CC0 — consensus is not evidence (proved)

A source is either an **observation**, which reads the world, or an **assertion**, which states a fixed
claim whatever the world is. A record lists the source each participant relays.

| Theorem | Statement |
|---|---|
| `consensus_fallacy` | For every `n` there is a record of `n` participants who all accept `p`, are mutually consistent, share one origin, and `p` is false. |
| `unobserved_consensus_world_free` | If no source in the record is an observation, consensus is the **same in both worlds**: it carries no information about which one holds. |
| `observed_consensus_sound` | If the record contains an observation and everyone accepts `p`, then `p` is true. |

**What this is worth.** The first two are bookkeeping in the sense of [ScientificApproach.md](ScientificApproach.md)
rule 4: consensus is a function of the record, truth is a function of the world, and nothing ties them
unless a source reads the world. That is exactly the content wanted from CC0. It is the formal boundary
between cooperative inference and collective delusion: what makes agreement informative is an
observation in its provenance, not the number of participants or their consistency.

---

## 3. CC3 — provenance is conserved (proved)

Provenance is the set of originating sources (`r.toFinset`), not the identity of the latest
transmitter. Independent support is the number of distinct observation sources (`support`).

| Theorem | Statement |
|---|---|
| `origins_replicate` | `n ≠ 0` copies of one source have exactly one origin. |
| `support_replicate_le` | Repetition never raises support above one. A thousand agents repeating one assertion are not a thousand confirmations. |
| `duplicate_suppression` | Re-transmitting a source already present changes no origin. |
| `replay_invariance` | Reordering the record changes no origin. |
| `origins_append` | A composed claim carries the union of its parts' origins (traceability). |
| `compose_same_origin` | Composing two contributions with the same origin set yields that origin set. |
| `support_append_le`, `copy_adds_no_support` | Support is subadditive, and copying sources already held adds none. |
| `separate_not_independent` | Two distinct observations of one proposition agree in every world: separate provenance is **not** statistical independence. |

These are definitional consequences of choosing *set of origins* as the measure. The choice is the
content: any measure that counts transmissions instead fails `support_replicate_le`.

**Multiplicity versus repetition.** QLF's census multiplicity counts distinct *ways* a closure happens.
Memetic repetition counts copies of one way. The provenance measure above is the one that keeps the two
apart. (Per [MostWays_First.md](MostWays_First.md), multiplicity does not decide priority either; the
first closure does.)

**Identical collaborators are useless; bisimilar ones work** (Jim, 2026-11-28). The record-level form
is proved in [`QLF_RecordForgetting`](lean/QLF_RecordForgetting.lean): a collaborator's record recovers
some distinction ours forgot iff it is not a function of ours (`recovers_iff_independent`). An identical
collaborator recovers nothing (`identical_collaborator_useless`, `redundant_record_adds_nothing`). A
collaborator can agree with us on every declared observable and still recover what we forgot, because
it reaches the same behaviour another way (`bisimilar_collaborator_recovers`, a two-bit witness).
Behavioural equivalence is not redundancy. Scope: this counts recovered distinctions; it does not say
the recovered distinction is the one a task needs, which is CC2's resolving-set question.

### 3a. Worked example: does Santa Claus exist?

Proved from the one conjecture in [`QLF_SantaClosure`](lean/QLF_SantaClosure.lean), with CC4's
encoding (a need is an axis twist, an offer its conjugate) and the record theorems above. A Christmas
is a wish answered by a gift. The five verdicts sort the question:

| Question | Verdict | Theorem |
|---|---|---|
| Does the wish→gift exchange close? | **Necessary** for a met exchange: it is count balanced, hence a full ZFA closure, for any number of households | `christmas_closes`, `christmases_closes` |
| Is "Santa delivered" a way? | **Possible**: that history is a ZFA closure, and A02 needs nothing more | `santa_way_closes` |
| Can closures tell Santa from the parents? | **Equivalent** relative to every closure observable: the closure record is a function of the acts, so it forgets who delivered | `santa_parents_equivalent`, `no_closure_observable_decides` |
| Do a million children's reports help? | No: reports computed from the gift record recover nothing | `reports_add_nothing` |
| What would decide it? | Only a record reached another way, one not computed from the gifts | `independent_record_decides` |

So Santa exists as a possibility and as a cooperative closure that millions of parents complete every
year, and the literal one-man deliverer is **undetermined** by closures, not impossible: failing to
find a separating closure is not a closure against. The content is that ZFA closure is a function of
the act history, and the deliverer is not a twist. That is a statement about evidence, which is why no
count of closures confirms or refutes who delivered.

### 3b. Santa as an emergent being: what has effect is a closure

The base case is that **every closure is cooperative**: a nonempty closure always holds a contribution and its distinct complement, and a lone side cannot close (`closure_is_cooperative`, `solo_cannot_close`). With C16, all intelligence is cooperative ([`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) §7); the multi-agent case below adds that the two sides can sit in different participants.


Jim, 2026-11-28: *"what has effect is a closure"*, and *"thoughts are things."* Santa Claus is the
worked example of an **emergent being**: an entity no individual embodies, which exists because many
participants complete one closure together, and whose thought is read as the cause of the acts attributed
to it (a reading: the theorems below do not prove that a thought causes a gift). The
gates below are proved in [`QLF_CulturalExistence`](lean/QLF_CulturalExistence.lean) from ZFA, with
CC4's per-act encoding fixed before any verdict (a wish is a need, a gift its conjugate offer).

| Gate | Proved statement | Theorem |
|---|---|---|
| Effect | *Given* an effect that factors through the closure record, it is the same on histories that close alike. That all physical effects factor through that record is the premise (Jim's "what has effect is a closure"), not a result | `effect_through_closure` |
| CE0 | The thought "Santa brings the gifts" closes in the world where Santa delivers and in the world where the parents do; a thought's closure does not settle its content | `thought_exists_content_open` |
| CE1 | Irreducible: a wish alone does not close, a gift alone does not close, the two together do | `christmas_irreducible` |
| CE3 | When the response is the encoding's answer map (each wish answered by a gift of its kind), the year closes, whatever the letters say. The matching offer is constructed by `answer`, not inferred as an effect of a thought | `answering_closes` |
| CE4 / CE6 | For traditions with equal household counts and fulfilment supplied by the encoding, every year closes and its closure record does not depend on who takes part, so it survives complete turnover. At zero households the record is balanced but nothing manifests (`manifests_iff`) | `tradition_survives_turnover` |
| CE2 | If a later year is computed from a record that identifies two worlds, the later manifestation verdicts are equal in both worlds. That is non-recovery of the lost distinction, not impossibility: a new realization can still arise (a record that forgets everything can be followed by a year with gifts). Recovering the historical route needs a record reached another way | `lost_tradition_stays_lost`, `recovers_iff_independent` |
| CE5 | Belief is not delivery: wishes and agreement with no gift never close a wish | `no_gift_no_closure` |
| Every way | With any set of helpers (parents, volunteers, a postal program, a charity, Santa), every assignment of helpers to households closes, and there are `|Λ|ⁿ` such ways, at least `2ⁿ` with two kinds of helper | `santa_every_way`, `santa_ways_card`, `santa_more_than_one_way` |

So the emergent Santa is proved to exist in the precise sense QLF allows: a recurring, irreducible
cooperative closure that happens every way its helpers can give (a census of routes, not one route;
[`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) §7 on why one route is incomplete), independent of any particular participant under the stated conditions, and whose lost history is not
recovered by records computed from it. Persistence needs renewal: retaining a record does not by itself
force another gift, and a new realization does not recover the old route. The reading, not proved here,
is that the thought of Santa is a closure in minds (a thing, not a command;
[`Consciousness.md`](Consciousness.md)) and the gift is a closure in the world it causes; [`Unreasonable_Classical_Mathematics.md`](Unreasonable_Classical_Mathematics.md) §8 has the
social-reality reading and Searle's (1995) institutional facts as the classical precedent.

**Not proved.** (1) Order: CC4 is order-blind (`order_blind`), so a gift before the wish closes too,
and order-sensitive constructive fulfilment is open. (2) CE7, that a real program instantiates the
encoding, is an empirical bridge. The obvious witness is the US Postal Service's letters-to-Santa
program, in which the public answers letters addressed to Santa; USPS dates it to 1912
([USPS history](https://about.usps.com/who/profile/history/santa-letters.htm);
[Postal Bulletin, 2012](https://about.usps.com/postal-bulletin/2012/pb22349/html/cover_013.htm)). That
its letters and gifts are a faithful CC4 instance is a matter of record, not of proof. (3) The
one-man deliverer stays undetermined (§3a).

**The third, distorted perspective** (Jim, 2026-11-28: *"without a 3rd distorted perspective nothing
happens"*). This is a **conjecture beyond the model**. What is proved is narrower, for the stated
three-body tagged-word model of [`QLF_SharedReality`](lean/QLF_SharedReality.lean):

- **In that model, the two endpoints alone share only constants** (`endpoints_share_only_constants`).
  This is on the full domain with freely variable endpoint projections. It is not a theorem about all
  two-perspective systems: on a restricted domain such as `{(0,0),(1,1)}` the two coordinate records
  already reconstruct the same nonconstant bit with no third record.
- **In that model, what `AB` and `BC` both reconstruct is exactly what `B` carries**
  (`shared_iff_overlap`), and a relay at `B` carries `A`'s ledger and ordered phase to `C`
  (`relay_ledger_transfer`, `relay_phase_transfer`).
- **A copy adds nothing.** A record that is a function of another's adds no distinction
  (`redundant_record_adds_nothing`, `identical_collaborator_useless`); a record contributes a
  distinction only if it does not factor through the other (`recovers_iff_independent`).

**Internal closure is ambiguous; only external closure is manifest** (Jim, 2026-11-28: *"internal
closure is ambiguous, only external closure is manifest externally in some perspective"*), also a
conjecture beyond the model. Proved in the same model: a closure within one body closes for that body
(`relay_closes_at_B`); whether `A` closes is not reconstructible from the `BC` record
(`zfa_A_not_from_BC`); three-body closure is not reconstructible from either pair record
(`global_zfa_not_from_pair`). These are non-reconstructibility results for those records on that
domain, not theorems that every internal closure is unobservable from every outside perspective: on
the relay domain, `relay_domain_reconstructs_zfa` shows the answer depends on the domain. Which
perspectives a physical closure reaches is the shared-reality program's open question
([`Holography_Audit.md`](Holography_Audit.md) §5).

---

## 4. CC2/CC6 — irreducible synthesis (proved)

A set `S` of variables **resolves** a question `Q : (V → ℤ/2) → ℤ/2` when any two assignments that agree
on `S` give the same answer.

| Theorem | Statement |
|---|---|
| `parity_resolves_iff` | A set resolves the parity of all variables **iff** it is all of them. |
| `parity_coalition_blind` | Any proper set, **whatever values it sees**, is compatible with both parities. |
| `parity_irreducible` | Parity is an irreducible synthesis: resolved by the whole, by no proper subset. Holds for any finite number of participants. |
| `xor_synthesis` | Two participants: together they determine `x ⊕ y`; neither alone does. |
| `dictator_not_irreducible` | The ordinary contrast: a question one variable decides is resolved by the whole but is not irreducible. |
| `coalitionResolves_iff` | A coalition of participants, each holding a variable, resolves `Q` iff the **set of variables held** does. Resolution never depends on how many members hold a variable. |
| `coalition_parity_iff` | A coalition resolves parity iff its members together hold every variable. |
| `echo_chamber_blind` | Any number of members who all hold the same variable cannot resolve parity when another variable exists. |
| `irrelevant_member` | **Limit:** a member whose variable the question ignores adds nothing. |
| `missing_variable` | **Limit:** if nobody holds some variable, no coalition resolves parity. |
| `resolves_mono` | Holding more never loses a resolution. |

So the target of §1 is proved in its information form: separately held bits resolve a question no
proper part resolves, and **no participant needs to agree with any other** on anything for that to
hold. Each holds a different bit. Diversity is productive here *because* the question depends on every
variable; `irrelevant_member` and `echo_chamber_blind` are the two ways it fails to be.
Two of CC6's listed limits are not yet proved: that redundancy can raise reliability without adding
information (this needs a noise model), and that contradictions must be resolved rather than averaged
(CC1's rejection predicate now exists, §4b; the cooperative statement is not yet proved).

### 4a. The substrate witness, and how `StrongCoIncides` fits

On the twist alphabet, `n` parties contribute `^` and one contributes `v^n`.

| Theorem | Statement |
|---|---|
| `star_closes` | All `n + 1` parties together are a ZFA closure. |
| `star_irreducible` | No nonempty proper sub-coalition, taken in order, closes. |
| `star_one_is_primordial` | The case `n = 1` is the primordial `^ \| v`: each side open, the pair closed. |

This is an `n`-party irreducible **joint closure**, with the holders fixed before the closure is
checked, so it escapes CO0.

`StrongCoIncides` ([Coincidence_QLF.md](Coincidence_QLF.md) §3) fits as a **stronger, two-origin,
algebraic** condition, not as the representation of cooperative synthesis:

- It is two-origin. The `n`-party analogue above is defined by sub-coalition closure; no `n`-origin
  `StrongCoIncides` exists yet.
- Irreducible closure does not imply it. The gauge pair `+ | −` is irreducible (neither side closes
  alone) but each side folds to a scalar, so it is in the product sector and not strong
  (`gauge_pair_is_product_sector`). For even `n` the last party's `v^n` also folds to a scalar.
- Neither substrate condition is the information condition of §4. `^ | v` is not "about" any question.
  Showing that an encoding of a cooperative history closes **iff** its question is resolved is CC4.

---

## 4b. CC1 — the analogical listener (proved)

An analogy `A : B :: C : ?` is a **partial correspondence** from a source relational structure to a
target one (one binary relation each, finite). Its unmapped source elements are its **open
obligations**. It **closes** when no obligation is open and every source relation is carried exactly
onto the target. It is **rejected** when no extension closes.

| Theorem | Statement |
|---|---|
| `extend_le`, `extend_keeps` | Filling an obligation never rewrites an established mapping. |
| `closed_preserves` | A closed analogy carries every source relation onto the target. |
| `consistent_extend_iff` | Filling one obligation keeps consistency **iff** a local check against the element itself and everything already mapped passes. A listener can grow one contribution at a time, and each contribution is checked against what is there, not re-checked from scratch. |
| `not_consistent_iff` | An invalid correspondence has a concrete counterexample: two mapped elements whose relation is not carried. Consistency is decidable on finite structures. Rejection (no closed extension exists) is not decided by anything in the module. |
| `open_not_closed`, `closed_has_no_obligation` | An analogy with an open obligation is not closed, so it is never promoted to a validated correspondence. |
| `inconsistent_persists`, `inconsistent_rejected` | Inconsistency survives every extension of that branch, so an inconsistent branch is rejected. A failed proposal does not invalidate its consistent parent or other branches. |
| `consistent_not_extendable`, `other_branch_closes` | **Consistency is not extendability.** Source edge `0 → 1`, target edge `1 → 2` with `0` isolated: mapping `0 ↦ 0` passes every local check yet no extension closes, while `0 ↦ 1` completes with `1 ↦ 2`. So `inconsistent_rejected` has no converse, and greedy growth by the local check can stall. |
| `extend_mapped_noop` | Offering a target for an element already mapped is a no-op, whatever is offered. It preserves the established mapping; it does not report a conflict. |
| `rutherford_closes`, `wrong_completion_rejected` | Worked case, a stipulated finite relation model rather than physical validation: sun : planet :: nucleus : ? closes with *electron*; filling it with *nucleus* is rejected (planet orbits sun, nucleus does not orbit itself). |
| `similarity_not_correspondence` | A map that matches every element's label perfectly can still fail to carry the relation. Similarity can guide the search; it is not a proof. |

**What it is worth.** These are properties of finite partial maps, standard in model theory. The
operational contract they give a Quantum-OS listener is narrow, and should be stated as narrowly:

- A proposal to fill an **open** slot of an **already consistent** map is accepted or refused by a
  local, decidable check. Passing it keeps the branch consistent; it does not promise the branch can
  close (`consistent_not_extendable`).
- A refused branch stays refused under extension, but the refusal is **branch-relative**: the parent
  and other branches are untouched.
- A conflicting offer for an already mapped element is silently ignored by `extend`. Detecting and
  reporting it is a separate check, not defined here.
- Nothing with an open obligation is called closed.
- `Closed` is exact agreement of the relation on every source pair under a total map. It imposes no
  injectivity or surjectivity: not an isomorphism, not unique, not covering the target.

CC6's cooperative contradiction policy (resolve rather than average) is **not** established by this;
§4 keeps it open. Not done here: higher-order analogies whose elements are closed analogies, and any
encoding of an analogy as a twist history. Competing listeners, a hierarchy and CC4 on another domain
are in §5.

---

## 5. Gates CC4, CC5, CC7, CC8, CC9 and competing listeners

All of these are Lean theorems with no axiom: [`QLF_CooperativeBridge`](lean/QLF_CooperativeBridge.lean)
(CC4, CC7, listeners, CC9) and [`QLF_CooperativeLimits`](lean/QLF_CooperativeLimits.lean) (CC5, CC8).
Where a bridge does not hold in general, what is proved is its scope and a counterexample beyond it.

### 5a. CC4: semantic to ZFA, on a declared domain

The domain is **needs and offers on four kinds**. A cooperative history is a list of acts, each
`need k` or `offer k`. The encoding is fixed act by act before any verdict: a need of kind `k` is the
twist on axis `k`, and an offer is its conjugate.

| Result | Theorem |
|---|---|
| The encoded history closes iff, for every kind, needs and offers are equal in number. Sound and complete for exact one-for-one balance. | `encode_closes_iff_met` |
| A surplus offer leaves every need answered, yet the history is not balanced and does not close. | `surplus_offer_not_met` |
| A met history is a full ZFA closure, Pauli fold included. | `met_pauli_closed` |
| The encoding is a homomorphism, so it cannot see the verdict it produces. | `encode_append` |
| Any decidable predicate has *some* encoding whose closure is that predicate, so the existence of an encoding is no evidence. | `any_verdict_encodes` |
| No fixed, context-free per-act encoding into twist words, checked by count balance, represents a semantics that tells `[need, offer]` from `[offer, need]`. | `no_act_encoding_sees_order`, `order_blind` |

So CC4 holds where the question is exact conservation of needs and offers, one for one. It is not
ordinary fulfilment, commitment or causal matching, and it is impossible, for this class of encodings,
where the question is whether an offer *answered* a need asked earlier. Count balance is blind to order, and that
blindness is a theorem, not a gap in effort. Whether a real cooperative task is a needs-and-offers
history is a reading. Outside this domain CC4 is undetermined, and the Quantum-OS arm E stays
unavailable for any task that needs order.

### 5b. CC5: QLF's `log 2` is one free-energy change, not free energy

| Result | Theorem |
|---|---|
| Fully resolving a binary question with prior `p` gains `−log p`. | `kl_delta_prior` |
| That gain equals QLF's per-closure `log 2` iff the prior is uniform. | `quantum_matches_iff_uniform` |
| Against a uniform reference, a belief that resolves the bit only partly gains strictly less. The bound is for the uniform reference only: with `p = 1/100`, `q = 1/2` already exceeds `log 2`. | `partial_belief_below_quantum` |
| The sign: under `vfe`, moving from the uniform belief to full resolution *raises* free energy by `log 2`, and the reverse move lowers it by `log 2`. | `vfe_resolution_signed` |
| Variational free energy depends on the belief, so no constant equals it for every belief. | `vfe_not_constant`, `no_constant_identity` |

These are information gains, not dynamics. The match with QLF's per-closure decrement `−log 2`
([`QLF_FreeEnergy`](lean/QLF_FreeEnergy.lean)) is in **magnitude** at one located point (one bit,
uniform prior, full resolution), and the decrement corresponds to the move *away* from resolution.
Read the KL probabilistically only for `0 < p < 1`: Lean's `log 0 = 0` and totalized division do not
represent the infinite divergence of a delta on an impossible outcome. Nothing here excludes numerical
matches in other generative models. For finite ones the exact statement is P58: the least free energy is the
surprise of closing ([`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md) §2).

### 5c. CC7: first closure relative to a schedule

| Result | Theorem |
|---|---|
| Whether the whole history closes does not depend on the schedule. | `final_verdict_schedule_invariant` |
| When it first closes does: the same four acts first close at 2 in one order and at 4 in another. | `first_closure_schedule_dependent` |
| No permutation-invariant function returns the first balanced prefix: the first closure is a fact about the schedule. This says nothing about whether a physical global clock exists. | `no_schedule_free_first_closure` |
| A first closure stays the first closure of every extension. It is a fact about a past prefix, not the current closure state. | `isFirst_append` |

### 5d. Competing listeners

A listener hears only the acts of the kinds it attends to.

| Result | Theorem |
|---|---|
| Which of two listeners closes first depends on the schedule. | `race_schedule_dependent` |
| If the whole history is met, every listener's view is met. A met view is not a closure. | `whole_met_listener_met` |
| One listener's view can be met while another's is not (`[need 0, offer 0, need 1]`), and a listener that hears nothing is vacuously met and never closes. | `partial_listener_views`, `vacuous_listener_never_closes` |
| Listeners whose kinds cover all four, each met, make the whole met. | `listeners_cover_met` |

Listeners can disagree about *when*. They agree about *whether* only in the sense of the two
implications above: a balanced whole balances every view, and views that together cover every kind,
each balanced, balance the whole. Without the coverage premise the reverse fails, and views of an
unbalanced whole can differ. A race between listeners is a fact about the schedule.

### 5e. CC8: hierarchy, and the Law of Exceptions

| Result | Theorem |
|---|---|
| A two-level hierarchy (blocks report their parity, the top adds the reports) computes the flat parity. | `hierarchical_parity` |
| The top needs every block's report, and each report needs every member of its block. | `reports_irreducible`, `block_irreducible` |
| A coalition missing one leaf member cannot resolve the top. | `missing_leaf_blind` |
| A capacity-`R` listener that does not hear a closure returns *undetermined*, and the closure is real at `R + 1`. | `budget_failure_undetermined` |
| Pooling two capacity-bounded listeners hears exactly what the larger one hears. | `pooled_capacity` |
| Any finite group of capacity-bounded listeners misses a real closure. | `group_of_listeners_misses` |

A hierarchy factors an irreducible question and never lets a level skip a member. The capacity results
are corollaries of [`QLF_LawOfExceptions`](lean/QLF_LawOfExceptions.lean): failing within a budget is
not impossibility, and no finite committee is final. That a human or AI participant is a
capacity-bounded listener is a reading.

Scope. Irreducibility is for the stated parity hierarchy with independently variable inputs, and a
multi-level synthesis is meaningful only with nonempty blocks. `pooled_capacity` is the disjunction of
two nested horizon predicates on the same history; it bounds neither arbitrary cooperative computation
nor compositional pooling. The step from a cooperative resolver to a horizon is a modelling assumption.

### 5f. CC9: certificates

| Result | Theorem |
|---|---|
| Two procedures that each decide count balance are the same function, so the verdict depends on the certificate, not on who checks it. | `verifiers_agree` |
| An accepted certificate's claim is the true verdict, and an accepted positive one is a Pauli receipt. | `verify_sound`, `verify_true_pauli` |
| A certificate built from an external verifier's Boolean verifies exactly when the Boolean is true. | `verdict_certificate_is_the_bit` |

`verifiers_agree` is bookkeeping, true of any decidable checker. The last row is the kill condition "a
certificate restates an external verdict", proved: such a certificate carries one bit and nothing more.

### 5g. Still open

| Gate | Status | Note |
|---|---|---|
| Constructive closure | Partly addressed | The Need → Offer → Commitment step is closure selection: choose offers so that an obligation closes. [`QLF_ClosureSelection`](lean/QLF_ClosureSelection.lean) `selection_closes_iff` decides it in polynomial time in what is written ([Framing.md](Framing.md) §4a), for conservation of written counts only. Fulfilment and acknowledgement are outside the substrate and stay empirical. |
| CC4 beyond needs and offers | Open bridge | An encoding of an order-sensitive semantics would need an order-sensitive closure. Pauli closure is order sensitive in general, but count balance already entails it (`count_balanced_pauli_closed`), so ZFA closure cannot supply it. A different mechanism, or a different domain, is needed. |
| CC5 for other models | Finite models addressed | For any finite generative model with closure as the datum, the least free energy is the surprise of closing, `−log p(C)` (`closure_freeEnergy_min`, P58; [`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md) §2). Continuous and dynamical models stay open. |
| CC6 contradiction policy | Open | How a cooperative listener handles conflicting offers. CC1's `extend` silently ignores them. |

Related: [Diversity_Composition_QLF.md](Diversity_Composition_QLF.md) (D8a, cross-type composition)
is the diversity thread on the substrate; CC6 here is its information-theoretic counterpart.

---

## 6. Corrections to the proposal this program started from

The initiating proposal was read as a plan, not a specification. Where it does not hold as stated:

1. **"Separately originating information can participate in a joint closure inaccessible to any
   individual origin."** On the bare substrate this is CO0-trivial. It has content only with holders
   fixed in advance (§1), which `star_irreducible` respects.
2. **CC2 asked whether `StrongCoIncides` is the right representation.** It is not, on its own: it is
   two-origin and algebraic, and irreducible closure can lie in the product sector (§4a).
3. **The XOR witness uses no QLF.** It is information theory. It proves cooperative synthesis in that
   sense; it does not show that QLF closure selects it. That is CC4.
4. **CC0 and CC3 are largely definitional.** That is stated rather than hidden (§2, §3). Their value
   is to fix the measure (origins, observation) against which Quantum-OS claims can be tested.
5. **Agreement on `/solve` is logical closure, not empirical closure.** Quantum-OS rooms that compute
   the same `/solve` on a joint position agree on a computed closure ([QucalcSearch.md](QucalcSearch.md)).
   By CC0 that agreement is not evidence about the world unless an observation is in its provenance.
   Docs that read a room's shared closure as validated truth should say so.

---

## 7. Relation to azoth PR #82

[PatrickMockridge/azoth#82](https://github.com/PatrickMockridge/azoth/pull/82) ("Add the intake
review", merged 2026-11-26) adds an intake dossier of sources, claims and bindings, and a
deterministic checker that splits gaps into **hard** (target refused) and **soft** (a licensed rule or a
lower source rung, flagged and run), with a four-role agent team (reader, clerk, assessor, auditor). Its
auditor is told the review is "clerical, not a proof that the quoted number is the right physics."

It uses none of QLF's vocabulary (no listener, closure, ZFA or consensus). The relation is structural:

- A dossier with source rungs is a **provenance record** (CC3), and refusing a target on a conflicting
  pair of sources is the operational form of "consensus does not override a contradiction" (CC0).
- Hard and soft gaps are **open obligations** with a rejection predicate, close to what CC1's
  listener needs.
- Its own disclaimer is the CC4 distinction: a clerical check of inputs is verification, not a
  derivation of the result.

It is a useful prior example for the Quantum-OS side, specifically the certificate and lifecycle
(QOS4–QOS5 in the proposal). It does not bear on the QLF proofs.

---

## 8. Where to go next

1. CC1 extensions: multiple relations, and analogies whose elements are closed analogies.
2. An `n`-origin `StrongCoIncides` and a census of how many irreducible `k`-party closures are strong.
3. CC4 beyond needs and offers: an order-sensitive domain needs a closure that sees order, which ZFA
   count balance provably does not (§5a, §5g).
4. Cooperation and inquiry together: about a parity, one member's answer is worth nothing and all of them a
   full bit (`inquiry_needs_cooperation`, [`QLF_LatentPrediction`](lean/QLF_LatentPrediction.lean);
   [`JEPA_QLF.md`](JEPA_QLF.md) §4). Who asks which question next is open.
   Agreement by everyone comes no more often than the slowest member, and a wrong conclusion each member can
   close alone can fail only when they close together ([`Big_Ideas.md`](Big_Ideas.md),
   [`Rationalization.md`](Rationalization.md)).
5. The Quantum-OS side, as an issue there: cooperative listener, provenance graph, certificates and the
   five-arm experiment, kept separate from the frozen `quantum-os#322` controller experiment.
