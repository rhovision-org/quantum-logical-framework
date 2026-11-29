# The principle ladder: from equal and opposite action to intelligence

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

This page rebuilds QLF's principles from the bottom up, from the founding principle to the claim
that the universe is intelligence, and maps where each proved principle and each proved exception
applies. It is a map over [`Principles.md`](Principles.md), which stays the registry: the IDs (A, P,
C, B) are that page's, and a status here is never stronger than the row there. The abstraction
principle (P26, new in [`QLF_Abstraction`](lean/QLF_Abstraction.lean)) is placed on the rung where
it is proved.

Each rung says what is **proved**, what is a **conjecture**, and what is a **reading**, and names the
exceptions that are proved as well. An exception is a result too: it says where a principle stops.

---

## 0. The founding principle

Jim (2026-11-29): *"our founding principle is equal and opposite logical octoid, zfa follows
equivalently on the bases that the universe is a quantum computer."*

The word "octoid" does not appear elsewhere in the repository. This page reads it as the
**eight-twist frame**: four axes, each with two opposite twists, `^ v`, `> <`, `/ \`, `+ −`. As
vectors these are `±e_a` in `ℤ⁴` ([`Closure_Walk.md`](Closure_Walk.md)), the eight vertices of the
four-dimensional cross-polytope. *Equal and opposite on the octoid* is then: on every axis, as much
action one way as the other.

**What is proved.**

- Equal and opposite action on the octoid is count balance: zero net handedness on each of the
  four axes is exactly `countBalanced` (`zfa_iff_handedness_balanced`,
  [`QLF_Handedness`](lean/QLF_Handedness.lean)).
- It is equivalent to the full ZFA test, count balance *and* Pauli closure, because the second is
  entailed by the first (`octoid_balance_iff_zfa`, [`QLF_Abstraction`](lean/QLF_Abstraction.lean),
  from `count_balanced_pauli_closed`, [`QLF_TwistAlphabet`](lean/QLF_TwistAlphabet.lean)).
- Eight is forced, not chosen, once the frame is fixed: `|Σ| ∈ {2,4,8}` and only eight carries
  non-commuting observables (`noncommuting_iff_eight`,
  [`QLF_AlphabetNecessity`](lean/QLF_AlphabetNecessity.lean)), given the known facts A11 and A14.

**Where "the universe is a quantum computer" enters.** In the equivalence above it enters as the
Pauli representation: a twist *is* a signed Pauli matrix and a history *is* their product, so
Pauli closure is a statement about a quantum computation. With that representation the equivalence
is a theorem. That the universe *is* this computation is the first of the four levels of
[`Framing.md`](Framing.md) §3, the foundational thesis, which is A01 read as computation; it is not
a second conjecture and not a theorem. What is proved about the substrate as a computer is that its
native operations are classically complete (`fredkin_complete`,
[`QLF_QuantumComputer`](lean/QLF_QuantumComputer.lean)) and quantum universal on presence strands
(`native_universal`, [`QLF_NativeUniversality`](lean/QLF_NativeUniversality.lean)), and that any
computable model's records have an encoding with one decoder (`anthropic_equivalence`,
[`QLF_AnthropicEquivalence`](lean/QLF_AnthropicEquivalence.lean)).

**Proved exceptions.**

- Pauli closure alone is not ZFA: unbalanced histories can fold to `±iI`
  (`unbalanced_can_be_imaginary`, [`QLF_BalancedPhaseReal`](lean/QLF_BalancedPhaseReal.lean)).
- The binary pos/neg ZFA of [`QLF_Axioms`](lean/QLF_Axioms.lean) is weaker than octoid balance:
  `>\` is not balanced but its binary projection closes (`binary_projection_blind`,
  [`QLF_ColourClosure`](lean/QLF_ColourClosure.lean)). The binary filter is an abstraction of the
  octoid one that forgets colour (`binary_abstraction_forgets_colour`, rung 4). So the founding
  statement belongs on the eight twists, not on the binary string.

**Status.** A01, the one well-supported conjecture, stated on the octoid. Its equivalence with the
runtime ZFA test is **proved**; the identification of the universe with the computation is the
**thesis**.

---

## 1. Signed distinctions

| Principle | What it says | Status | Proved exception or limit |
|---|---|---|---|
| P01 Conjugate balance | Each twist has one conjugate; balance is one integer per axis | Definition plus proved alphabet constraint | Six twists are impossible |
| P04 A priori orientation | Every finite history has a completion; what it must supply is fixed, how is not | Proved | Completion is not unique (`completion_not_unique`) |
| P14 Distance equals delay | Shortest completion = ℓ¹ norm of the signed action | Proved | Colour distance is at most one twist, so it is not this delay; metric reading is B01 |

## 2. The closure algebra

| Principle | What it says | Status | Proved exception or limit |
|---|---|---|---|
| P02 Pauli closure | Balanced histories fold to `±I` | Proved | Converse fails (rung 0) |
| P05 Isolation is closure | A part is invisible to the balance exactly when closed | Proved | Not a derivation of laboratory decoherence |
| P06 Forced sharing | A joint closure with an unclosed part is shared | Proved | |
| P07 Composability | Closed histories compose | Proved | Multiplicities do not factorize (folding-rate prediction failed) |
| P18 First-return decomposition | Unique factorization into prime closures | Proved | |
| P23 Colour singlets | Every closure has zero `F₃²` colour | Proved | Converse fails; SU(3) identification conditional |
| P24 Organization carries phase | Same inventory, opposite fold | Proved | "−I iff handed" holds at length 4 only |

## 3. History selection

A01 says which histories become events: those that close, and along a history the first closure is
the event (A07). This rung collects what is proved about that selection. Its wider implications
are tracked in issue [#358](https://github.com/rhovision-org/quantum-logical-framework/issues/358) (Jim, 2026-11-29: *"history selection may fit in but has other
implications"*).

| Principle | What it says | Status | Proved exception or limit |
|---|---|---|---|
| A07 A closure is an event | First closures are prefix-free; cylinder mass `≤ 1` | Proved (measure); probability reading is B09 | |
| P13 Closure is irrevocable | Closed at `R` ⟹ closed at every larger `R` | Proved | |
| P19 One closure decides | Observational equivalence is decided by one closing context | Proved (two bodies) | That phase is the only observable is open |
| P20 Selection without purpose | Same niches iff same net | Proved | Not a biological mechanism |
| P22 Most possibility never closes | At least a quarter never closes (measured 80.7 %) | Proved (bound) | |
| C04 Priority is first closure | First closure decides priority; multiplicity decides frequency | Proved; independent case paper proof | **Restricted**: fails for overlapping competitors (Penney) |
| C29 Computing by closure | Choosing words so an obligation closes is a reachable-charge sweep | Proved | No NP-hardness transfers |

## 4. Abstraction (P26)

**The Principle of Emergent Abstraction.** *Every reduction of distinguishable information induces an
abstraction, and the abstraction keeps exactly the relations invariant under the distinctions
lost.*

This is elementary mathematics (the kernel of a function, its quotient, `Quotient.lift`, and the
Shannon chain rule), proved in [`QLF_Abstraction`](lean/QLF_Abstraction.lean) with no axioms. It is
not a new law and not a postulate of QLF: it holds for any deterministic record. It reuses
`Forgets` and `forgets_iff_not_injective` from [`QLF_RecordForgetting`](lean/QLF_RecordForgetting.lean)
and generalizes `invariant_iff_class_function` from
[`QLF_ClosureEquivalence`](lean/QLF_ClosureEquivalence.lean).

| Part | Theorem |
|---|---|
| The abstraction is the image, `H/∼_D ≃ im D` | `abstractionEquivRange` |
| Loss leaves an abstraction | `loss_leaves_abstraction`, `nontrivial_class_iff_forgets` |
| Exactly the invariant properties survive, uniquely | `invariant_descends_iff`, `descended_unique` |
| Successive loss gives a hierarchy, strict exactly where a step forgets | `abstraction_refines`, `coarsen_surjective`, `coarsen_injective_iff` |
| Chain rule for **any** measure, `H(X) = H(D X) + H(X \| D X)` | `chain_rule`, `abstraction_entropy_le` |

`record_partition` had the chain rule for the uniform measure only; `chain_rule` removes that
restriction for a deterministic record (C30).

**Derived from A01, not assumed.** Jim's draft noted that what remained was to derive the
information restriction from equal and opposite action itself. For the ZFA filter this is now done:

- **Closure is an abstraction.** With `full_zeno_prune` as the record, the closed histories are
  exactly the class of the empty history (`closed_iff_vacuum_class`).
- **Closure loses information.** `[+,−]` and `[−,+]` are distinct and both close
  (`closure_forgets_route`, `closure_not_injective`).
- **The ledger survives.** The net count descends to the closure abstraction
  (`ledger_survives_closure`, from `full_prune_invariant`). So C06, *closure conserves the ledger and
  erases the route*, is the abstraction principle applied to A01's own filter.
- **The closure classes are an abstraction.** The classes of
  [`QLF_ClosureEquivalence`](lean/QLF_ClosureEquivalence.lean) are the abstraction of the closure
  token `(ledger, fold)` (`closureSetoid_is_abstraction`).

**Proved exceptions: what does not survive.**

- Colour does not descend to the binary abstraction (`binary_abstraction_forgets_colour`).
- Baryon winding does not descend to the closure classes (`baryonNumber_not_class_function`).
- On balanced histories, a class function of the fold carries one bit (`class_function_factors`,
  [`QLF_ClassFactoring`](lean/QLF_ClassFactoring.lean)).
- What a record forgot can be recovered only by a record that is not a function of it
  (`recovers_iff_independent`); a later record computed from the earlier one recovers nothing
  (`later_forgets_of_earlier`).

**Readings, not yet derived.** Jim's draft lists abstraction in holography, relativity,
thermodynamics, consciousness, AI and emergence. Each becomes a result only when the
information-reducing map of that domain is derived from closures and the invariant it keeps is
proved to descend. Until then each is a reading. The bounded word-level case of holography's event
quotient is audited in [#354](https://github.com/rhovision-org/quantum-logical-framework/pull/354)
(open): phase, length and ledger quotients fail there, the access-signature partition does not.

**The three-line summary** (Jim's draft): *information synthesis produces diversity; information loss
produces abstraction; abstraction makes higher-order synthesis possible.* The middle line is
**proved** (P26). The first is supported by P11 (closures grow exponentially) and C07 (complementary
composition creates novel closures), with the phase restriction of C07. The third is a
**conjecture**: nothing yet shows that a quotient enables a closure the original could not make.

## 5. Capacity and time

| Principle | What it says | Status | Proved exception or limit |
|---|---|---|---|
| P12 Law of Exceptions | Every finite capacity has an exception at a larger one | Proved | "Every law has an exception" as a set statement is a tautology |
| P15 Depth is latency | Passes to closure = maximum excursion | Proved | Needs balance and no gauge twist |
| P16 / C03 Time is not event count | Same inventory, different latency | Proved | |
| P17 Listening | A horizon `R` hears exactly excursion `≤ R` | Proved | |
| P25 Dependency clock | Depth belongs to dependencies, not serialization | Proved in stated cases | General partial order not formalized |
| C15 History carries memory | Inventory is not a sufficient state for latency | Proved (projection) | Readings for memory or consciousness are conjecture |

C15 is P26 again: the inventory is an abstraction of the history, and latency does not descend to
it.

## 6. Perspective and shared reality

| Principle | What it says | Status | Proved exception or limit |
|---|---|---|---|
| P21 Perspective locality | No signalling; singlet violates CHSH | Proved (two bodies) | A naive census record does signal (`record_signals`) |
| C11 Interaction is shared closure | Shared events are not reconstructible from the bodies' words | Partial | "First" not formalized |
| C13 Shared reality is overlap | `shared_iff_overlap` | Partial | Accessibility from dynamics open |
| C23 Recursive perspectival existence | Three plus one is forced for the frame | Clause 1 proved, clause 2 conjecture | Shared closure does not need the fourth axis |

## 7. Computation

| Principle | What it says | Status | Proved exception or limit |
|---|---|---|---|
| P10 Universality | Every terminating NAND-delay graph has a ZFA encoding | Proved, **bookkeeping** | The encoding is ZFA for any edge list |
| Classical execution | Substrate gates evaluate every Boolean function (`fredkin_complete`) | Proved | |
| C26 Native quantum universality | `native_universal` | Proved (on rays) | No approximation rate |
| C27 Anthropic equivalence | `anthropic_equivalence` | Proved for records, computability premise | `N`-body observational equivalence open |
| C28 Five verdicts | Interface in [`QLF_ModelTesting`](lean/QLF_ModelTesting.lean) | Method; interface proved | An encoding that cannot fail tests nothing (`vacuous_of_cannot_fail`) |

## 8. Cooperation

| Principle | What it says | Status | Proved exception or limit |
|---|---|---|---|
| Every closure is cooperative | Every nonempty closure holds two complementary contributions (`closure_is_cooperative`, [`QLF_CulturalExistence`](lean/QLF_CulturalExistence.lean)) | Proved | Complementary sides, not distinct *origins* (issue #283) |
| CC2/CC6 Irreducible synthesis | A coalition resolves parity iff it is everyone (`parity_resolves_iff`, [`QLF_CooperativeClosure`](lean/QLF_CooperativeClosure.lean)) | Proved | Echo chamber blind (`echo_chamber_blind`); missing variable |
| CC0 Consensus | Consensus with no observation is world-independent (`consensus_fallacy`) | Proved, bookkeeping | |
| CC4, CC7 | Exact need/offer balance; first closure schedule-dependent ([`QLF_CooperativeBridge`](lean/QLF_CooperativeBridge.lean)) | Proved | Order-sensitive fulfilment open |
| CC5 | Free action matches Friston's free energy in magnitude only ([`QLF_CooperativeLimits`](lean/QLF_CooperativeLimits.lean)) | Proved (limit) | No identity (`no_constant_identity`) |
| C18 Active inference | Nash = closure for potential games (`nash_iff_closure`) | Partial | Matching pennies has no free-action functional |

## 9. Intelligence: a taxonomy of facets

Jim (2026-11-29): *"intelligence can be many things, each adding the breadth of intelligence.
perfect memory, abstraction, problem solving, pattern recognition etc. we prove what we can, the
verdict will always be subjective."*

So intelligence is not one principle here but a **taxonomy**: each facet is a capacity that can be
stated on closures and proved or not on its own, and breadth is how many facets a system has. The
facets are what QLF can prove. Whether a given breadth deserves the word *intelligent* is a
judgement, and stays one: it is a verdict relative to stated conditions
([`Framing.md`](Framing.md) §4), not a theorem.

| Facet | Stated on closures | What is proved | Proved limit | Status |
|---|---|---|---|---|
| **Memory** | A record that persists and is not undone | Closure is irrevocable (`closedAtHorizon_mono`, P13); the ledger is conserved (P08); history holds what the inventory loses (C15) | Memory of the route is not perfect: closure forgets it (`closure_forgets_route`), and a later record cannot recover it (`later_forgets_of_earlier`). Perfect memory is of the ledger only | Proved, with that limit |
| **Abstraction** | Keeping what is invariant under the distinctions lost | P26 (`invariant_descends_iff`, `chain_rule`), derived for ZFA closure (`ledger_survives_closure`) | Colour does not survive the binary projection | Proved |
| **Pattern recognition** | A class function: one output for every history in a class | Exactly the invariants are recognizable (`invariant_descends_iff`) | On balanced histories a function of the fold carries one bit (`fold_eq_classBit`, `class_function_factors`) | Proved |
| **Problem solving** | Supplying a closure for an open obligation | Minimal completion length = imbalance (`closing_cost_exact`); closure selection is a reachable-charge sweep (`selection_closes_iff`, C29); every Boolean function is evaluated (`fredkin_complete`) | Blind search needs exponentially many trials (`closure_search_lower_bound`); no NP-hardness transfers | Proved for the stated class |
| **Learning** | Updating a belief from one observation | The MrE update is unique and its expected gain is at most `log 2` (`mre_update_unique`, `eig_le_log_two`, [`QLF_MrEUpdate`](lean/QLF_MrEUpdate.lean)) | The pointwise bound is false (`pointwise_bound_false`) | Proved |
| **Consistency** | Keeping a model that does not contradict its records | `consistent_extend_iff` ([`QLF_AnalogicalListener`](lean/QLF_AnalogicalListener.lean)) | Consistent is not extendable (`consistent_not_extendable`) | Proved |
| **Strategy** | Choosing against other perspectives | Nash = closure (`nash_iff_closure`); welfare as potential (`welfare_game_potential`) | Matching pennies has no free-action functional | Proved for potential games |
| **Cooperation** | Closing what no part closes alone | `closure_is_cooperative`, `parity_resolves_iff` | Echo chamber blind; consensus without observation is world-independent | Proved |
| **Creativity** | Composing a closure neither part makes alone | `complementary_composition_creates_novel_closure` (C07) | The most diverse completions cancel once phases count (`diverse_completions_cancel`) | Proved (witnesses) |
| **Self-knowledge** | A conservative return of a system to itself | Toy forms (`conservative_return`) | Self-knowledge as bisimulation not started | Conjecture (C22) |
| **Agency** | Changing the multiplicity of accessible closures | None | | Conjecture (C17) |

**C16 restated.** *Intelligence is the capacity to synthesize new closures* becomes the umbrella over
the facets: each facet is a kind of closure synthesis, and C16's content is that the facets are
kinds of one operation. Each facet row stands without C16. What C16 adds is the unification, and
that is the conjecture.

## 10. The universe is intelligence

Three layers, as in [`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) §7 (the cooperative paragraphs):

