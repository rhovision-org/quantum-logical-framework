# Principles — the canonical registry

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

This page lists QLF's principles: the one conjecture it rests on (and the known facts it takes as input), the structural laws it proves from them,
the candidate principles it is working toward, and the bridges that would connect them to physics.
Each principle has a stable ID, a statement, its scope and assumptions, its Lean anchors, what it
depends on, its known limits and counterexamples, the gate it still has to pass, and a status.

It is a registry, not a narrative and not evidence. The other two indexes do different jobs:
[`Theory_Of_Everything.md`](Theory_Of_Everything.md) is the map of the theory (what it says, rung by
rung), and [`Claim_Status.md`](Claim_Status.md) is the ledger of *physical* claims against comparators.
This page sits under both. A principle here is a general statement many results share; a claim there is
one comparison with the world. The Lean modules number in the hundreds; the full table is
[`lean/README.md`](lean/README.md).

**Every theorem name on this page was checked against `main` on 2026-11-27.** Names that live only on
an open PR are marked *(pending #N)* and link to the PR. When a PR merges, remove the marker.

---

## How to read the status

Status follows the two axes of [`ScientificApproach.md`](ScientificApproach.md) §3, with the
[`Claim_Status.md`](Claim_Status.md) code in brackets where one applies.

- **Mathematical:** *Proved* (machine-checked in Lean, axioms named) · *Exact computational*
  (exhaustive or exact-arithmetic over a stated finite domain) · *Paper proof* (a written proof not yet
  in Lean) · *Numerical evidence* · *Conjecture*.
- **Physical:** *Internal* (a substrate fact, no physical claim) · *Awaiting comparator* ·
  *Promoted* (§D; [`Framing.md`](Framing.md) §2a) · *Consistency* ·
  *Retrodiction* · *Pre-registered* · *Predicted absent*. `B-OPEN` in older records means *awaiting
  comparator*; it is a status, not a gate.
- **Record:** *Restricted* (the general statement fails; a narrower one holds) · *Rejected route* ·
  *Superseded*.

Two rules from that section govern every row. **A formally verified structural law is not an empirical
physical law.** And **construction proves possibility, not uniqueness**: a witness shows a thing
happens in *some* way, never that it is the only way ([`Law_Of_Exceptions.md`](Law_Of_Exceptions.md)).

A proof can also be true and still carry no content. Method rule 4 of
[`Philosophy.md`](Philosophy.md) §3a asks what distribution over ways a statement would be false for;
where the answer is "none", the row says **bookkeeping**.

### Using the registry

A PR that touches a principle should say which ID it **establishes**, **strengthens**, **restricts**
or **refutes**, and update the row in the same PR. New principles get the next free ID in their
section. IDs are never reused: a refuted principle stays, marked *Rejected route*, so the next attempt
can see what failed.

Every principle carries its proved exceptions or limits, and the same rows are kept as a taxonomy
of principles and exceptions, family by family, in [`Principle_Ladder.md`](Principle_Ladder.md).

---

## A. Foundations (what is assumed)

QLF rests on one well-supported conjecture: **A01**, equal and opposite logical action (ZFA).
Everything else in this section is one of three kinds, never a second conjecture: **derived** from A01 (a theorem), a **known
fact** taken as input and named with its source (A10–A14), or a **reading** or **bridge** that no
derivation may rest on. The framing, and what "QLF tests models" means formally, is
[`Framing.md`](Framing.md). A02–A09 keep their IDs (IDs are never reused); the *Kind* column records
what each now is.

**Postulates rest on what we know fundamentally, not on conjectures of emergence.** A known-fact input
(A10–A14) must be a fact at the substrate level: what a measurement returns, which observables are
incompatible, how much a region can hold. Anything that emerges from closures, such as a continuum
spacetime, a metric, fields, the Born rule or a classical limit, is never an input; it becomes a
principle in section D when a substrate theorem meets an agreement that could have failed, with its
exceptions catalogued ([`Framing.md`](Framing.md) §2, §2a).

| ID | Principle | Kind | Status and anchors |
|---|---|---|---|
| **A01** | **ZFA selection.** A history becomes an event exactly when its signed action is zero on every axis: equal and opposite logical action, zero free energy. "Equal and opposite" already contains the signed distinctions (P01), and "becomes an event" already contains the first-closure reading (A07). | **The one well-supported conjecture** | A definition in Lean, not an `axiom` (`achieves_ZFA`, `full_zeno_prune`, [`QLF_Axioms`](lean/QLF_Axioms.lean); `countBalanced`), with models, so it adds nothing to the logic. Empirically uncontradicted so far; kill condition in [`ScientificApproach.md`](ScientificApproach.md) §1a. |
| **A02** | **Possibilism.** Every synthesis admissible under A01 exists a priori as a way; no second selector decides which possibilities are permitted. Possibilism needs only one way: a single closure suffices for a thing to happen, and the first closure is the strongest way. Possibility is not yet manifestation: accessibility, closure and persistence within a finite perspective are the further question. | Absence of a second filter, plus a reading | Formal content: nothing but A01 restricts which histories count as ways. Denying an admissible synthesis would require an additional selector, which QLF does not have. That unclosed ways are *real* is a reading ([`Philosophy.md`](Philosophy.md) §3); the existence/manifestation distinction and the resulting accessibility task are in [`Entropy.md`](Entropy.md) §0a. |
| **A03** | **Only logic is assumed.** Nature is assumed logical, not assumed to be QLF's construction; the construction is one model of the logical laws. | Method | A01 is that logical assumption: every distinction has its opposite. Worked case proved: `weakening_iff_persistence`, `no_time_loops_from_logic`, `histories_are_a_model`, and the counter-model `loopWorld_has_time_loop` ([`QLF_LogicalPersistence`](lean/QLF_LogicalPersistence.lean); [`Philosophy.md`](Philosophy.md) §3d). |
| **A04** | **Finite realizability.** A finite-information region cannot hold an actual continuum of distinguishable states; possibility is unbounded, but each manifestation is finite. | Derived from a known fact | `no_continuum_in_finite_region` ([`QLF_Realizability`](lean/QLF_Realizability.lean)) from the finite-information bound A12. |
| **A05** | **Information primacy.** Information relations precede matter, space and time. | Reading | ([`ScientificApproach.md`](ScientificApproach.md) §1b). |
| **A06** | **No observer potency.** An apparatus is a closure inventory and an observer is a perspective; measurement is joint closure and creates nothing. | Absence of an assumption | No observer appears in A01, so none may enter a derivation. Support: observers agree on closure and fold under frame relabelings (`observers_agree`, [`QLF_MultiObserver`](lean/QLF_MultiObserver.lean)). |
| **A07** | **A closure is an event.** Along a history, the first closure is the event (the absorbing reading). | Part of A01's statement | The mathematical side is proved: first closures are prefix-free and the cylinder mass is `≤ 1` (`twist_kraft`, [`QLF_KraftMeasure`](lean/QLF_KraftMeasure.lean)). Identifying the cylinder measure with probability is the bridge B09. |
| **A08** | **Finite perspective.** An observer receives only what closes within its capacity. | Derived, plus a bridge | The listening is proved (P17). "Capacity = apparatus resolution" is a bridge ([`ScientificApproach.md`](ScientificApproach.md) §1c). |
| **A09** | **Synthesized spacetime.** Space and time are outputs of closure, not a background. | Reading | Each physical form is a bridge in section D. |
| **A10** | **Measurements are counts.** Every measurement outcome is a finite count with a rational uncertainty; none has produced a real number. | Known fact | Metrology; the 2019 SI redefinition ([`Completeness_Evidence.md`](Completeness_Evidence.md) §2a). Used for: why the substrate is finite and the continuum a rendering. |
| **A11** | **Incompatible observables exist.** Spin along two axes cannot be jointly sharp. | Known fact | Stern–Gerlach (1922) and sequential spin measurements. With `noncommuting_iff_eight` ([`QLF_AlphabetNecessity`](lean/QLF_AlphabetNecessity.lean)) it fixes the alphabet at eight twists, given P01's frame posit. |
| **A12** | **Finite information in a bounded region.** | Known fact (established theory) | The Bekenstein bound (1981). A theoretical bound, not a direct measurement; results resting on it (A04) say so. |
| **A13** | **The measured constants fix the units.** | Known fact | CODATA `ℏ`, `c`, `G`; one calibration per dimensionful observable ([`ScientificApproach.md`](ScientificApproach.md) §5). |
| **A14** | **The minimal interface is two-dimensional, and only hydrogen has it whole** (Jim, 2026-11-27: *"Only hydrogen has a 2 dimensional interface"*). The reason is the electron (Jim, 2026-11-27: *"The electron has only two variables"*): its internal state is a two-component spinor, two amplitudes and no internal structure besides, and hydrogen is the only atom with a single electron, so its entire interface is that one spin-½: two states. Every other atom is a composite, a closed core with shells around it, and its interface has more dimensions. | Known fact | Uhlenbeck and Goudsmit (1925) and Pauli (1927): the electron's internal state is a two-component spinor; no excited state of the electron has ever been seen, so it carries no further internal variable. Phipps and Taylor (1927) split ground-state hydrogen into two beams; one electron is the atomic structure of hydrogen. Silver's two Stern–Gerlach beams (1922) are a doublet on a closed core, not a whole two-dimensional interface. Used for: the two-dimensional atom of [`QLF_PauliFrame`](lean/QLF_PauliFrame.lean), on which the Pauli frame is forced; larger interfaces compose from it. |

The named `axiom` declarations (the Millennium boundaries and continuum limits in the axiom inventory
of [`CLAUDE.md`](CLAUDE.md)) are not assumptions of QLF in this sense. Each is a bridge, and every
result that uses one shows it in its `#print axioms` footprint.

---

## B. Derived structural principles (proved within their stated domain)

Physical status for this section is *Internal* (`F`) unless the row says otherwise. None of these is a
physical law by association.

### P01 · Conjugate balance
- **Statement.** Each twist has one conjugate, and the four conjugate pairs are exactly the four axes,
  so balance is one integer condition per axis.
- **Anchors.** `toSignedAxis_conj` ([`QLF_AlphabetNecessity`](lean/QLF_AlphabetNecessity.lean));
  `countBalanced`. The alphabet size is constrained: `|Σ| ∈ {2,4,8}`, six is impossible, and two
  spatial axes force eight.
- **Limits.** That balance is *required* is the definition of A01, not a theorem. Signedness is part
  of A01 ("equal and opposite"); that the signed distinctions are the signed axes of the Pauli frame is
  derived on a two-dimensional atom: mutually anticommuting two-outcome axes number at most three
  and the third is `± i·AB` (`third_axis`, `no_fourth_axis`, [`QLF_PauliFrame`](lean/QLF_PauliFrame.lean)),
  so the fourth pair must commute with everything, as the gauge pair does (`gauge_commutes`). That the
  atom is two-dimensional is the known fact A14: hydrogen, the minimal interface, is one spin-½
  ([`ScientificApproach.md`](ScientificApproach.md) §1c). Given the frame, the known fact A11 fixes the
  size at eight.
- **Status.** Definition plus proved alphabet constraint.

### P02 · Pauli closure
- **Statement.** Every count-balanced twist history folds to a Pauli scalar, for every interleaving,
  and in fact to `±I`, never `±iI`.
- **Anchors.** `count_balanced_pauli_closed` ([`QLF_TwistAlphabet`](lean/QLF_TwistAlphabet.lean));
  `balanced_phase_is_real`, `unbalanced_can_be_imaginary`
  ([`QLF_BalancedPhaseReal`](lean/QLF_BalancedPhaseReal.lean)).
- **Depends on.** P01.
- **Limits.** The converse fails: unbalanced histories can also fold to Pauli scalars, including `±iI`
  (`unbalanced_can_be_imaginary`), which is why the runtime checks count balance as well. A
  self-adjoint fold does not imply balance either (`hermitian_not_implies_zfa`,
  [`QLF_ElectronClosure`](lean/QLF_ElectronClosure.lean)).
- **Status.** Proved.

### P03 · Quantum logic (MO2)
- **Statement.** The x-spin and z-spin closures generate the orthomodular, non-distributive lattice MO2.
- **Anchors.** `orthomodular`, `not_distributive`, `incompatibility_source`
  ([`QLF_QuantumLogic`](lean/QLF_QuantumLogic.lean)).
- **Limits.** Only MO2, the height-2 lattice of two incompatible propositions. The lattice is finite and
  checked by `decide`; its link to closures is the non-commuting Pauli pair. A general orthomodular
  representation theorem is open ([`Category_Theory_QLF.md`](Category_Theory_QLF.md)).
- **Status.** Proved (MO2 only).

### P04 · A priori orientation
- **Statement.** Every finite history has a completion. What the completion must supply is fixed by
  the history; how it is supplied is not.
- **Anchors.** `mirror_closes` ([`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean));
  `completion_net_determined`, `completion_not_unique` ([`QLF_Manifestation`](lean/QLF_Manifestation.lean)).
- **Depends on.** P01. **Status.** Proved.

### P05 · Isolation is closure
- **Statement.** A part is invisible to its environment's balance exactly when it is closed, even when
  its events are interleaved with the environment's; inserting a closed part changes the rest only by
  a global Pauli phase.
- **Anchors.** `isolated_iff_closed`, `isolation_interleaved`, `closed_insertion_is_phase`
  ([`QLF_Manifestation`](lean/QLF_Manifestation.lean); [`Manifestation.md`](Manifestation.md) §2).
- **Limits.** A statement about the closure algebra; not a derivation of laboratory isolation or
  decoherence.
- **Depends on.** P01, P02. **Status.** Proved.

### P06 · Forced sharing
- **Statement.** If a joint history closes and one part does not close on its own, neither does the
  other: the closure is shared, not a product of two closures.
- **Anchors.** `forced_sharing`, `vector_pair_shared`, `countBalanced_append_iff`
  ([`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean)).
- **Depends on.** P01. **Status.** Proved.

### P07 · Composability
- **Statement.** Closed histories compose into closed histories.
- **Anchors.** `countBalanced_append_iff` ([`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean));
  `closedLoop_append` ([`QLF_Folding`](lean/QLF_Folding.lean)) for lattice backbones;
  `isolation_interleaved` for interleaved composition.
- **Limits.** Composition does not make multiplicities factorize: the contact-order prediction built on
  that assumption failed ([`Protein_Folding.md`](Protein_Folding.md) §5e).
- **Status.** Proved.

### P08 · Conservation of the ledger
- **Statement.** Local events (joining, splitting, emitting a closure, reordering) conserve a region's
  net action ledger, so an imbalance persists under every sequence of local events. Gates that permute
  lines conserve the twist multiset.
- **Anchors.** `event_conserves_ledger`, `imbalance_persists`
  ([`QLF_Morphogenesis`](lean/QLF_Morphogenesis.lean)). The gate case is exhaustive over truth tables in
  [`fredkin_qlf.py`](fredkin_qlf.py) ([`Fredkin_QLF.md`](Fredkin_QLF.md)).
- **Restricts.** The inventory's wording ("closure-preserving transformations conserve the applicable
  invariants") is too vague to prove; the two statements above are what holds.
- **Status.** Proved (ledger); exact computational (gates).

### P09 · Reversible logic, irreversible process
- **Statement.** Time reversal is an involution (the Hermitian conjugate), but closure is many-to-one:
  distinct histories close to one outcome, so the past is not recoverable from the closure.
- **Anchors.** `eval_dagger` ([`RhoQuCalc`](lean/RhoQuCalc.lean));
  `time_reverse_involutive_but_closure_degenerate` ([`QLF_Reversibility`](lean/QLF_Reversibility.lean));
  [`Reversibility.md`](Reversibility.md).
- **Restricts.** "Histories admit conjugate reversals" is the first half only.
- **Status.** Proved.

### P10 · Computational universality
- **Statement.** Every terminating NAND-delay graph has an encoding that is a ZFA string and that the
  QuCalc generator produces.
- **Anchors.** `qlf_universality`, `encode_is_zfa` ([`QLF_Universality`](lean/QLF_Universality.lean);
  [`Universality.md`](Universality.md)).
- **Limits.** **Bookkeeping as it stands.** The encoding sends every edge to a cancelling pair
  (`[pos,neg]` or `[neg,pos]`), so it is ZFA for any edge list whatever. It records only edge types,
  not the graph or its output, and is not shown to be faithful.
- **Gate.** An encoding proved injective on computations (or output-preserving) whose image is ZFA.
- **Status.** Proved, but bookkeeping until the gate is passed.

### P11 · Unbounded complexity
- **Statement.** Closures are unbounded in number, prime (irreducible) closures exist at every even
  length, and closures grow exponentially.
- **Anchors.** `closures_unbounded`, `prime_closure_every_length`, `closures_at_least_eight_pow`
  ([`QLF_Manifestation`](lean/QLF_Manifestation.lean)); `closures_exponential`,
  `closure_search_lower_bound` ([`QLF_PossibilityGrowth`](lean/QLF_PossibilityGrowth.lean),
  [`Possibility_Growth.md`](Possibility_Growth.md)).
- **Limits.** Combinatorial; says nothing about life, minds or entropy.
- **Status.** Proved.

### P12 · Law of Exceptions
- **Statement.** Every finite closure capacity excludes a closure that a larger capacity admits;
  unbounded ZFA is the one exceptionless law.
- **Anchors.** `law_of_exceptions` ([`QLF_LawOfExceptions`](lean/QLF_LawOfExceptions.lean);
  [`Law_Of_Exceptions.md`](Law_Of_Exceptions.md)).
- **Restricts.** "Every law has an exception" is folklore and, as a set statement, a tautology. The
  proved form is about capacity.
- **Kill condition.** Exhibit another exceptionless law.
- **Status.** Proved.

### P13 · Closure is irrevocable
- **Statement.** A history closed at capacity `R` is closed at every larger capacity.
- **Anchors.** `closedAtHorizon_mono` ([`QLF_HorizonClosure`](lean/QLF_HorizonClosure.lean)).
- **Status.** Proved.

### P14 · Distance equals delay
- **Statement.** The shortest completion of a twist history has exactly the ℓ¹ norm of its signed
  action.
- **Anchors.** `delay_ge_distance`, `distance_eq_delay` ([`QLF_Manifestation`](lean/QLF_Manifestation.lean)).
- **Limits.** Defined on twist histories, not phase strings. Not a laboratory distance or a metric.
  Colour distance is bounded (at most one twist), so it cannot be this delay
  (`colour_distance_le_one`, [`QLF_ColourClosure`](lean/QLF_ColourClosure.lean)). Every shortest
  completion is a rearrangement of the canonical one (`shortest_completion_perm`), so the number of
  shortest completions is the multinomial of the per-axis imbalances. The delay includes the gauge
  component; restricting it to the three spatial axes is immediate, identifying it with physical
  separation is bridge B01.
- **Status.** Proved; the metric reading is bridge B01.

### P15 · Depth is latency
- **Statement.** For balanced, gauge-free phase strings, the number of pruning passes to closure is the
  maximum phase excursion.
- **Anchors.** `closedAtHorizon_iff_maxExcursion_le`, `closureDepth_eq_maxExcursion`
  ([`QLF_ClosureDepthLaw`](lean/QLF_ClosureDepthLaw.lean)); counted exactly by `W_eq_dp`
  ([`QLF_ClosureMultiplicity`](lean/QLF_ClosureMultiplicity.lean)).
- **Strengthened by** [`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean):
  `FirstPassageAt` is defined from `closedAtHorizon` alone and `firstPassageAt_iff_maxExcursion` derives
  the identity, where [`QLF_ZFAFirstPassageClock`](lean/QLF_ZFAFirstPassageClock.lean) defined ticks as
  the excursion.
- **Limits.** Both hypotheses are needed: `[+, gauge, −]` and `[+]` never close
  (`no_first_passage_gauge`, `no_first_passage_unbalanced`).
- **Status.** Proved.

### P16 · Time is not event count
- **Statement.** Histories with the same number of events can take arbitrarily different numbers of
  passes to close.
- **Anchors.** `event_count_cannot_determine_first_passage`, `nested_vs_adjacent_ratio`
  ([`QLF_ZFAFirstPassageClock`](lean/QLF_ZFAFirstPassageClock.lean)).
- **Strengthened by** C03 (inventory, not just count).
- **Status.** Proved. Pass count is not identified with proper time.

### P17 · Listening is capacity-relative
- **Statement.** A horizon of capacity `R` receives exactly the balanced, gauge-free histories whose
  excursion is at most `R`.
- **Anchors.** `closedAtHorizon_iff_maxExcursion_le` (the same theorem as P15, read as a listening;
  [`Philosophy.md`](Philosophy.md) §3a rule 2).
- **Status.** Proved.

### P18 · First-return decomposition
- **Statement.** Every closed history factors uniquely into an ordered sequence of prime (first-return)
  closures, so the closure generating function is `1/(1 − I)`.
- **Anchors.** `prime_prefix_exists`, `prime_prefix_unique`, `card_balanced_eq_sum_prime`
  ([`QLF_FirstReturn`](lean/QLF_FirstReturn.lean)); `census_irreducible_resummation`
  ([`QLF_AlphaBound`](lean/QLF_AlphaBound.lean)).
- **Status.** Proved.

### P19 · One closure decides
- **Statement.** On the two-body domain, observational equivalence is the greatest bisimulation of the
  append system, and one closing context (the first) decides it.
- **Anchors.** `obsEquiv_iff_exists_bisim`, `bisim_le_pairEquiv`, `one_closure_decides`,
  `first_closure_decides`, `phase_is_needed`
  ([`QLF_ObservationalEquivalence`](lean/QLF_ObservationalEquivalence.lean); [`Bridge_Tools.md`](Bridge_Tools.md)).
- **Limits.** That the joint-closure phase is the *only* observable is awaiting comparator.
- **Status.** Proved (two-body domain).

### P20 · Selection without purpose
- **Statement.** In the net-balance niche model, two variants are admitted by the same niches exactly
  when they have the same net, and reordering within a net changes nothing.
- **Anchors.** `same_niches_iff_sameNet`, `rearrangement_neutral`
  ([`QLF_Manifestation`](lean/QLF_Manifestation.lean)).
- **Limits.** Not a biological or cognitive mechanism.
- **Status.** Proved.

### P21 · Perspective locality
- **Statement.** In the two-body tensor representation, local statistics are unchanged by remote local
  operations (no signalling), and the singlet violates every factorizable model's CHSH bound.
- **Anchors.** `perspective_locality`, `no_signalling`, `no_signalling_typed`,
  `marginal_setting_independent`, `chsh_factorizable_le`, `no_factorizable_model`
  ([`QLF_PerspectiveLocality`](lean/QLF_PerspectiveLocality.lean); [`Locality.md`](Locality.md)).
- **Counterexample to watch.** A naive census record does signal (`record_signals`,
  [`QLF_ClockIntervention`](lean/QLF_ClockIntervention.lean)); no-signalling for derived physical
  records is open.
- **Status.** Proved (two-body representation).

### P22 · Most possibility never closes
- **Statement.** The closure walk on `ℤ⁴` is transient: at least a quarter of possibility never closes
  (measured: about 80.7 %). Selection has teeth because there are more than two axes.
- **Anchors.** `polya_transience` ([`QLF_PolyaTransience`](lean/QLF_PolyaTransience.lean));
  `at_least_quarter_never_closes` ([`QLF_FirstReturn`](lean/QLF_FirstReturn.lean));
  `card_balanced_twist` ([`QLF_ProductWalk`](lean/QLF_ProductWalk.lean); [`Closure_Walk.md`](Closure_Walk.md)).
- **Consequence.** Closed histories cannot be normalized to probability one by fiat (issue
  [#207](https://github.com/rhovision-org/quantum-logical-framework/issues/207), kill condition 7).
- **Status.** Proved (bound); exact computational (the 80.7 %).

### P23 · Closures are colour singlets
- **Statement.** Every count-balanced history has total `F₃²` colour zero; the converse fails.
  Eight-twist balance, not the binary pos/neg projection, is what prunes colour.
- **Anchors.** `closure_is_colour_singlet`, `colour_singlet_not_closure`, `binary_projection_blind`,
  `spatial_vertex_iff_borromean` ([`QLF_ColourClosure`](lean/QLF_ColourClosure.lean)).
- **Limits.** The delay is colour-blind (`delay_colour_blind`), so a linear delay is not a string
  tension (GL8 open). Zero `F₃²` colour is not the same statement as a physical SU(3)-invariant
  singlet; the identification with SU(3) is conditional. Baryon winding, read on the junction,
  depends on where a loop is read from (`winding_not_rotation_invariant`) and is not additive under
  concatenation (`winding_not_additive`).
- **Status.** Proved; *Internal*.

### P24 · Organization carries phase
- **Statement.** Net action does not fix the fold. `^v><` (two closures in sequence) and `^>v<` (one
  interleaved closure) are rearrangements of one inventory, both closed, at delay `0` and colour
  neutral, and they fold to `+I` and `−I`; the interleaving flips the sign in every context. A closure
  inserted into both branches of a comparison leaves their relative phase unchanged; inserted into one
  branch it shifts it. On one pair from each of two spatial axes, the fold is `−I` exactly when the
  pairs cross, and those 8 orderings per plane (the electron loop and its mirror, with rotations) are
  the shortest closures that are both handed and carry the half-spin sign.
- **Anchors.** `same_inventory_opposite_phase`, `interleaving_flips_phase`, `interleaved_prime`,
  `common_mode_cancels`, `one_branch_closure_shifts_phase`, `neutrino_block_fold_blind`,
  `two_axis_classification`, `electron_class`
  ([`QLF_VacuumCorrelation`](lean/QLF_VacuumCorrelation.lean); [`Vacuum_Correlation.md`](Vacuum_Correlation.md)).
- **Limits.** "`−I` exactly when handed" holds at length 4 only: at length 6, 48 of the 720
  one-pair-per-axis orderings are self-conjugate with `−I` (exact computational,
  [`vacuum_correlation_census.py`](vacuum_correlation_census.py)). The H1 loops are uncharged, and
  nothing here relates phase to energy or mass.
- **Depends on.** P01, P05. **Status.** Proved; *Internal*.

### P25 · The closure clock is set by dependencies, not by serialization
- **Statement.** Identical per-perspective records can hide different closure depths: three
  perspectives each holding `+ −` close at depth 1 side by side and depth 3 nested (RC0). When
  actions of different perspectives commute, swaps never change a record and carry nested to side by
  side, so the depth-3 reading belongs to a serialization, not to the records. The
  serialization-free quantity is the least depth over the interleavings the dependencies allow; for
  independent perspectives it is a function of the records, and a dependency can only raise it.
- **Anchors.** `rc0_record_does_not_determine_clock`, `record_swap`, `nested_commutes_to_adjacent`,
  `reconcile_record`, `reconcile_not_always_minimal`, `relCapacity_example`,
  `dependency_increases_capacity`, `dependency_strict_increase`
  ([`QLF_RelationalClock`](lean/QLF_RelationalClock.lean);
  [`Planck_Dispersion_Prediction.md`](Planck_Dispersion_Prediction.md) §5).
- **Limits.** RC0 is proved for three perspectives and RC1 for two; the general partial-order
  version is not formalised. That nature realises the minimum over admissible interleavings is a
  proposed reading. No observable map (RC2–RC6).
- **Depends on.** P01. **Status.** Proved within the stated cases; *Internal*.

### P26 · Emergent abstraction
- **Statement.** Every deterministic record `D : H → R` that loses a distinction induces an
  abstraction, the quotient `H/∼_D`, which is exactly the image of `D`. A property survives exactly
  when it is invariant under the forgotten distinctions, successive loss can only coarsen, and for
  any measure `H(X) = H(D X) + H(X | D X)`.
- **Anchors.** `abstractionEquivRange`, `loss_leaves_abstraction`, `invariant_descends_iff`,
  `descended_unique`, `abstraction_refines`, `coarsen_injective_iff`, `chain_rule`
  ([`QLF_Abstraction`](lean/QLF_Abstraction.lean); [`Principle_Ladder.md`](Principle_Ladder.md) §4).
  Reuses `Forgets` and `forgets_iff_not_injective` ([`QLF_RecordForgetting`](lean/QLF_RecordForgetting.lean)).
- **Derived instances.** ZFA closure is an abstraction: the closed histories are the class of the
  empty history under `full_zeno_prune` (`closed_iff_vacuum_class`), the class is not a singleton
  (`closure_forgets_route`), and the net ledger descends to it (`ledger_survives_closure`), which is
  C06 in abstraction form. The closure classes are the abstraction of the closure token
  (`closureSetoid_is_abstraction`).
- **Extended to dynamics.** A record carries an update `D ∘ T = U ∘ D` exactly when `D ∘ T`
  descends (`abstract_dynamics_iff`, `faithful_iff_descends`,
  [`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean)); this is C22's self-model condition.
- **Exceptions.** Colour does not descend to the binary projection
  (`binary_abstraction_forgets_colour`); baryon winding does not descend to the closure classes
  (`baryonNumber_not_class_function`).
- **Limits.** Elementary mathematics, true of any function; it is not a physical law. Each domain
  application (holography, thermodynamics, mind) needs its own derived record and stays a reading
  until then.
- **Status.** Proved; *Internal*.

### P27 · Requisite variety
- **Statement.** Only variety absorbs variety (Ashby 1956). A response absorbs a disturbance iff the
  two ledgers cancel, so for any regulator `|ledgers| ≤ |residuals| · |responses|`; a regulator that
  closes every disturbance needs at least as many responses as there are disturbance ledgers, and one
  with exactly that many exists.
- **Anchors.** `ashby_law`, `variety_bound`, `perfect_regulation_needs_variety`,
  `regulation_iff_closure`, `ashby_on_closures`, `requisite_variety_from_balance`,
  `requisite_variety_tight`, `response_length_ge`
  ([`QLF_RequisiteVariety`](lean/QLF_RequisiteVariety.lean); [`Requisite_Variety.md`](Requisite_Variety.md) §1).
- **Exceptions.** The variety that counts is the ledger, not the disturbance: `^>` and `>^` take one
  response (`one_response_absorbs_two_disturbances`). Eight primitives regulate every ledger by
  composition, paid in length (`response_length_ge`).
- **Limits.** Count balance only; a phase goal asks for more (P24). The words are unrestricted and do not enforce C17's successor rule (`^` is absorbed by `v`, but `^v` violates the rule); P29 shares this scope. The counting is Ashby's; the QLF
  content is that regulation is equal and opposite action.
- **Status.** Proved; *Internal*.

### P28 · Sufficient abstraction
- **Statement.** A record keeps all information about an observable exactly when the observable
  descends through it on the support; otherwise forgetting costs. The signed ledger is the minimal
  sufficient record for closure: it predicts every closure query losslessly, and on a fully supported
  family a record does so iff it refines the ledger (without full support, only refinement on the
  positive-mass histories follows).
- **Anchors.** `predictive_loss_nonneg`, `abstraction_preserves_predictive_information_iff`,
  `forgetting_relevant_distinction_costs`, `ledger_sufficient_for_closure`,
  `ledger_minimal_sufficient`, `entropy_pushforward_injective`
  ([`QLF_RequisiteVariety`](lean/QLF_RequisiteVariety.lean) §3; [`Requisite_Variety.md`](Requisite_Variety.md) §2).
- **Exceptions.** Relevance is relative to the observable; the same record can be lossy for another.
- **Limits.** Deterministic records only; the stochastic information bottleneck is not formalized.
- **Status.** Proved; extends P26.

### P29 · The limits of inquiry
- **Statement.** Phase-blind closure queries separate two histories exactly when their ledgers
  differ, and an adaptive yes/no inquiry of depth `k` separates at most `2^k` classes, so identifying
  `N` models needs depth `log₂ N`.
- **Anchors.** `closure_queries_see_exactly_ledger`, `Inquiry.inquiry_bound`,
  `Inquiry.identification_needs_depth` ([`QLF_RequisiteVariety`](lean/QLF_RequisiteVariety.lean) §4);
  builds on `query_refinement_distinguishes_models` ([`QLF_ClosureInference`](lean/QLF_ClosureInference.lean)).
- **Exceptions.** Phase-sensitive tests see more than the ledger (`phase_is_needed`,
  [`QLF_ObservationalEquivalence`](lean/QLF_ObservationalEquivalence.lean)); models equal on every
  admissible query stay undetermined.
- **Limits.** The expected information of one question is P41; optimal design over sequences of questions is not formalized.
- **Status.** Proved; *Internal*.

### P30 · Common manifestation
- **Statement.** Two observables of the same histories that keep exactly the same distinctions
  (`A h₁ = A h₂ ⟺ B h₁ = B h₂`) are equivalent abstractions: a unique bijection between their realized
  values carries one to the other. When both are injective readings of one substrate quantity they are
  manifestations of it within the proved domain.
- **Anchors.** `same_distinctions_iff_equivalent_abstractions`, `common_manifestation_unique`,
  `proportional_observables_equivalent`, `manifestation_equivalence_transitive`,
  `independent_derivation_common_substrate`, `manifestation_exception`
  ([`QLF_CommonManifestation`](lean/QLF_CommonManifestation.lean); [`Common_Manifestation.md`](Common_Manifestation.md)).
- **Derived instance.** In the static linear lattice model, gravity as the modeled observable
  `g = −ΔΦ` of the metric potential `Φ = h_tt/2` and differential clock delay keep the same distinctions
  (`gravity_iff_differential_delay`, `gravity_relative_delay_same_distinctions`), and gravity is the
  clock-rate gradient (`gravity_is_clock_rate_gradient`). Frequency is the inverse clock: period,
  frequency and energy (`E = hf`) are one class (`clock_energy_one_class`), and gravity is the
  fractional frequency gradient (`gravity_is_frequency_gradient`). Identifying `Φ` with an
  independently constructed closure delay is open.
- **Exceptions.** A uniform delay is invisible to gravity (`uniform_delay_no_gravity`); curvature can
  exist with no clock delay (`curvature_without_delay`, `h_xx = t²` gives `R_tt = 1`; an arbitrary
  perturbation, not a vacuum wave).
- **Limits.** §1 is elementary mathematics, true of any pair of functions; physical content comes only
  from derived instances. The gravity instance is static and linear order.
- **Status.** Proved; extends P26.

### P31 · Forgetting merges perspectives
- **Statement.** When perspectives share a forgetting `g` of their memories `D`, two of them *merge*
  exactly when `g` forgets the difference between their memories. Forgetting never separates, a
  population's number of distinct abstractions can only fall and falls exactly when some two members
  merge, and each member's kin can only grow. The completions of an abstraction (every history it
  cannot tell from the memory) only grow with forgetting, each keeps every surviving property, and a
  completion can vary a property exactly when that property did not survive.
- **Anchors.** `merges_iff_forgets`, `forgetting_never_separates`, `merge_leaves_shared_abstraction`,
  `forgetting_reduces_kinds`, `kinds_lt_iff_merge`, `kin_grows`, `completions_grow`,
  `merge_adds_completion`, `completion_indistinguishable`, `completion_keeps_invariants`,
  `fantasy_varies_iff_not_descends`, `merge_cost`
  ([`QLF_ForgettingMerge`](lean/QLF_ForgettingMerge.lean);
  [`Forgetting_Merges_Perspectives.md`](Forgetting_Merges_Perspectives.md)).
- **Derived instances.** The routes `[+,−]` and `[−,+]` merge at ZFA closure
  (`routes_merge_at_closure`, `closure_reduces_kinds`); every completion of a closure keeps its ledger
  (`closure_completion_keeps_ledger`); a completion of a binary abstraction can vary colour
  (`binary_completion_varies_colour`).
- **Exceptions.** Idiosyncratic forgetting can separate perspectives with the same memory
  (`idiosyncratic_forgetting_separates`); they meet again only at a common coarsening
  (`common_coarsening_remerges`). A merge costs exactly the conditional entropy of the memory given
  the abstraction (`merge_cost`), so the shared ground is bought with lost information (C40).
- **Limits.** Elementary mathematics, as P26. Sharing an abstraction is common ground, not a joint
  closure (C13). Deterministic records only. The human readings are C45.
- **Status.** Proved; extends P26.

### P32 · A belief kept for its ease reinforces itself
- **Statement.** In a mind that takes in a record `C` by conditioning, at cost `−log p(C)` within a
  budget `K`: a belief makes a closure cheaper exactly when counting that closure strengthens the
  belief. Under an assumed update that counts replays as independent records, `n` of them at a finite
  factor `r > 1` multiply its odds by `rⁿ`, so at every budget the belief becomes a *blind spot* after finitely many: every contradiction
  is refused, and no sequence of records confirming or contradicting it as a whole lowers it.
- **Anchors.** `ease_iff_reinforces`, `ease_iff_likelier`, `replay_weighs_as_record`, `replays_mass`,
  `perfect_fit_certain`,
  `replay_makes_blind_spot`, `ease_makes_blind_spot`, `contrary_cost_ge`, `blind_spot_refuses`,
  `refusal_forgets`, `blind_spot_permanent`, `single_story_permanent`
  ([`QLF_BlindSpot`](lean/QLF_BlindSpot.lean); [`Blind_Spots.md`](Blind_Spots.md)), on
  `closure_conditioning_minimizes_kl` and P31.
- **Derived instance.** No rule on the closed result tells the routes `[+,−]` and `[−,+]` apart
  (`closure_cannot_mark_replay`).
- **Exceptions.** A replay marked as one's own is neutral (`marked_replay_neutral`); steady weak
  contrary evidence erodes the belief when it outweighs the replay (`round_factor`,
  `erosion_tendsto_zero`; this is the factor update, to which no budget applies); replay whose total
  factor is bounded stays short of certainty (`fading_replay_bounded`); a belief
  with parts can be dismantled in affordable steps (`dismantled_in_steps`); a pool of `n` minds pays at
  most `log n` more than its most open member (`pooled_cost_le`), and clones gain nothing
  (`clones_share_blind_spot`).
- **Limits.** The budget `K` and the replay update are assumed. That a completion is indistinguishable
  under the retained abstraction (`replay_weighs_as_record`) is not statistical independence. The
  finite factor needs positive mass for the belief, its complement, and the closure in each.
  `refusal_forgets` is about the belief distribution, not about records kept elsewhere. The prior is an
  input, and no amplitudes are used. Minds and AI are C46.
- **Status.** Proved in the model.

### P33 · Baryon number is read on the junction
- **Statement.** Baryon number is the signed three-axis winding of a word with its gauge twists
  removed. No gauge twist inserted anywhere changes it, and the antiparticle carries the opposite value.
- **Anchors.** `junction_insert_gauge`, `junction_nucleons`, `junctionBaryon_antiparticle`,
  `junctionBaryon_eq_of_noGauge` ([`QLF_BaryonWinding`](lean/QLF_BaryonWinding.lean);
  [`Discoveries_2026.md`](Discoveries_2026.md#p1) §1).
- **Exceptions.** The winding read on the whole word (`baryonNumber`) does change under a gauge twist
  (`windowed_not_gauge_invariant`) and reads the neutron as 0 (`windowed_neutron_zero`,
  [`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean)). It remains the geometric winding.
- **Limits.** Agreement with STAR (2026) is on the carrier, not on the measured factor of two.
- **Status.** Proved.

### P34 · The signed census never cancels
- **Statement.** For every even length `2m ≥ 2`, the signed count of closures has sign exactly `(−1)^m`
  and size at least 8. The eight straight half-histories, each the only way to its endpoint, supply the
  floor. Its size is a sum of positive terms growing at exactly `(2+2√3)²` per two steps, a vanishing
  share of all ways to close.
- **Anchors.** `signed_census_floor`, `signed_census_ne_zero`, `filter_straight`
  ([`QLF_SignedCensusSign`](lean/QLF_SignedCensusSign.lean)); `signed_census_formula`,
  `signed_census_growth`, `coherent_share_tendsto_zero`
  ([`QLF_SignedCensusGrowth`](lean/QLF_SignedCensusGrowth.lean)); `return_amplitude_sum_sq`
  ([`QLF_StationaryPhase`](lean/QLF_StationaryPhase.lean);
  [`No_Continuum_Conjecture.md`](No_Continuum_Conjecture.md) §4).
- **Limits.** This is the total over all closures of a length, not a class of them. That a physical
  amplitude is a signed census is an open bridge.
- **Depends on.** P02, P24. **Status.** Proved; *Internal*.

### P35 · Independent bodies compose as a tensor product
- **Statement.** If each body has its own twist algebra and the relative order of the two bodies' events
  makes no difference, their joint fold factors through `M ⊗ M` in exactly one way.
- **Anchors.** `composite_is_tensor`, `composite_faithful`, `n_composite_is_tensor`
  ([`QLF_TensorFromClosure`](lean/QLF_TensorFromClosure.lean);
  [`The_QLF_State_Space.md`](The_QLF_State_Space.md)).
- **Exceptions.** A shared closure is not independent (`shared_closure_not_independent`).
- **Limits.** Separate twist algebras and multiplying joint folds are premises.
- **Status.** Proved under those premises.

### P36 · The uncertainty bound is one-sided
- **Statement.** The standard relation limits what one preparation predicts. Between two boundaries with
  positive Gaussian variances, the fused product of variances is below each one-sided product. On the
  substrate, requiring a word to close sharpens its intermediate count.
- **Anchors.** `two_sided_product_lt`, `two_sided_below_bound`, `closure_sharpens_count`
  ([`QLF_TwoSidedUncertainty`](lean/QLF_TwoSidedUncertainty.lean);
  [`UncertaintyPrinciple.md`](UncertaintyPrinciple.md) §3b).
- **Exceptions.** Two noisy boundaries can stay above the bound (`two_sided_can_exceed_bound`).
- **Limits.** No state beats the one-preparation relation. The two-boundary rule is standard quantum
  mechanics, taken as input; a joint count–phase statement for the signed census is open.
- **Status.** Proved, conditional on that rule.

### P37 · A discrete constant cannot drift
- **Statement.** A quantity that varies continuously in time and takes values only in a countable set is
  constant. In particular `α` cannot drift if each value is read, by any rule, off a finite twist history.
- **Anchors.** `countable_valued_cannot_drift`, `history_reading_cannot_drift`, `alpha_cannot_drift`
  ([`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean);
  [`Discoveries_2026.md`](Discoveries_2026.md#v8) V8).
- **Limits.** Continuity is a hypothesis, so jumps are not excluded. That the measured `α` takes only such
  discrete values is not derived.
- **Status.** Proved. Kill condition for the physical reading: a confirmed drift of `α`.

### P38 · A closed history and its mirror reach equally deep
- **Statement.** The depth of a history is the farthest its walk gets from its start. The mirror's depth
  is the original's measured from its end, so the two agree whenever the history is count-balanced, and
  otherwise differ by at most its distance from closure.
- **Anchors.** `depth_antiparticle`, `mirror_depth_eq`, `mirror_depth_gap_le`
  ([`QLF_MirrorDepth`](lean/QLF_MirrorDepth.lean); [`Discoveries_2026.md`](Discoveries_2026.md#v1) V1).
- **Exceptions.** Open histories: `+²ⁿ−ⁿ` reaches `2n` and its mirror `n`, with distance `n` from closure
  (`mirror_depth_gap_sharp`).
- **Limits.** That a mass or a clock is read from this depth is a reading.
- **Status.** Proved; *Internal*.

### P39 · A passive wall adds no way to close and no average signed return
- **Statement.** Forbid any set of sites on the closure walk. The number of ways to close never rises; the
  signed returns summed over a finite cavity are at most the free ones; and the exponential growth rate is
  never raised. Forbidding the silent sites (two or more odd spatial coordinates) removes exactly the
  closures that cancel, so `|A_{2m}|` is the number of closures that avoid them.
- **Anchors.** `waysIn_le_ways`, `ampIn_eq_amp`, `signed_census_counts_quiet_closures`
  ([`QLF_CavityWalls`](lean/QLF_CavityWalls.lean)); `cavity_average_le_free`, `cavity_gain_polynomial`
  ([`QLF_CavityBound`](lean/QLF_CavityBound.lean); [`Discoveries_2026.md`](Discoveries_2026.md#p10) §10).
- **Limits.** A gain at one single site is not excluded by proof; none was found to length 12
  ([`cavity_walls.py`](cavity_walls.py)). That a laboratory cavity acts as a set of forbidden sites is an
  open bridge.
- **Depends on.** P02, P34. **Status.** Proved; *Internal*.

### P40 · The latent that can be predicted and checked is the ledger
- **Statement.** Hide the end `m` of a closed history `c ++ m` and predict an embedding of it from `c`.
  The embedding is exactly predictable iff it depends on `m` only through the ledger. It can check
  whether a proposed `m` closes iff it refines the ledger. Both hold iff it has exactly the ledger's
  classes.
- **Anchors.** `latent_predictable_iff`, `gate_iff_refines_ledger`, `predictable_and_checkable_iff_ledger`,
  `latent_gate_sound`, `ledger_predicts` ([`QLF_LatentPrediction`](lean/QLF_LatentPrediction.lean);
  [`JEPA_QLF.md`](JEPA_QLF.md)).
- **Exceptions.** A constant embedding is predicted perfectly and checks nothing (`collapse_predicts`,
  `collapsed_cannot_gate`). With no constraint between context and mask, only a constant one is
  predictable (`unconstrained_only_collapse`). The fold phase is not predictable
  (`phase_not_predictable`).
- **Limits.** Exact and noiseless; says nothing about what training finds. "Can check" means that a
  relation on embeddings exists, not that a procedure for it is given; the integer ledger comparison is
  the executable case. A toy learner checks closure
  well but misses its registered criterion for the ledger classes
  ([`masked_twist_learner.py`](masked_twist_learner.py)). P28 is the measure form.
- **Depends on.** P26, P28. **Status.** Proved, elementary; *Internal*.

### P41 · A question is worth the entropy of its answer
- **Statement.** For a deterministic answer, the expected information `H(X) − H(X | a X)` is the entropy
  of the answer. It is zero iff every live possibility already gives the same answer. Another's answer
  never lowers it, and a copy adds nothing.
- **Anchors.** `inquiryValue_eq`, `inquiryValue_zero_iff`, `joint_inquiry_ge`, `copied_answer_adds_nothing`,
  `inquiry_needs_cooperation` ([`QLF_LatentPrediction`](lean/QLF_LatentPrediction.lean)).
- **Exceptions.** A settled question has no prediction error and least value, so minimizing prediction
  error alone gives no reason to ask (`settled_question_least`). An answer worth nothing alone can be
  worth a full bit with a partner's (parity).
- **Limits.** Finite Shannon theory; the prior is an input; answers are noiseless. Which question a
  closure network itself raises is open.
- **Depends on.** P26. **Status.** Proved, elementary; *Internal*.

### P42 · Almost every way of closing a long history is too deep for a fixed listener
- **Statement.** For every capacity `R`, the share of the `C(2n,n)` balanced histories of length `2n` that
  close within `R` tends to zero. Distinctions held open add to depth; parts that each close do not, so a
  history made of closed parts is as deep as its deepest part.
- **Anchors.** `bounded_share_tendsto_zero`, `bounded_ways_le`, `all_ways`, `held_open_adds`,
  `closed_parts_max`, `closed_parts_within` ([`QLF_BigIdeas`](lean/QLF_BigIdeas.lean);
  [`Big_Ideas.md`](Big_Ideas.md)).
- **Exceptions.** Length alone does not make a history slow: the same `2d` distinctions can close in one
  pass or need all `d` (`long_and_quick`).
- **Limits.** One conjugate pair of phases, each history counted once. A share of ways is a frequency, not
  a priority and not a probability in time. Passes are not seconds. Minds and societies are C48.
- **Depends on.** P15, P16. **Status.** Proved; *Internal*.

### P43 · An open thesis closes only with its exact opposite
- **Statement.** If an open history `T` closes with `A`, then `A` is open too, carries the opposite ledger
  and is at least as long as `T` is unbalanced. Such an `A` always exists, and the least has exactly that
  length. The pair closes in either order and folds to a Pauli scalar.
- **Anchors.** `dialectic`, `antithesis_exists` ([`QLF_BigIdeas`](lean/QLF_BigIdeas.lean);
  [`Big_Ideas.md`](Big_Ideas.md) §5); `countBalanced_append_iff`, `forced_sharing`, `mirror_closes`
  ([`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean)).
- **Exceptions.** A history that is already closed needs no opposite, and only a closed one can be added to
  it without opening it.
- **Limits.** Composed from known ledger facts. That an argument's thesis and antithesis are such a pair is
  a reading; a contrary that is not the exact opposite leaves the pair open.
- **Depends on.** P01. **Status.** Proved, elementary; *Internal*.

### P44 · Free support closes any conclusion; fixed records decide
- **Statement.** Every open history has a completion, so whether a conclusion can be made to close is
  settled in advance and worth zero information. With records fixed first, only one ledger closes. With at
  most `k` invented twists, a conclusion closes iff it misses the records by at most `k`.
- **Anchors.** `every_conclusion_closes`, `free_support_says_nothing`, `fixed_records_decide`,
  `allowance_iff`, `one_invented_twist` ([`QLF_Rationalization`](lean/QLF_Rationalization.lean);
  [`Rationalization.md`](Rationalization.md)). Quantum instance, after Peres (1990) and Mermin (1990):
  any five of six joint questions have values fixed in advance and all six do not (`square_operators`,
  `any_five_have_a_story`, `no_story_for_all_six`).
- **Exceptions.** Completion is also how problems are solved; it misleads only when the completion is
  counted as a record. A supplied reason can be true.
- **Limits.** Fixed records decide which conclusion closes, not whether the records are true. People and
  language models are C49.
- **Depends on.** P41, P43. **Status.** Proved, elementary; the square is a classical theorem; *Internal*.

### P45 · What was forgotten is the room a made-up story has
- **Statement.** The forgotten entropy `H(X | D X)` is zero iff the memory settles the history. Any account
  told from the memory alone is right for at most one history per memory. A closed length-`2n` history
  forgets its route: at equal weight, `log C(2n,n)`, and an account of the route from the result is right
  for at most one of the `C(2n,n)`.
- **Anchors.** `forgotten_zero_iff`, `accounts_right_le_records`, `closed_idea_forgets`,
  `story_of_closed_idea` ([`QLF_Rationalization`](lean/QLF_Rationalization.lean);
  [`Rationalization.md`](Rationalization.md) §3).
- **Exceptions.** A record that keeps the route forgets nothing about it, at the cost of holding that
  entropy (`chain_rule`).
- **Limits.** Finite, deterministic memories; the weight on routes is an input.
- **Depends on.** P26, P31, P42. **Status.** Proved, elementary; *Internal*.

### P46 · Separate regulation needs a sum of responses, joint regulation a product
- **Statement.** If unit `i` faces `kᵢ` disturbance ledgers, a centre whose joint response closes each unit,
  for every combination, needs at least `∏ kᵢ` joint responses. Units that close their own need `kᵢ` each.
- **Anchors.** `central_regulation_cost`, `local_regulation_cost`, `autonomy_gap`,
  `layered_requisite_variety` ([`QLF_ViableSystem`](lean/QLF_ViableSystem.lean); [`Viable_System_QLF.md`](Viable_System_QLF.md) §2, §4).
- **Exceptions.** A centre that must close only the total can need less: one unit's excess cancels
  another's (`whole_closed_every_unit_open`).
- **Limits.** A comparison of cardinalities: distinct joint responses against the summed sizes of local
  repertoires. It is not a lower bound on a centre's storage or computation, since a centre that factorizes
  its response can hold the same local repertoires. Every combination of disturbances is assumed possible. The argument is Beer's and the counting
  Ashby's; that organizations follow it is C50.
- **Depends on.** P27. **Status.** Proved; *Internal*.

### P47 · One shared imbalance closes with one full correction
- **Statement.** When `k` units each correct the whole of an imbalance they all see, every round multiplies
  the ledger by `1 − k`. An open ledger closes iff `k = 1`; two correctors oscillate for ever and more
  diverge.
- **Anchors.** `netAction_correct_iterate`, `single_corrector_iff`, `two_correctors_oscillate`,
  `l1_correct_iterate`; with a metasystem, `metasystem_absorbs_residual`; for shared budgets,
  `allowances_safe_iff`, `reserve_not_enough` ([`QLF_ViableSystem`](lean/QLF_ViableSystem.lean); [`Viable_System_QLF.md`](Viable_System_QLF.md) §3, §4).
- **Exceptions.** Shares that add up to the opposite of the imbalance close it with any number of units
  (`metasystem_absorbs_residual`), so one writer is sufficient, not necessary.
- **Limits.** Full correction, no lag, one common view. Partial gains and delays are control theory, not
  treated.
- **Depends on.** P01, P27. **Status.** Proved, elementary; *Internal*.

### P48 · Totals, partial audits and thresholds do not certify closure
- **Statement.** A whole can close with every unit open. When the units' reported ledgers sum to zero, the
  truth of the reports from a set of units guarantees that the whole closes iff the set is every unit. A size threshold passes every open history iff it is zero.
- **Anchors.** `whole_closed_every_unit_open`, `audit_certifies_iff`, `threshold_sound_iff_zero`,
  `silent_units_loud_whole` ([`QLF_ViableSystem`](lean/QLF_ViableSystem.lean); [`Viable_System_QLF.md`](Viable_System_QLF.md) §5).
- **Exceptions.** The zero-sum premise is needed: truthful reports that sum to a nonzero ledger show that the
  whole is open. An audit can still refute: one false report found is a false report.
- **Limits.** Worst case, not probability: how likely a partial audit is to catch a fault needs a measure on
  faults. Filters on something other than size are not covered.
- **Depends on.** P01, P28. **Status.** Proved, elementary; *Internal*.

### P49 · Preparation buys time, and differing demands need a choice
- **Statement.** For a disturbance `d` whose ledger is known or correctly forecast, some response with at most
  `P` steps prepared and `T` steps after arrival closes it iff `‖A(d)‖₁ ≤ P + T`. A prepared response closes iff the forecast had the right ledger. Two demands with
  different ledgers have no common response.
- **Anchors.** `anticipation_iff`, `forecast_closes_iff`, `one_response_two_demands`, `policy_needed`
  ([`QLF_ViableSystem`](lean/QLF_ViableSystem.lean); [`Viable_System_QLF.md`](Viable_System_QLF.md) §6).
- **Exceptions.** A forecast with the wrong history and the right ledger is good enough; the two demands
  joined always have a response.
- **Limits.** The prepared part is chosen for the given `d`, so the bound is not a strategy for an unknown
  disturbance: with `P = 1`, `T = 0`, both `^` and `v` meet it and no one prepared response closes both
  (`one_response_two_demands`). One twist per step. Who chooses is not derived.
- **Depends on.** P27. **Status.** Proved, elementary; *Internal*.

### P50 · Every whole in a nest closes iff every level balances its own part
- **Statement.** For systems nested to any depth, all wholes close iff each level's own history closes. In a
  closed whole a part can be exchanged for another iff the two have one ledger.
- **Anchors.** `every_whole_closes_iff_every_level`, `exchange_part_iff`, `outer_closed_part_open`
  ([`QLF_ViableSystem`](lean/QLF_ViableSystem.lean); [`Viable_System_QLF.md`](Viable_System_QLF.md) §7).
- **Exceptions.** The outermost whole alone can close while a part does not.
- **Limits.** Finite nesting without cycles; count balance only. A system that is part of several wholes is
  not modelled.
- **Depends on.** P01, P26. **Status.** Proved, elementary; *Internal*.

### P51 · The step frame fades with scale
- **Statement.** One step census, drawn in one set of twist axes, singles out the frame of those axes. The
  lattice's cubic anisotropy falls as `4/(3L+1)`, and for a free Dirac-walk eigenmode and its
  boosted image, `|cos E″ − cos E′| ≤ S²/4 + S′²/4`, where `S = E² + |k|² + m²` in Planck units is the mode's
  size in each frame.
- **Anchors.** `step_census_frame_dependent`, `anisotropy_ratio`, `anisotropy_vanishes`
  ([`QLF_RelativityScale`](lean/QLF_RelativityScale.lean)); `shell_lorentz_invariant`,
  `diracWalk_boost_covariant` ([`QLF_BoostCovariance`](lean/QLF_BoostCovariance.lean));
  [`Aether_QLF.md`](Aether_QLF.md), [`Relativity_Principle.md`](Relativity_Principle.md).
- **Exceptions.** Boosts that shorten the wavelength to the lattice scale. The anisotropy result is
  Euclidean isotropy, not boost invariance (`boost_not_euclidean`).
- **Limits.** Needs `S, S′ ≤ 1`. The bound is on `cos E`, so it does not choose between `E` and `−E`, and it is not
  a uniform relative error in energy. Free propagation only; open with interactions, and the one-loop test run so far failed. That
  the step frame is one lattice shared by all bodies is not proved ([`Everything_Is_Relative.md`](Everything_Is_Relative.md) §3).
- **Status.** Proved for free propagation in the large; *Internal* (B12 is the physical row).

### P52 · An invariant medium has no state of motion
- **Statement.** A four-vector unchanged by a non-trivial boost along each spatial axis is zero. A quadratic
  form with the substrate's axis symmetry that agrees on one boosted tick is a multiple of Minkowski's.
- **Anchors.** `no_invariant_rest_frame`, `one_boost_fixes_metric` ([`QLF_Aether`](lean/QLF_Aether.lean);
  [`Aether_QLF.md`](Aether_QLF.md) §2).
- **Exceptions.** A medium that is not invariant can have a rest frame: the step census does (P51).
- **Limits.** Exact boosts on real four-vectors; the substrate has them only in the large, so this does not say
  the closure network is itself invariant. The quadratic form may be zero: a physical metric also needs it
  non-zero, with a sign chosen.
- **Depends on.** `quadratic_form_frame_invariant`. **Status.** Proved, classical; *Internal*.

### P53 · Exact joint closure under relative boosts
- **Statement.** Let two bodies draw whole-number histories, each in its own frame, related by a boost along
  one axis with light-cone scale `r = γ + u`. They can cancel a non-zero action on time or along the motion
  iff `r` is rational. Scales multiply around a loop of bodies.
- **Anchors.** `own_frame_closure_iff_rational`, `three_ticks_close`, `half_light_example`, `scales_multiply`,
  `tick_disagreement_symmetric`, `joint_tick_cost` ([`QLF_Aether`](lean/QLF_Aether.lean); [`Aether_QLF.md`](Aether_QLF.md) §4). The
  classification is Aria's (review of PR #460).
- **Exceptions.** Actions across the motion can always cancel.
- **Limits.** An obstruction for exact cancellation of whole-number coordinates in two separate frames. It does
  not show that a shared frame is the only way out; P55 and P56 give one. `shared_frame_always_closes` is about
  histories already written in one basis. No amplitudes.
- **Depends on.** P01, P06. **Status.** Proved in the stated model; *Internal*.

### P54 · Equal light delays contract a moving rod
- **Statement.** Where light moves at `c`, an arm along the motion and an arm across it return light
  together iff the first is shorter by `√(1−v²)`; a light clock slows by the same factor; and such rods and
  clocks, synchronized by light, read the coordinates of a Lorentz boost.
- **Anchors.** `perp_time_unique`, `michelson_null_iff_contraction`, `light_clock_slows`,
  `lorentz_aether_is_boost` ([`QLF_Aether`](lean/QLF_Aether.lean); [`Aether_QLF.md`](Aether_QLF.md) §2–§3).
- **Exceptions.** `unknown`.
- **Limits.** Conditional kinematics: speeds below `c`, one direction of motion. Stable rods and dynamical clocks
  are not constructed from closures.
- **Depends on.** P14 for length as delay. **Status.** Proved, classical (Lorentz, Einstein); *Internal*.

### P55 · Zero free action picks the pair's frame
- **Statement.** (Jim, 2026-12-29: "in every interaction there must be a frame where the action is equal and
  opposite. zfa picks the frame!") Two bodies slower than light have exactly one frame in which their spatial
  actions are equal and opposite. Every observer with the same direction of time agrees which it is, a mass-preserving exchange is purely
  spatial in it, and it belongs to the pair: no single frame serves every pair. This selects a frame; it
  is not a rule for drawing discrete histories in it.
- **Anchors.** `zfa_picks_frame`, `pair_frame_covariant`, `exchange_purely_spatial`,
  `pairs_need_different_frames`, `half_light_pair_frame`, `equal_pair_scale` ([`QLF_Aether`](lean/QLF_Aether.lean); [`Aether_QLF.md`](Aether_QLF.md) §4).
- **Exceptions.** Light running in parallel has no such frame (`null_total_no_frame`). A total that is zero on
  every axis is zero in every frame and picks none (`full_closure_every_frame`). Whole-number coordinates need
  not go over into the frame (`pair_frame_can_block`).
- **Limits.** Real action vectors for two bodies. Reading them as energy and momentum is a bridge. A universal lattice is not refuted.
- **Depends on.** A01 for the condition; P53 for the obstruction it answers with P56. **Status.** Proved, classical
  (the centre-of-momentum frame); *Internal*.

### P56 · The whole number is the count of twists
- **Statement.** (Jim, 2026-12-29: "the only whole number twist is one! distance is zero on a light path!") A
  light path has zero interval in every frame, and a boost along it changes only the size of its step. A
  history carried to another frame step by step keeps its number of steps and its closure, at every speed, and
  the transports compose around loops. Two bodies that keep their masses cannot exchange a single light step;
  one each way suffices.
- **Anchors.** `light_path_zero_every_frame`, `light_step_scale`, `transport_count`, `transport_closes_iff`,
  `transport_loop`, `one_light_step_not_elastic`, `light_step_each_way` ([`QLF_Aether`](lean/QLF_Aether.lean);
  [`Aether_QLF.md`](Aether_QLF.md) §4).
- **Exceptions.** A single light step can be exchanged if a mass changes, as when an atom absorbs light.
- **Limits.** The transport is a relabelling, so its count and closure clauses are bookkeeping. Its steps are real
  vectors, not the census's unit twists; joining the two, with fold phase and amplitudes, is open.
- **Depends on.** P53 for the obstruction, P55 for the frame. **Status.** Proved, classical; *Internal*.

### P57 · A finite band gives every pair a light-cone horizon
- **Statement.** (Jim, 2026-12-29: "consider the light cone horizon, we already have shown the earth disappears
  as we approach light speed.") Let every body use light steps only between a floor `f > 0` and a ceiling `N·f`,
  both included and the same in its own frame. Then a pair at light-cone scale `r ≥ 1` can exchange a step along
  its line of motion iff `r ≤ N`; at `r = N` exactly one step size gets through. The horizon is mutual and its edge
  lies below light speed. For `N > 1` it is not transitive, and finitely many hops in scale bridge any pair.
- **Anchors.** `exchange_iff_within_horizon`, `edge_single_step`, `no_exchange_iff_rapidity`, `horizon_mutual`,
  `horizon_before_light_speed`, `horizon_not_transitive`, `relay_iff`, `relay_in_pair_frame`, `hops_iff`,
  `relays_bridge` ([`QLF_Aether`](lean/QLF_Aether.lean); [`Aether_QLF.md`](Aether_QLF.md) §4), beside
  `inertial_redshift_horizon` ([`QLF_RelativisticRocket`](lean/QLF_RelativisticRocket.lean)), which marks where
  the limit is reached (`η ≥ ln N`), not where exchange ends (`η > ln N`).
- **Exceptions.** With no floor or no ceiling there is no horizon: in special relativity alone signals fade and
  never vanish. Off the line of motion some direction has no shift (`off_axis_no_shift`). With `N = 1` no hops
  bridge anything. The pair frame of unequal masses can fail as a relay (`unequal_pair_frame_relay_fails`).
- **Limits.** The band, and its being the same in every frame, are premises; the cosmic background has a rest
  frame, so as a floor it is not the same for a moving body. The result is connectivity of velocity scales: it does
  not supply relay bodies or show that their signals arrive. It is not a causal horizon, unlike
  `earth_signal_reaches_iff`.
- **Depends on.** P56 for the light step. **Status.** Proved in the stated model; *Internal*.

### P58 · The free energy of an open history is the surprise of its closing
- **Statement.** With "the history closes" as the datum, variational free energy is at least `−log p(C)`, with
  equality exactly at the prior conditioned on closure. Under equally likely continuations the minimum is
  `n log 8 − log W`, so at a fixed horizon less surprise means more ways to close.
- **Anchors.** `freeEnergy_min`, `closure_freeEnergy_min`, `uniform_freeEnergy_min`, `surprise_le_iff`,
  `half_closes_log_two` ([`QLF_ActiveInference`](lean/QLF_ActiveInference.lean);
  [`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md) §2).
- **Exceptions.** A history that cannot close within the horizon has no finite value. The minimum is `log 2` only
  when half the prior closes.
- **Limits.** The inequality is standard variational inference; QLF supplies the datum and the count. Finite
  sets; the prior is an input (#318); no phases.
- **Depends on.** C18's conditioning step. **Status.** Proved; *Internal*.

### P59 · The next step is weighted by the ways it leaves to close
- **Statement.** Free energy over the next twist has one minimizer, the share of completions through each twist.
  Followed to the end it visits every completion equally often and no other history. In fitted models this is
  policy precision one.
- **Anchors.** `step_posterior_unique`, `pathProb_closed`, `pathProb_open`, `count_is_precision_one`
  ([`QLF_ActiveInference`](lean/QLF_ActiveInference.lean); [`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md) §3).
- **Exceptions.** Where two live twists leave equally many ways, every precision gives the same odds.
- **Limits.** This is the finite Doob transform, known as KL control (Todorov 2009). The horizon is fixed and the
  prior uniform. That no chooser exists in nature is a reading; the theorem needs none.
- **Depends on.** P58. **Status.** Proved; *Internal*. Minds are C52.

### P60 · A forced step informs no one
- **Statement.** Seeing the next twist is worth nothing iff at most one twist can still close.
- **Anchors.** `step_information_zero_iff`, `last_step_forced`
  ([`QLF_ActiveInference`](lean/QLF_ActiveInference.lean); [`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md) §3).
- **Exceptions.** `unknown`.
- **Limits.** The value is P41's, for an observer who already knows the open history and the horizon.
- **Depends on.** P41, P59. **Status.** Proved, elementary; *Internal*.

### P61 · Preference silences a question at a definite price
- **Statement.** Expected free energy is minus information gain minus expected log preference. For one look at an
  observation that is even beforehand, looking costs more than staying with the preferred sight iff the odds of
  the preference exceed `exp(2 · information gain)`: four to one for a noiseless bit. With no preference the most
  informative question has the least expected free energy.
- **Anchors.** `efe_decomposition`, `efe_deterministic`, `flat_preference_asks`, `inquiry_threshold`,
  `inquiry_silenced_iff` ([`QLF_ActiveInference`](lean/QLF_ActiveInference.lean); [`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md) §4).
- **Exceptions.** An answer that is used later is worth more than this threshold says.
- **Limits.** The decomposition is standard. Binary observation, one step, preference supplied.
- **Depends on.** P41. **Status.** Proved; *Internal*.

### P62 · The ledger is the Markov blanket between the parts of a closure
- **Statement.** Given a statistic of the inside part, inside and outside are independent iff the statistic
  refines the ledger.
- **Anchors.** `blanket_iff_refines_ledger` ([`QLF_ActiveInference`](lean/QLF_ActiveInference.lean);
  [`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md) §5).
- **Exceptions.** Parts that no outside part can complete are excluded by hypothesis, and so are zero weights.
- **Limits.** Pearl's blanket for two parts of one closure, product prior, no phases. The dynamical blanket of the
  free energy principle is not addressed.
- **Depends on.** P28. **Status.** Proved; *Internal*.

### P63 · Closing together is never more surprising than closing apart
- **Statement.** Two open histories close jointly in at least as many ways as the product of their separate ways,
  so the joint surprise is at most the sum. It is strictly less iff some joint completion leaves a part open.
- **Anchors.** `ways_joint_ge`, `joint_surprise_le`, `joint_surprise_lt_iff`, `closable_only_together`
  ([`QLF_ActiveInference`](lean/QLF_ActiveInference.lean); [`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md) §6).
- **Exceptions.** Equality occurs: `^` and `^` with one twist left each save nothing.
- **Limits.** A count of ways, not a promise that the members find one. That groups of people work so is a reading.
- **Depends on.** P58. **Status.** Proved; *Internal*.

---

## C. Candidate principles

Each row says what is already proved, what is not, and the gate.

| ID | Candidate | What is proved | What is not / gate | Status |
|---|---|---|---|---|
| **C01** | **Time is unresolved logical depth.** | `FirstPassageAt` is unique and equals the excursion (`firstPassageAt_unique`, `firstPassageAt_iff_maxExcursion`, [`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean)). | Pass count is not identified with GR proper time or with the tick order of [`QLF_LocalityDefinitions`](lean/QLF_LocalityDefinitions.lean). | Proved as an operational clock; physical reading awaiting comparator. |
| **C02** | **Capacity and latency are dual.** | `least_capacity_iff_firstPassageAt`, `closes_iff_latency_fits` ([`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean)). | The first is order-theoretic bookkeeping and the second restates the depth law (P15). | Proved, bookkeeping. |
| **C03** | **Latency depends on ordering, not inventory.** | Two rearrangements of the same events close after `d` and `1` passes (`same_census_different_latency`); no function of the event multiset fixes latency (`census_cannot_determine_first_passage`); the latencies at fixed inventory are exactly `{1,…,d}` (`latency_spectrum_exact`). All in [`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean). | | Proved. |
| **C04** | **Priority is first closure; frequency is multiplicity.** | Closure is irrevocable (P13); the shallowest closure is not the modal one (`depth_one_not_modal`, [`QLF_ClosureMultiplicity`](lean/QLF_ClosureMultiplicity.lean)). For competitors sharing no history, more ways at every horizon means at least as likely first. | That last theorem is a paper proof ([`MostWays_First.md`](MostWays_First.md) §2, checked by [`most_ways_first.py`](most_ways_first.py)), not Lean. It fails for overlapping competitors (Penney: HHH has more ways than TTHH, yet TTHH comes first 7 times in 12). "Frequency = multiplicity" holds under the uniform measure, which is a stated choice. | Priority: proved. Independent case: paper proof. Overlapping case: **Restricted**. |
| **C05** | **Listening takes time; events do not.** | Remaining latency counts down (`listening_countdown`), the record stays open until the last pass (`listening_open_before`) and closes at once (`listening_trigger`, `closure_event_atomic`). All in [`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean); [`Event_Timing_QLF.md`](Event_Timing_QLF.md) ET1. | The theorems count passes. Reading the closed state as "the event takes no time" is interpretation. | Proved; reading is interpretation. |
| **C06** | **Closure conserves the ledger and erases the route.** *(Restated; see note.)* | The ledger is conserved (P08). Closure is many-to-one (P09), a noninjective record has no decoder (`recoverable_iff_injective`, [`QLF_RecordForgetting`](lean/QLF_RecordForgetting.lean)), and a class function of one closed history carries one bit (`fold_eq_classBit`, `class_function_factors`, [`QLF_ClassFactoring`](lean/QLF_ClassFactoring.lean)). Each half-spin closure resolves `log 2` (`binary_kl_delta_uniform`, [`QLF_FreeEnergy`](lean/QLF_FreeEnergy.lean)). See the entropy synthesis in [`Entropy.md`](Entropy.md) and the finite sign census in [`entropy_synthesis.py`](entropy_synthesis.py). | The inventory's "closure preserves information" is false for the route: which history closed is not recoverable. | **Restricted**: proved in the restated form. |
| **C07** | **Diversity enables novel closures.** | Complementary composition creates a closure self-composition cannot (`complementary_composition_creates_novel_closure`, `self_composition_type_one`, [`QLF_DiversityNovelOutcome`](lean/QLF_DiversityNovelOutcome.lean)); no history missing a colour axis carries junction baryon number, while a closed three-axis one does (`three_colour_emergence`, [`QLF_DiversityEmergence`](lean/QLF_DiversityEmergence.lean)). | Witnesses show possibility, not frequency or advantage. **Strengthened:** of the 720 orderings of one conjugate pair per spatial axis, 576 are wound, and 384 of the 480 first closures (exact computational, [`borromean_census.py`](borromean_census.py) `--minimal`). **Restricted:** spreading an imbalance over more axes raises the number of shortest completions (multinomial, `shortest_completion_perm`), but the most diverse case cancels exactly once phases are counted: the 6 orderings of `^ < /` sum to `0`, while `^^^` (1 way) and `^^<` (3 ways) do not (`diverse_completions_cancel`, `cone_amplitude`). More unsigned ways is not an advantage by itself. | Proved (witnesses; the phase restriction); exact computational (the 720-ordering census). |
| **C08** | **Diversity increases collective capability.** | Registered D8c2 PASS, carried by one stratum and measure-limited ([`Diversity_Advantage_D8c2.md`](Diversity_Advantage_D8c2.md)). Library assembly PASS, coverage only ([`Library_Diversity_Assembly.md`](Library_Diversity_Assembly.md)). | Both tested rescues of D8c2 fail ([`Diversity_Revision_D8c2b.md`](Diversity_Revision_D8c2b.md)). The library advantage equals minus homogeneous synergy, and ordinary assembly gives the same Δ, so it is not closure-specific. | Conjecture; registered tests mixed. |
| **C09** | **Composability increases multiplicity.** | Unique prime factorization (P18) and exponential growth (P11). | The "factorial-class multiplicity" of composable structures ([`Philosophy.md`](Philosophy.md) §3a) is not proved. | Partial. |
| **C10** | **Self-similar structures dominate manifestation.** | Self-similar closure families exist and are counted; all sit at excursion 1, so every horizon hears them ([`self_similar_closures.py`](self_similar_closures.py)). | "Dominate" has no proved measure statement. | Exact computational (existence); dominance is a conjecture. |
| **C11** | **Interaction is first shared closure of independent histories.** | Shared closure is forced (P06); pair-built events read the same from either body, but whether an event was shared is not reconstructible from the bodies' words (`shared_event_not_from_bodies`, `pairing_not_reconstructible`, [`QLF_SharedEvent`](lean/QLF_SharedEvent.lean)); binding needs opposite orientation (`bind_iff_opposite`, [`QLF_Morphogenesis`](lean/QLF_Morphogenesis.lean)). | The *first* in the statement, and any dynamics of interaction, are not formalized. | Partial. |
| **C12** | **Every perspective is a finite information boundary.** | A04 and P17. | The identification of a perspective with a capacity is the A08 bridge. | Structural; awaiting comparator. |
| **C13** | **Shared reality is the overlap of perspectives.** | `shared_iff_overlap`, `global_zfa_not_from_pair`, `relay_phase_transfer` ([`QLF_SharedReality`](lean/QLF_SharedReality.lean)); `joint_record_minimal`, `single_body_perspectives_share_only_constants` ([`QLF_PerspectiveHolography`](lean/QLF_PerspectiveHolography.lean)). | Accessibility from dynamics, shared-pair birth, and no-signalling for correlated histories ([`Holography_Audit.md`](Holography_Audit.md) §5). | Partial. |
| **C14** | **The boundary determines the accessible interior.** | Closure is a boundary property (`closure_iff_boundary_silent`, bookkeeping); every prefix closes (`every_prefix_closes`, so it constrains no path); the area law follows from locality (`cutEntropy_le_area`; `local_area_law`, [`QLF_LocalAreaLaw`](lean/QLF_LocalAreaLaw.lean)). Closure detects but cannot correct single errors (`single_error_not_correctable`). | The single-history projection is many-to-one ([`Holographic.md`](Holographic.md)). The perspective-consistent reconstruction theorem is open (issue [#296](https://github.com/rhovision-org/quantum-logical-framework/issues/296)). | Restricted formal results. |
| **C15** | **History carries memory that the instantaneous state loses.** | Two histories with the same events, hence the same inventory and net action, have different latencies (`census_cannot_determine_first_passage`, [`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean)). So inventory and net action are not a sufficient state for latency. | The pruning system on full histories is deterministic; the memory lives in the *projection*. Readings for memory, consciousness or QuantumOS are conjecture. | Proved for the projection. |
| **C16** | **Intelligence is the capacity to synthesize new closures.** Intelligence is a taxonomy of facets, each adding breadth (Jim, 2026-11-29: *"we prove what we can, the verdict will always be subjective"*). | Facets proved on their own: memory with its route limit, abstraction (P26), pattern recognition, problem solving (C29), learning (`mre_update_unique`), consistency, strategy (C18), cooperation, creativity (C07) ([`Principle_Ladder.md`](Principle_Ladder.md) §9). | Operational definition is awaiting comparator ([`Claim_Status.md`](Claim_Status.md), strange-loop section; [`QLF_as_Intelligence.md`](QLF_as_Intelligence.md)). | Conjecture. |
| **C17** | **Agency is the capacity to change the multiplicity of accessible closures.** | A witness under the runtime successor rule (no twist followed by its conjugate): `^+^` and `^^+` carry the same twists, yet have one and two completions (`organization_changes_closure_multiplicity`), and the better operation reverses with the context (`context_reverses_advantage`). Choosing per context never does worse than a fixed operation (`adaptive_closure_advantage`, elementary) and does strictly better on the witness, 4 against 3 (`fixed_operation_suboptimal`), a count of completions, not a probability and not phase-sensitive. A policy that sees only an abstraction is optimal everywhere iff each class has a common best operation (`abstract_optimal_iff_common_optimizer`), which holds when the response descends (`agency_preserved_by_abstraction`) ([`QLF_Agency`](lean/QLF_Agency.lean)). The reading is [`Philosophy.md`](Philosophy.md) §3c; laser cooling is the worked example ([`Mpemba.md`](Mpemba.md)). | Without the successor rule both orders have three completions (`unrestricted_no_advantage`), so the effect lives in the rule, whose physical derivation is open. Forgetting an action-relevant distinction loses agency (`forgetting_context_loses_agency`). The policy is supplied from outside; an endogenous controller is open, and so is a phase-sensitive version. | Partial: proved for one successor rule. |
| **C18** | **Active inference is the selection of jointly closing relations.** | For games: Nash equilibrium is closure (`nash_iff_closure`); a game has a free-action functional iff it is a potential game (`free_action_iff_four_cycle`); paying everyone the total makes welfare the potential (`welfare_game_potential`) ([`QLF_PotentialGames`](lean/QLF_PotentialGames.lean), [`Game_Theory_QLF.md`](Game_Theory_QLF.md)). | Matching pennies has no free-action functional. Active inference beyond potential games is open. A history fixes its completion's net action (`closure_infers_complement`), and conditioning a normalized prior, positive on the closure-compatible set with `p(C) > 0`, on that set is the unique minimum-relative-entropy revision, worth `−log p(C)` ([`QLF_ClosureInference`](lean/QLF_ClosureInference.lean): `closure_conditioning_minimizes_kl`, `closure_information_gain`). Experiments as queries: `r` answers `q` iff `A(r) = −A(q)` (`query_answer_iff_closure`), the answers are one abstraction class (`query_answers_form_abstraction`), further records refine (`query_refinement_distinguishes_models`), answers compose (`query_composition`), one way only: a combined history can close without each pair closing, and composition preserves neither the successor rule nor phases. Certainty gives no information; the prior is an input (#318); with closure as the datum this revision is the exact minimum of variational free energy for any finite generative model (P58), the next step is weighted by its ways to close (P59), and expected free energy contains the value of inquiry (P61); there is one closure network (Jim, 2026-11-30), so experiments are parts of it; open are a faithful apparatus encoding and a query arising from the network's own closures. | Partial. |
| **C19** | **Emergence proceeds by cancellation, preservation and lifting.** | Ingredients: inserting a closed part acts as a phase (P05); the ledger is conserved (P08). | The triple is a reading ([`Philosophy.md`](Philosophy.md) §9), not a theorem. | Reading with partial anchors. |
| **C20** | **Order arises without an external organizer.** | Imbalance persists under local events (P08). A registered lattice test found that the conserved ledger segregates a patternless population into domains (grade N, [`Morphogenesis.md`](Morphogenesis.md)). | A pattern-forming scale (Turing) is open. | Conjecture. |
| **C21** | **Closure networks resist perturbation.** | None. | A resilience measure and a theorem about it. | Conjecture. |
| **C22** | **Conservative self-reference enables self-knowledge.** | Toy forms: `conservative_return` ([`QLF_ConservativeReturn`](lean/QLF_ConservativeReturn.lean)), `no_event_cycle`. Self-knowledge as bisimulation, for deterministic systems: a record carries an update `D ∘ T = U ∘ D` exactly when it is faithful (`abstract_dynamics_iff`, P26b for `D ∘ T`: `faithful_iff_descends`), then tracks every finite run (`self_model_preserves_continuations`); listener equivalence is the greatest bisimulation (`listenerEq_isBisim`, `bisim_le_listenerEq`) and every faithful self-model keeping the observation refines it (`faithful_model_refines_listener`); an embedded model has consequences exactly when a world-only abstraction cannot track the system (`world_abstraction_faithful_iff`, `effective_model_not_forgettable`) ([`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean)). | The model is supplied, not derived from the system's own closures; nondeterministic and phase-sensitive systems, and a model that quotes its own boundary ([`Strange_Loops.md`](Strange_Loops.md) §3B.2), are open. | Partial: proved for deterministic systems with a given model. |
| **C23** | **Recursive perspectival existence** (Jim, 2026-11-27). *Every manifest structure is a perspective with three spatial dimensions; the fourth logical axis expresses its relation to other perspectives; higher-order reality emerges through the shared closure of constituent perspectives.* | **Three plus one is forced.** Every axis frame contains the identity (gauge) axis (`frame_contains_I`), two spatial axes force the third (`two_spatial_axes_force_three`), and eight twists are the only size with non-commuting observables (`noncommuting_iff_eight`) ([`QLF_AlphabetNecessity`](lean/QLF_AlphabetNecessity.lean)), given the posit in P01. **The fourth axis is relation-free inside a perspective.** A gauge twist folds to `±I`, which commutes with every twist and changes no spatial relation, only a sign; in the `Form` it is the `t` (identity) coefficient, and a closure's charge is its gauge count (`chiralCharge_eq_gauge_counts`, [`QLF_ElectronClosure`](lean/QLF_ElectronClosure.lean)). **Higher-order reality by shared closure** is P06, C11 and C13; recursion is P05 and P18. | **Restricts the first clause:** the *frame* has three spatial axes, but a manifest structure need not occupy them; `+−` closes with no spatial twist and `^v` uses one axis. **The second clause is open, and its strong form is false:** shared closure does not need the fourth axis, since `vector_pair_shared` closes two perspectives with spatial twists only. **Participation is not tree-shaped** ([`QLF_PerspectiveNetwork`](lean/QLF_PerspectiveNetwork.lean)): three perspectives can each share a closure with each of the others (`shared_closure_cycle_exists`), so no tree on those perspectives carries the relations as edges (`tree_edges_insufficient`, graph-theoretic bookkeeping; mediator nodes not excluded), and the proton closure splits into three perspectives none of which, alone or in pairs, closes (`irreducible_three_way_closure`). Both witnesses use spatial twists only. A gauge twist keeps the winding and moves the `F₃²` colour (`gauge_keeps_winding_moves_colour`). Gate: show that what separates a joint closure from two separate ones is carried by the gauge axis (for example, the relay sign of `relay_phase_transfer`, [`QLF_SharedReality`](lean/QLF_SharedReality.lean)). | Clause 1: proved for the frame, restricted for structures. Clause 2: conjecture. Clause 3: partial (C11, C13); a hierarchy of perspectives and their participation network are distinct structures (proved witnesses). |
| **C24** | **Handedness mass gap** (AI review, 2026-11-27). *The electron is the least-energy persistent mode that sustains a confirmed electrical handedness; lighter structures take part in shared closures without a persistent electrical distinction.* | H1: the shortest closures that are handed and carry `−I` are the 24 electron-class loops at length 4; length-2 closures are all self-conjugate (`two_axis_classification`, `length_two_closures`, [`QLF_VacuumCorrelation`](lean/QLF_VacuumCorrelation.lean)). The electron's charge is an unmatched gauge twist (`electronCharged_not_countBalanced`). | Least complex is not least energetic. Gates H0 (confirmed handedness from shared closures), H2 (which loops carry a gauge distinction), H3 (persistence), then the bridge H4–H6 to an energy threshold and the electron mass, and H7 ([`Vacuum_Correlation.md`](Vacuum_Correlation.md) §6). | Conjecture; H1 proved. |
| **C25** | **A neutrino's significance is relational** (AI review, 2026-11-27). *What separates a neutrino from vacuum activity is the correlations it preserves and the closures it enables, not its energy.* | N0: the neutrino word `^v` reads the same as a vacuum pair, and in every context its fold equals that of any Hermitian pair on any axis (`neutrino_block_fold_blind`); provenance is not in the word (`no_word_observable_separates`, bookkeeping). Interleaving is a relation the fold sees (P24). | N1 (that a neutrino carries a relational invariant), N2 (persistence), N3 (a matched-conditions `ΔW_R ≠ 0`), N4–N5 (phase correlations, oscillation phenomenology). | Conjecture; N0 proved. |
| **C26** | **Native quantum universality on a common qubit** ([`Framing.md`](Framing.md) O1). *Hadamard, the count-weighted rotation and controlled-Z act natively on one encoded qubit space and compose coherently.* | The ingredients separately: `su2_dense`, `joint_closure_is_cz`, `cz_entangling`, `hadamard_sq` ([`QLF_QuantumComputer`](lean/QLF_QuantumComputer.lean)); Barenco as matrix algebra ([`QLF_Barenco`](lean/QLF_Barenco.lean)). | **Common encoding built** ([`QLF_NativeBell`](lean/QLF_NativeBell.lean)): on the presence qubit, native CZ (`nativeCZ_eq_cz`), native Hadamard by branching (`nativeHA_eq`) and a native non-Clifford phase `diag(1, z)` (`nativePA_eq`, `nativePhase_infinite_order`), with the joint sign read off folds (`jointSign_eq`). **Bell state by native operations** (`native_bell`), matching the standard circuit (`native_bell_matches_circuit`), entangled (`native_bell_not_product`), correlated in two bases (`native_bell_x_correlated`). **Assembled** ([`QLF_NativeUniversality`](lean/QLF_NativeUniversality.lean)): the mirror census gives `diag(1, z̄)` (`censusRatioMirror_eq_zbar`), native one-strand products are dense in `SU(2)` up to a scalar (`native_one_dense`), the `n`-strand native operations are the standard gates (`nativeBranch_eq`, `nativeJoint_eq`, `nativePhase_eq`, `nativeMirror_eq`), and every unitary on `n + 1` strands is a limit of scalar multiples of native circuits (`native_universal`). No approximation rate is claimed. | **Proved** (universality on rays). |
| **C27** | **Anthropic observational equivalence** ([`Framing.md`](Framing.md) §3a, O2). *Every correct, computable model agrees with QLF on everything observable.* | Observation is closure (A01 applied to observers); `ObsEquiv` is the tensor quotient for two bodies (`obsEquiv_iff_pairEquiv`, [`QLF_ObservationalEquivalence`](lean/QLF_ObservationalEquivalence.lean)); classical models run natively (`fredkin_complete`). | Universality does not give equivalence: a universal computer runs incorrect models too. Gate: `Correct(M) ⟹ ∃ E_M, O_QLF ∘ E_M = O_M`, preserving observables, dynamics and distributions; `ObsEquiv` extended to `N` bodies and the entangled sector. Premise: the model is computable (Deutsch 1985). Proved step: equivalent models receive the same verdict on every observable proposition (`equivalent_same_verdicts`, [`QLF_ModelTesting`](lean/QLF_ModelTesting.lean)). **The gate, proved at the level of records** ([`QLF_AnthropicEquivalence`](lean/QLF_AnthropicEquivalence.lean)): every model with a computable admissibility test and finite records has an encoding with `O_QLF ∘ E_M = O_M`, one decoder for all models (`anthropic_equivalence`), failing exactly where the model forbids (`encodeModel_canFail_iff`), with verdicts and ensemble counts transferred (`verdicts_transfer`, `frequencies_transfer`); for conservation-law models the encoding never consults admissibility (`conservation_equivalence`). Still open: `ObsEquiv` beyond two bodies. | **Proved** for records under the computability premise; `N`-body `ObsEquiv` open. |
| **C28** | **Model testing has five verdicts** ([`Framing.md`](Framing.md) §4, O3). *Any finitely expressible model, encoded as closures by an encoding that can fail, is necessary, possible, impossible, equivalent or undetermined relative to stated conditions.* | Worked verdicts: local hidden variables and non-contextual assignments impossible (`chsh_factorizable_le` with `singlet_chsh`; `no_choice_fixed_in_advance`), Boolean circuits possible (`fredkin_complete`). | **Interface built** ([`QLF_ModelTesting`](lean/QLF_ModelTesting.lean)): `Encoding`, the verdict predicates, `CanFail`; `vacuous_of_cannot_fail` proves a test through an encoding that cannot fail reduces to the model alone, and `pairEncoding_cannot_fail` shows the `qlf_universality` pattern is such an encoding. Open: instances for the worked verdicts (Bell, Kochen–Specker) stated through the interface. | Method; interface proved. |
| **C29** | **Computing by closure** ([`Framing.md`](Framing.md) §4a, O4). *A problem stated as its unresolved distinctions is solved by the substrate supplying an admissible closure.* | `closing_cost_exact` (minimal completion length = imbalance), `completion_perm_closes` ([`QLF_QuantumComputer`](lean/QLF_QuantumComputer.lean)). | Proved only for conjugate imbalance, not arbitrary constraints; encoding a hard problem can carry its hardness ([`P_vs_NP_QLF.md`](P_vs_NP_QLF.md)). **Closure selection** ([`QLF_ClosureSelection`](lean/QLF_ClosureSelection.lean)): choosing offered words so that an obligation closes is decided by a reachable-charge sweep (`selection_closes_iff`, `closable_iff`) with at most `(2L + 1)⁴` states (`reachable_card_le`); Subset Sum embeds in unary (`subset_sum_embeds`), so no NP-hardness transfers. The class is conservation of written counts. Open: optimization and collective inference beyond it. | **Proved** for closure selection. |
| **C30** | **Entropy is the forgotten complement of a finite record.** *Possibilities multiply globally; a finite record retains only distinctions that can affect its admissible continuations, and the rest is relative entropy. Possibilistic existence is A02; entropy concerns access and retention, not permission.* | The finite record partition `H(H)=H(R_B)+L_B` is the standard Shannon identity, checked on the uniform census in [`entropy_synthesis.py`](entropy_synthesis.py). The singlet local entropy is proved (`singlet_reduced`, `entropy_half_half`, `cutEntropy_eq_vonNeumann`); closure keeps at most one sign forward (`closure_renewal`); the many-to-one bill is dimensionless `log 2` per closure (`garbageBill_eq_closures`). See [`Entropy.md`](Entropy.md). | The partition is proved for a deterministic record under the uniform measure, with forgetting iff noninjectivity (`record_partition`, `forgotten_pos_iff_not_injective`, [`QLF_RecordForgetting`](lean/QLF_RecordForgetting.lean)); the chain rule for any measure on a deterministic record is `chain_rule` ([`QLF_Abstraction`](lean/QLF_Abstraction.lean), P26); permanent-loss conditions over every admissible continuation remain a target. Physical bridges: the 50% permanent-loss claim, joule-scale Landauer work, horizon normalization, and the Jacobson/GR reconstruction. | **Finite identity + proved anchors; physical domain awaiting comparator.** |
| **C31** | **A thought is a closure with consequences, not a command** (Jim, 2026-11-28: *"thoughts are things... the closure exists and has effect but likely not the effect you intended"*). *A thought is real in the listener's record and changes the subsequent race, but it does not directly select an external closure; the effect need not match the intention.* | The finite dynamic model updates `B_{t+1}=U(B_t,i_next)` and makes the next expression a listener-relative `argmin d`; a thought closure is an actual entry in `B`. A06 forbids observer potency: no observer appears in A01. Gate D11 in [`Conscious_Dynamics_QLF.md`](Conscious_Dynamics_QLF.md) §1b separates a thought's real consequences from intention-control. On twist histories: a query's record closes whatever the query (`thought_closure_not_content_closure`, generalizing CE0); a closed thought leaves which continuations close unchanged (`closed_thought_invisible`; its effect is a global phase, `closed_insertion_is_phase`); a thought changes them exactly when it is open (`thought_changes_continuations_iff_open`) ([`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean)). | No theorem that a specific thought causes a specific physical outcome; no psychokinesis, no direct external actualization. The bridge from thought to action through a physical implementation is open. | **Finite dynamic shadow + absence of observer potency; physical action awaiting comparator.** |
| **C32** | **Apparent wish realization may indicate an enabled deeper closure, not a command** (Jim, 2026-11-28: *"we get the feeling of cosmic consciousness and the wish most often is realized suggesting a deeper closure enabled"*). *The report is compatible with the quieted receiver regime coupling to a slower joint closure that makes an already-admissible outcome more accessible; the wish itself does not select the outcome.* | The receiver regime is already modeled (`quieting_shifts_to_external`, `conscious_external`): quieting moves the conscious channel to a lower-frequency external joint closure. C31/D11 fix what a thought can and cannot do. A06 forbids observer potency. | No measured rate that wishes are realized more often than baseline; no theorem that a wish raises an outcome's probability; no mechanism of a "deeper closure" beyond the receiver-regime analogy ([`Consciousness.md`](Consciousness.md) §4). Ordinary action/attention and selection/reporting bias are explicit rivals. **Kill condition:** pre-register the wish and window, estimate the base rate, and control for action and attention; if the realized rate is not above baseline, reject the reading for that dataset. | **Conjecture; pre-registration required.** |
| **C33** | **A feeling is a deep closure not exhausted by words** (Jim, 2026-11-28: *"feelings are equivalent to deep closures beyond words"*). *The functional role of a feeling is a deep, integrated, self-relevant closure; its verbal report is a lower-dimensional record, so the word need not carry the whole closure.* | The architecture is modeled: `f = 1/T` with deeper integration and listener-relative access; D8 already makes feeling a listener context that changes memory accessibility. The record partition `H(F)=H(R_W)+L_W` is the standard identity behind "beyond words" ([`Entropy.md`](Entropy.md) §3); D12 in [`Conscious_Dynamics_QLF.md`](Conscious_Dynamics_QLF.md) §1c fixes the scope. A word record can lose a distinction that still acts: `^v` and `^<` share one binary record with 8 and 2 closing two-twist continuations, so the completion count does not descend to the words (`words_forget_completions`, `feeling_not_reconstructible_from_words`, [`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean)). | The witness is a toy record, not a measured feeling; no theorem that the verbal record is lossy for a specific feeling; no theorem that every deep closure is felt; no theory of qualia. The inside view—the felt quality of the closure—remains the §6 qualia hypothesis. Words can evoke or partially report a feeling; no total ineffability is claimed. | **Functional/architectural reading + standard record identity; qualia hypothesis.** |
| **C34** | **Diversity is necessary for collective regulation.** *A collective that closes every disturbance from its members' pooled repertoires needs as many distinct responses as there are disturbance ledgers.* | `requisite_variety_cooperation`, `clones_add_no_variety`, `clone_collective_bound`, `diversity_regulates_what_no_member_can` ([`QLF_SocialPrinciples`](lean/QLF_SocialPrinciples.lean); [`Social_Principles.md`](Social_Principles.md)), from P27. | Variety counts ledgers, not members; diversity is necessary, not sufficient. A real collective encoded as repertoires and compared. | Proved in the model; social reading a conjecture. |
| **C35** | **Subsidiarity.** *Every capable coalition contains an inclusion-minimal capable one.* | `minimal_capable_coalition`; exceptions `irreducible_obligation_needs_everyone` (parity needs everyone, from `parity_resolves_iff`), `minimal_coalition_not_unique`. | Minimal membership is not minimal cost; a coordination-cost theorem is open. | Proved (existence); social reading a conjecture. |
| **C36** | **Forgiveness is constraint release.** *Releasing remembered constraints never shrinks the cooperative options, and admits exactly what they excluded.* | `constraint_release_expands_cooperation`, `forgiveness_enables_new_option`, `released_options_were_excluded`, `unsafe_forgetting_admits`. | Elementary. Releasing a safeguard admits the exploitation it excluded; which constraints are grudges and which are safeguards is not decided by the theorem. | Proved; social reading a conjecture. |
| **C37** | **Replication adds no information.** *`H(Y \| R, f R) = H(Y \| R)` for any function `f` of the record.* | `replication_adds_no_information` (Shannon form of CC3's `copy_adds_no_support`); `independent_evidence_can_resolve`. | Social entropy beyond Shannon (unresolved obligations, lost cooperation) is undefined. | Proved; social reading a conjecture. |
| **C38** | **Synthesis exceeds selection among fixed alternatives.** *An obligation of ledger norm at least 2 is closed by no single contribution, but by a composition.* | `synthesis_exceeds_fixed_alternatives`, `synthesis_example`. | Changes Arrow's aggregation problem; does not contradict it. Synthesis is not guaranteed for given contributions. | Proved; governance reading a conjecture. |
| **C39** | **Voluntary collective intelligence.** *Collective intelligence is free, independent minds voluntarily synthesizing diverse perspectives, never enforced uniformity* (charter, Jim 2026-11-30). | `anchored_ideation_adds_no_information`, `forks_preserve_dissent`, `coercion_admits_only_objected_options`, `scoped_delegation_dominates`, `scoped_delegation_strict`, `revocable_delegation_never_worse_than_self` ([`QLF_SocialPrinciples`](lean/QLF_SocialPrinciples.lean) §6; [`Social_Principles.md`](Social_Principles.md)). | Blindness is not independence (`separate_not_independent`); overriding a safeguard admits harm (`unsafe_forgetting_admits`); exit and no compelled labor are norms, not theorems; trust calibration and Sybil resistance are not modelled. Gate: a pre-registered room comparison of blind versus anchored ideation. | Parts proved in the model; charter a commitment; social claim a conjecture. |
| **C40** | **What creates information for others prevails.** *Good is opening closures others can make; bad is removing them; information means distinguishable accessible closures, not raw distinctions* (Jim 2026-11-30: "what's good for society eventually will triumph", "intelligence is the creation of information"). | `creators_outpersist_iff`, `stronger_share_tendsto_one`, `net_destruction_extinct`, `net_creation_grows`, `joint_closure_defeats_targeted_harm`, `forgetting_untested_keeps_options` ([`QLF_InformationSelection`](lean/QLF_InformationSelection.lean); [`Information_Selection.md`](Information_Selection.md)), in the joint-closure model with joint fraction `r`. | Free riders keep pace at `r = 0` (`free_rider_keeps_pace`); targeted harm wins locally iff `r·c < (1 − r)·h` (`targeted_harm_wins_iff`); *eventually* has no uniform bound (`no_uniform_horizon`); useful forgetting is not bad (P26, P28); a destroyer carried by creators loses share but does not die absolutely. `r` and the linear weight are model assumptions, and create/destroy are not derived from accessible-set transitions. The share limit is relative selection under fixed positive weights, not absolute persistence (`mass_vanishes_of_weight_lt_one`); extinction is an interpretation of pool exhaustion that needs the survival premise. | Proved in the model; social reading a conjecture; empirical gate proposed, not frozen. |
| **C41** | **Action is universal; localization is priced.** Every closure carries one quantum of action at every depth and temperature, for any physical length of a step; confining it within radius `r` costs energy at least `1/r` (Planck units), coherence forbids `r ≤ √2`, and Planck-localized structures fill at most a fraction `ρ/ρ_P` of space. | `closureAction_eq_one`, `action_does_not_fix_tick`, `localized_iff_energy`, `budget_forbids_localization`, `coherent_localization_floor`, `planck_structure_count_bounded`, `subplanck_density_excludes_full_occupation`, `expected_count_lt_one_iff`, `relative_census_temperature` ([`QLF_ActionLocalization`](lean/QLF_ActionLocalization.lean); [`Action_Quantum_Planck_Localization.md`](Action_Quantum_Planck_Localization.md), [#369](https://github.com/rhovision-org/quantum-logical-framework/issues/369)). | Rests on the readings `energy = 1/depth` and Compton localization, on additive energy accounting, and on a borrowed Boltzmann weight (an expected count, not absence). Coherent localization is shown satisfiable, not reachable by a ZFA history. That space lacks Planck-scale geometric structure is not proved. No empirical comparator. | Proved, given the readings; candidate. |
| **C42** | **Thought is an experiment within the universal quantum computation** (Jim, 2026-11-30). *A thought is a realized closure; its content is a query that may remain unresolved. It can change accessible continuations and be both an answer to an earlier query and a new query.* | The structural facets are proved: a thought's record closes whatever its content (`thought_closure_not_content_closure`); a closed thought leaves which continuations close unchanged (`closed_thought_invisible`); it changes them exactly when open (`thought_changes_continuations_iff_open`) ([`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean)). C31/D11 fix the consequences and the absence of observer potency. D13 in [`Conscious_Dynamics_QLF.md`](Conscious_Dynamics_QLF.md) §1d and [`Thought_As_Experiment.md`](Thought_As_Experiment.md) state the query/update reading. | The 11 proposed targets in `Thought_As_Experiment.md` §5 are a proof program, not all Lean results. Open: a truth/realization bridge, endogenous self-query, three-model joint consistency, recursive active-inference identification. Qualia remains the §6 hypothesis. | **Core facets proved; recursive-experiment synthesis open.** |
| **C43** | **Manifestation is closure within a perspective's capacity.** *A synthesis manifests within capacity `R` exactly when its shortest completion fits: `ManifestsWithin R h ↔ distance h ≤ R`; the least manifesting capacity is `distance h`.* | `manifestsWithin_iff_distance_le` and `manifestation_from_accessibility` ([`QLF_ManifestationAccess`](lean/QLF_ManifestationAccess.lean)); `manifestation_somewhere`, `manifestation_monotone`, `same_distance_same_manifestation_threshold`. The finite model is the accessible→manifest step of [`Entropy.md`](Entropy.md) §0a. | Perspective is a **capacity budget**, not a record map or Markov blanket; the physical realization of `R`, the record-indexed version and persistence/dominance are open. No new selector and no observer potency. | **Proved finite model; record-indexed bridge open.** |
| **C44** | **Coherent organization.** *When `N` contributions are phase-matched by a periodic constraint, their summed amplitude is `N` times the one-period overlap, with no added action* (Jim, 2026-12-09, quantum grating proposal). | `quasi_phase_matching`, `unmatched_stays_zero`, `alternating_matched_grows` ([`QLF_QuantumGrating`](lean/QLF_QuantumGrating.lean); [`Quantum_Grating.md`](Quantum_Grating.md)): the amplitude law in the formal model. | A rate comparison (Dicke's `N²` against `N`) is not established: no amplitude-to-rate map. Within the model a grating acts on a channel only through its variation across it (`grating_lifts_some_zero_iff`), by at most `K·ℓ·Σ\|A_i\|` given a variation bound `K` (`lipschitz_window_lift`); with the physical assumption of a smooth grating, `K ≤ 2π/λ`, the factor is about `10⁻⁴` for a lattice and `10⁻⁷` for an optical wave. Whole-period pairs are never lifted (`translation_protected_zero_survives`); a grating that injects no action opens no open channel (`balanced_grating_completes_only_closed`). Nuclear organization is not excluded in general. No empirical comparator. | Amplitude law proved; organization a reading; rate and nuclear application not established. |
| **C45** | **Memory loss leaves abstractions that feed fantasy and connect people** (Jim, 2026-12-19: "when we lose specific memories we retain an abstraction that feeds dreams/fantasies. Aging connects us at an abstract level when we have memory loss"). *Dreams and fantasies are completions of retained abstractions; age-related forgetting is a common coarsening, so it merges people onto shared abstractions.* | The structure is P31: forgetting only adds completions, a completion is indistinguishable from the memory by the abstraction, keeps what survived and varies only what was lost; a common forgetting merges and never separates ([`QLF_ForgettingMerge`](lean/QLF_ForgettingMerge.lean); [`Forgetting_Merges_Perspectives.md`](Forgetting_Merges_Perspectives.md)). Known data: confabulation in dementia and Korsakoff's syndrome (Kopelman 1987; Schnider 2003) agrees with `completion_indistinguishable`. | That aging forgets *in common* is the hypothesis; idiosyncratic forgetting separates (`idiosyncratic_forgetting_separates`). Merging is common ground, not communication (C13). The loss destroys information (`merge_cost`, C40). Tests run retrospectively ([`Forgetting_Merges_Perspectives.md`](Forgetting_Merges_Perspectives.md) §6a, [`QLF_CommonForgetting`](lean/QLF_CommonForgetting.lean)): gist kept, detail varied **holds** in healthy aging (Koutstaal & Schacter 1997; Piolino et al. 2002) and temporal-context confabulation (Schnider & Ptak 1999); **exceptions** in Alzheimer's disease, where gist degrades too (Budson et al. 2000), and in fantastic confabulation (`gist_violation_excluded`). Idiosyncratic forgetting still merges through chains (`common_coarsening_iff`, `chain_merges_without_common_step`); projection onto a shared gist is common (`shared_gist_merges`); whether gists are shared across people is open. Dreams carry fragments, not replays (Fosse et al. 2003): agreement only. | Structure proved (P31, `QLF_CommonForgetting`); gist clause restricted by retrospective agreement; aging and dream clauses conjecture. |
| **C46** | **Blind spots in minds and AI are self-reinforcing forced closures** (Jim, 2026-12-24: "wanting to believe things just because it makes other things easier in spite of having information to the contrary, blind spots actively reinforced?"). *A mind or a trained model that has lost the source of its own completions counts them as records, until contradiction costs more than it can pay.* | The structure is P32 ([`QLF_BlindSpot`](lean/QLF_BlindSpot.lean); [`Blind_Spots.md`](Blind_Spots.md) §7). Retrospective agreements: repeated suggestion creates confident false memories (Zaragoza & Mitchell 1996); repetition raises belief (Hassan & Barber 2021); models trained on their own output lose the tails (Shumailov et al. 2024), and keeping the real data avoids it (Gerstgrasser et al. 2024). | The truth effect flattens in rated truth; without a calibrated map to odds that does not decide whether the replay factor is constant, or whether its product is bounded (`fading_replay_bounded`). Most tested beliefs are not blind spots: corrections are generally accepted (Wood & Porter). Neither `K` nor `r` has been measured. Gate, run on three small language models: **failed in all three** ([`Conjecture_Tests.md`](Conjecture_Tests.md), L4). One contrary record overturned nearly every claim, labelled or not. Nothing here is special to a quantum brain. | Structure proved (P32); minds and AI conjecture, restricted by the exceptions; not supported in the language models tested. |
| **C47** | **A mind needs intelligence, cooperation and inquiry** (Jim, 2026-12-27: "key missing pieces are intelligence, cooperation, ?"; the third piece is proposed here). *Intelligence keeps the distinctions that predict and can be checked; cooperation resolves what no member can; inquiry asks where the answer is not settled.* | Each has a failure the others do not repair, proved in its own model: perfect prediction by a collapsed latent (`collapse_predicts`, P40); every proper coalition blind to parity (`parity_coalition_blind`); consensus with no observation the same in every world (`unobserved_consensus_world_free`); prediction error alone gives no reason to ask (`settled_question_least`, P41) ([`JEPA_QLF.md`](JEPA_QLF.md) §4). | That these three are all that is missing, and that they describe real minds or AI. Gate: a learner with each piece removed in turn, criterion fixed first. An inquiry that arises from the network's own closures is open. | Conjecture. |
| **C48** | **Big ideas are slow because of what they hold open** (Jim, 2026-12-27: "why big ideas are slow"). *In minds and societies the time to acceptance follows the depth an idea must hold open, not its length.* | The structure is P42 ([`QLF_BigIdeas`](lean/QLF_BigIdeas.lean); [`Big_Ideas.md`](Big_Ideas.md)). Retrospective context, not tests: novel papers are recognized late (Wang, Veugelers & Stephan 2017); delayed recognition is not exceptional (Ke et al. 2015); outsiders enter a field after a star dies (Azoulay et al. 2019). | An idea whose parts close along the way is not slow, however long (`closed_parts_within`). Gate: reorder at fixed length and content. In three small language models it **failed**, with the sign reversed ([`Conjecture_Tests.md`](Conjecture_Tests.md), L1). In 50 code reviewers the published result leans the predicted way and is not significant (Baum, Schneider & Bacchelli). Not run for societies. | Structure proved (P42); minds and societies conjecture, undetermined. Language models that can reread the whole text are an exception. |
| **C49** | **Rationalization closes wrong conclusions because the support is free and the route is forgotten** (Jim, 2026-12-27: "why rationalization closes wrong conclusions in people and llms and the fuzzy realm of the quantum"; it relates to memory and entropy). *In people and language models, a conclusion comes first and a support is made to fit it.* | The structure is P44 and P45 ([`QLF_Rationalization`](lean/QLF_Rationalization.lean); [`Rationalization.md`](Rationalization.md)). Retrospective agreements: reasons given for a choice never made (Johansson et al. 2005); explanations that omit the feature that drove the answer (Turpin et al. 2023); same answer argued for opposite questions (Arcuschin et al., arXiv:2503.08679). | A late reason can be true, and completion is also discovery. The last study reports rates down to 0.04 %, so the failure is not universal. No amplitudes are claimed for people or models. Gate, run on three small language models ([`Conjecture_Tests.md`](Conjecture_Tests.md)): records first **failed in all three** with the sign reversed (L2); showing the facts beside a wrong answer, in a constructed transcript, helped in one (L3). In people, a claimed memory of the route gave no protection from hindsight (P1, failed; 9 people in that group). | Structure proved (P44, P45); people and AI conjecture, not supported by the tests so far. |
| **C50** | **Organizations stay viable because these functions are present at every level** (Beer 1972, 1979, 1985; mapped at Jim's request, 2026-12-27: "Map. Prove."). *Autonomous operations, coordination, control with audit, anticipation, policy and an unfiltered alarm, repeated at each recursion level, are necessary and sufficient for viability.* | Each function repairs a failure that occurs without it in the model: P46–P50 ([`QLF_ViableSystem`](lean/QLF_ViableSystem.lean); [`Viable_System_QLF.md`](Viable_System_QLF.md)). | That the list is complete, that real organizations fail in these ways, and Beer's axioms of management and law of cohesion, which equate varieties. Gate, not run: in a running holon's signed log, compare reversals of shared settings before and after one writer is named, criterion frozen first. | Structure proved (P46–P50); organizations conjecture. |
| **C51** | **The closure network is the medium of fields** (Jim, 2026-12-29: "qlf already shows the nature of that aether"). *Every field and wave is a rendering of twist histories and their closures; the medium is Einstein's ether of 1920, with physical qualities and no state of motion, not Lorentz's, with a rest frame.* | The medium's clocks, delays, light speed on the walk and Minkowski signature are theorems, and an invariant medium has no velocity: P14, P51–P57 ([`Aether_QLF.md`](Aether_QLF.md)). | That fields are nothing but closures, and that nature has no universal lattice besides the pair frames of P55. Lorentz's aether and special relativity make the same predictions (`lorentz_aether_is_boost` for lengths and times), so observation does not establish the reading. Gate: derive a field, such as Maxwell's, as a function of closures; kill condition: two histories with the same closures and different fields. | Reading. |
| **C52** | **A mind's next step is weighted by the ways it can close** (from Jim, 2026-11-30: "There is never a choice. Active inference is foundational"). *Where routes to a goal differ only in number, each next step is taken in proportion to the routes it leaves open: policy precision one.* | The structure is P58–P60 ([`QLF_ActiveInference`](lean/QLF_ActiveInference.lean); [`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md) §10). The equations are fitted to people by Smith and colleagues (2020, 2022, 2023) with precision as a free value. | That minds do this. Fitted precisions are no test: their scale comes from fitted preferences and the count was not part of the tasks. Gate, proposed and not run: a task with equal-value routes and known counts; kill condition, a group 95 % interval for the fitted power that excludes 1. | Structure proved (P58–P60); minds conjecture. |

**The overarching candidate.** *The synthesis of reality resolves imbalance while keeping the
distinctions that can take part in higher closures, so organized complexity is unbounded.* This is a
conjecture that collects A01, P04, P05, P07, P11 and C07–C21. P11 makes the *unbounded* part a theorem
about counts. What is open is the part that would make it a principle: when the multiplicity,
persistence and resilience of organized structures increase.

---

## D. Domain-restricted physical principles

A physical principle is promoted the way [`Framing.md`](Framing.md) §2a sets out
([#359](https://github.com/rhovision-org/quantum-logical-framework/issues/359)): a substrate anchor
plus at least one empirical comparator, restricted to the domain the comparator covers, with its
exceptions catalogued as they are found. One agreement is enough (Jim, 2026-11-29). Two statuses,
with a note on the evidence:

- **Promoted.** Substrate anchor plus at least one agreement. The note says *retrospective* when the
  comparator was known before the theorem, *pre-registered* when it was fixed first. What is
  empirically supported is the row's **supported statement**, exactly what the comparison agrees
  with; the **Principle** column is the broader identification, reused elsewhere as a working
  hypothesis (*reused, untested* in each domain without its own comparator). Agreement is never
  transferred from the supported statement to the identification ([`Framing.md`](Framing.md) §2a,
  rule 3).
- **Awaiting comparator.** Substrate anchor, no comparator yet. Stated as a principle of the
  substrate; its physical domain is `unknown`.

A continuum limit is a rendering (A10) and is not a gate on any row. The claim ledger
([`claim_records/`](claim_records/README.md)) is tied to this table by the machine-readable crosswalk
[`data/principles_crosswalk.json`](data/principles_crosswalk.json): each record is named as the
comparator of a promoted row, the anchor of a row awaiting one, a formal anchor, an exception hunt,
or unmapped. The ledger's *empirical* tier (gates G3–G5) and *Promoted* here are different tiers and
sit side by side; [`scripts/check_principles_crosswalk.py`](scripts/check_principles_crosswalk.py)
fails in CI if a record or a row changes without the crosswalk. Migrating the records into this
schema is deferred. The IDs B01–B16 are kept, since
IDs are never reused; the earlier wording of each row as an open obligation is in the git history.

**Promoted already.** P21 (perspective locality): no factorizable model reaches the singlet's CHSH
value (`no_factorizable_model`, `chsh_factorizable_le`, [`QLF_PerspectiveLocality`](lean/QLF_PerspectiveLocality.lean);
`singlet_chsh`, [`QLF_JointClosure`](lean/QLF_JointClosure.lean)), and loophole-free Bell tests
could have found the factorizable bound respected and did not (Hensen et al. 2015; retrospective). Domain: two sites,
two settings each. Known exception: a naive census record signals (`record_signals`).

| ID | Principle (identification; a working hypothesis beyond the supported statement) | Substrate anchor (formal theorem) | Supported statement (exactly what the comparison agrees with) | Domain and known exceptions | Status |
|---|---|---|---|---|---|
| **B01** | Events create spacetime: space is synthesized by delay | P14 (`distance_eq_delay`), P15, `symbol_det` ([`QLF_LorentzSymbol`](lean/QLF_LorentzSymbol.lean)), `walk_group_velocity_le_one` ([`QLF_WalkDispersionBound`](lean/QLF_WalkDispersionBound.lean)) | No linear Planck-scale term in photon arrival-time dispersion, up to the energies LHAASO and Fermi-LAT measured, as the walk's quadratic leading correction requires ([`Planck_Dispersion_Prediction.md`](Planck_Dispersion_Prediction.md)). Not a measurement of delay-generated spacetime across the sub-Planck regime | Below the Planck energy. The step census has a preferred frame (`step_census_frame_dependent`); large-scale isotropy is Euclidean, not boost invariance (`boost_not_euclidean`) | Promoted for the supported statement (retrospective: the data were public before the prediction was registered) |
| **B02** | Everything is a clock; time is unresolved logical depth | C01 (`firstPassageAt_iff_maxExcursion`, [`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean)); [`QLF_LoopClosure`](lean/QLF_LoopClosure.lean) | None yet | Pass count is not event count (P16); balanced histories with a gauge twist never close (P15). Physical domain `unknown` | Awaiting comparator |
| **B03** | Gravity is balancing action | `bdCurvature_chain_zero`, `conformal_structure_is_the_order`; the continuum steps are the named axioms `benincasa_dowker_limit`, `order_metric_continuum_limit`. At linear order on the lattice, `einstein_from_clausius` derives `G_ab + Λ η_ab = 8πG T_ab` from the proved focusing identity given a cell Clausius law and conservation as premises, and `delay_poisson` gives a forward-stencil Poisson equation for `Φ = h_tt/2` (Newtonian limit open), no axioms ([`GR_From_Delay.md`](GR_From_Delay.md)) | Two numbers, each from a model that uses the continuum axioms: Mercury's anomalous perihelion advance, 42.99″/century; and the declared RAR formula with `a₀ = cH₀/2π` fitting 147 SPARC galaxies at 0.133 dex scatter ([`claim_records/sparc_rar.json`](claim_records/sparc_rar.json), [`Claim_Status.md`](Claim_Status.md)). Not a measurement that gravity is balancing action | Weak field and galactic equilibrium. The RAR interpolation is not derived. Otherwise `unknown` | Promoted for the supported statement (retrospective) |
| **B04** | Binding contracts space; unbound like orientation expands it | `like_poles_expand`, `opposite_poles_destroy`, `netSpace_allPairings` ([`QLF_MagneticOrientation`](lean/QLF_MagneticOrientation.lean)) | The sign of the force between two magnets facing across a gap: like poles move apart and unlike poles move together, the sign of `2 · m_A · m_B` when the space made between them is read as the gap (Gilbert, *De Magnete*, 1600). Sign agreement under that identification only: the motion is a mechanical interaction, not a measurement that space is made or destroyed, and not a distance law ([`Magnetism.md`](Magnetism.md) Part 3) | Two moments facing across a gap. Exceptions: the per-event displacement ledger predicts the reverse on average (`unit_symmetric_mean`, [`Spatial_Response_Derived.md`](Spatial_Response_Derived.md)); off-axis geometry not covered; the on-axis `1/R⁴` force law (`pairForce_inverse_fourth`, [`QLF_MagnetGradient`](lean/QLF_MagnetGradient.lean)) is a lattice model (even spread, scalar superposition, force defined as a second difference) | Promoted for the supported statement (retrospective) |
| **B05** | Light is local in null geometry | `symbol_det`, `walk_group_velocity_le_one` | As B01: no linear dispersion term in the measured photon band. Not a test of the kinetic reading | The kinetic reading of the symbol's zeros is assumed; the palindromic walk gives the opposite off-axis sign | Promoted for the supported statement (retrospective) |
| **B06** | Charge is emergent | `zfa_closure_is_neutral`, `chiralCharge_eq_gauge_counts` ([`QLF_ElectronClosure`](lean/QLF_ElectronClosure.lean)); [`QLF_Handedness`](lean/QLF_Handedness.lean) | None recorded | `unknown` | Awaiting comparator |
| **B07** | Mass is persistent internal recurrence | `force_scales_with_shift` ([`QLF_Inertia`](lean/QLF_Inertia.lean)) | None yet; the gates are Hughes–Drever and Gravity Probe B ([`Inertia.md`](Inertia.md)) | Continuum algebra, not a count; the rotational sector is open | Awaiting comparator |
| **B08** | Energy is informational activity | `log 2` per closure (`binary_kl_delta_uniform`, [`QLF_FreeEnergy`](lean/QLF_FreeEnergy.lean)) | The `ln 2` per erased bit (in units of kT) that Bérut et al. (2012) measured for a colloidal one-bit memory. Not a measurement that energy in general is informational activity | The substrate quantum is dimensionless; the joule scale is set by A13. Otherwise `unknown` | Promoted for the supported statement (retrospective) |
| **B09** | Probabilities come from ways of closing | `born_from_ways`, `assignment_unique` ([`QLF_BornFromWays`](lean/QLF_BornFromWays.lean)) | Measured outcome frequencies follow squared-amplitude weights, known in advance; the formal result is a characterization under stated `ProbAssignment` assumptions ([`claim_records/born_rule.json`](claim_records/born_rule.json)) | Finite Gaussian-integer registers. Closed histories cannot be normalized to one by fiat (P22) | Promoted for the supported statement (retrospective) |
| **B10** | Stationary action is the continuum rendering of ZFA | [`Lagrangian_Formulation.md`](Lagrangian_Formulation.md) | None yet | `unknown` | Awaiting comparator |
| **B11** | Holography follows from isolation | C14: `cutEntropy_le_area`, `local_area_law` ([`QLF_LocalAreaLaw`](lean/QLF_LocalAreaLaw.lean)) | None yet | Needs locality: non-local pairs break the area law (`nonlocal_pairs_break_area_law`); closure detects but cannot correct single errors | Awaiting comparator |
| **B12** | Relativity follows from perspective | Free Dirac-walk boost covariance ([`claim_records/relativity_boost.json`](claim_records/relativity_boost.json)) | None recorded | The step census has a preferred frame; the interacting theory is not covered ([`Relativity_Principle.md`](Relativity_Principle.md)) | Awaiting comparator |
| **B13** | Constants are closure invariants | α: `137 < α⁻¹ < 137.048`, leading 137 ([`QLF_AlphaBound`](lean/QLF_AlphaBound.lean)); `m_p/m_e = 6π⁵` structure | Two numbers: the leading 137 and the structural `α⁻¹ = 137.032` against CODATA (0.026 %), and `6π⁵` against the PDG `m_p/m_e` (0.002 %) ([`claim_records/alpha.json`](claim_records/alpha.json), [`Claim_Status.md`](Claim_Status.md)). Not a measurement that every constant is a closure invariant. Failable and pending: α does not drift | The α residual beyond `w = ½` is not derived; the frequency weighting that fits α fails on the proton ([`Carbon_Superconductivity.md`](Carbon_Superconductivity.md) §48) | Promoted for the supported statement (retrospective); the α drift null is pending and failable |
| **B14** | Thermodynamic entropy comes from closure statistics | `cutEntropy_eq_vonNeumann` ([`QLF_HolographicCompletion`](lean/QLF_HolographicCompletion.lean)), `chain_rule` (P26) | None yet | Deterministic records; ensembles not built. `unknown` | Awaiting comparator |
| **B15** | Frequency is multiplicity | C04 under the uniform measure | None yet | Fails for overlapping competitors (Penney); the uniform measure is a stated choice | Awaiting comparator |
| **B16** | Vacuum correlations set the α residual and neutrino phase evolution (AI review, 2026-11-27) | P24; [`QLF_NeutrinoOscillation`](lean/QLF_NeutrinoOscillation.lean) precession | None; the 0.36 meV ↔ 87 GHz match with [`VacuumEnergy.md`](VacuumEnergy.md) §4 is a coincidence until a coupling is derived | The post hoc weighting of [`Carbon_Superconductivity.md`](Carbon_Superconductivity.md) §47 failed on the proton (§48) | Awaiting comparator |

---

## E. Corrected formulations

Overgeneralizations found while building the registry. Each is a **catalogued domain exception**:
the principle stands inside the restricted domain on the right, and the left-hand wording is what
overstates it. None is a prohibition on stating the principle.

| Do not say | Say | Where |
|---|---|---|
| What happens in the most ways happens first. | First closure decides priority; multiplicity decides frequency under a stated measure. "Most ways ⇒ first" holds for competitors that share no history. | C04; [`MostWays_First.md`](MostWays_First.md); [`Philosophy.md`](Philosophy.md) §3a |
| Every law has an exception. | Every finite closure capacity has an exception at a greater capacity. | P12 |
| Diversity is advantageous. | Diversity permits novel compositions; advantage has to be shown, and registered tests are mixed. | C07, C08 |
| Frequency is multiplicity. | Multiplicity, recurrence rate and coherent amplitude are three quantities; frequency = multiplicity holds under the uniform measure, and the bridge to rate is B15. | C04, B09 |
| Closure preserves information. | Closure conserves the ledger and erases the route. | C06 |
| Every terminating computation *is* a ZFA string. | Every terminating NAND-delay graph has a ZFA encoding; the encoding is not yet shown faithful. | P10 |
| One construction proves the mechanism. | One construction proves possibility, not physical identification or uniqueness. | Section A rules |
| All ZFA events are null. | Null propagation and ZFA closure are distinct structures; their relation is B05. | B05 |
| Abstraction is a separate law of nature. | Abstraction is a theorem about any record that loses information; ZFA closure is one such record. | P26 |
| ZFA defeats entropy. | ZFA resolves imbalance. Whether it produces organization that resists entropy is C20/C21, both open. | C20, C21 |

---

## F. Where this came from, and what was checked

The registry was drafted from two AI reviews (2026-11-27) and checked against `main`. Changes from
those drafts, so the next revision does not reintroduce them:

- **Counts.** The reviews quoted "360 active modules" and a "375-anchor baseline". The footprint
  baseline in [`lean/axiom_footprints.expected.json`](lean/axiom_footprints.expected.json) now has 809
  anchors, and the module count lives only in [`lean/README.md`](lean/README.md).
- **Proved since the reviews.** C01–C03, C05 and the historical-memory candidate (C15) are proved in
  [`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean)
  ([#329](https://github.com/rhovision-org/quantum-logical-framework/pull/329)), which develops the
  first-passage work of #256 (closed into #259); the colour principle (P23) and the GL7 delay bound are
  proved in [#327](https://github.com/rhovision-org/quantum-logical-framework/pull/327).
- **Historical memory.** It is supported by the pruning clock
  ([`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean)), not by
  [`MostWays_First.md`](MostWays_First.md), which is about priority versus multiplicity.
- **Boost covariance.** The open interacting return is tracked in
  [`claim_records/relativity_boost.json`](claim_records/relativity_boost.json) and
  [`Relativity_Principle.md`](Relativity_Principle.md), not in issue #207 (the closure-amplitude
  programme).
- **Universality.** The anchor is real, but the encoding is ZFA by construction (P10).
- **Information preservation.** Restated (C06), since closure is many-to-one.
- **Reframed (2026-11-27).** Section A now rests on the one conjecture A01. A02–A09 are reclassified as derived
  results, readings, or the absence of an assumption, and the known-fact inputs A10–A13 are added
  ([`Framing.md`](Framing.md)).
- **Added.** P22 (transience) and P23 (colour), which neither draft listed, and the foundation A03
  (only logic is assumed), which is binding in this repository.

Related: [`Claim_Status.md`](Claim_Status.md) · [`Theory_Of_Everything.md`](Theory_Of_Everything.md) ·
[`ScientificApproach.md`](ScientificApproach.md) · [`Open_Problems.md`](Open_Problems.md) ·
[`Manifestation.md`](Manifestation.md) · [`FlowChart.md`](FlowChart.md)
