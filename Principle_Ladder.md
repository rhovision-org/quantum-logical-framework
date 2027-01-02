# The principle ladder: from equal and opposite action to intelligence

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

This page rebuilds QLF's principles from the bottom up, from the founding principle to the claim
that the universe is intelligence and on to consciousness, and maps where each proved principle and each proved exception
applies. It is a map over [`Principles.md`](Principles.md), which stays the registry: the IDs (A, P,
C, B) are that page's, and a status here is never stronger than the row there. The abstraction
principle (P26, new in [`QLF_Abstraction`](lean/QLF_Abstraction.lean)) is placed on the rung where
it is proved.

## How this page is kept

Every rung is a **taxonomy of principles and exceptions** (Jim, 2026-11-29, on the intelligence
rung: *"this is just an example of the taxonomy of principle and exceptions to be maintained
throughout the doc"*). A rung is a family; each row is one principle in it, with one schema:

| Column | What goes in it |
|---|---|
| **Principle** | The registry ID and a short name |
| **Stated on closures** | The principle as a statement about histories and closures |
| **What is proved** | The Lean theorems, or the exact computation, that establish it |
| **Domain and known exceptions** | Where it stops, as a theorem or counterexample; `unknown` when none has been found. An exception restricts the domain, it does not refute the principle |
| **Status** | Proved, exact computational, paper proof, conjecture, reading, or bookkeeping |

Four rules keep the taxonomy honest:

1. **One row per principle, every rung in the same schema.** A new principle joins a rung as a
   row; a new family becomes a rung.
2. **No row without its exception column.** If no exception has been found, the cell says
   `unknown`: the boundary is open, not absent. A physical row is promoted by its substrate theorem
   plus one agreement ([`Framing.md`](Framing.md) §2a). The agreement supports exactly what was
   compared, in the comparator's domain; elsewhere the principle is reused as a working hypothesis,
   *reused, untested*, until that domain has a comparator of its own. After that, progress is finding exceptions
   (P12), and each one restricts the domain
   ([#359](https://github.com/rhovision-org/quantum-logical-framework/issues/359)).
3. **Prove what we can; the verdict stays a judgement.** Rows are proved or not on their own. Whether
   a rung's breadth earns its name (*intelligent*, *physical*, *alive*) is a verdict relative to
   stated conditions ([`Framing.md`](Framing.md) §4), not a theorem.
4. **A status here never exceeds the registry.** A row changes here and in
   [`Principles.md`](Principles.md) in the same commit.

---

## 0. The founding principle

Jim (2026-11-29): *"our founding principle is equal and opposite logical octoid, zfa follows
equivalently on the bases that the universe is a quantum computer."* The word "octoid" does not
appear elsewhere in the repository. This page reads it as the **eight-twist frame**: four axes,
each with two opposite twists, `^ v`, `> <`, `/ \`, `+ −`, which as vectors are `±e_a` in `ℤ⁴`
([`Closure_Walk.md`](Closure_Walk.md)), the eight vertices of the four-dimensional cross-polytope.

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| A01 Equal and opposite on the octoid | On every axis, as much action one way as the other | It is count balance: `zfa_iff_handedness_balanced` ([`QLF_Handedness`](lean/QLF_Handedness.lean)) | The binary pos/neg ZFA of [`QLF_Axioms`](lean/QLF_Axioms.lean) is weaker: `>\` is unbalanced but its projection closes (`binary_projection_blind`, [`QLF_ColourClosure`](lean/QLF_ColourClosure.lean)). The principle belongs on the eight twists | The one well-supported conjecture |
| ZFA follows equivalently | Octoid balance ⟺ count balance ∧ Pauli closure | `octoid_balance_iff_zfa` ([`QLF_Abstraction`](lean/QLF_Abstraction.lean)), from `count_balanced_pauli_closed` ([`QLF_TwistAlphabet`](lean/QLF_TwistAlphabet.lean)) | Pauli closure alone is not ZFA: unbalanced histories fold to `±iI` (`unbalanced_can_be_imaginary`, [`QLF_BalancedPhaseReal`](lean/QLF_BalancedPhaseReal.lean)) | Proved, given the Pauli representation |
| Eight is forced | The frame has `\|Σ\| ∈ {2,4,8}` and only eight has non-commuting observables | `noncommuting_iff_eight` ([`QLF_AlphabetNecessity`](lean/QLF_AlphabetNecessity.lean)) | Six is impossible; the frame itself rests on A11 and A14 | Proved, given A11, A14 |
| The universe is a quantum computer | A twist is a signed Pauli matrix and a history is their product | The substrate is classically complete (`fredkin_complete`, [`QLF_QuantumComputer`](lean/QLF_QuantumComputer.lean)), quantum universal on presence strands (`native_universal`, [`QLF_NativeUniversality`](lean/QLF_NativeUniversality.lean)), and encodes any computable model's records with one decoder (`anthropic_equivalence`, [`QLF_AnthropicEquivalence`](lean/QLF_AnthropicEquivalence.lean)) | Universality is not equivalence: a universal computer runs incorrect models too (C27) | The thesis: A01 read as computation ([`Framing.md`](Framing.md) §3), not a second conjecture |

## 1. Signed distinctions

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| P01 Conjugate balance | Each twist has one conjugate; balance is one integer per axis | `toSignedAxis_conj`, `countBalanced` | Six twists are impossible | Definition plus proved constraint |
| P04 A priori orientation | Every finite history has a completion; what it must supply is fixed | `mirror_closes`, `completion_net_determined` | How it is supplied is not fixed (`completion_not_unique`) | Proved |
| P14 Distance equals delay | Shortest completion = ℓ¹ norm of the signed action | `distance_eq_delay` | Colour distance is at most one twist, so it is not this delay (`colour_distance_le_one`) | Proved; metric reading is B01 |

## 2. The closure algebra

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| P02 Pauli closure | Balanced histories fold to `±I` | `count_balanced_pauli_closed`, `balanced_phase_is_real` | Converse fails (`unbalanced_can_be_imaginary`); self-adjoint does not imply balance (`hermitian_not_implies_zfa`) | Proved |
| P05 Isolation is closure | A part is invisible to the balance exactly when closed | `isolated_iff_closed`, `closed_insertion_is_phase` | Not a derivation of laboratory decoherence | Proved |
| P06 Forced sharing | A joint closure with an unclosed part is shared | `forced_sharing` | `unknown` | Proved |
| P07 Composability | Closed histories compose | `countBalanced_append_iff`, `closedLoop_append` | Multiplicities do not factorize (the folding-rate prediction failed) | Proved |
| P18 First-return decomposition | Unique factorization into prime closures | `prime_prefix_unique`, `card_balanced_eq_sum_prime` | `unknown` | Proved |
| P23 Colour singlets | Every closure has zero `F₃²` colour | `closure_is_colour_singlet` | Converse fails (`colour_singlet_not_closure`); SU(3) identification conditional | Proved |
| P24 Organization carries phase | Same inventory, opposite fold | `same_inventory_opposite_phase` | "`−I` iff handed" holds at length 4 only | Proved |
| P33 Baryon number on the junction | The three-axis winding with gauge twists removed | `junction_insert_gauge`, `junctionBaryon_antiparticle` | The whole-word winding is not gauge-invariant (`windowed_not_gauge_invariant`) | Proved |
| P34 The signed census never cancels | At length `2m ≥ 2` the signed count has sign `(−1)^m` and size at least 8 | `signed_census_floor`, `signed_census_formula`, `signed_census_growth` | Total over all closures of a length only | Proved |
| P38 Mirror depth | A closed history and its mirror reach equally deep | `mirror_depth_eq`, `mirror_depth_gap_le` | Open histories differ by up to their distance from closure (`mirror_depth_gap_sharp`) | Proved |
| P39 Passive walls | A wall adds no way to close and no average signed return; closing the silent sites removes exactly what cancels | `waysIn_le_ways`, `signed_census_counts_quiet_closures`, `cavity_average_le_free` | A gain at one single site is not excluded by proof | Proved |

## 3. History selection

A01 says which histories become events. The wider implications of selection are tracked in issue
[#358](https://github.com/rhovision-org/quantum-logical-framework/issues/358) (Jim, 2026-11-29:
*"history selection may fit in but has other implications"*); this rung keeps the proved core.

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| A07 A closure is an event | Along a history the first closure is the event | First closures are prefix-free, mass `≤ 1` (`twist_kraft`) | Cylinder measure = probability is the bridge B09 | Proved (measure) |
| P13 Closure is irrevocable | Closed at `R` ⟹ closed at every larger `R` | `closedAtHorizon_mono` | `unknown` | Proved |
| P19 One closure decides | One closing context decides observational equivalence | `one_closure_decides`, `first_closure_decides` | Two bodies only; that phase is the only observable is open | Proved (two bodies) |
| P20 Selection without purpose | Same niches iff same net | `same_niches_iff_sameNet` | Not a biological mechanism | Proved |
| P22 Most possibility never closes | At least a quarter never closes | `polya_transience`, `at_least_quarter_never_closes` | A two-axis alphabet would be recurrent and select nothing of measure | Proved (bound); 80.7 % exact computational |
| C04 Priority is first closure | First closure decides priority; multiplicity decides frequency | `depth_one_not_modal` | Fails for overlapping competitors (Penney) | Priority proved; **Restricted** |
| C29 Selection as computation | Choosing words so an obligation closes | `selection_closes_iff`, `reachable_card_le` | No NP-hardness transfers (`subset_sum_embeds` is unary) | Proved |

## 4. Abstraction (P26)

*Every reduction of distinguishable information induces an abstraction, which keeps exactly the
relations invariant under the distinctions lost.* Elementary mathematics, proved in
[`QLF_Abstraction`](lean/QLF_Abstraction.lean) with no axioms; it reuses `Forgets` from
[`QLF_RecordForgetting`](lean/QLF_RecordForgetting.lean) and generalizes
`invariant_iff_class_function` from [`QLF_ClosureEquivalence`](lean/QLF_ClosureEquivalence.lean).

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| P26a The abstraction is the image | `H/∼_D ≃ im D` for any record `D` | `abstractionEquivRange`, `loss_leaves_abstraction`, `nontrivial_class_iff_forgets` | An injective record forgets nothing (`abstract_injective_iff`) | Proved, elementary |
| P26b Only invariants survive | A property descends iff it is invariant under what is lost | `invariant_descends_iff`, `descended_unique` | Colour does not descend to the binary projection (`binary_abstraction_forgets_colour`); baryon winding does not descend to closure classes (`baryonNumber_not_class_function`) | Proved |
| P26c Hierarchy | Further loss only coarsens | `abstraction_refines`, `coarsen_surjective`, `coarsen_injective_iff` | A later record cannot recover what an earlier one lost (`later_forgets_of_earlier`); only an independent record can (`recovers_iff_independent`) | Proved |
| P26d Chain rule | `H(X) = H(D X) + H(X \| D X)` for any measure | `chain_rule`, `abstraction_entropy_le` | Deterministic records only | Proved (generalizes `record_partition`, C30) |
| P26e Closure is an abstraction | The closed histories are one class of the ZFA filter | `closed_iff_vacuum_class`, `closure_forgets_route`, `closure_not_injective` | The route is lost: `[+,−]` and `[−,+]` both close | Proved, derived from A01 |
| P26f The ledger survives closure | The net count descends to the closure abstraction (C06) | `ledger_survives_closure`, `closureSetoid_is_abstraction` | On balanced histories a function of the fold carries one bit (`class_function_factors`) | Proved |
| Synthesis produces diversity | First line of Jim's summary | P11 (`closures_exponential`), C07 (`complementary_composition_creates_novel_closure`) | The most diverse completions cancel once phases count (`diverse_completions_cancel`) | Partial |
| Abstraction enables higher synthesis | Third line of Jim's summary | None | No closure on a quotient is yet shown that the histories cannot make; a faithful abstraction cannot make one, so the gain may be search cost instead (plan item 9) | Conjecture |
| Abstraction in other domains | Holography, relativity, thermodynamics, mind, AI, emergence | Bounded word-level event quotient audited in [#354](https://github.com/rhovision-org/quantum-logical-framework/pull/354) (open) | Phase, length and ledger quotients fail there | Reading until each record is derived |
| P30 Common manifestation | Observables keeping the same distinctions are one abstraction; derived from one substrate quantity, they are its manifestations | `same_distinctions_iff_equivalent_abstractions`, `common_manifestation_unique`, `independent_derivation_common_substrate` ([`QLF_CommonManifestation`](lean/QLF_CommonManifestation.lean), [`Common_Manifestation.md`](Common_Manifestation.md)) | The modeled static field `−ΔΦ` keeps the distinctions of differential potential (`gravity_iff_differential_delay`); a uniform potential is invisible to it (`uniform_delay_no_gravity`); a perturbation with curvature and no clock delay (`curvature_without_delay`). Identifying `Φ` with closure delay is open | Proved for the modeled observable; static, linear order |
| P31 Forgetting merges perspectives | A common forgetting merges perspectives whose memories it cannot tell apart; the completions of what is kept only grow | `forgetting_never_separates`, `kinds_lt_iff_merge`, `kin_grows`, `completions_grow`, `completion_keeps_invariants`, `fantasy_varies_iff_not_descends`; ZFA closure merges `[+,−]` and `[−,+]` (`routes_merge_at_closure`) ([`QLF_ForgettingMerge`](lean/QLF_ForgettingMerge.lean), [`Forgetting_Merges_Perspectives.md`](Forgetting_Merges_Perspectives.md)) | Idiosyncratic forgetting separates (`idiosyncratic_forgetting_separates`); a merge costs the conditional entropy (`merge_cost`); shared abstraction is common ground, not a joint closure (C13) | Proved; extends P26 |
| P27 Requisite variety | A response absorbs a disturbance iff their ledgers cancel; only ledger variety absorbs ledger variety | `ashby_law`, `ashby_on_closures`, `requisite_variety_from_balance`, `requisite_variety_tight` ([`QLF_RequisiteVariety`](lean/QLF_RequisiteVariety.lean)) | Disturbances with one ledger take one response (`one_response_absorbs_two_disturbances`); composition supplies variety at a cost in length (`response_length_ge`); phase goals not treated; unrestricted words, so C17's successor rule is not enforced (`^v` closes here but violates it) | Proved |
| P28 Sufficient abstraction | A record keeps all predictive information about `O` iff `O` descends through it; the ledger is the minimal sufficient record for closure | `abstraction_preserves_predictive_information_iff`, `ledger_sufficient_for_closure`, `ledger_minimal_sufficient` | Minimality needs full support (otherwise refinement only on positive-mass histories); relevance is relative to `O`; deterministic records only (no stochastic bottleneck) | Proved |

## 4a. Information

Information theory read on closures. Shannon takes the source, the channel and the measure as given;
here the channel is derived, and the measure is the open gap. Write-up:
[`Information_Physics.md`](Information_Physics.md) §0b; module [`QLF_InformationPhysics`](lean/QLF_InformationPhysics.lean).

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| P58 The closure channel | A future registers a history's ledger and fold, nothing else: the ledger's entropy plus at most one bit | `response_eq_iff`, `channel_le_ledger_add_bit` | One strand, appended continuations, no noise; finite or interleaved listeners can register depth and order (C15) | Proved |
| P58 One bit after closure | The capacity of a closed strand is exactly `log 2`, for one closure or many in series | `closed_channel_capacity`, `series_still_one_bit` | An open twist passes three bits (`open_twist_three_bits`); the two-twist closures pass none (`two_twist_closures_carry_nothing`) | Proved |
| P58 Loss is the count of ways | Of `N` equally likely closed ways at least `log N − log 2` is forgotten | `closure_forgets_ways`, `lossless_iff` | The cost is in nats; Landauer's joules need a temperature and a protocol ([`Entropy.md`](Entropy.md) §4) | Proved; thermodynamic bridge open |
| Every bit is an entanglement | Every closure is made of conjugate pairs; order carries a bit only through non-commuting twists | `closure_is_pairs`, `order_bit_needs_noncommuting` | Only spatial pairs fail to factor (`stronglyEntangled_iff_spatial`), and gauge twists alone can carry a bit (`gauge_bit`) | Reading, restricted |
| Census weight is probability | A signed census measure gives the quantum probabilities | `probT_eq_mu` ([`QLF_SubstrateMeasure`](lean/QLF_SubstrateMeasure.lean)) | Free pairs with spatial settings only, with named inputs ([`Substrate_Measure.md`](Substrate_Measure.md) §1.5); counting alone does not fix the information (`information_needs_measure`) | Proved on free pairs; otherwise open (B09) |
| C52 Information theory is information physics | Source, channel and loss are histories, closure and the count of ways | P58, P26, P31 | The measure beyond free pairs, noise, and nats to joules | Conjecture supported by P58 |

## 5. Capacity and time

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| P12 Law of Exceptions | Every finite capacity has an exception at a larger one | `law_of_exceptions` | "Every law has an exception" as a set statement is a tautology | Proved |
| P15 Depth is latency | Passes to closure = maximum excursion | `closureDepth_eq_maxExcursion`, `firstPassageAt_iff_maxExcursion` | Needs balance and no gauge twist (`no_first_passage_gauge`) | Proved |
| P16 / C03 Time is not event count | Same inventory, different latency | `same_census_different_latency`, `latency_spectrum_exact` | Pass count is not proper time | Proved |
| P17 Listening | A horizon `R` hears exactly excursion `≤ R` | `closedAtHorizon_iff_maxExcursion_le` | `unknown` | Proved |
| P37 Discrete constants cannot drift | A continuous history through discrete values is constant | `countable_valued_cannot_drift`, `alpha_cannot_drift` | Jumps are not excluded; that the measured `α` is discrete-valued is not derived | Proved |
| P25 Dependency clock | Depth belongs to dependencies, not serialization | `rc0_record_does_not_determine_clock`, `dependency_increases_capacity` | General partial order not formalized | Proved in stated cases |
| C15 History carries memory | Latency does not descend to the inventory (P26b again) | `census_cannot_determine_first_passage` | Readings for memory or consciousness are conjecture | Proved (projection) |

## 6. Perspective and shared reality

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| P21 Perspective locality | Remote local operations do not change local statistics | `no_signalling`, `chsh_factorizable_le` | A naive census record does signal (`record_signals`) | Proved (two bodies) |
| P35 Tensor composition | Independent bodies' joint fold factors through `M ⊗ M` uniquely | `composite_is_tensor`, `n_composite_is_tensor` | A shared closure is not independent (`shared_closure_not_independent`) | Proved; separate algebras assumed |
| P36 One-sided uncertainty | A second boundary sharpens what one preparation leaves open | `two_sided_product_lt`, `closure_sharpens_count` | Two noisy boundaries can stay above the bound (`two_sided_can_exceed_bound`) | Proved; the two-boundary rule is an input |
| P51 The step frame fades with scale | One step census singles out its own twist axes; the lattice's axes disappear in the large and the free walk's shell is boost-covariant up to a residual of order `S²` | `step_census_frame_dependent`, `anisotropy_vanishes`, `diracWalk_boost_covariant` ([`Aether_QLF.md`](Aether_QLF.md)) | Boosts to the lattice scale; Euclidean isotropy is not boost invariance (`boost_not_euclidean`); interactions open | Proved for free propagation in the large |
| P52 No state of motion | A medium the same for every inertial observer has no velocity | `no_invariant_rest_frame`, `one_boost_fixes_metric` ([`QLF_Aether`](lean/QLF_Aether.lean)) | A non-invariant medium can have a rest frame (P51) | Proved, classical |
| P53 Exact joint closure under boosts | Whole-number histories in two frames can cancel on time or along the motion iff the scale `γ + u` is rational | `own_frame_closure_iff_rational`, `three_ticks_close`, `scales_multiply` | Actions across the motion always can; an obstruction for exact coordinates only | Proved in the model |
| P54 Equal delays contract a rod | Arms with equal light delay contract by `√(1−v²)` | `michelson_null_iff_contraction`, `lorentz_aether_is_boost` | `unknown`; that bodies hold their lengths by light delay is open | Proved, classical |
| P55 Zero free action picks the frame | Two bodies have exactly one frame where their spatial actions are equal and opposite | `zfa_picks_frame`, `pair_frame_covariant`, `exchange_purely_spatial`, `pairs_need_different_frames` ([`QLF_Aether`](lean/QLF_Aether.lean)) | Parallel light has none (`null_total_no_frame`); full cancellation picks none (`full_closure_every_frame`); whole-number coordinates may not go over (`pair_frame_can_block`) | Proved, classical; energy–momentum reading is a bridge |
| P56 The whole number is the count of twists | Counted step by step, a history keeps its count and closure in every frame; a light path has zero interval | `transport_closes_iff`, `transport_loop`, `light_path_zero_every_frame`, `light_step_each_way` ([`QLF_Aether`](lean/QLF_Aether.lean)) | One light step alone changes a mass (`one_light_step_not_elastic`); not yet joined to the lattice census | Proved, classical; the transport is a relabelling |
| P57 A finite band gives every pair a light-cone horizon | Past scale `N` a pair has no direct light exchange along its line of motion; for `N > 1` finitely many hops in scale bridge it | `exchange_iff_within_horizon`, `edge_single_step`, `horizon_not_transitive`, `hops_iff`, `relays_bridge` ([`QLF_Aether`](lean/QLF_Aether.lean)) | No horizon without a floor and a ceiling; some off-axis light is unshifted (`off_axis_no_shift`); the common band and available relays are premises | Proved in the stated model |
| C51 The closure network is the medium | Fields render histories; the medium is Einstein's ether, not Lorentz's | P51–P57 | Not separated from special relativity by any observation | Reading |
| C11 Interaction is shared closure | Shared events are not reconstructible from the bodies' words | `shared_event_not_from_bodies`, `bind_iff_opposite` | "First" not formalized | Partial |
| C13 Shared reality is overlap | What two perspectives share is their overlap | `shared_iff_overlap`, `relay_phase_transfer` | Global ZFA does not follow from pairs (`global_zfa_not_from_pair`) | Partial |
| C23 Recursive perspectival existence | Three spatial axes plus one relational | `frame_contains_I`, `two_spatial_axes_force_three` | Shared closure does not need the fourth axis (`vector_pair_shared`); participation is not tree-shaped (`tree_edges_insufficient`) | Clause 1 proved; clause 2 conjecture |

## 7. Computation

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| P10 Encoding | Every terminating NAND-delay graph has a ZFA encoding | `qlf_universality`, `encode_is_zfa` | The encoding is ZFA for any edge list | Proved, **bookkeeping** |
| Classical execution | Substrate gates evaluate every Boolean function | `fredkin_complete`, `substrate_computes` | Reversible core is free; the bill is the garbage kept | Proved |
| C26 Native quantum universality | Native circuits approximate every unitary up to a scalar | `native_universal` | No approximation rate | Proved (on rays) |
| C27 Anthropic equivalence | Any computable model's records have an encoding | `anthropic_equivalence`, `encodeModel_canFail_iff` | `N`-body observational equivalence open | Proved for records |
| C28 Five verdicts | A model is necessary, possible, impossible, equivalent or undetermined | Interface in [`QLF_ModelTesting`](lean/QLF_ModelTesting.lean) | An encoding that cannot fail tests nothing (`vacuous_of_cannot_fail`) | Method; interface proved |

## 8. Cooperation

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| Every closure is cooperative | Every nonempty closure holds two complementary contributions | `closure_is_cooperative` ([`QLF_CulturalExistence`](lean/QLF_CulturalExistence.lean)) | Complementary sides, not distinct *origins* (issue #283) | Proved |
| CC2/CC6 Irreducible synthesis | A coalition resolves parity iff it is everyone | `parity_resolves_iff` ([`QLF_CooperativeClosure`](lean/QLF_CooperativeClosure.lean)) | Echo chamber blind (`echo_chamber_blind`); a missing variable blinds all | Proved |
| CC0 Consensus | Consensus needs an observation source | `consensus_fallacy`, `observed_consensus_sound` | Without observation it is world-independent | Proved, bookkeeping |
| CC4/CC7 Need and offer | Exact one-for-one balance; first closure is schedule-dependent | [`QLF_CooperativeBridge`](lean/QLF_CooperativeBridge.lean) | Order-sensitive fulfilment open | Proved |
| CC5 Free action and free energy | Magnitudes match Friston's free energy | [`QLF_CooperativeLimits`](lean/QLF_CooperativeLimits.lean) | No identity (`no_constant_identity`) | Proved (limit) |
| C18 Active inference | Nash equilibrium is closure | `nash_iff_closure` | Matching pennies has no free-action functional | Partial |
| C44 Coherent organization | Contributions phase-matched by a periodic constraint add in amplitude, `N` times the one-period overlap, with no added action | `quasi_phase_matching`, `unmatched_stays_zero` ([`QLF_QuantumGrating`](lean/QLF_QuantumGrating.lean); [`Quantum_Grating.md`](Quantum_Grating.md)) | Acts on a channel only through its variation across it, at most `K·ℓ·Σ\|A_i\|` given a variation bound `K` (`lipschitz_window_lift`); for a smooth grating (assumed) the factor is `2πℓ/λ`; whole-period pairs never lifted (`translation_protected_zero_survives`); a non-injecting grating opens no open channel (`balanced_grating_completes_only_closed`). Rate scaling not established | Amplitude law proved; organization reading |

## 8a. Social principles

Jim (2026-11-30): *"the aim is humanity acting with collective intelligence rather than collective
stupidity."* The social rung is built on rungs 4, 8 and 9 and adds no law. Each row is a theorem in a
stated model whose social reading is a conjecture until a society is encoded and compared. Write-up:
[`Social_Principles.md`](Social_Principles.md); module [`QLF_SocialPrinciples`](lean/QLF_SocialPrinciples.lean).

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| C34 Diversity is necessary for collective regulation | Pooled responses must cover the disturbance ledgers | `requisite_variety_cooperation`, `clones_add_no_variety`, `diversity_regulates_what_no_member_can` | Variety counts ledgers, not members; necessary, not sufficient | Proved in the model |
| C35 Subsidiarity | Every capable coalition contains a minimal capable one | `minimal_capable_coalition` | Parity needs everyone (`irreducible_obligation_needs_everyone`); minimal coalitions not unique; minimal is not cheapest | Proved (existence) |
| C36 Forgiveness | Releasing remembered constraints never shrinks the options | `constraint_release_expands_cooperation`, `forgiveness_enables_new_option` | Releases admit exactly what the released constraints excluded (`released_options_were_excluded`), exploitation included (`unsafe_forgetting_admits`) | Proved, elementary |
| C37 Replication adds no information | `H(Y \| R, f R) = H(Y \| R)` | `replication_adds_no_information` | One independent record can resolve what repetition cannot (`independent_evidence_can_resolve`); social entropy beyond Shannon undefined | Proved |
| C38 Synthesis beyond fixed alternatives | No single contribution closes a ledger of norm ≥ 2; a composition does | `synthesis_exceeds_fixed_alternatives` | Reframes Arrow's aggregation problem, does not contradict it; synthesis not guaranteed | Proved |
| C39 Voluntary collective intelligence | Free, independent minds voluntarily synthesizing; never enforced uniformity | `anchored_ideation_adds_no_information`, `forks_preserve_dissent`, `coercion_admits_only_objected_options`, `scoped_delegation_dominates`, `revocable_delegation_never_worse_than_self` | Blindness is not independence; overriding a safeguard admits harm; exit is a norm, not a theorem | Parts proved; charter a commitment |
| C40 What creates information for others prevails | Opening accessible closures for others outpersists removing them; net destruction exhausts the pool | `creators_outpersist_iff`, `stronger_share_tendsto_one`, `net_destruction_extinct`, `joint_closure_defeats_targeted_harm` ([`QLF_InformationSelection`](lean/QLF_InformationSelection.lean)) | Free riders at `r = 0`; targeted harm wins iff `r·c < (1 − r)·h`; no uniform horizon; share limit is relative, not survival (`mass_vanishes_of_weight_lt_one`); extinction needs the survival premise; information is accessible closures, so useful forgetting is not bad | Proved in the model (fixed positive weights) |
| P46, P47 Autonomy and coordination | Units that close their own ledgers need as many responses as the sum of their varieties, a centre as many joint responses as the product; a shared imbalance closes with one full correction | `autonomy_gap`, `single_corrector_iff`, `metasystem_absorbs_residual` ([`QLF_ViableSystem`](lean/QLF_ViableSystem.lean), [`Viable_System_QLF.md`](Viable_System_QLF.md)) | A count of responses, not of storage or computation; a centre closing only the total can need less; shares that add up also close | Proved in the model |
| P48 Audit and alarm | Totals, partial audits of reports that sum to zero, and positive thresholds do not certify closure | `audit_certifies_iff`, `threshold_sound_iff_zero`, `whole_closed_every_unit_open` | A partial audit can still refute; worst case, not probability | Proved, elementary |
| P49, P50 Anticipation, policy, recursion | For a disturbance whose ledger is known or correctly forecast, preparation replaces time; differing demands need a choice; every whole closes iff every level balances itself | `anticipation_iff`, `policy_needed`, `every_whole_closes_iff_every_level`, `exchange_part_iff` | No one preparation covers unknown disturbances with different ledgers; who chooses is not derived; the outermost whole can close over an open part | Proved, elementary; Beer's viability claim is C50 |
| A society grows more intelligent by synthesizing its differences | C34 and C38 together | Clones add no variety; composition closes what selection cannot | Not yet compared with any society | Conjecture supported by theorems |

## 9. Intelligence: a taxonomy of facets

Jim (2026-11-29): *"intelligence can be many things, each adding the breadth of intelligence.
perfect memory, abstraction, problem solving, pattern recognition etc. we prove what we can, the
verdict will always be subjective."* Each facet is proved or not on its own; breadth is how many a
system has; whether a breadth deserves the word *intelligent* is the judgement of rule 3.

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| Memory | A record that persists and is not undone | `closedAtHorizon_mono` (P13); ledger conserved (P08); C15 | Closure forgets the route (`closure_forgets_route`) and later records cannot recover it (`later_forgets_of_earlier`): perfect memory is of the ledger only | Proved, with that limit |
| Abstraction | Keeping what is invariant under the distinctions lost | P26 (`invariant_descends_iff`, `chain_rule`, `ledger_survives_closure`) | Colour does not survive the binary projection | Proved |
| Pattern recognition | One output for every history in a class | Exactly the invariants are recognizable (`invariant_descends_iff`) | On balanced histories a function of the fold carries one bit (`fold_eq_classBit`) | Proved |
| Problem solving | Supplying a closure for an open obligation | `closing_cost_exact`, `selection_closes_iff`, `fredkin_complete` | Blind search needs exponentially many trials (`closure_search_lower_bound`) | Proved for the stated class |
| Learning | Updating a belief from one observation | `mre_update_unique`, `eig_le_log_two` ([`QLF_MrEUpdate`](lean/QLF_MrEUpdate.lean)) | The pointwise bound is false (`pointwise_bound_false`) | Proved |
| Consistency | Keeping a model that does not contradict its records | `consistent_extend_iff` ([`QLF_AnalogicalListener`](lean/QLF_AnalogicalListener.lean)) | Consistent is not extendable (`consistent_not_extendable`) | Proved |
| Strategy | Choosing against other perspectives | `nash_iff_closure`, `welfare_game_potential` | Matching pennies | Proved for potential games |
| Cooperation | Closing what no part closes alone | `closure_is_cooperative`, `parity_resolves_iff` | Echo chamber; consensus without observation | Proved |
| Creativity | Composing a closure neither part makes alone | `complementary_composition_creates_novel_closure` (C07) | The most diverse completions cancel (`diverse_completions_cancel`) | Proved (witnesses) |
| Self-knowledge | A model that tracks the system's own closure-relevant behavior | Toy forms (`conservative_return`); for deterministic systems a faithful self-model is an abstraction of the dynamics and refines listener equivalence (`abstract_dynamics_iff`, `faithful_model_refines_listener`, rung 11) | The model is supplied, not derived from the system's own closures | Partial (C22) |
| Inference | A history specifies what its completion must supply; learning compatibility revises a prior | `closure_infers_complement`; `closure_conditioning_minimizes_kl` (unique minimum-relative-entropy revision, for a normalized prior positive on the compatible set, with `p(C) > 0`), `closure_information_gain`, `inference_composes` ([`QLF_ClosureInference`](lean/QLF_ClosureInference.lean)) | The route is not fixed (`completion_not_unique`); certainty gives no information; the prior is an input, and whether the dynamics realize the conditioning, phases included, is open (#318). `QLF_FreeEnergy` proves the binary identity only; this is not variational free energy | Proved (finite) |
| P32 Blind spots (inference that fails) | A belief that makes other closures easier, replayed as if it were a record, prices out its own contradiction | `ease_iff_reinforces`, `replays_mass`, `ease_makes_blind_spot`, `blind_spot_refuses`, `blind_spot_permanent` ([`QLF_BlindSpot`](lean/QLF_BlindSpot.lean), [`Blind_Spots.md`](Blind_Spots.md)) | Marked replay is neutral (`marked_replay_neutral`); weak steady evidence erodes (`erosion_tendsto_zero`); replay with a bounded total factor stays short of certainty (`fading_replay_bounded`); a belief with parts can be dismantled in steps (`dismantled_in_steps`); a different perspective helps at a cost of `log n` (`pooled_cost_le`), a clone does not (`clones_share_blind_spot`). The budget and the update that counts replays as independent are assumed; the factor is finite only with positive mass on both sides (`perfect_fit_certain` otherwise) | Proved in the model |
| Agency | Changing the multiplicity of accessible closures | `organization_changes_closure_multiplicity`, `context_reverses_advantage`, `adaptive_closure_advantage`, `fixed_operation_suboptimal` ([`QLF_Agency`](lean/QLF_Agency.lean)) | A count of completions, not a probability and not phase-sensitive. Holds under the runtime successor rule (no twist followed by its conjugate); without it both orders have three completions (`unrestricted_no_advantage`). The policy is external; an endogenous controller is open | Partial (C17) |
| Querying | An experiment is a query; an answer closes it | `query_answer_iff_closure`, `query_answers_form_abstraction`, `query_refinement_distinguishes_models`, `query_composition` ([`QLF_ClosureInference`](lean/QLF_ClosureInference.lean) §5) | A query fixes the class of its answers, never the route; composition runs one way (a combined history can close without each pair closing) and preserves neither the successor rule nor phases; there is one closure network, so the experiment is already part of it; open are a faithful encoding of a given apparatus and a query arising from the network's own closures rather than the modeller; *science is the universe querying itself* is a reading | Proved (structure) |
| P29 Limits of inquiry | Closure queries see exactly the ledger; depth `k` separates at most `2^k` models | `closure_queries_see_exactly_ledger`, `Inquiry.inquiry_bound`, `Inquiry.identification_needs_depth` ([`QLF_RequisiteVariety`](lean/QLF_RequisiteVariety.lean)) | Phase-sensitive tests see more (`phase_is_needed`); models equal on every admissible query stay undetermined | Proved |
| P40 Predictive latent | What can be predicted about a hidden part and used to check it is its ledger | `latent_predictable_iff`, `gate_iff_refines_ledger`, `predictable_and_checkable_iff_ledger` ([`QLF_LatentPrediction`](lean/QLF_LatentPrediction.lean), [`JEPA_QLF.md`](JEPA_QLF.md)) | A collapsed latent predicts perfectly and checks nothing; the phase is not predictable; exact case, not training | Proved, elementary |
| P41 Inquiry | A question is worth the entropy of its answer | `inquiryValue_eq`, `inquiryValue_zero_iff`, `settled_question_least`, `inquiry_needs_cooperation` ([`QLF_LatentPrediction`](lean/QLF_LatentPrediction.lean)) | Minimizing prediction error alone gives no reason to ask; the prior is an input; which question a network raises by itself is open | Proved, elementary |
| Coincidence of listeners | Listeners reading one history in different frames get one verdict | `observers_agree`, `truth_from_two_perspectives_in_two_ways` ([`QLF_MultiObserver`](lean/QLF_MultiObserver.lean)) | One given history and the discrete frame group only; the count verdict already entails the Pauli one, so the two ways are consistent, not independent evidence. A group of listeners can all miss a closure deeper than its capacity (`group_of_listeners_misses`), and agreement with no observation is the same in every world (`unobserved_consensus_world_free`) | Proved, with those limits |
| P42 Slow big ideas | Almost every way of closing a long idea is too deep for a fixed listener | `bounded_share_tendsto_zero`, `held_open_adds` ([`QLF_BigIdeas`](lean/QLF_BigIdeas.lean), [`Big_Ideas.md`](Big_Ideas.md)) | Parts that close along the way remove the delay (`closed_parts_max`, `long_and_quick`); a share of ways is not a time; the depth effect failed in three language models ([`Conjecture_Tests.md`](Conjecture_Tests.md)) | Proved; minds are C48 |
| P43 Dialectic | An open thesis closes only with its exact opposite, and one always exists | `dialectic`, `antithesis_exists` ([`QLF_BigIdeas`](lean/QLF_BigIdeas.lean)) | A contrary that is not the exact opposite leaves the pair open; an opposite supplied to order proves nothing (P44) | Proved, elementary |
| P44, P45 Rationalization (inference that fails) | Free support closes any conclusion, and the forgotten route leaves room for any story | `free_support_says_nothing`, `fixed_records_decide`, `forgotten_zero_iff`, `closed_idea_forgets`, `no_story_for_all_six` ([`QLF_Rationalization`](lean/QLF_Rationalization.lean), [`Rationalization.md`](Rationalization.md)) | Completion is also discovery; a late reason can be true; fixed records can be false; writing facts first did not protect three language models ([`Conjecture_Tests.md`](Conjecture_Tests.md)) | Proved, elementary; people and AI are C49 |
| Abstract agency | Acting optimally from an abstraction of the context | `abstract_optimal_iff_common_optimizer`, `agency_preserved_by_abstraction`: perfect memory is not needed when the response descends | Forgetting an action-relevant distinction loses agency (`forgetting_context_loses_agency`) | Proved, elementary |
| Repertoire | More operations never lower the best multiplicity | `operation_repertoire_monotone` | Elementary; strict only when a new operation beats the old best | Proved, elementary |
| C16 The umbrella | The facets are kinds of one operation, closure synthesis | Each facet row stands without it | The unification is unproved | Conjecture |

## 10. The universe is intelligence

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| Every closure is cooperative, quantum and an abstraction | Rungs 2, 4, 8 | `closure_is_cooperative`, `count_balanced_pauli_closed`, `closed_iff_vacuum_class` | Complementary sides need not be distinct origins | Proved |
| The universe has the proved facets | The facets of rung 9 marked proved hold of the substrate | As in rung 9 | As in rung 9 | Proved, facet by facet |
| The universe is a collective intelligence | From the thesis (rung 0) and C16 | Conditional on both | C16 is unproved | Conjecture |
| Every closure performs elementary inference | A history fixes what closes it, and closure verifies it | `closure_infers_complement`, `closure_conditioning_minimizes_kl` | Calling this *intelligence* is a reading, not a theorem (rule 3); the route stays open | Proved structure; reading |
| Authorship is indistinguishable | No closure observable separates accounts of who authored a closure | `attribution_indistinguishable` | Definitional; neither proves nor excludes a God | Equivalent relative to closures |

[`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) §9 is restated to this status: facets proved one
by one, matching constants as promoted statements about those quantities only, and the whole as a
reading.

## 11. Consciousness: a taxonomy of facets

Jim (2026-11-30), from a ChatGPT proposal he posted: consciousness is not the origin of
intelligence. With elementary inference in every closure (rung 10), consciousness is investigated
as a **recursive organization of intelligence into a perspective**: one that integrates, models
itself, and interrogates its own activity. Thoughts are things: a thought is a closure in the one
closure network, and its content can be an open question to it. As with intelligence, the facets
are proved or not one at a time, they accumulate without a fixed order, and whether a breadth of
them deserves the word *conscious* is the judgement of rule 3. Phenomenal consciousness and qualia
stay the hypothesis of [`Consciousness.md`](Consciousness.md) §6. The new theorems are in
[`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean), with no axioms.

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| Perspective | A perspective is what its horizon can hear | P17 (`closedAtHorizon_iff_maxExcursion_le`), P21 (`no_signalling`) | Capacity-relative; that a perspective is a *self* is a reading | Proved (listening) |
| Perception | Shared closures carry information across perspectives | C11, C13 (`shared_iff_overlap`, `forced_sharing`) | Global ZFA does not follow from pairs (`global_zfa_not_from_pair`) | Partial |
| Integration | The whole resolves what no part resolves, and every part is uninformative about it | `parity_irreducible`; `proper_part_uninformative`, `irreducible_integration`: with any part's values fixed, both results are equally many, the counting form of `I(Q; part) = 0` under independent uniform bits | A parity circuit has it too: integration alone is not consciousness. A question one part decides is not integrated (`dictator_not_irreducible`) | Proved |
| Binding frequency | When binding can promote and when it cannot | An OR binding (either constituent fires it) fires at least as often as `bind = min` predicts (`or_binding_ge_bind`), exactly as often when one period divides the other (`or_binding_exact_of_dvd`, sufficient, not necessary at a finite horizon); an AND binding (coincidence) fires at `lcm` (`and_binding_count`) and never more often than either constituent (`and_binding_le_left`); `or_add_and` is inclusion–exclusion | Periods 2 and 3: over a full 6-step cycle OR fires 4 times, not the 3 of the min rule (`two_three_or`), while at horizon 2 the counts agree; AND fires once (`two_three_and`), and equal periods give equality, so AND never promotes but need not strictly demote. So `bind = min` ([`QLF_Consciousness`](lean/QLF_Consciousness.lean)) is the OR lower bound, not a derivation, and "binding raises frequency" holds for OR binding only. Which rule the closure race realizes is open | Proved (counting) |
| Attention | Organization changes which closure comes next | The next expression is the least remaining distance (D2, [`Conscious_Dynamics_QLF.md`](Conscious_Dynamics_QLF.md)); quieting moves it to the external closure (`quieting_shifts_to_external`, `reset_threshold`) | The update rule is supplied; both update rules give the same mode (`independent_mode`) | Finite model |
| Self-modeling (C22) | A model `D` with an update `U` such that `D ∘ T = U ∘ D` | Exists exactly when `D` is faithful (`abstract_dynamics_iff`), which is P26b for `D ∘ T` (`faithful_iff_descends`); then it tracks every run (`self_model_preserves_continuations`) and predicts every observation that descends (`self_model_predicts`). Listener equivalence is the greatest bisimulation (`bisim_le_listenerEq`) and every faithful model keeping the observation refines it (`faithful_model_refines_listener`): gates L1, L2, L5 of [`Listener_Equivalence_QLF.md`](Listener_Equivalence_QLF.md) for deterministic systems | A model that forgets an action-relevant distinction has no update (`perceive_act`). The model is supplied; nondeterministic and phase-sensitive systems are open | Proved (deterministic) |
| Embedded self-model | The model is part of the system and changes what happens | A model has consequences exactly when no world-only abstraction tracks the system (`world_abstraction_faithful_iff`, `effective_model_not_forgettable`); `perceive_act` is a witness | A model with no consequences can be dropped without loss. A query arising from the network's own closures, not the modeller's, is open | Proved (definition level) |
| Reflection and metacognition | A system revises how it revises | None | `unknown` | Conjecture |
| Thought (C31) | A thought is a closure; its content can be an open question | A query's record closes whatever the query (`thought_closure_not_content_closure`, generalizing CE0); a closed thought leaves which continuations close unchanged (`closed_thought_invisible`); a thought changes them exactly when it is open (`thought_changes_continuations_iff_open`) | A closed thought acts only as a global phase (`closed_insertion_is_phase`): the effect of a thought is its outstanding obligation, not a command (A06). Count balance only: the no-reversal successor rule of the Agency row (rung 9) and phase-sensitive continuations are not modelled | Proved on twist histories |
| Imagination | Representing a possibility without realizing it | The record of any query closes, realized or not (as in Thought) | The record does not tell possible content from impossible content; that test is a later closure | Proved (as Thought) |
| Dreams and fantasy (C45) | A dream or fantasy is a completion of a retained abstraction | Forgetting only adds completions (`completions_grow`); a completion is one abstraction with the memory (`completion_indistinguishable`), keeps every surviving property (`completion_keeps_invariants`) and varies exactly what was lost (`fantasy_varies_iff_not_descends`) (P31). Confabulation in dementia is known data that agrees | That dreams *are* such completions is a reading; that aging forgets in common is conjecture, since idiosyncratic forgetting separates (`idiosyncratic_forgetting_separates`). The loss destroys information (`merge_cost`) Tested retrospectively ([`Forgetting_Merges_Perspectives.md`](Forgetting_Merges_Perspectives.md) §6a): gist kept, detail varied holds in healthy aging and temporal-context confabulation; exceptions in Alzheimer's disease (gist degrades) and fantastic confabulation (`gist_violation_excluded`). Idiosyncratic forgetting merges through chains (`chain_merges_without_common_step`, [`QLF_CommonForgetting`](lean/QLF_CommonForgetting.lean)) | Structure proved; gist clause restricted; dream reading conjecture |
| Blind spot (C46) | A completion whose source is lost can be counted as a record of the world and then reinforces the belief that made it | P32; no rule on the retained abstraction can mark the completion (`replay_weighs_as_record`), and refusing a contradiction leaves no distinction in the modeled belief distribution (`refusal_forgets`) | Most corrections tested in people are accepted, so the domain is restricted; the flattening of the truth effect is not calibrated to the model ([`Blind_Spots.md`](Blind_Spots.md) §7). The marking test failed in three language models ([`Conjecture_Tests.md`](Conjecture_Tests.md)). No amplitudes are used: not special to a quantum brain | Structure proved; minds and AI conjecture |
| Feeling (C33) | A deep closure whose words lose what it does next | `^v` and `^<` share one binary record, with 8 and 2 closing two-twist continuations (`words_forget_completions`), so the completion count does not descend to the words (`feeling_not_reconstructible_from_words`) | Count balance only, as in Thought. A toy record, not a measured feeling; words can partly report a feeling. The felt quality is the qualia hypothesis | Proved (witness); reading beyond it |
| Continuity of self | The self is an abstraction that survives the renewal of its events | An invariant of every step is an invariant of every run (`invariant_survives_renewals`); the ledger is maintained by renewal with closures (`ledger_renewal`, `self_survives_renewal`) and renewal forgets the history (`renewal_forgets_history`); CE4 (`tradition_survives_turnover`) is the same pattern | Phase is not a renewal invariant: a closed insertion is a Pauli phase and can be `−I` (`same_inventory_opposite_phase`). Which invariant is a person's identity is open | Proved (ledger) |
| Wish realization (C32) | A wish enables a deeper closure, not a command | The receiver regime (`conscious_external`) | No measured rate above baseline; pre-registration required | Conjecture |
| Functional consciousness | Integrated, self-relative, recurrent access | The rows above, one by one | The conjunction is a verdict, not a theorem; a parity circuit with a counter has several rows | Reading |
| Phenomenal consciousness | The inside of that organization | None | [`Consciousness.md`](Consciousness.md) §6 | Hypothesis |

**Thought as experiment.** An experiment is a query of the one closure network, and so is a thought:
perception asks what closes beyond the perspective, memory what has closed, imagination what could
close, agency what the perspective can enable, self-awareness what closes as itself, and
metacognition how it closes. The query reading of experiments is the Querying row of rung 9; the
inward-directed queries add nothing to it except a model that is part of the system it asks about,
which is the Embedded self-model row. *Reality computes, intelligence synthesizes, thought
interrogates, experience informs, abstraction preserves, self-awareness reflects* is the reading
that orders these rows; the rows are what is proved.

---

## 12. The application map

The same taxonomy read across domains: a principle **applies** in a domain when there is a theorem
about that domain's own objects, and is a **reading** otherwise.

| Domain | Principle applied | What is proved there | Proved exception there | Status |
|---|---|---|---|---|
| Quantum logic | P03, P19, P21 | `orthomodular`, `not_distributive`, `one_closure_decides`, `no_signalling` | General orthomodular representation open | Proved (MO2, two bodies) |
| Chemistry | P07 and cycle rank | `reaction_delta` ([`QLF_Unsaturation`](lean/QLF_Unsaturation.lean)) | Stereochemistry: valence graphs are mirror-symmetric | Proved |
| Protein folding | P02, P07 | `contact_is_closure`, `closedLoop_append` | Folding-rate prediction failed; counting cannot select handedness | Proved; prediction rejected |
| Nuclear and chemical coupling | Block resolvent, dressing zeros | Pending [#355](https://github.com/rhovision-org/quantum-logical-framework/pull/355) | Likely no-go: colour-blind EM coupling forces gauge-only coupling, which cannot lift the cancellations (pending #355) | Pending |
| Holography | C14 | `cutEntropy_le_area`, `local_area_law` | Closure detects but cannot correct single errors (`single_error_not_correctable`); area law needs locality | Restricted |
| Relativity | P14, P51–P57, B12 | `symbol_det`, `diracWalk_boost_covariant`, `one_boost_fixes_metric` | Step census has a preferred frame (`step_census_frame_dependent`); isotropy is Euclidean (`boost_not_euclidean`) | Bridge open |
| Entropy | P26d, C06, C30 | `chain_rule`, `record_partition` | Ledger conserved, route not | Proved; physical bridges open |
| Information theory | P58, C52 | `closed_channel_capacity`, `channel_le_ledger_add_bit`, `closure_forgets_ways` | Two-twist closures carry nothing; the measure is an input (`information_needs_measure`) | Channel proved; measure open |
| Game theory | C18 | `nash_iff_closure`, `welfare_game_potential` | Matching pennies | Proved for potential games |
| Collective intelligence | Rung 8 | CC0–CC9 | Echo chamber; consensus without observation | Proved |
| Social organization | P27, C34–C38 | `requisite_variety_cooperation`, `minimal_capable_coalition`, `replication_adds_no_information`, `synthesis_exceeds_fixed_alternatives` | Parity needs everyone; unsafe forgetting; clones add nothing | Proved in the model; reading for societies |
| Consciousness | Rung 11 | Self-model as abstraction of dynamics, integration, binding frequency, thought, feeling, renewal ([`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean)); architecture in [`Consciousness.md`](Consciousness.md) | `bind = min` is only a lower bound for OR binding, and coincidence demotes; qualia hypothesis, not a theorem | Facets proved; consciousness a reading |

## 13. The plan

Pre-registered here, before any of it is run.

1. **Keep the taxonomy.** Every new result enters as a row in the schema above, on a rung and in
   the application map, with its exception column filled. The same row lands in
   [`Principles.md`](Principles.md) in the same commit.
2. **One principle, every domain.** For each P row, add the domains where an instance theorem
   exists and the proved exceptions there. A domain is added only with a theorem about its own
   objects; otherwise it goes under readings.
3. **Abstraction instances.** For each domain of P26's last row, state the record `D` built from
   closures and the invariant expected to descend *before* trying to prove it. Kill condition: two
   histories with `D x = D y` and different invariant values. That is how
   `binary_abstraction_forgets_colour` was found, and the same test fails the phase, length and
   ledger quotients in #354.
4. **Status audit.** Restate statements that exceed their row. Done for
   [`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) §9; continue with the docs that cite it.
5. **Abstraction enables higher synthesis.** Find, or rule out, a closure on a quotient that the
   histories cannot make. Kill condition: every closure on the quotient lifts to one on the
   histories, which makes the line bookkeeping.
6. **Facets.** Perception, attention and prediction are the next candidates for rung 9. The open
   step is C16's unification; the verdict stays a judgement.
8. **Agency (C17).** Three gates, pre-registered:
   (a) derive the policy from a conservative closure network instead of supplying it (kill
   condition: every network realizing it needs an external choice);
   (b) a phase-sensitive version, where signed amplitudes rather than counts decide (kill
   condition: the advantage cancels once phases count, as in `diverse_completions_cancel`);
   (c) the successor rule's status: derive it or state it as a structural choice.
9. **Higher synthesis as a resource advantage.** Abstraction cannot make an impossible closure if it
   is faithful; its gain may be search cost. Using `selection_closes_iff` and `reachable_card_le`,
   prove abstract search sound and complete with witness reconstruction, then a budget at which it
   finds a closure that subset enumeration cannot (algorithm-relative, not a lower bound).
10. **History selection.** Its wider implications are issue
   [#358](https://github.com/rhovision-org/quantum-logical-framework/issues/358); rung 3 stays the
   proved core.
11. **Social principles.** Next rows of §8a, each with its gate in
   [`Social_Principles.md`](Social_Principles.md): comparative advantage, social capital, fairness,
   freedom and power, institutional persistence, resilience, incentive compatibility,
   self-governance. Kill condition for each: the property holds for a collective of clones, which
   would make it independent of diversity. Pre-register any QuantumOS room test before reading data.
12. **Consciousness (rung 11).** Four gates, pre-registered:
   (a) derive the binding rule from the closure race instead of choosing it (kill condition: the
   race binds by coincidence, which withdraws "binding raises frequency" for that model);
   (b) an endogenous self-model, one built from the system's own closures (kill condition: every
   faithful model needs a record the system does not produce);
   (c) self-modeling for nondeterministic and phase-sensitive systems, where the quotient is a
   bisimulation of a relation and amplitudes can cancel;
   (d) metacognition: an update that changes the update rule and is tracked by a faithful model.
13. **Information (rung 4a).** Two gates: (a) derive the normalization of the census measure from
   closure counting, or extend the measure to interacting histories (kill condition: no weighting of
   closures gives the quantum probabilities there); (b) a noisy closure channel, with the noise coming
   from twists the listener does not hold, not put in by hand.

Related: [`Principles.md`](Principles.md) · [`Framing.md`](Framing.md) ·
[`Theory_Of_Everything.md`](Theory_Of_Everything.md) · [`Entropy.md`](Entropy.md) ·
[`Cooperative_Intelligence.md`](Cooperative_Intelligence.md) · [`Open_Problems.md`](Open_Problems.md)