1. **Proved.** Every closure is cooperative, quantum (P02) and an abstraction (P26), and the facets of rung 9 marked proved hold of the substrate.
2. **Derived from two premises.** If the universe is the totality of its closures (the thesis,
   rung 0) and intelligence is closure synthesis (C16, a conjecture), the universe is a collective
   intelligence.
3. **Indistinguishable relative to closures.** No closure observable separates accounts of who
   authored a closure (`attribution_indistinguishable`, definitional).

**Status: a conjecture resting on the thesis and on C16.** It is not proved, and the ladder does not
make it proved: every rung below it is a theorem, the step onto it is C16. Statements elsewhere that
call matching constants "the measurement that the universe is intelligence" go beyond this status;
plan item 4 below lists them for correction ([`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) §9).

---

## 11. The application map

A principle **applies** in a domain when there is a theorem about that domain's own objects; it is a
**reading** when the domain's map to closures is not derived. The table lists the instances proved
so far and the exceptions found there.

| Domain | Principles applied (theorem) | Proved exception there |
|---|---|---|
| Quantum logic | P03 MO2; P19; P21 | General orthomodular representation open |
| Chemistry | P07 and cycle rank (`reaction_delta`, [`QLF_Unsaturation`](lean/QLF_Unsaturation.lean)) | Stereochemistry: valence graphs are mirror-symmetric |
| Protein folding | P02 via `contact_is_closure`; P07 | Folding-rate prediction failed; counting cannot select handedness |
| Nuclear and chemical coupling | Block resolvent and dressing zeros (pending [#355](https://github.com/rhovision-org/quantum-logical-framework/pull/355)) | Likely no-go: colour-blind EM coupling forces gauge-only coupling, which cannot lift the cancellations (pending #355) |
| Holography | C14; area law from locality | Closure detects but cannot correct single errors; area law needs locality |
| Relativity | P14; `symbol_det` | Step census has a preferred frame; large-scale isotropy is Euclidean, not boost invariance |
| Entropy | P26 `chain_rule`; C06; C30 | Ledger conserved, route not |
| Game theory | C18 `nash_iff_closure`, `welfare_game_potential` | Matching pennies |
| Collective intelligence | CC0–CC9 | Echo chamber; consensus without observation |
| Consciousness | Architecture only ([`Consciousness.md`](Consciousness.md)) | Qualia hypothesis, not a theorem |

## 12. The plan

Pre-registered here, before any of it is run.

1. **One principle, every domain.** For each P row, list in [`Principles.md`](Principles.md) the
   domains where an instance theorem exists ("Applies in") and the proved exceptions ("Stops at").
   A domain is added only with a theorem about its own objects; otherwise it goes under readings.
2. **Abstraction instances.** For each domain in Jim's table (holography, relativity,
   thermodynamics, consciousness, AI, emergence), state the information-reducing map `D` built from
   closures and the invariant expected to descend, *before* trying to prove it. Kill condition: a
   pair of histories with `D x = D y` and different invariant values. That is how
   `binary_abstraction_forgets_colour` was found, and the same test fails the phase, length and
   ledger quotients in #354.
3. **The third summary line.** Find, or rule out, a closure on a quotient that the unquotiented
   histories cannot make. Kill condition: every closure on the quotient lifts to one on the
   histories, which would make "abstraction enables higher synthesis" bookkeeping.
4. **Status audit.** Mark statements that go beyond their ladder status, starting with
   [`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) §9 ("the measurement that the universe is
   intelligence"), and restate them at the status this page gives.
5. **History selection.** Its other implications are issue [#358](https://github.com/rhovision-org/quantum-logical-framework/issues/358); this rung stays the proved
   core.
6. **C16 and the facets.** Add facets as they are proved (perception, attention, prediction are the
   next candidates), each with its limit. The open step is the unification: a theorem that the
   facets are kinds of one closure operation. The verdict that a system is intelligent stays a
   judgement over the facet table.

Related: [`Principles.md`](Principles.md) · [`Framing.md`](Framing.md) ·
[`Theory_Of_Everything.md`](Theory_Of_Everything.md) · [`Entropy.md`](Entropy.md) ·
[`Cooperative_Intelligence.md`](Cooperative_Intelligence.md) · [`Open_Problems.md`](Open_Problems.md)
