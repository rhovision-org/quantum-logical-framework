/-
  QLF_AxiomAudit.lean — the dependency footprint of QLF's anchor theorems.

  Zero `sorry` is a weak contract. It says every goal was closed; it says nothing about
  *what closed it*. A theorem proved from definitions and a theorem proved from an opaque
  bridge assumption are epistemically different results, and nothing in the source
  distinguishes them — the bridge can sit twenty imports upstream.

  `#print axioms` answers the question the source cannot: for a given constant, exactly
  which axioms the kernel actually used. This module runs it over the anchors a session
  reasons about most, so the build log carries the answer on every push.

  Reading the output. Three names are Lean's own and appear almost everywhere, because
  Mathlib is classical throughout:

      propext          — propositional extensionality
      Classical.choice — global choice
      Quot.sound       — quotient soundness

  These are *not* a QLF assumption and their presence is not a defect. In particular they
  do not contradict the RCA₀ framing: the reverse-mathematical strength of a *statement*
  is a claim about which subsystem of second-order arithmetic proves it, not about which
  axioms a particular Lean formalisation happened to route through. Mathlib's `Finset`,
  `List` and `ℝ` machinery is classical, so a finitary combinatorial theorem picks up
  `Classical.choice` from its libraries while remaining finitary.

  What matters is the fourth kind of name: anything in the `QLF` namespace. That is a
  project bridge assumption, and it should appear only where the inventory says it does.
  The intended split:

      combinatorial core     — no QLF axiom
      derived physics        — no QLF axiom
      Millennium boundaries  — exactly one named bridge (or the named pair), and no more
      cited external results — the classical theorem QLF declines to reformalise

  The complementary audit is `scripts/axiom_audit.sh`, which pins the *declared* axioms
  (lean/axioms.expected) so no assumption can arrive unnoticed. This file reports what the
  proofs actually consume; that one reports what exists to be consumed.
-/

import QLF_ClockRedshift
import QLF_ClockDomains
import QLF_ClockPairing
import QLF_ClockIntervention
import QLF_MrEUpdate
import QLF_GuptaPrefixClock
import QLF_ReadoutCriterion
import QLF_Axioms
import QLF_Universality
import QLF_TwistAlphabet
import QLF_PhaseRule
import QLF_KraftMeasure
import QLF_LatticeCalculus
import QLF_Realizability
import QLF_LawOfExceptions
import QLF_AlphaBound
import QLF_Hodge
import QLF_BSD
import QLF_PvsNP
import QLF_Fredkin
import QLF_HorizonBasis
import QLF_MassGap
import QLF_NavierStokes
import QLF_ChargeBalance
import QLF_CensusCurvature
import QLF_LorentzCover
import QLF_RiemannMRE
import QLF_StationaryAction
import QLF_CensusActionLimit
import QLF_LinkClosure
import QLF_StationaryPhase
import QLF_ClosureKernel
import QLF_ClosureLeakage
import QLF_ClosureChannels
import QLF_ChannelZeros
import QLF_LightCone
import QLF_RealizableWalk
import QLF_Tsirelson
import QLF_Mass
import QLF_DiracWalk
import QLF_BornFromWays
import QLF_FirstReturn
import QLF_PossibilityGrowth
import QLF_SignedCensusSign
import QLF_SignedCensusGrowth
import QLF_MirrorDepth
import QLF_CavityWalls
import QLF_CavityBound
import QLF_GaugeAxis
import QLF_LocalGauge
import QLF_LatticeGauge
import QLF_RelativityScale
import QLF_LorentzSymbol
import QLF_BoostCovariance
import QLF_InteractingKinematics
import QLF_BoostStates
import QLF_BoostAmplitudes
import QLF_SpinorContact
import QLF_HalfStepReversal
import QLF_SharedPairSign
import QLF_PiDoubler
import QLF_Maxwell
import QLF_LinkAction
import QLF_MaxwellTime
import QLF_GaussLaw
import QLF_WalkCoupling
import QLF_CoupledEvolution
import QLF_TsirelsonBound
import QLF_FieldEnergy
import QLF_CompactLinks
import QLF_NonAbelian
import QLF_NonAbelianAction
import QLF_NonAbelianField
import QLF_Courant
import QLF_CompactBound
import QLF_OpticalTheorem
import QLF_ChannelGroupoid
import QLF_PoleFactorization
import QLF_GluonVertex
import QLF_GluonGluing
import QLF_Resonance
import QLF_JointClosure
import QLF_TensorFromClosure
import QLF_VacuumResolvent
import QLF_MixingUnitarity
import QLF_SharedClosure
import QLF_ChemicalCoupling
import QLF_CrossCoupling
import QLF_ChemicalRepresentation
import QLF_ColourBlindCoupling
import QLF_RogueFocusing
import QLF_QuantumGrating
import QLF_PolaronBranches
import QLF_NonAbelianGauss
import QLF_HiddenZeros
import QLF_HolographicBoundary
import QLF_HolographicArea
import QLF_PlaquetteArea
import QLF_LocalAreaLaw
import QLF_MetricSinglet
import QLF_LatticeDivergence
import QLF_LatticeBianchi
import QLF_LatticeRaychaudhuri
import QLF_CommonManifestation
import QLF_Manifestation
import QLF_StrangeLoop
import QLF_StrangeLoopBorn
import QLF_ConservativeReturn
import QLF_TensorConservativeReturn
import QLF_ObservationalEquivalence
import QLF_PerspectiveHolography
import QLF_FluxoidRegge
import QLF_PhaseAction
import QLF_TerritoryReturn
import QLF_SharedReality
import QLF_SharedEvent
import QLF_ClassFactoring
import QLF_SphereCount
import QLF_HolographicCompletion
import QLF_SpatialResponseDerived
import QLF_ConformalComparison
import QLF_DiversityNovelOutcome
import QLF_LocalityDefinitions
import QLF_PerspectiveLocality
import QLF_SubstrateMeasure
import QLF_ControlledUnitary
import QLF_TwoLevelUnitary
import QLF_Barenco
import QLF_NativeBell
import QLF_ModelTesting
import QLF_UniformMeasure
import QLF_AlphabetNecessity
import QLF_LogicalPersistence
import QLF_MultiObserver
import QLF_NoFreeDuplication
import QLF_PauliFrame
import QLF_NativeUniversality
import QLF_AnthropicEquivalence
import QLF_ClosureSelection

-- Paper I v0.3: MO2/QuantumLogic and headline-claim anchors.
-- The baseline for these anchors is intentionally updated only after a
-- reviewed `proof_trust.py --record` run; see Proof_Trust.md.
import QLF_MO2
import QLF_QuantumLogic
import QLF_FineStructureSubstrate
import QLF_AlphaRigidity
import QLF_LenzMassRatio
import QLF_GMinusTwo
import QLF_CosmologicalConstant
import QLF_DarkMatter
import QLF_MondScale
import QLF_RarBalance
import QLF_MercuryPerihelion
import QLF_Discoveries2026
import QLF_StrongCP
import QLF_Majorana
import QLF_GluonAbelianControl
import QLF_LeptonStageB
import QLF_ClockCalibration
import QLF_ConsciousUpdateRule
import QLF_ClosureUncertainty
import QLF_DiversityPhase
import QLF_CoincidenceTrivial
import QLF_AssemblyIndex
import QLF_TimeDoubleSlit
import QLF_TimeReversalPerspective
import QLF_BlackHoleInfall
import QLF_RelativisticRocket
import QLF_ClosureDepthTime
import QLF_WalkDispersionBound
import QLF_RelationalClock
import QLF_VacuumCorrelation
import QLF_CooperativeClosure
import QLF_AnalogicalListener
import QLF_CooperativeBridge
import QLF_CooperativeLimits
import QLF_RecordForgetting
import QLF_Abstraction
import QLF_ForgettingMerge
import QLF_CommonForgetting
import QLF_Agency
import QLF_ClosureInference
import QLF_BlindSpot
import QLF_LatentPrediction
import QLF_BigIdeas
import QLF_Rationalization
import QLF_RequisiteVariety
import QLF_SocialPrinciples
import QLF_ViableSystem
import QLF_ActiveInference
import QLF_Aether
import QLF_InformationSelection
import QLF_FrequencyGradient
import QLF_RulerClock
import QLF_Deflection
import QLF_ClausiusFromCounting
import QLF_EntanglementMetric
import QLF_EntanglementFirstLaw
import QLF_ClosurePeriod
import QLF_StraightLineKakeya
import QLF_SantaClosure
import QLF_CulturalExistence
import QLF_ProperVelocityAlpha
import QLF_ConsciousFacets
import QLF_AccessQuotient
import QLF_TargetRecovery
import QLF_Antigravity
import QLF_VacuumDrive
import QLF_PoleDrive
import QLF_SortingGrating
import QLF_CavityCurrent
import QLF_WhitescarverClock
import QLF_DiscreteTwistor
import QLF_ZFAHedron
import QLF_VacuumHelicity
import QLF_InsightSynergy
import QLF_TwoSidedUncertainty
import QLF_Uncertainty

/-! ## The combinatorial core — expected: no QLF axiom -/

#print axioms double_fold_identity
#print axioms QLF.qlf_universality
#print axioms QLF.count_balanced_pauli_closed
#print axioms QLF.PhaseRule.phase_rule
#print axioms QLF.twist_kraft
#print axioms QLF.Realizability.no_continuum_in_finite_region
#print axioms QLF.LawOfExceptions.law_of_exceptions
#print axioms QLF.StationaryAction.balance_is_stationary_mode
#print axioms QLF.CensusActionLimit.census_action_limit
#print axioms QLF.LinkClosure.link_stationarity_forces_closure
#print axioms QLF.PerspectiveHolography.reconstructs_iff
#print axioms QLF.PerspectiveHolography.shared_respects_chain
#print axioms QLF.PerspectiveHolography.two_body_dictionary
#print axioms QLF.PerspectiveHolography.closure_verdict_reconstructible
#print axioms QLF.PerspectiveHolography.single_body_perspectives_share_only_constants
#print axioms QLF.LinkClosure.stationary_forces_count_balance
#print axioms QLF.LinkClosure.stationary_forces_return
#print axioms QLF.FluxoidRegge.div_smooth
#print axioms QLF.FluxoidRegge.smooth_preserves_closure
#print axioms QLF.FluxoidRegge.plaquette_circulates
#print axioms QLF.FluxoidRegge.current_not_class_function
#print axioms QLF.FluxoidRegge.axisLabel_closed
#print axioms QLF.PhaseAction.two_negCount_of_balanced
#print axioms QLF.PhaseAction.phase_action_form
#print axioms QLF.PhaseAction.fold_action_form
#print axioms QLF.TerritoryReturn.zfa_not_class_function
#print axioms QLF.TerritoryReturn.zfa_not_reconstructible
#print axioms QLF.TerritoryReturn.zfa_not_from_fold
#print axioms QLF.TerritoryReturn.ledger_returns_zfa
#print axioms QLF.TerritoryReturn.joint_record_with_ledger_returns_zfa
#print axioms QLF.SharedReality.single_body_territorial_share_only_constants
#print axioms QLF.SharedReality.territorial_record_reconstructs
#print axioms QLF.SharedReality.zfa_not_from_one_body
#print axioms QLF.SharedReality.shared_iff_overlap
#print axioms QLF.SharedReality.endpoints_share_only_constants
#print axioms QLF.SharedReality.zfa_A_not_from_BC
#print axioms QLF.SharedReality.global_zfa_not_from_pair
#print axioms QLF.SharedReality.global_zfa_from_all
#print axioms QLF.SharedReality.pairBuilt_ledger_transfer
#print axioms QLF.SharedReality.pairBuilt_zfa_iff
#print axioms QLF.SharedReality.ledger_transfer_fails_without_pairs
#print axioms QLF.SharedReality.relay_ledger_transfer
#print axioms QLF.SharedReality.relay_zfa_iff
#print axioms QLF.SharedReality.relay_closes_at_B
#print axioms QLF.SharedReality.chain_without_relay_fails
#print axioms QLF.SharedReality.no_signal_to_C
#print axioms QLF.SharedReality.view_changes_only_through_own_events
#print axioms QLF.SharedReality.relay_domain_reconstructs_zfa
#print axioms QLF.SharedReality.relay_phase_transfer
#print axioms QLF.SharedReality.relay_domain_reconstructs_fold
#print axioms QLF.SharedReality.link_domain_not_reconstructs_zfa
#print axioms QLF.SharedReality.pair_domain_reconstructs_zfa
#print axioms QLF.SharedEvent.pairBuilt_events_unique
#print axioms QLF.SharedEvent.perspectives_agree_on_events
#print axioms QLF.SharedEvent.history_from_A
#print axioms QLF.SharedEvent.history_from_B
#print axioms QLF.SharedEvent.pair_phase_transfer
#print axioms QLF.SharedEvent.pair_domain_reconstructs_record
#print axioms QLF.SharedEvent.shared_event_not_from_bodies
#print axioms QLF.SharedEvent.both_close_on_each_body
#print axioms QLF.SharedEvent.pairing_not_reconstructible
#print axioms QLF.SharedEvent.pairing_not_from_records
#print axioms QLF.SharedEvent.relay_agree_on_events
#print axioms QLF.ClassFactoring.fold_eq_classBit
#print axioms QLF.ClassFactoring.class_function_factors
#print axioms QLF.ClassFactoring.classBit_separates
#print axioms QLF.ClassFactoring.circulation_invisible
#print axioms QLF.SphereCount.sphere3_card
#print axioms QLF.SphereCount.sphere3_card_zero
#print axioms QLF.SphereCount.circle_card
#print axioms QLF.SphereCount.sphere3_card_stack
#print axioms QLF.HolographicCompletion.singlet_reduced
#print axioms QLF.HolographicCompletion.entropy_half_half
#print axioms QLF.HolographicCompletion.entropy_product
#print axioms QLF.HolographicCompletion.half_id_kronecker
#print axioms QLF.HolographicCompletion.entropy_uniform_pow
#print axioms QLF.HolographicCompletion.cutEntropy_eq_vonNeumann
#print axioms QLF.HolographicCompletion.insertion_detected
#print axioms QLF.HolographicCompletion.deletion_detected
#print axioms QLF.HolographicCompletion.substitution_detected
#print axioms QLF.HolographicCompletion.conjugate_pair_undetected
#print axioms QLF.HolographicCompletion.single_error_not_correctable
#print axioms QLF.SpatialResponseDerived.joint_step_identity
#print axioms QLF.SpatialResponseDerived.symmetric_mean
#print axioms QLF.SpatialResponseDerived.unit_symmetric_mean
#print axioms QLF.SpatialResponseDerived.orthogonal_brings_closer
#print axioms QLF.SpatialResponseDerived.opposite_pushes_apart
#print axioms QLF.ConformalComparison.count_dilate
#print axioms QLF.ConformalComparison.dilate_balanced
#print axioms QLF.ConformalComparison.fold_dilate_odd
#print axioms QLF.ConformalComparison.fold_dilate_even
#print axioms QLF.ConformalComparison.local_dilation_breaks_balance
#print axioms QLF.DiversityNovelOutcome.self_compose_balanced_iff
#print axioms QLF.DiversityNovelOutcome.self_composition_type_one
#print axioms QLF.DiversityNovelOutcome.complementary_composition_creates_novel_closure
#print axioms QLF.DiversityNovelOutcome.minimal_complementary_pair
#print axioms QLF.GluonAbelianControl.first_singlet_move_reduces
#print axioms QLF.GluonAbelianControl.create_total
#print axioms QLF.GluonAbelianControl.glue_total
#print axioms QLF.GluonAbelianControl.create_closes_iff
#print axioms QLF.GluonAbelianControl.glue_closes_iff
#print axioms QLF.GluonAbelianControl.same_label_blocked_gated
#print axioms QLF.GluonAbelianControl.same_label_closes_ungated
#print axioms QLF.GluonAbelianControl.gate_lengthens_witness
#print axioms QLF.LeptonStageB.rung_length
#print axioms QLF.LeptonStageB.rung_balanced
#print axioms QLF.LeptonStageB.rung_first_return
#print axioms QLF.LeptonStageB.rung_phase
#print axioms QLF.LeptonStageB.rung_fold
#print axioms QLF.ClockCalibration.age_ratio_calibration_free
#print axioms QLF.ClockCalibration.age_rate_product_calibration_free
#print axioms QLF.ClockCalibration.one_scale_fits_two_ages_iff
#print axioms QLF.ConsciousUpdateRule.independent_count
#print axioms QLF.ConsciousUpdateRule.independent_mode
#print axioms QLF.ConsciousUpdateRule.reset_threshold
#print axioms QLF.ConsciousUpdateRule.reset_percept_below
#print axioms QLF.LinkClosure.closed_history_gauge_invariant
#print axioms QLF.CensusActionLimit.censusCost_sandwich
#print axioms QLF.CensusActionLimit.censusCost_gaussian_limit
#print axioms QLF.CensusActionLimit.censusCost_variation_limit
#print axioms QLF.CensusActionLimit.censusCost_curvature_limit
#print axioms QLF.StationaryPhase.signed_stationary_phase
#print axioms QLF.StationaryPhase.ways_mode_at_balance

/-! Fredkin's conservative logic identified with ZFA (Fredkin_QLF.md). `fredkin_preserves_zfa`
    runs through the `count_balanced_pauli_closed` keystone, so it must show the Lean three
    and no QLF axiom — the identification is a theorem, not a bridge. -/

#print axioms QLF.Fredkin.fredkin_preserves_zfa
#print axioms QLF.Fredkin.fredkin_bijective

/-! The horizon rebasing. `horizon_rebasis_is_closure_order_iso` must show no QLF axiom — the whole
    point of the module is that the basis algebra is mathematics and the black-hole step is not in
    it. A QLF name here would mean the open bridge had been quietly assumed. -/

#print axioms QLF.HorizonBasis.horizon_rebasis_is_closure_order_iso
#print axioms QLF.HorizonBasis.reachable_rebased_iff

/-! The Yang-Mills measurement. `continuumGap_nonempty` builds a realization by `rfl` and
    `continuumGap_gap_unique` shows the interface pins its own value, so both must show no
    QLF axiom — which is exactly what makes that boundary definitional in Lean. -/

#print axioms QLF.continuumGap_nonempty
#print axioms QLF.continuumGap_gap_unique
#print axioms QLF.mass_gap_quantum_pos

/-! Navier-Stokes: the boundary here was *removed* rather than merged, because
    `continuumClaim_nonempty` shows it assumed nothing — an uninterpreted `Prop` plus its
    truth is satisfied by `True` and `trivial`. What the module still proves stands on its
    own, and must show no QLF axiom. -/

#print axioms QLF.continuumClaim_nonempty
#print axioms QLF.realized_flow_achieves_zfa

/-! Hodge. The two lines belong together: `hodge_realized_on_substrate` (above) is the
    reformulation theorem and carries no QLF axiom, while `algebraicityBridge_nonempty`
    shows the faithfulness bridge is satisfied by reading every class as algebraic. The
    theorem is real and the bridge, in Lean, excludes nothing — that is the whole distinction
    the module's framing turns on. -/

#print axioms QLF.algebraicityBridge_nonempty

/-! The last two, and the contrast between them is the pass's most useful outcome.

    `transportCurvature_nonempty` is trivially satisfiable like the rest — but that reflects
    Mathlib's missing discrete optimal transport, not an empty claim: Jost & Liu (2014) is a
    real theorem, *cited* rather than posited, and discharging it is labour with a known
    answer.

    `properOrthochronous_id` marks the healthy case. `lorentz_generated_by_boosts_rotations`
    quantifies over a fully concrete class with nothing uninterpreted in it, so there is no
    trivial model to exhibit — there is nothing left to choose. That is the standard the
    other boundaries fall short of. -/

/-! Electron capture: the invariants are proved, the rate is not claimed. These must show no QLF
    axiom — the point of proving only the invariants is to keep "allowed" apart from "derived". -/

#print axioms QLF.electron_capture_charge_balanced
#print axioms QLF.capture_changes_exactly_one_slot
#print axioms QLF.local_capture_charge_conserved
#print axioms QLF.electron_capture_factors_through_wminus

#print axioms QLF.transportCurvature_nonempty
#print axioms QLF.LorentzCover.properOrthochronous_id
#print axioms QLF.census_no_triangles

/-! ## Derived results — expected: no QLF axiom.

    `censusTail_eq` is the discharged one: it was a bridge axiom and is now derived from
    Mathlib's generalized binomial theorem, so `QLF_AlphaBound` carries none. If a QLF
    name reappears here, the discharge regressed. -/

#print axioms QLF.AlphaBound.censusTail_eq
#print axioms QLF.LatticeCalculus.field_equations_hold_on_the_lattice

/-! ## Reformulation theorems — expected: no QLF axiom.

    These are the proven halves of the Millennium reformulations. `hodge_realized_on_substrate`
    is the load-bearing case: Hodge classes are exactly the substrate-realized closures, and
    that is proved outright. It must show no QLF axiom — `substrate_realization_is_algebraic`
    is the *next* step, not this one. -/

#print axioms QLF.hodge_realized_on_substrate

/-! `trivial_zero_not_nonTrivial` is the check that the RH boundary now speaks about ζ:
    an ordinary theorem, about Mathlib's `riemannZeta`, carrying no QLF axiom. It could not
    be stated at all while `NonTrivialZero` was an uninterpreted predicate. -/

#print axioms QLF.trivial_zero_not_nonTrivial

/-! `mellinFactorization_iff_rh` measures the Riemann boundary rather than describing it:
    the two-leg Mellin factorization is equivalent to RH, so the middle predicate buys no
    weakening. A theorem about how much an axiom assumes should itself assume nothing, so
    this line must show no QLF axiom. -/

#print axioms QLF.mellinFactorization_iff_rh
#print axioms QLF.mellinFactorization_independent_of_generator

/-! The BSD counterparts. `mirrorInvariant_iff_perspectives_agree` shows the modularity
    mirror carries no strength beyond the agreement it concludes, and
    `mirrorMultiplicity_nonempty` shows the interface is inhabited by constant zero — so a
    construction cannot discharge that boundary the way `QLF_LatticeCalculus` discharged
    its own. Both must show no QLF axiom. -/

#print axioms QLF.mirrorInvariant_iff_perspectives_agree
#print axioms QLF.mirrorMultiplicity_nonempty

/-! The P-vs-NP counterparts. `realized_count_eq_central_binomial` is the module's real
    content — the `C(2n,n)` count of the verify-filtered set — and must carry no QLF axiom.
    `costModel_nonempty` is the measurement: it builds a cost model out of `verify` and
    boolean negation, so it too must carry none, which is precisely what makes it bad news
    for the boundary rather than good. -/

#print axioms QLF.realized_count_eq_central_binomial
#print axioms QLF.costModel_nonempty

/-! ## Boundaries — expected: exactly the named bridge, and nothing further.

    `bsd_rank_equals_order` should consume `bsd_multiplicity` and no other QLF axiom. Note
    what its footprint lacks: `propext`, `Classical.choice` and `Quot.sound` are all absent,
    which is the signature of a pure application — the machine's own way of saying the
    theorem restates its boundary rather than deriving from it. Compare
    `hodge_realized_on_substrate` above, which carries the Lean three and no QLF name: that
    is what a proof looks like.

    `riemann_hypothesis_in_qlf_via_MRE` should consume `mre_factorization` and *not*
    `spectral_hilbert_polya`. The two routes are independent in *dependency* — neither
    proof reaches through the other's axiom, and the first green audit confirmed it — while
    being equivalent in *strength*, since each is equivalent to RH. Both facts are worth
    having and they are different facts; the audit reports the first one. -/

#print axioms QLF.bsd_rank_equals_order
#print axioms QLF.p_vs_np_in_qlf
#print axioms QLF.riemann_hypothesis_in_qlf
#print axioms QLF.riemann_hypothesis_in_qlf_via_MRE

/-! ## Closure algebra (issue #207) — expected: no QLF name

    U1, U2 seed, PZ1, PZ3 and U3 are finite combinatorics over the twist alphabet. Every anchor
    below should carry at most the Lean three. The `native_decide` cross-checks in those modules
    (registry counts, `K_2`, `K_4`) are deliberately not listed: they add `Lean.ofReduceBool` and
    nothing structural depends on them. -/

#print axioms QLF.ClosureUnitarity.history_unitary
#print axioms QLF.ClosureUnitarity.closure_by_dagger
#print axioms QLF.ClosureUnitarity.zero_taxonomy
#print axioms QLF.ClosureUnitarity.antiHermitian_seed_forbidden
#print axioms QLF.ClosureUnitarity.upLeft_forbidden_all_orders
#print axioms QLF.ClosureKernel.closure_factorization
#print axioms QLF.ClosureKernel.vacuum_resolvent_inverse
#print axioms QLF.ClosureKernel.channel_factorization
#print axioms QLF.ClosureKernel.kernel_zero_of_amplitude_zero
#print axioms QLF.ClosureLeakage.leakage_identity
#print axioms QLF.ClosureLeakage.openMass_ge_quarter
#print axioms QLF.ClosureLeakage.open_amplitude
#print axioms QLF.ClosureChannels.channel_last_exit
#print axioms QLF.ClosureChannels.channel_series
#print axioms QLF.ClosureChannels.mixed_channel_zero
#print axioms QLF.ClosureChannels.mixed_open_zero
#print axioms QLF.ClosureChannels.channel_two_sided
#print axioms QLF.ClosureChannels.cone_amplitude
#print axioms QLF.ClosureChannels.cone_zero_iff
#print axioms QLF.ClosureChannels.shellKernel_compose
#print axioms QLF.ClosureChannels.coneStep_unitary
#print axioms QLF.ClosureChannels.shell_total_unitary
#print axioms QLF.ClosureChannels.rawStep_not_unitary
#print axioms QLF.ClosureChannels.realStep_unitary
#print axioms QLF.ClosureChannels.realWalk_unitary
#print axioms QLF.ClosureChannels.realStep_eq_cos_sin
#print axioms QLF.ClosureChannels.realWalk_trace
#print axioms QLF.ClosureChannels.realWalk_trace_even
#print axioms QLF.ClosureChannels.realWalk_neg
#print axioms QLF.ClosureChannels.realWalk_add_star
#print axioms QLF.ClosureChannels.step_forced
#print axioms QLF.ClosureChannels.coinless_step_forced
#print axioms QLF.ClosureChannels.fix_iff_generator
#print axioms QLF.ClosureChannels.coinless_twist_step
#print axioms QLF.ClosureChannels.walk_cos_taylor
#print axioms QLF.ClosureChannels.walk_dispersion_quadratic
#print axioms QLF.ClosureChannels.walk_energy_quadratic
#print axioms QLF.ClosureChannels.wordWalk_neg
#print axioms QLF.ClosureChannels.palindrome_reversal
#print axioms QLF.ClosureChannels.oneWayWalk_trace
#print axioms QLF.ClosureChannels.oneWayWalk_trace_odd
#print axioms QLF.ClosureChannels.oneWayWalk_not_reversal
#print axioms QLF.ClosureChannels.splitWalk_trace
#print axioms QLF.ClosureChannels.splitWalk_even_iff
#print axioms QLF.ClosureChannels.realStep_add
#print axioms QLF.ClosureChannels.splitWalk_conj_palindrome
#print axioms QLF.ClosureChannels.realWalk_eq_wordWalk
#print axioms QLF.Tsirelson.chsh_sq
#print axioms QLF.Tsirelson.chsh_classical
#print axioms QLF.Tsirelson.chsh_tsirelson
#print axioms QLF.Tsirelson.twistChsh_tsirelson
#print axioms QLF.Tsirelson.twistChsh_sq_e00
#print axioms QLF.Tsirelson.twistChsh_saturates
#print axioms QLF.Mass.weyl_sq
#print axioms QLF.Mass.no_weyl_mass
#print axioms QLF.Mass.dirac_sq
#print axioms QLF.Mass.chirality_comm_dirac
#print axioms QLF.Mass.massStep_unitary
#print axioms QLF.DiracWalk.realWalk_generator
#print axioms QLF.DiracWalk.handed_unitary
#print axioms QLF.DiracWalk.diracWalk_unitary
#print axioms QLF.DiracWalk.diracWalk_generator
#print axioms QLF.DiracWalk.beta_handed_beta
#print axioms QLF.DiracWalk.diracWalk_add_star
#print axioms QLF.DiracWalk.diracWalk_eigen
#print axioms QLF.DiracWalk.diracWalk_dispersion
#print axioms QLF.BornFromWays.born_from_ways
#print axioms QLF.BornFromWays.assignment_unique
#print axioms QLF.GaugeAxis.spacetimeWalk_unitary
#print axioms QLF.GaugeAxis.spacetimeWalk_generator
#print axioms QLF.GaugeAxis.mass_shell
#print axioms QLF.LocalGauge.ringWalk_norm
#print axioms QLF.LocalGauge.ringWalk_covariant
#print axioms QLF.LocalGauge.flux_invariant
#print axioms QLF.LocalGauge.gauge_equiv_of_flux_eq
#print axioms QLF.LatticeGauge.axisStep_norm
#print axioms QLF.LatticeGauge.plaquette_invariant
#print axioms QLF.LatticeGauge.bianchi
#print axioms QLF.LatticeGauge.total_plaquette_zero
#print axioms QLF.Maxwell.continuity
#print axioms QLF.Maxwell.div_curl
#print axioms QLF.Maxwell.gauss_preserved_by_walk
#print axioms QLF.LinkAction.first_variation
#print axioms QLF.LinkAction.stationary_iff_ampere
#print axioms QLF.LinkAction.gauge_invariant_iff_conserved
#print axioms QLF.MaxwellTime.first_variation
#print axioms QLF.MaxwellTime.stationary_iff_update
#print axioms QLF.MaxwellTime.gauss_from_action
#print axioms QLF.GaussLaw.stationary_iff_gauss
#print axioms QLF.GaussLaw.stationary_forces_continuity
#print axioms QLF.GaussLaw.gauge_invariant_iff_continuity
#print axioms QLF.WalkCoupling.link_overlap
#print axioms QLF.WalkCoupling.link_response
#print axioms QLF.CoupledEvolution.evolve_gauss
#print axioms QLF.CoupledEvolution.evolve_norm
#print axioms QLF.CoupledEvolution.evolve_covariant
#print axioms QLF.CoupledEvolution.gauss_neutral
#print axioms QLF.CoupledEvolution.no_background_no_walk
#print axioms QLF.CoupledEvolution.exists_nonzero_admissible
#print axioms QLF.CoupledEvolution.evolve_gauss_neutral
#print axioms QLF.TsirelsonBound.chsh_sos
#print axioms QLF.TsirelsonBound.tsirelson_bound
#print axioms QLF.TsirelsonBound.tsirelson_bound_neg
#print axioms QLF.FieldEnergy.ip_K
#print axioms QLF.FieldEnergy.energy_balance
#print axioms QLF.FieldEnergy.energy_conserved
#print axioms QLF.FieldEnergy.step_energy
#print axioms QLF.FieldEnergy.K_sq_le
#print axioms QLF.FieldEnergy.energy_lower
#print axioms QLF.FieldEnergy.free_stable
#print axioms QLF.FieldEnergy.J_sq_le
#print axioms QLF.FieldEnergy.evolve_sqrt_energy
#print axioms QLF.FieldEnergy.evolve_field_bound
#print axioms QLF.CompactLinks.wilson_variation
#print axioms QLF.CompactLinks.walk_response_sin
#print axioms QLF.CompactLinks.wilson_periodic
#print axioms QLF.CompactLinks.walk_periodic
#print axioms QLF.CompactLinks.compact_gauss_preserved
#print axioms QLF.NonAbelian.step_norm
#print axioms QLF.NonAbelian.step_covariant
#print axioms QLF.NonAbelian.wilson_loop_invariant
#print axioms QLF.NonAbelianAction.plaq_eq_zero_iff
#print axioms QLF.NonAbelianAction.wilson_gauge
#print axioms QLF.NonAbelianAction.wilson_eq_zero_iff
#print axioms QLF.NonAbelianAction.pure_gauge_action
#print axioms QLF.NonAbelianAction.wilson_abelian
#print axioms QLF.NonAbelianField.wilsonOff_bump
#print axioms QLF.NonAbelianField.force_eq
#print axioms QLF.NonAbelianField.stationary_iff
#print axioms QLF.NonAbelianField.yang_mills_iff
#print axioms QLF.Courant.weitzenboeck
#print axioms QLF.Courant.K_sq_le_sharp
#print axioms QLF.Courant.energy_lower_sharp
#print axioms QLF.Courant.free_bounded_sharp
#print axioms QLF.CompactBound.force_le
#print axioms QLF.CompactBound.E_bound
#print axioms QLF.CompactBound.A_bound
#print axioms QLF.OpticalTheorem.optical_iff
#print axioms QLF.OpticalTheorem.optical_forward
#print axioms QLF.OpticalTheorem.history_optical
#print axioms QLF.OpticalTheorem.realWalk_optical
#print axioms QLF.OpticalTheorem.raw_optical_defect
#print axioms QLF.ChannelGroupoid.dag_comp
#print axioms QLF.ChannelGroupoid.hol_dag
#print axioms QLF.ChannelGroupoid.endo_closure
#print axioms QLF.ChannelGroupoid.kernel_compose
#print axioms QLF.ChannelGroupoid.kernel_dagger
#print axioms QLF.PoleFactorization.regular_part
#print axioms QLF.PoleFactorization.rankOne_projector
#print axioms QLF.PoleFactorization.resolvent_partial
#print axioms QLF.PoleFactorization.eig_unit
#print axioms QLF.PoleFactorization.realWalk_poles
#print axioms QLF.GluonVertex.W_mul
#print axioms QLF.GluonVertex.trace_W
#print axioms QLF.GluonVertex.vertex_ne_zero_iff
#print axioms QLF.GluonVertex.gluon_vertex_iff
#print axioms QLF.GluonVertex.two_gluon_commute
#print axioms QLF.GluonVertex.vertex_count
#print axioms QLF.GluonGluing.comm_eq_zero_iff
#print axioms QLF.GluonGluing.chan_ne_zero_iff
#print axioms QLF.GluonGluing.gluing
#print axioms QLF.GluonGluing.jacobi
#print axioms QLF.Resonance.resonance_balance
#print axioms QLF.Resonance.resonance_le_one
#print axioms QLF.Resonance.stable_iff_no_leak
#print axioms QLF.JointClosure.closed_iff_singlet
#print axioms QLF.JointClosure.singlet_corr
#print axioms QLF.JointClosure.singlet_saturates
#print axioms QLF.TensorFromClosure.composite_is_tensor
#print axioms QLF.TensorFromClosure.composite_faithful
#print axioms QLF.TensorFromClosure.joint_fold_determines_pair
#print axioms QLF.TensorFromClosure.pair_scalar_ambiguity
#print axioms QLF.TensorFromClosure.independent_closure_factors
#print axioms QLF.TensorFromClosure.scalar_fold_not_zfa
#print axioms QLF.TensorFromClosure.shared_closure_not_independent
#print axioms QLF.TensorFromClosure.simple_module_is_twoBodyState
#print axioms QLF.TensorFromClosure.n_composite_is_tensor
#print axioms QLF.TensorFromClosure.n_composite_faithful
#print axioms QLF.TensorFromClosure.simple_module_is_cfgState
#print axioms QLF.TensorFromClosure.split_strong_iff_singlet
#print axioms QLF.VacuumResolvent.dyson_unique
#print axioms QLF.VacuumResolvent.chain_tendsto
#print axioms QLF.VacuumResolvent.resummed_is_tower
#print axioms QLF.VacuumResolvent.landau_capacity
#print axioms QLF.MixingUnitarity.block_unitary_iff
#print axioms QLF.MixingUnitarity.triangle_closes
#print axioms QLF.MixingUnitarity.jarlskog_invariant
#print axioms QLF.SharedClosure.bonding_above
#print axioms QLF.SharedClosure.symmetric_split
#print axioms QLF.SharedClosure.feshbach_entry
#print axioms QLF.ChemicalCoupling.block_resolvent_fromBlocks
#print axioms QLF.ChemicalCoupling.feshbach_is_block_case
#print axioms QLF.ChemicalCoupling.equivariant_coupling_keeps_symmetry
#print axioms QLF.ChemicalCoupling.preserves_all_zeros_iff_uniform
#print axioms QLF.ChemicalCoupling.preserves_protected_zeros_iff_invariant
#print axioms QLF.CrossCoupling.joint_closure_iff_exchange
#print axioms QLF.CrossCoupling.joint_closure_pauli_closed
#print axioms QLF.CrossCoupling.coupling_count_depends_only_on_charge
#print axioms QLF.CrossCoupling.concat_preserves_zero
#print axioms QLF.CrossCoupling.commuting_interleaving_preserves_zero
#print axioms QLF.CrossCoupling.interleaving_lifts_order_zero
#print axioms QLF.ChemicalRepresentation.interleaved_single_eq_weight
#print axioms QLF.ChemicalRepresentation.electron_exchanges_only_gauge
#print axioms QLF.ChemicalRepresentation.pep_conserves_action
#print axioms QLF.ChemicalRepresentation.electron_weight_order_sensitive
#print axioms QLF.ChemicalRepresentation.neutron_ordering_decouples
#print axioms QLF.ChemicalRepresentation.proton_core_order_channel_cancels
#print axioms QLF.ChemicalRepresentation.closure_neutral
#print axioms QLF.ChemicalRepresentation.positive_never_close
#print axioms QLF.ChemicalRepresentation.no_dd_antimuon_closure
#print axioms QLF.ChemicalRepresentation.hydrogen_words_not_closed
#print axioms QLF.ChemicalRepresentation.colour_cycle_weights_differ
#print axioms QLF.ChemicalRepresentation.no_lepton_closes_proton
#print axioms QLF.ChemicalRepresentation.closed_hydrogen_closes
#print axioms QLF.ChemicalRepresentation.closed_proton_colour_weights
#print axioms QLF.ChemicalRepresentation.gauge_coupling_colour_blind
#print axioms QLF.ColourBlindCoupling.colour_blind_iff_gauge
#print axioms QLF.ColourBlindCoupling.colour_blind_preserves_zero
#print axioms QLF.RogueFocusing.perfect_focus_iff_gauge
#print axioms QLF.RogueFocusing.closed_block_focuses
#print axioms QLF.RogueFocusing.gauge_length_reweighting
#print axioms QLF.RogueFocusing.gauge_interleaved_eq
#print axioms QLF.RogueFocusing.cross_length_channel_lifted
#print axioms QLF.QuantumGrating.grating_lifts_some_zero_iff
#print axioms QLF.QuantumGrating.translation_protected_zero_survives
#print axioms QLF.QuantumGrating.lift_le_oscillation
#print axioms QLF.QuantumGrating.lipschitz_window_lift
#print axioms QLF.QuantumGrating.quasi_phase_matching
#print axioms QLF.QuantumGrating.balanced_grating_completes_only_closed
#print axioms QLF.QuantumGrating.grating_completes_at_most_one_length
#print axioms QLF.PolaronBranches.branch_iff
#print axioms QLF.PolaronBranches.attractive_exists
#print axioms QLF.PolaronBranches.zero_at_bath
#print axioms QLF.PolaronBranches.f_deriv
#print axioms QLF.NonAbelianGauss.noether
#print axioms QLF.NonAbelianGauss.gauss_covariant
#print axioms QLF.HiddenZeros.A4_zero
#print axioms QLF.HiddenZeros.A5_zero
#print axioms QLF.HiddenZeros.A5_near_zero
#print axioms QLF.HolographicBoundary.closure_iff_boundary_silent
#print axioms QLF.HolographicBoundary.every_prefix_closes
#print axioms QLF.HolographicBoundary.cutEntropy_le_area
#print axioms QLF.HolographicBoundary.nonlocal_pairs_break_area_law
#print axioms QLF.HolographicArea.light_cone
#print axioms QLF.HolographicArea.pair_range_le
#print axioms QLF.HolographicArea.horizon_area_law
#print axioms QLF.PlaquetteArea.holonomy_eq_area_parity
#print axioms QLF.PlaquetteArea.holonomy_eq_projected_areas
#print axioms QLF.PlaquetteArea.fold_eq_projected_phase
#print axioms QLF.LocalAreaLaw.local_area_law
#print axioms QLF.MetricSinglet.metric_is_singlet
#print axioms QLF.MetricSinglet.expect_twoBody
#print axioms QLF.MetricSinglet.product_annihilator_iff_singlet
#print axioms QLF.LatticeDivergence.latticeCalculus
#print axioms QLF.LatticeDivergence.lattice_einstein_field_equations
#print axioms QLF.LatticeDivergence.lattice_contracted_bianchi
#print axioms QLF.LatticeDivergence.einstein_divergence_free
#print axioms QLF.LatticeDivergence.conservation_of_field_equations
#print axioms QLF.LatticeDivergence.conservation_iff_constant_lambda
#print axioms QLF.LatticeDivergence.linearized_lattice_einstein_field_equations
#print axioms QLF.LatticeDivergence.linRicci_gauge_invariant
#print axioms QLF.LatticeRaychaudhuri.raychaudhuri_identity
#print axioms QLF.LatticeRaychaudhuri.horizonGauge_null_on_slice
#print axioms QLF.LatticeRaychaudhuri.focusing_eq_ricci_of_null_generators
#print axioms QLF.LatticeRaychaudhuri.horizon_raychaudhuri
#print axioms QLF.LatticeRaychaudhuri.first_arrow
#print axioms QLF.LatticeRaychaudhuri.einstein_from_clausius
#print axioms QLF.LatticeRaychaudhuri.einstein_from_clausius_8piG
#print axioms QLF.LatticeRaychaudhuri.delay_poisson
#print axioms QLF.CommonManifestation.same_distinctions_iff_equivalent_abstractions
#print axioms QLF.CommonManifestation.common_manifestation_unique
#print axioms QLF.CommonManifestation.manifestation_equivalence_transitive
#print axioms QLF.CommonManifestation.proportional_observables_equivalent
#print axioms QLF.CommonManifestation.independent_derivation_common_substrate
#print axioms QLF.CommonManifestation.manifestation_exception
#print axioms QLF.CommonManifestation.gravity_is_clock_rate_gradient
#print axioms QLF.CommonManifestation.gravity_iff_differential_delay
#print axioms QLF.CommonManifestation.gravity_relative_delay_same_distinctions
#print axioms QLF.CommonManifestation.uniform_delay_no_gravity
#print axioms QLF.CommonManifestation.curvature_without_delay
#print axioms QLF.CommonManifestation.frequency_period_same_distinctions
#print axioms QLF.CommonManifestation.energy_frequency_same_distinctions
#print axioms QLF.CommonManifestation.clock_energy_one_class
#print axioms QLF.CommonManifestation.gravity_is_frequency_gradient


/-! ## Paper I v0.3 — MO2 / QuantumLogic G1 anchors

These are the exact anchors proposed in Paper I v0.3 Appendix A.  The
`True := trivial` summary markers (`quantum_logic_summary`,
`MO2_is_quantum_logic`) are intentionally NOT anchored.  Baseline updates
require a reviewed `proof_trust.py --record` run; see Proof_Trust.md. -/

-- MO2: existing core theorems
#print axioms QLF.MO2.le_refl
#print axioms QLF.MO2.le_trans
#print axioms QLF.MO2.le_antisymm
#print axioms QLF.MO2.compl_involutive
#print axioms QLF.MO2.compl_antitone
#print axioms QLF.MO2.inf_compl_bot
#print axioms QLF.MO2.sup_compl_top
#print axioms QLF.MO2.orthomodular
#print axioms QLF.MO2.not_distributive

-- MO2: new lub/glb/absorption laws
#print axioms QLF.MO2.le_sup_left
#print axioms QLF.MO2.le_sup_right
#print axioms QLF.MO2.sup_le
#print axioms QLF.MO2.inf_le_left
#print axioms QLF.MO2.inf_le_right
#print axioms QLF.MO2.le_inf
#print axioms QLF.MO2.sup_inf_absorb
#print axioms QLF.MO2.inf_sup_absorb

-- QuantumLogic: existing core theorems
#print axioms QLF.QuantumLogic.le_refl
#print axioms QLF.QuantumLogic.le_trans
#print axioms QLF.QuantumLogic.le_antisymm
#print axioms QLF.QuantumLogic.compl_involutive
#print axioms QLF.QuantumLogic.compl_antitone
#print axioms QLF.QuantumLogic.inf_compl_bot
#print axioms QLF.QuantumLogic.sup_compl_top
#print axioms QLF.QuantumLogic.orthomodular
#print axioms QLF.QuantumLogic.not_distributive
#print axioms QLF.QuantumLogic.incompatibility_source

-- QuantumLogic: new lub/glb/absorption laws
#print axioms QLF.QuantumLogic.le_sup_left
#print axioms QLF.QuantumLogic.le_sup_right
#print axioms QLF.QuantumLogic.sup_le
#print axioms QLF.QuantumLogic.inf_le_left
#print axioms QLF.QuantumLogic.inf_le_right
#print axioms QLF.QuantumLogic.le_inf
#print axioms QLF.QuantumLogic.sup_inf_absorb
#print axioms QLF.QuantumLogic.inf_sup_absorb

/-! ## Paper I v0.3 — headline-claim anchors

Substantive theorem anchors for the claims in the paper's positive claims
table.  The `True := trivial` summary markers in these modules are NOT anchors. -/

-- Fine-structure alpha
#print axioms QLF.alpha_QLF_eq
#print axioms QLF.alpha_bare_eq
#print axioms QLF.AlphaBound.leadInv_eq
#print axioms QLF.AlphaBound.codata_in_exact_census_band
#print axioms QLF.AlphaBound.codata_residual_in_census_bracket
#print axioms QLF.AlphaRigidity.inverseAlpha_at_three
#print axioms QLF.AlphaRigidity.alpha_unique

-- m_p / m_e
#print axioms QLF.lenz_factor_eq
#print axioms QLF.mass_ratio_QLF_eq

-- g - 2
#print axioms QLF.a_e_QLF_eq_schwinger
#print axioms QLF.a_e_QLF_substrate
#print axioms QLF.g_factor_QLF_eq

-- Omega_Lambda
#print axioms QLF.Omega_Lambda_4_gauge_eq
#print axioms QLF.Omega_Lambda_0_gauge_eq
#print axioms QLF.only_2_gauge_matches_observed_Omega_Lambda

-- Dark matter / RAR
#print axioms QLF.mond_acceleration_horizon_form
#print axioms QLF.radialAccel_self_consistent
#print axioms QLF.MondScale.a0_is_hubble_per_closure_loop
#print axioms QLF.MondScale.a0_eq_c_times_cyclic_rate
#print axioms QLF.rar_is_free_energy_balance

-- Mercury perihelion
#print axioms QLF.perihelion_advance_per_century_eq
#print axioms QLF.perihelion_advance_form_equivalence

-- Alpha cannot drift (kill-condition anchor)
#print axioms QLF.Discoveries2026.alpha_cannot_drift
#print axioms QLF.Discoveries2026.countable_valued_cannot_drift
#print axioms QLF.Discoveries2026.history_reading_cannot_drift
#print axioms QLF.no_cosmological_drift_of_alpha
#print axioms QLF.alpha_constant_of_dim_fixed

-- Born rule: `QLF.BornFromWays.born_from_ways` and `assignment_unique` are
-- already anchored in the BornFromWays section above; do not duplicate them.

-- Strong CP / no axion (kill-condition anchor)
#print axioms QLF.theta_zero_on_closure

-- CPT / antiparticle time mirror (kill-condition anchors)
#print axioms QLF.Discoveries2026.antiparticle_length
#print axioms QLF.Discoveries2026.charge3W_antiparticle
#print axioms QLF.Majorana.neutrino_majorana

-- The rest of QLF_Discoveries2026 (Discoveries_2026.md, Parts I and II)
#print axioms QLF.Discoveries2026.windowed_neutron_zero
#print axioms QLF.Discoveries2026.junction_beta_decay
#print axioms QLF.Discoveries2026.junction_antiproton
#print axioms QLF.Discoveries2026.baryon_charge_ladder
#print axioms QLF.Discoveries2026.baryon_ladder_junction
#print axioms QLF.Discoveries2026.doubly_charmed
#print axioms QLF.Discoveries2026.countBalanced_append_iff
#print axioms QLF.Discoveries2026.forced_sharing
#print axioms QLF.Discoveries2026.vector_pair_shared
#print axioms QLF.Discoveries2026.collide_perm
#print axioms QLF.Discoveries2026.collide_involutive
#print axioms QLF.Discoveries2026.run_perm
#print axioms QLF.Discoveries2026.run_count
#print axioms QLF.Discoveries2026.run_conserved
#print axioms QLF.Discoveries2026.alt_compensated
#print axioms QLF.Discoveries2026.alt_nonzero
#print axioms QLF.Discoveries2026.alt_inversion_even
#print axioms QLF.Discoveries2026.alt_swap_odd
#print axioms QLF.Discoveries2026.dwave_forced
#print axioms QLF.Discoveries2026.uniform_not_swap_odd
#print axioms QLF.Discoveries2026.pairs_balanced
#print axioms QLF.Discoveries2026.pairs_length
#print axioms QLF.Discoveries2026.flavour_ratio_mu_tau
#print axioms QLF.Discoveries2026.count_map_conj
#print axioms QLF.Discoveries2026.count_antiparticle
#print axioms QLF.Discoveries2026.mirror_closes
#print axioms QLF.Discoveries2026.sigma_x_ne_one
#print axioms QLF.Discoveries2026.period_doubling
#print axioms QLF.Discoveries2026.alt_counts
#print axioms QLF.Discoveries2026.alt_spatial_zero
#print axioms QLF.Discoveries2026.ring_closes_iff_even
#print axioms QLF.Discoveries2026.critical_mass_floor
#print axioms QLF.Discoveries2026.gim_shift
#print axioms QLF.Discoveries2026.gim_degenerate
#print axioms QLF.Discoveries2026.density_maximum
#print axioms QLF.Discoveries2026.no_anomaly_single
#print axioms QLF.Discoveries2026.vortex_speed_unbounded
#print axioms QLF.Discoveries2026.tick_error_bounded
#print axioms QLF.Discoveries2026.random_walk_unbounded

/-! ## QLF_Manifestation — orientation, isolation, unbounded closures, distance = delay, proton

These anchors are added by PR #226 and reviewed in the 319-anchor baseline. -/

#print axioms QLF.Manifestation.completion_net_determined
#print axioms QLF.Manifestation.isolated_iff_closed
#print axioms QLF.Manifestation.isolation_interleaved
#print axioms QLF.Manifestation.closed_insertion_is_phase
#print axioms QLF.Manifestation.closures_unbounded
#print axioms QLF.Manifestation.prime_closure_every_length
#print axioms QLF.Manifestation.distance_eq_delay
#print axioms QLF.Manifestation.same_niches_iff_sameNet
#print axioms QLF.Manifestation.rearrangement_neutral
#print axioms QLF.Manifestation.short_closures_unwound
#print axioms QLF.Manifestation.proton_simplest_isolated_imbalance
#print axioms QLF.Manifestation.proton_ways_unbounded

/-! ## Conservative-return and tensor-return anchors

These anchors are added by PR #230. They are the toy conservative-return
interface, the finite Born return, the trigger/quotient structures, and the
tensor quotient return. They are part of the 343-anchor baseline. -/

#print axioms QLF.StrangeLoop.conservative_return
#print axioms QLF.StrangeLoop.return_forward
#print axioms QLF.StrangeLoop.F_preserves_le
#print axioms QLF.StrangeLoop.R_preserves_le
#print axioms QLF.StrangeLoop.F_preserves_sup
#print axioms QLF.StrangeLoop.F_preserves_inf
#print axioms QLF.StrangeLoop.F_preserves_compl

#print axioms QLF.StrangeLoop.refinement_return
#print axioms QLF.StrangeLoop.born_return
#print axioms QLF.StrangeLoop.born_two_thirds_return

#print axioms QLF.ConservativeReturn.conservative_return
#print axioms QLF.ConservativeReturn.F_closed
#print axioms QLF.ConservativeReturn.count_recovered
#print axioms QLF.ConservativeReturn.phase_recovered
#print axioms QLF.ConservativeReturn.F_invariants
#print axioms QLF.ConservativeReturn.toyTrigger_exists
#print axioms QLF.ConservativeReturn.toyTrigger_composite
#print axioms QLF.ConservativeReturn.toyQuotientTrigger_exists
#print axioms QLF.ConservativeReturn.no_event_cycle

#print axioms QLF.TensorConservativeReturn.tensor_conservative_return
#print axioms QLF.TensorConservativeReturn.tensorTrigger_exists
#print axioms QLF.TensorConservativeReturn.class_of_step
#print axioms QLF.TensorConservativeReturn.F_injective
#print axioms QLF.TensorConservativeReturn.R_forward
#print axioms QLF.ObservationalEquivalence.obsEquiv_iff_pairEquiv
#print axioms QLF.ObservationalEquivalence.pairEquiv_of_completion_test
#print axioms QLF.ObservationalEquivalence.separating_test_is_zfa
#print axioms QLF.ObservationalEquivalence.closesWith_completion
#print axioms QLF.ObservationalEquivalence.bareEquiv_iff_projective
#print axioms QLF.ObservationalEquivalence.phase_is_needed
#print axioms QLF.ObservationalEquivalence.foldPair_append
#print axioms QLF.ObservationalEquivalence.foldPair_ne_zero
#print axioms QLF.ObservationalEquivalence.obsTrigger_exists
#print axioms QLF.ObservationalEquivalence.obsEquiv_iff_exists_bisim
#print axioms QLF.ObservationalEquivalence.bisim_le_pairEquiv
#print axioms QLF.ObservationalEquivalence.pairEquiv_isBisim
#print axioms QLF.ObservationalEquivalence.one_closure_decides
#print axioms QLF.ObservationalEquivalence.exists_first_closure
#print axioms QLF.ObservationalEquivalence.first_closure_decides
#print axioms QLF.ObservationalEquivalence.obs_conservative_return
#print axioms QLF.FirstReturn.prime_event_reciprocal_open
#print axioms QLF.PossibilityGrowth.closures_exponential
#print axioms QLF.PossibilityGrowth.DTree.search_must_query_all
#print axioms QLF.PossibilityGrowth.closure_search_lower_bound
#print axioms QLF.PossibilityGrowth.DTree.randomized_worst_witness
#print axioms QLF.PossibilityGrowth.closure_randomized_search
#print axioms QLF.FirstReturn.at_least_quarter_never_closes
#print axioms QLF.SignedCensusSign.signed_census_floor
#print axioms QLF.SignedCensusSign.signed_census_ne_zero
#print axioms QLF.SignedCensusSign.signed_census_pos_of_even
#print axioms QLF.SignedCensusSign.signed_census_neg_of_odd
#print axioms QLF.SignedCensusSign.filter_straight
#print axioms QLF.SignedCensusGrowth.signed_census_formula
#print axioms QLF.SignedCensusGrowth.S_values
#print axioms QLF.SignedCensusGrowth.S_le
#print axioms QLF.SignedCensusGrowth.S_ge
#print axioms QLF.SignedCensusGrowth.signed_census_growth
#print axioms QLF.SignedCensusGrowth.edge_sq
#print axioms QLF.SignedCensusGrowth.coherent_share_tendsto_zero
#print axioms QLF.SignedCensusGrowth.excess_coherence_tendsto_atTop
#print axioms QLF.SignedCensusGrowth.spatial_sq
#print axioms QLF.MirrorDepth.depth_antiparticle
#print axioms QLF.MirrorDepth.mirror_depth_eq
#print axioms QLF.MirrorDepth.mirror_depth_gap_le
#print axioms QLF.MirrorDepth.mirror_depth_gap_sharp
#print axioms QLF.CavityWalls.waysIn_le_ways
#print axioms QLF.CavityWalls.amp_silent_zero
#print axioms QLF.CavityWalls.ampIn_eq_amp
#print axioms QLF.CavityWalls.ampIn_eq_waysIn
#print axioms QLF.CavityWalls.signed_census_counts_quiet_closures
#print axioms QLF.CavityWalls.silent_wall
#print axioms QLF.CavityWalls.quiet_wall_le_free
#print axioms QLF.CavityBound.energy_le
#print axioms QLF.CavityBound.ampIn_le_edge
#print axioms QLF.CavityBound.cavity_gain_polynomial
#print axioms QLF.CavityBound.cavity_return_sign
#print axioms QLF.CavityBound.cavity_average_le_free

#print axioms QLF.RelativityScale.step_census_frame_dependent
#print axioms QLF.RelativityScale.covariance_isotropic
#print axioms QLF.RelativityScale.anisotropy_ratio
#print axioms QLF.RelativityScale.boost_not_euclidean
#print axioms QLF.LorentzSymbol.characteristic_isotropic
#print axioms QLF.LorentzSymbol.census_symbol
#print axioms QLF.LorentzSymbol.symbol_eq_form
#print axioms QLF.LorentzSymbol.symbol_det
#print axioms QLF.LorentzSymbol.symbol_light_cone
#print axioms QLF.LorentzSymbol.quadratic_form_frame_invariant
#print axioms QLF.LorentzSymbol.diagonal_light_superluminal
#print axioms QLF.LorentzSymbol.marginal_uniform
#print axioms QLF.LorentzSymbol.marginal_normalized
#print axioms QLF.LorentzSymbol.marginal_proportional_iff
#print axioms QLF.LorentzSymbol.joint_symbol_swap
#print axioms QLF.BoostCovariance.shell_taylor
#print axioms QLF.BoostCovariance.onShell_minkowski
#print axioms QLF.BoostCovariance.shell_lorentz_invariant
#print axioms QLF.BoostCovariance.shell_boost_invariant
#print axioms QLF.BoostCovariance.diracWalk_boost_covariant

-- Interacting kinematics (conditional): exact conservation at long wavelength, elementary umklapp.
-- Tree-level kinematics only; amplitudes, loops and pair creation as strand number stay open.
#print axioms QLF.InteractingKinematics.no_umklapp
#print axioms QLF.InteractingKinematics.umklapp_needs_short_wave
#print axioms QLF.InteractingKinematics.umklapp_leg_bound
#print axioms QLF.InteractingKinematics.soft_umklapp
#print axioms QLF.InteractingKinematics.map_exactConserving
#print axioms QLF.InteractingKinematics.process_boost_covariant
#print axioms QLF.InteractingKinematics.walk_leg_onShell
#print axioms QLF.InteractingKinematics.umklapp_x_not_covariant
#print axioms QLF.InteractingKinematics.umklapp_t_not_covariant
#print axioms QLF.InteractingKinematics.twoBody_translation_commute
#print axioms QLF.InteractingKinematics.twoBody_conserves_momentum
#print axioms QLF.InteractingKinematics.char_unique
#print axioms QLF.InteractingKinematics.momChar_eq
#print axioms QLF.InteractingKinematics.twoBody_lattice_conservation
#print axioms QLF.InteractingKinematics.scattering_latticeConserving

-- Stage 4a: the frame-comparison map's algebra; amplitude covariance is numerical only.
#print axioms QLF.BoostStates.chiral_mul
#print axioms QLF.BoostStates.chiral_one
#print axioms QLF.BoostStates.handed_eq_chiral
#print axioms QLF.BoostStates.beta_chiral_beta
#print axioms QLF.BoostStates.chiralAct_one
#print axioms QLF.BoostStates.chiralAct_mul
#print axioms QLF.BoostStates.inv_neg_two
#print axioms QLF.BoostStates.chiralAct_neg
#print axioms QLF.BoostStates.chiralAct_chirality
#print axioms QLF.BoostStates.chiralAct_of_unitary
#print axioms QLF.BoostStates.massStep_add
#print axioms QLF.BoostStates.halfWalk_eq_conj
#print axioms QLF.BoostStates.halfWalk_unitary
#print axioms QLF.BoostStates.halfWalk_dispersion
#print axioms QLF.BoostStates.dirac_boostZ_covariant
#print axioms QLF.BoostAmplitudes.chiral_conjTranspose
#print axioms QLF.BoostAmplitudes.beta_mul_chiral
#print axioms QLF.BoostAmplitudes.scalar_bilinear_invariant
#print axioms QLF.BoostAmplitudes.scalar_vertex_invariant
#print axioms QLF.BoostAmplitudes.chiralAct_boostZ
#print axioms QLF.BoostAmplitudes.blind_density_entry
#print axioms QLF.BoostAmplitudes.blind_density_not_invariant
#print axioms QLF.BoostAmplitudes.blind_vertex_not_invariant
#print axioms QLF.SpinorContact.spinorStep_of_scalar
#print axioms QLF.SpinorContact.spinorStep_translation_commute
#print axioms QLF.SpinorContact.spinorStep_conserves_momentum
#print axioms QLF.SpinorContact.spinorStep_lattice_conservation
#print axioms QLF.SpinorContact.scalarCoin_unitary
#print axioms QLF.SpinorContact.scalarContact_unitary
#print axioms QLF.HalfStepReversal.handed_neg
#print axioms QLF.HalfStepReversal.massStep_neg
#print axioms QLF.HalfStepReversal.halfWalk_reversal
#print axioms QLF.HalfStepReversal.halfWalk_reversal_inv
#print axioms QLF.SharedPairSign.splitPair_singlet_sign
#print axioms QLF.SharedPairSign.splitPair_singlet_relative_sign
#print axioms QLF.PiDoubler.realStep_sq
#print axioms QLF.PiDoubler.realWalk_shift_z
#print axioms QLF.PiDoubler.realWalk_shift_z_sub
#print axioms QLF.PiDoubler.handed_shift_z
#print axioms QLF.PiDoubler.halfWalk_shift_z
#print axioms QLF.PiDoubler.diracWalk_shift_z
#print axioms QLF.PiDoubler.halfWalk_shift_z_eigen
#print axioms QLF.PiDoubler.halfWalk_sq_shift_z
#print axioms QLF.PiDoubler.diracWalk_sq_shift_z
#print axioms QLF.PiDoubler.halfWalk_sq_shift_z_eigen

-- Clock/redshift algebra only; physical selection and return remain open.
#print axioms QLF.ClockRedshift.ratio_self
#print axioms QLF.ClockRedshift.ratio_pos
#print axioms QLF.ClockRedshift.ratio_composition
#print axioms QLF.ClockRedshift.redshift_composition
#print axioms QLF.ClockRedshift.common_rescaling
#print axioms QLF.ClockRedshift.residual_factor_unique
#print axioms QLF.ClockRedshift.positive_factorization_not_unique
#print axioms QLF.ClockRedshift.free_clock_scale_hits_any_age
#print axioms QLF.ClockRedshift.lapse_rate_return

-- Finite accessible records only; no physical clock or causal bridge.
#print axioms QLF.ClockDomains.canonical_admissible
#print axioms QLF.ClockDomains.extendedLeft_admissible
#print axioms QLF.ClockDomains.extendedRight_admissible
#print axioms QLF.ClockDomains.alternative_completions
#print axioms QLF.ClockDomains.counterparts_distinct
#print axioms QLF.ClockDomains.records_equal
#print axioms QLF.ClockDomains.records_distinct
#print axioms QLF.ClockDomains.accessible_nonconstant
#print axioms QLF.ClockDomains.collision_blocks_reconstruction
#print axioms QLF.ClockDomains.no_exact_reconstruction
#print axioms QLF.ClockDomains.prescribed_counterpart_reconstructible

-- Paired local clocks and the candidate map J: finite algebra and counts only;
-- no physical time reversal, antimatter identification or age map.
#print axioms QLF.ClockPairing.J_involutive
#print axioms QLF.ClockPairing.J_admissible
#print axioms QLF.ClockPairing.J_lengths
#print axioms QLF.ClockPairing.J_fixed_iff
#print axioms QLF.ClockPairing.strict_admissible
#print axioms QLF.ClockPairing.canonical_fixed
#print axioms QLF.ClockPairing.J_not_fixed_point_free
#print axioms QLF.ClockPairing.J_fixed_lengths
#print axioms QLF.ClockPairing.fixedOfLength_length
#print axioms QLF.ClockPairing.fixedOfLength_nodup
#print axioms QLF.ClockPairing.census_one_one
#print axioms QLF.ClockPairing.census_two_two
#print axioms QLF.ClockPairing.extendedLeft_not_strict
#print axioms QLF.ClockPairing.extendedRight_not_strict
#print axioms QLF.ClockPairing.strict_unique
#print axioms QLF.ClockPairing.strict_no_collision
#print axioms QLF.ClockPairing.fiber_up_one
#print axioms QLF.ClockPairing.fiber_up_three
#print axioms QLF.ClockPairing.charge3W_reverse
#print axioms QLF.ClockPairing.charge3W_dagger
#print axioms QLF.ClockPairing.charge3W_balanced
#print axioms QLF.ClockPairing.admissible_label_opposite
#print axioms QLF.ClockPairing.J_label
#print axioms QLF.ClockPairing.reversal_label
#print axioms QLF.ClockPairing.dagger_tick
#print axioms QLF.ClockPairing.J_duration
#print axioms QLF.ClockPairing.J_equal_durations
#print axioms QLF.ClockPairing.reversal_duration
#print axioms QLF.ClockPairing.swap_duration

-- Interventions on the counterpart and the age-map interface: the record
-- signals through length; the bare age interface excludes nothing.
#print axioms QLF.ClockIntervention.perm_admissible
#print axioms QLF.ClockIntervention.perm_record
#print axioms QLF.ClockIntervention.length_preserving_record
#print axioms QLF.ClockIntervention.fiber_up_three_classes
#print axioms QLF.ClockIntervention.insert_pair_admissible
#print axioms QLF.ClockIntervention.insert_pair_record
#print axioms QLF.ClockIntervention.record_signals
#print axioms QLF.ClockIntervention.channel_unbounded
#print axioms QLF.ClockIntervention.balanced_length_even
#print axioms QLF.ClockIntervention.admissible_parity
#print axioms QLF.ClockIntervention.parity_record_no_signal
#print axioms QLF.ClockIntervention.ageMap_nonempty
#print axioms QLF.ClockIntervention.ageMap_hits_any
#print axioms QLF.ClockIntervention.half_total_iff
#print axioms QLF.ClockIntervention.strict_half_total
#print axioms QLF.ClockIntervention.half_total_not_forced
#print axioms QLF.ClockIntervention.equal_durations_not_fixed

-- MrE update for one binary observation (#221): expected gain ≤ log 2, Bayes = unique MrE.
#print axioms QLF.MrEUpdate.eig_le_log_two
#print axioms QLF.MrEUpdate.eig_eq_expected_kl
#print axioms QLF.MrEUpdate.eig_eq_log_two_iff
#print axioms QLF.MrEUpdate.pointwise_bound_false
#print axioms QLF.MrEUpdate.mre_update_unique
#print axioms QLF.MrEUpdate.mre_update_unique_on_support
#print axioms QLF.MrEUpdate.unrestricted_objective_fails
#print axioms QLF.MrEUpdate.prior_unique_minimizer
#print axioms QLF.MrEUpdate.sequential_update
#print axioms QLF.GuptaPrefixClock.inverse_period_ratio
#print axioms QLF.GuptaPrefixClock.prefix_lapse_le_one
#print axioms QLF.GuptaPrefixClock.gupta_past_prefix_obstruction

-- Readout criterion: general exponential-sum linear algebra, no QLF axiom.
#print axioms QLF.ReadoutCriterion.terms_tendsto_zero
#print axioms QLF.ReadoutCriterion.readout_tendsto_iff
#print axioms QLF.ReadoutCriterion.readout_summable_iff
#print axioms QLF.ReadoutCriterion.amplitude_exists_iff

-- Closure uncertainty U1, D3T phase/axis clauses, co-incidence CO0: no QLF axiom.
#print axioms QLF.ClosureUncertainty.completions_sublist_of_context
#print axioms QLF.ClosureUncertainty.WIn_mono
#print axioms QLF.DiversityPhase.twistMatrixFold_append
#print axioms QLF.DiversityPhase.prefix_fold_determines_phase
#print axioms QLF.DiversityPhase.stream_folds_miss_interleaving
#print axioms QLF.DiversityPhase.axis_match_of_countBalanced_append
#print axioms QLF.CoincidenceTrivial.co0_trivial_split

-- Assembly index, flat sector, stage 1 (#264): no QLF axiom.
#print axioms QLF.AssemblyIndex.assemblyIndex_le_length_sub_one
#print axioms QLF.AssemblyIndex.reuse_saves_a_join
#print axioms QLF.AssemblyIndex.assemblyIndex_le_closed
#print axioms QLF.AssemblyIndex.assemblyIndexClosed_le_length_sub_one
#print axioms QLF.AssemblyIndex.libIndex_mono
#print axioms QLF.AssemblyIndex.libIndex_of_mem
#print axioms QLF.AssemblyIndex.strict_gap_up4
#print axioms QLF.AssemblyIndex.assemblyIndex_lt_closed_up4
#print axioms QLF.AssemblyIndex.upPotential_le

-- Double slit in time (Double_Slit.md §6): no QLF axiom.
#print axioms QLF.TimeDoubleSlit.normSq_expI
#print axioms QLF.TimeDoubleSlit.time_is_twoPath
#print axioms QLF.TimeDoubleSlit.space_is_twoPath
#print axioms QLF.TimeDoubleSlit.space_time_duality
#print axioms QLF.TimeDoubleSlit.twoPath_eq_born
#print axioms QLF.TimeDoubleSlit.twoPath_fringe_term
#print axioms QLF.TimeDoubleSlit.twoPath_expand
#print axioms QLF.TimeDoubleSlit.twoPath_periodic
#print axioms QLF.TimeDoubleSlit.time_fringe_period
#print axioms QLF.TimeDoubleSlit.twoPath_equal
#print axioms QLF.TimeDoubleSlit.time_dark_fringe
#print axioms QLF.TimeDoubleSlit.time_bright_fringe
#print axioms QLF.TimeDoubleSlit.single_time_slit_flat
#print axioms QLF.TimeDoubleSlit.time_shift_iff
#print axioms QLF.TimeDoubleSlit.space_shift_iff
#print axioms QLF.TimeDoubleSlit.time_reciprocity
#print axioms QLF.TimeDoubleSlit.space_reciprocity
#print axioms QLF.TimeDoubleSlit.interval_null
#print axioms QLF.TimeDoubleSlit.interval_eq_zero_iff
#print axioms QLF.TimeDoubleSlit.light_cone_duality
#print axioms QLF.TimeDoubleSlit.off_cone_distinguishable
#print axioms QLF.TimeDoubleSlit.reversed_amp
#print axioms QLF.TimeDoubleSlit.time_reversed_perspective
#print axioms QLF.TimeDoubleSlit.relPhase_global
#print axioms QLF.TimeDoubleSlit.relPhase_reversed
#print axioms QLF.TimeDoubleSlit.reversed_relPhase_differs
#print axioms QLF.TimeDoubleSlit.reverse_is_negative_frequency
#print axioms QLF.TimeDoubleSlit.marked_coherent
#print axioms QLF.TimeDoubleSlit.marked_expand
#print axioms QLF.TimeDoubleSlit.marked_orthogonal
#print axioms QLF.TimeDoubleSlit.marked_visibility_bound
#print axioms QLF.TimeDoubleSlit.tick_amp_phase
#print axioms QLF.TimeDoubleSlit.tick_conservation
#print axioms QLF.TimeDoubleSlit.mu4_pattern

-- Locality (issue #315): tick reading, shared closure across spacelike endpoints,
-- perspective locality, no-signalling and the Bell audit. No QLF axiom.
#print axioms QLF.LocalityDefinitions.tick_causal
#print axioms QLF.LocalityDefinitions.closure_timelike
#print axioms QLF.LocalityDefinitions.straight_run_null
#print axioms QLF.LocalityDefinitions.null_not_closed
#print axioms QLF.LocalityDefinitions.tick_reading_nondegenerate
#print axioms QLF.LocalityDefinitions.zero_displacement_degenerate
#print axioms QLF.LocalityDefinitions.pair_shared_closure
#print axioms QLF.LocalityDefinitions.pair_endpoints_spacelike
#print axioms QLF.LocalityDefinitions.no_history_connects
#print axioms QLF.LocalityDefinitions.null_legs_from_one_event
#print axioms QLF.LocalityDefinitions.reachable_causal
#print axioms QLF.LocalityDefinitions.causal_not_reachable
#print axioms QLF.LocalityDefinitions.prefixSpacelike_not_spacelike
#print axioms QLF.LocalityDefinitions.shared_closure_vs_reachable
#print axioms QLF.LocalityDefinitions.null_lorentz_invariant
#print axioms QLF.LocalityDefinitions.census_postselection_signals
#print axioms QLF.PerspectiveLocality.jointFold_factorizes
#print axioms QLF.PerspectiveLocality.fold_unitary
#print axioms QLF.PerspectiveLocality.local_expectation_local
#print axioms QLF.PerspectiveLocality.perspective_locality
#print axioms QLF.PerspectiveLocality.perspective_locality_nontrivial
#print axioms QLF.PerspectiveLocality.no_signalling
#print axioms QLF.PerspectiveLocality.singlet_outcome_dependent
#print axioms QLF.PerspectiveLocality.locality_profile
#print axioms QLF.PerspectiveLocality.probT_nonneg
#print axioms QLF.PerspectiveLocality.probT_sum
#print axioms QLF.PerspectiveLocality.no_signalling_typed
#print axioms QLF.PerspectiveLocality.chsh_factorizable_le
#print axioms QLF.PerspectiveLocality.no_factorizable_model

-- QLF_SubstrateMeasure: a closure-census measure with local quantum statistics (issue #318)
#print axioms QLF.SubstrateMeasure.census_eq_dot
#print axioms QLF.SubstrateMeasure.selfCensus_eq_zero_iff
#print axioms QLF.SubstrateMeasure.census_sq_le
#print axioms QLF.SubstrateMeasure.corr_rec
#print axioms QLF.SubstrateMeasure.corr_abs_le
#print axioms QLF.SubstrateMeasure.mu_nonneg
#print axioms QLF.SubstrateMeasure.mu_sum
#print axioms QLF.SubstrateMeasure.no_signalling_substrate
#print axioms QLF.SubstrateMeasure.marginal_setting_independent
#print axioms QLF.SubstrateMeasure.corr_is_expectation
#print axioms QLF.SubstrateMeasure.p6_repaired
#print axioms QLF.SubstrateMeasure.alphabet_chsh_int
#print axioms QLF.SubstrateMeasure.alphabet_chsh_le_two
#print axioms QLF.SubstrateMeasure.two_way_chsh
#print axioms QLF.SubstrateMeasure.two_way_exceeds_classical
#print axioms QLF.SubstrateMeasure.corr_of_act
#print axioms QLF.SubstrateMeasure.act_replicate
#print axioms QLF.SubstrateMeasure.corr_scale
#print axioms QLF.SubstrateMeasure.mu_scale
#print axioms QLF.SubstrateMeasure.pairSign_trace
#print axioms QLF.SubstrateMeasure.census_trace
#print axioms QLF.SubstrateMeasure.corr_bridge
#print axioms QLF.SubstrateMeasure.probT_bridge
#print axioms QLF.SubstrateMeasure.settingMatrix_sq
#print axioms QLF.SubstrateMeasure.probT_eq_mu

-- QLF_TimeReversalPerspective: the time-reversed universe exists by perspective
#print axioms QLF.TimeReversalPerspective.timeReverse_interval
#print axioms QLF.TimeReversalPerspective.boost_interval
#print axioms QLF.TimeReversalPerspective.split_by_perspective
#print axioms QLF.TimeReversalPerspective.spacelike_order_by_perspective
#print axioms QLF.TimeReversalPerspective.timelike_order_invariant
#print axioms QLF.TimeReversalPerspective.null_order_invariant
#print axioms QLF.TimeReversalPerspective.boost_null_iff
#print axioms QLF.TimeReversalPerspective.timeReverse_null_iff
#print axioms QLF.TimeReversalPerspective.timeReverse_not_a_boost
#print axioms QLF.TimeReversalPerspective.no_congruence_reverses_time
#print axioms QLF.TimeReversalPerspective.reverse_closure_iff
#print axioms QLF.TimeReversalPerspective.dagger_closure_iff
#print axioms QLF.TimeReversalPerspective.J_admissible_iff
#print axioms QLF.TimeReversalPerspective.reversed_census_is_census
#print axioms QLF.TimeReversalPerspective.self_reversed_exists
#print axioms QLF.TimeReversalPerspective.reversed_reading_distinct
#print axioms QLF.TimeReversalPerspective.handednessOn_reverse
#print axioms QLF.TimeReversalPerspective.handednessOn_dagger
#print axioms QLF.TimeReversalPerspective.reversed_tick_opposite_handedness
#print axioms QLF.TimeReversalPerspective.closure_totals_blind
#print axioms QLF.TimeReversalPerspective.reversal_vs_dagger_differ
#print axioms QLF.TimeReversalPerspective.readingBy_involutive
#print axioms QLF.TimeReversalPerspective.readingBy_false
#print axioms QLF.TimeReversalPerspective.readingBy_true
#print axioms QLF.TimeReversalPerspective.handednessOn_readingBy
#print axioms QLF.TimeReversalPerspective.readingBy_closure_iff
#print axioms QLF.TimeReversalPerspective.every_reading_is_the_census
#print axioms QLF.TimeReversalPerspective.sixteen_reversed_readings
#print axioms QLF.TimeReversalPerspective.selection_identifiable
#print axioms QLF.TimeReversalPerspective.reading_has_unique_history
#print axioms QLF.TimeReversalPerspective.readingBy_eq_of_agree
#print axioms QLF.TimeReversalPerspective.selectors_coincide_on_empty
#print axioms QLF.TimeReversalPerspective.joint_recovery_fails
#print axioms QLF.ControlledUnitary.su2_euler
#print axioms QLF.ControlledUnitary.abc_decomposition
#print axioms QLF.ControlledUnitary.unitary_eq_phase_smul_su2
#print axioms QLF.ControlledUnitary.controlled_eq_abc
#print axioms QLF.ControlledUnitary.controlled_unitary_eq
#print axioms QLF.ControlledUnitary.su2_three_commutators
#print axioms QLF.TwoLevelUnitary.givens_exists
#print axioms QLF.TwoLevelUnitary.clear_column
#print axioms QLF.TwoLevelUnitary.row_of_column
#print axioms QLF.TwoLevelUnitary.supported_mem_closure
#print axioms QLF.TwoLevelUnitary.unitary_mem_closure_twoLevel
#print axioms QLF.TwoLevelUnitary.unitary_eq_prod_twoLevel
#print axioms QLF.Barenco.lift_mul
#print axioms QLF.Barenco.onQubit_apply
#print axioms QLF.Barenco.cnot_apply
#print axioms QLF.Barenco.ctrl_comm
#print axioms QLF.Barenco.ctrl_single_su2
#print axioms QLF.Barenco.ctrl_phase_switch
#print axioms QLF.Barenco.ctrl_mem
#print axioms QLF.Barenco.flip_isPerm
#print axioms QLF.Barenco.cnot_isPerm
#print axioms QLF.Barenco.pair_allOnes_mem
#print axioms QLF.Barenco.pair_mem
#print axioms QLF.Barenco.pair_cnot_mem
#print axioms QLF.Barenco.twoLevel_mem_circuits
#print axioms QLF.Barenco.universality
#print axioms QLF.Barenco.universality_list
#print axioms QLF.Barenco.circuits_eq_unitary
#print axioms QLF.Barenco.cnot_eq_h_cz_h
#print axioms QLF.Barenco.cz_eq_diagonal
#print axioms QLF.Barenco.cz_symm
#print axioms QLF.Barenco.eq_diagonal_of_signs
#print axioms QLF.Barenco.eq_cz_of_sign_table
#print axioms QLF.Barenco.universality_cz
#print axioms QLF.Barenco.onQubit_mul_apply
#print axioms QLF.Barenco.onQubit_comm
#print axioms QLF.BlackHoleInfall.freefall_proper_time
#print axioms QLF.BlackHoleInfall.static_exists_iff
#print axioms QLF.BlackHoleInfall.fall_time_finite
#print axioms QLF.BlackHoleInfall.infaller_horizon_lt_position
#print axioms QLF.BlackHoleInfall.infaller_horizon_strictMono
#print axioms QLF.BlackHoleInfall.infaller_horizon_tendsto_zero
#print axioms QLF.BlackHoleInfall.infaller_horizon_tendsto_rs
#print axioms QLF.BlackHoleInfall.tidal_at_horizon_tendsto_zero
#print axioms QLF.BlackHoleInfall.horizonOmega_le
#print axioms QLF.BlackHoleInfall.horizonOmega_tendsto_zero
#print axioms QLF.BlackHoleInfall.kerr_two_horizons
#print axioms QLF.BlackHoleInfall.evaporated_iff
#print axioms QLF.BlackHoleInfall.last_half_eighth
#print axioms QLF.RelativisticRocket.properVelocity_eq_one_iff
#print axioms QLF.RelativisticRocket.earthTime_at_light
#print axioms QLF.RelativisticRocket.coordSpeed_at_light
#print axioms QLF.RelativisticRocket.earthDist_shipTime_to_reach
#print axioms QLF.RelativisticRocket.shipTime_to_reach_le
#print axioms QLF.RelativisticRocket.earth_signal_reaches_iff
#print axioms QLF.RelativisticRocket.emitTime_hasDerivAt
#print axioms QLF.RelativisticRocket.redshift_limit_iff
#print axioms QLF.BlackHoleInfall.escape_possible_iff_radius
#print axioms QLF.BlackHoleInfall.inside_all_inward
#print axioms QLF.BlackHoleInfall.thrust_works
#print axioms QLF.BlackHoleInfall.own_horizon_below
#print axioms QLF.BlackHoleInfall.interiorStretch_half
#print axioms QLF.BlackHoleInfall.interiorVolumeRate_sq_le
#print axioms QLF.BlackHoleInfall.interiorVolumeRate_sq_max
#print axioms QLF.RelativisticRocket.arrivalTime_hasDerivAt
#print axioms QLF.RelativisticRocket.mutual_redshift
#print axioms QLF.RelativisticRocket.inertial_redshift_horizon

/-! ## Closure depth as intrinsic logical time (`QLF_ClosureDepthTime`) -/

#print axioms QLF.ClosureDepthTime.firstPassageAt_iff_maxExcursion
#print axioms QLF.ClosureDepthTime.no_first_passage_gauge
#print axioms QLF.ClosureDepthTime.same_census_different_latency
#print axioms QLF.ClosureDepthTime.census_cannot_determine_first_passage
#print axioms QLF.ClosureDepthTime.latency_spectrum_exact
#print axioms QLF.ClosureDepthTime.least_capacity_iff_firstPassageAt
#print axioms QLF.ClosureDepthTime.closes_iff_latency_fits
#print axioms QLF.ClosureDepthTime.listening_countdown
#print axioms QLF.ClosureDepthTime.closure_event_atomic
#print axioms QLF.ClosureDepthTime.balanced_yet_deep

-- Issue #11 Planck-dispersion prediction and RC0 (Planck_Dispersion_Prediction.md)
#print axioms QLF.WalkDispersionBound.walk_axis_exact
#print axioms QLF.WalkDispersionBound.walk_face_subluminal
#print axioms QLF.WalkDispersionBound.walk_body_subluminal
#print axioms QLF.WalkDispersionBound.walk_body_deficit_bounded
#print axioms QLF.WalkDispersionBound.diracWalk_body_bracket
#print axioms QLF.WalkDispersionBound.diracWalk_axis_exact
#print axioms QLF.RelationalClock.same_records
#print axioms QLF.RelationalClock.different_clocks
#print axioms QLF.RelationalClock.rc0_record_does_not_determine_clock
#print axioms QLF.RelationalClock.shuffle_reconstructs
#print axioms QLF.RelationalClock.record_swap
#print axioms QLF.RelationalClock.nested_commutes_to_adjacent
#print axioms QLF.RelationalClock.reconcile_record
#print axioms QLF.RelationalClock.reconcile_nested
#print axioms QLF.RelationalClock.reconcile_lowers_depth
#print axioms QLF.WalkDispersionBound.one_axis_le_some_axis
#print axioms QLF.WalkDispersionBound.walk_group_velocity_le_one
#print axioms QLF.RelationalClock.reconcile_not_always_minimal
#print axioms QLF.RelationalClock.relCapacity_example
#print axioms QLF.RelationalClock.dependency_increases_capacity
#print axioms QLF.RelationalClock.dependency_strict_increase
/-! ## Neutrino and vacuum correlation gates N0, V0, V1, H1 (`QLF_VacuumCorrelation`) -/

#print axioms QLF.VacuumCorrelation.fold_eq_nfFold
#print axioms QLF.VacuumCorrelation.neutrino_vacuum_same_reading
#print axioms QLF.VacuumCorrelation.nu_reading_order_blind
#print axioms QLF.VacuumCorrelation.neutrino_block_fold_blind
#print axioms QLF.VacuumCorrelation.common_mode_cancels
#print axioms QLF.VacuumCorrelation.one_branch_closure_shifts_phase
#print axioms QLF.VacuumCorrelation.same_inventory_opposite_phase
#print axioms QLF.VacuumCorrelation.interleaved_prime
#print axioms QLF.VacuumCorrelation.interleaving_flips_phase
#print axioms QLF.VacuumCorrelation.length_two_closures
#print axioms QLF.VacuumCorrelation.two_axis_classification
#print axioms QLF.VacuumCorrelation.gauge_pair_never_negI
#print axioms QLF.VacuumCorrelation.electron_class
#print axioms QLF.VacuumCorrelation.electron_in_class

-- Cooperative closure gates CC0, CC3, CC2/CC6: no QLF axiom.
#print axioms QLF.CooperativeClosure.consensus_fallacy
#print axioms QLF.CooperativeClosure.unobserved_consensus_world_free
#print axioms QLF.CooperativeClosure.observed_consensus_sound
#print axioms QLF.CooperativeClosure.support_replicate_le
#print axioms QLF.CooperativeClosure.copy_adds_no_support
#print axioms QLF.CooperativeClosure.separate_not_independent
#print axioms QLF.CooperativeClosure.parity_resolves_iff
#print axioms QLF.CooperativeClosure.parity_coalition_blind
#print axioms QLF.CooperativeClosure.parity_irreducible
#print axioms QLF.CooperativeClosure.xor_synthesis
#print axioms QLF.CooperativeClosure.dictator_not_irreducible
#print axioms QLF.CooperativeClosure.coalitionResolves_iff
#print axioms QLF.CooperativeClosure.echo_chamber_blind
#print axioms QLF.CooperativeClosure.irrelevant_member
#print axioms QLF.CooperativeClosure.missing_variable
#print axioms QLF.CooperativeClosure.star_closes
#print axioms QLF.CooperativeClosure.star_irreducible
#print axioms QLF.CooperativeClosure.star_one_is_primordial

-- Native Bell state on one presence qubit and the model-testing interface (Framing.md O1, O3)
#print axioms QLF.NativeBell.jointSign_eq
#print axioms QLF.NativeBell.native_bell
#print axioms QLF.NativeBell.native_bell_not_product
#print axioms QLF.NativeBell.native_bell_x_correlated
#print axioms QLF.NativeBell.nativeCZ_eq_cz
#print axioms QLF.NativeBell.nativeHA_eq
#print axioms QLF.NativeBell.nativeHB_eq
#print axioms QLF.NativeBell.native_bell_matches_circuit
#print axioms QLF.NativeBell.censusRatio_eq_z
#print axioms QLF.NativeBell.nativePA_eq
#print axioms QLF.NativeBell.nativePhase_infinite_order
#print axioms QLF.NativeBell.phaseZ_even_power
#print axioms QLF.ModelTesting.possible_iff_not_impossible
#print axioms QLF.ModelTesting.vacuous_of_cannot_fail
#print axioms QLF.ModelTesting.pairEncoding_cannot_fail
#print axioms QLF.ModelTesting.identity_can_fail
#print axioms QLF.UniformMeasure.uniform_forced
#print axioms QLF.UniformMeasure.symm_of_perm_invariant
#print axioms QLF.UniformMeasure.word_weight_uniform
#print axioms QLF.ModelTesting.equivalent_same_verdicts
#print axioms QLF.noncommuting_iff_eight
#print axioms QLF.JointClosure.singlet_chsh
#print axioms QLF.LogicalPersistence.histories_are_a_model
#print axioms QLF.LogicalPersistence.loopWorld_has_time_loop
#print axioms QLF.MultiObserver.observers_agree
#print axioms QLF.NoFreeDuplication.identical_copy_pauli_blocked
#print axioms QLF.NoFreeDuplication.duplication_pays_log_two
#print axioms QLF.QuantumComputer.fredkin_complete
#print axioms QLF.QuantumComputer.substrate_computes
#print axioms QLF.QuantumComputer.twist_folds_finite
#print axioms QLF.QuantumComputer.rotation_powers_injective
#print axioms QLF.QuantumComputer.quantum_power_needs_weighted_ways
#print axioms QLF.QuantumComputer.completion_perm_closes
#print axioms QLF.QuantumComputer.closing_cost_exact
#print axioms QLF.QuantumComputer.joint_closure_is_cz
#print axioms QLF.QuantumComputer.cz_entangling
#print axioms QLF.QuantumComputer.no_choice_fixed_in_advance
#print axioms QLF.QuantumComputer.no_computable_superdeterministic_theory
#print axioms QLF.QuantumComputer.su2_dense
#print axioms QLF.PauliFrame.trace_zero_of_anti
#print axioms QLF.PauliFrame.coeffs_zero
#print axioms QLF.PauliFrame.span_frame
#print axioms QLF.PauliFrame.third_axis
#print axioms QLF.PauliFrame.frame_product
#print axioms QLF.PauliFrame.no_fourth_axis
#print axioms QLF.PauliFrame.pauli_is_a_frame
#print axioms QLF.PauliFrame.gauge_commutes
#print axioms QLF.NativeUniversality.censusRatioMirror_eq_zbar
#print axioms QLF.NativeUniversality.D_zpow_native
#print axioms QLF.NativeUniversality.native_one_dense
#print axioms QLF.NativeUniversality.nativeBranch_eq
#print axioms QLF.NativeUniversality.nativeJoint_eq
#print axioms QLF.NativeUniversality.nativePhase_eq
#print axioms QLF.NativeUniversality.nativeMirror_eq
#print axioms QLF.NativeUniversality.cnot_native
#print axioms QLF.NativeUniversality.native_universal
#print axioms QLF.AnthropicEquivalence.decode_recordWord
#print axioms QLF.AnthropicEquivalence.anthropic_equivalence
#print axioms QLF.AnthropicEquivalence.encodeModel_canFail_iff
#print axioms QLF.AnthropicEquivalence.verdicts_transfer
#print axioms QLF.AnthropicEquivalence.frequencies_transfer
#print axioms QLF.AnthropicEquivalence.same_observations_equivalent
#print axioms QLF.AnthropicEquivalence.conservation_equivalence
#print axioms QLF.ClosureSelection.balanced_iff_charge_zero
#print axioms QLF.ClosureSelection.mem_reachable
#print axioms QLF.ClosureSelection.selection_closes_iff
#print axioms QLF.ClosureSelection.closable_iff
#print axioms QLF.ClosureSelection.reachable_card_le
#print axioms QLF.ClosureSelection.subset_sum_embeds

-- Analogical listener, gate CC1: no QLF axiom.
#print axioms QLF.AnalogicalListener.extend_le
#print axioms QLF.AnalogicalListener.extend_keeps
#print axioms QLF.AnalogicalListener.closed_preserves
#print axioms QLF.AnalogicalListener.consistent_extend_iff
#print axioms QLF.AnalogicalListener.not_consistent_iff
#print axioms QLF.AnalogicalListener.open_not_closed
#print axioms QLF.AnalogicalListener.closed_has_no_obligation
#print axioms QLF.AnalogicalListener.inconsistent_persists
#print axioms QLF.AnalogicalListener.inconsistent_rejected
#print axioms QLF.AnalogicalListener.rutherford_closes
#print axioms QLF.AnalogicalListener.wrong_completion_rejected
#print axioms QLF.AnalogicalListener.similarity_not_correspondence
#print axioms QLF.AnalogicalListener.extend_mapped_noop
#print axioms QLF.AnalogicalListener.consistent_not_extendable
#print axioms QLF.AnalogicalListener.other_branch_closes

-- Cooperative closure gates CC4, CC7, CC9 and competing listeners: no QLF axiom.
#print axioms QLF.CooperativeBridge.encode_closes_iff_met
#print axioms QLF.CooperativeBridge.met_pauli_closed
#print axioms QLF.CooperativeBridge.encode_append
#print axioms QLF.CooperativeBridge.any_verdict_encodes
#print axioms QLF.CooperativeBridge.no_act_encoding_sees_order
#print axioms QLF.CooperativeBridge.order_blind
#print axioms QLF.CooperativeBridge.surplus_offer_not_met
#print axioms QLF.CooperativeBridge.final_verdict_schedule_invariant
#print axioms QLF.CooperativeBridge.first_closure_schedule_dependent
#print axioms QLF.CooperativeBridge.no_schedule_free_first_closure
#print axioms QLF.CooperativeBridge.isFirst_append
#print axioms QLF.CooperativeBridge.race_schedule_dependent
#print axioms QLF.CooperativeBridge.whole_met_listener_met
#print axioms QLF.CooperativeBridge.listeners_cover_met
#print axioms QLF.CooperativeBridge.partial_listener_views
#print axioms QLF.CooperativeBridge.vacuous_listener_never_closes
#print axioms QLF.CooperativeBridge.verifiers_agree
#print axioms QLF.CooperativeBridge.verify_sound
#print axioms QLF.CooperativeBridge.verify_true_pauli
#print axioms QLF.CooperativeBridge.verdict_certificate_is_the_bit

-- Cooperative closure gates CC5 and CC8: no QLF axiom.
#print axioms QLF.CooperativeLimits.kl_delta_prior
#print axioms QLF.CooperativeLimits.kl_delta_zero_uniform
#print axioms QLF.CooperativeLimits.quantum_matches_iff_uniform
#print axioms QLF.CooperativeLimits.partial_belief_below_quantum
#print axioms QLF.CooperativeLimits.vfe_not_constant
#print axioms QLF.CooperativeLimits.kl_uniform_uniform
#print axioms QLF.CooperativeLimits.vfe_resolution_signed
#print axioms QLF.CooperativeLimits.no_constant_identity
#print axioms QLF.CooperativeLimits.hierarchical_parity
#print axioms QLF.CooperativeLimits.reports_irreducible
#print axioms QLF.CooperativeLimits.block_irreducible
#print axioms QLF.CooperativeLimits.missing_leaf_blind
#print axioms QLF.CooperativeLimits.budget_failure_undetermined
#print axioms QLF.CooperativeLimits.pooled_capacity
#print axioms QLF.CooperativeLimits.group_of_listeners_misses
#print axioms QLF.RecordForgetting.forgets_iff_not_injective
#print axioms QLF.RecordForgetting.recoverable_iff_injective
#print axioms QLF.RecordForgetting.irrecoverable_iff_no_future_distinguishes
#print axioms QLF.RecordForgetting.perspective_expansion_recovers
#print axioms QLF.RecordForgetting.redundant_record_adds_nothing
#print axioms QLF.RecordForgetting.independent_record_recovers
#print axioms QLF.RecordForgetting.recovers_iff_independent
#print axioms QLF.RecordForgetting.identical_collaborator_useless
#print axioms QLF.RecordForgetting.bisimilar_collaborator_recovers
#print axioms QLF.RecordForgetting.forgotten_stays_forgotten
#print axioms QLF.RecordForgetting.later_forgets_of_earlier
#print axioms QLF.RecordForgetting.record_partition
#print axioms QLF.RecordForgetting.forgotten_pos_iff_not_injective
#print axioms QLF.RecordForgetting.record_entropy_eq_total_of_injective
#print axioms QLF.Abstraction.abstraction_iff
#print axioms QLF.Abstraction.abstractionEquivRange
#print axioms QLF.Abstraction.loss_leaves_abstraction
#print axioms QLF.Abstraction.nontrivial_class_iff_forgets
#print axioms QLF.Abstraction.invariant_descends_iff
#print axioms QLF.Abstraction.descended_unique
#print axioms QLF.Abstraction.abstraction_refines
#print axioms QLF.Abstraction.coarsen_surjective
#print axioms QLF.Abstraction.coarsen_injective_iff
#print axioms QLF.Abstraction.chain_rule
#print axioms QLF.Abstraction.abstraction_entropy_le
#print axioms QLF.Abstraction.closed_iff_vacuum_class
#print axioms QLF.Abstraction.closure_forgets_route
#print axioms QLF.Abstraction.ledger_survives_closure
#print axioms QLF.Abstraction.closureSetoid_is_abstraction
#print axioms QLF.Abstraction.binary_abstraction_forgets_colour
#print axioms QLF.Abstraction.octoid_balance_iff_zfa
#print axioms QLF.ForgettingMerge.merges_iff_forgets
#print axioms QLF.ForgettingMerge.forgetting_never_separates
#print axioms QLF.ForgettingMerge.merge_leaves_shared_abstraction
#print axioms QLF.ForgettingMerge.merged_agree
#print axioms QLF.ForgettingMerge.forgetting_reduces_kinds
#print axioms QLF.ForgettingMerge.kinds_eq_iff_no_merge
#print axioms QLF.ForgettingMerge.kinds_lt_iff_merge
#print axioms QLF.ForgettingMerge.kin_grows
#print axioms QLF.ForgettingMerge.kin_card_grows
#print axioms QLF.ForgettingMerge.total_forgetting_one_kind
#print axioms QLF.ForgettingMerge.memory_is_completion
#print axioms QLF.ForgettingMerge.completions_grow
#print axioms QLF.ForgettingMerge.merge_adds_completion
#print axioms QLF.ForgettingMerge.completion_indistinguishable
#print axioms QLF.ForgettingMerge.completion_keeps_invariants
#print axioms QLF.ForgettingMerge.fantasy_varies_iff_not_descends
#print axioms QLF.ForgettingMerge.idiosyncratic_forgetting_separates
#print axioms QLF.ForgettingMerge.common_coarsening_remerges
#print axioms QLF.ForgettingMerge.merge_cost
#print axioms QLF.ForgettingMerge.merge_entropy_le
#print axioms QLF.ForgettingMerge.routes_merge_at_closure
#print axioms QLF.ForgettingMerge.closure_reduces_kinds
#print axioms QLF.ForgettingMerge.closure_completion_keeps_ledger
#print axioms QLF.ForgettingMerge.binary_completion_varies_colour
#print axioms QLF.CommonForgetting.each_forgetting_refines_linked
#print axioms QLF.CommonForgetting.common_coarsening_iff
#print axioms QLF.CommonForgetting.common_abstraction_factors
#print axioms QLF.CommonForgetting.commonAbstract_eq_iff
#print axioms QLF.CommonForgetting.chain_merges_without_common_step
#print axioms QLF.CommonForgetting.detail_loss_keeps_gist
#print axioms QLF.CommonForgetting.gist_violation_excluded
#print axioms QLF.CommonForgetting.detail_loss_varies_detail
#print axioms QLF.CommonForgetting.gist_loss_varies_gist
#print axioms QLF.CommonForgetting.shared_gist_merges
#print axioms QLF.Agency.organization_changes_closure_multiplicity
#print axioms QLF.Agency.unrestricted_no_advantage
#print axioms QLF.Agency.context_reverses_advantage
#print axioms QLF.Agency.adaptive_closure_advantage
#print axioms QLF.Agency.witnessW_eq
#print axioms QLF.Agency.fixed_operation_suboptimal
#print axioms QLF.Agency.exists_optimal
#print axioms QLF.Agency.abstract_optimal_iff_common_optimizer
#print axioms QLF.Agency.agency_preserved_by_abstraction
#print axioms QLF.Agency.forgetting_context_loses_agency
#print axioms QLF.Agency.operation_repertoire_monotone
#print axioms QLF.BlindSpot.mass_cond
#print axioms QLF.BlindSpot.ease_iff_reinforces
#print axioms QLF.BlindSpot.mass_add_compl
#print axioms QLF.BlindSpot.ease_iff_likelier
#print axioms QLF.BlindSpot.replay_weighs_as_record
#print axioms QLF.BlindSpot.closure_cannot_mark_replay
#print axioms QLF.BlindSpot.same_record_counts_once
#print axioms QLF.BlindSpot.replay_mass
#print axioms QLF.BlindSpot.replay_mass_compl
#print axioms QLF.BlindSpot.replays_mass
#print axioms QLF.BlindSpot.replay_tendsto_one
#print axioms QLF.BlindSpot.replay_makes_blind_spot
#print axioms QLF.BlindSpot.perfect_fit_certain
#print axioms QLF.BlindSpot.ease_makes_blind_spot
#print axioms QLF.BlindSpot.accepts_iff_cost
#print axioms QLF.BlindSpot.contrary_mass_le
#print axioms QLF.BlindSpot.contrary_cost_ge
#print axioms QLF.BlindSpot.blind_spot_refuses
#print axioms QLF.BlindSpot.refusal_forgets
#print axioms QLF.BlindSpot.step_nonneg
#print axioms QLF.BlindSpot.step_sum
#print axioms QLF.BlindSpot.blind_spot_step
#print axioms QLF.BlindSpot.blind_spot_permanent
#print axioms QLF.BlindSpot.single_story_permanent
#print axioms QLF.BlindSpot.marked_replay_neutral
#print axioms QLF.BlindSpot.erosion_tendsto_zero
#print axioms QLF.BlindSpot.round_factor
#print axioms QLF.BlindSpot.replays_vary
#print axioms QLF.BlindSpot.fading_replay_bounded
#print axioms QLF.BlindSpot.dismantled_in_steps
#print axioms QLF.BlindSpot.pool_mass
#print axioms QLF.BlindSpot.pooled_cost_le
#print axioms QLF.BlindSpot.clones_share_blind_spot
#print axioms QLF.BlindSpot.pool_sees_blind_spot
#print axioms QLF.LatentPrediction.collapse_predicts
#print axioms QLF.LatentPrediction.unconstrained_only_collapse
#print axioms QLF.LatentPrediction.closes_wordOf
#print axioms QLF.LatentPrediction.latent_predictable_iff
#print axioms QLF.LatentPrediction.ledger_predicts
#print axioms QLF.LatentPrediction.mask_not_predictable
#print axioms QLF.LatentPrediction.phase_not_predictable
#print axioms QLF.LatentPrediction.gate_iff_refines_ledger
#print axioms QLF.LatentPrediction.collapsed_cannot_gate
#print axioms QLF.LatentPrediction.predictable_and_checkable_iff_ledger
#print axioms QLF.LatentPrediction.latent_gate_sound
#print axioms QLF.LatentPrediction.inquiryValue_eq
#print axioms QLF.LatentPrediction.inquiryValue_nonneg
#print axioms QLF.LatentPrediction.inquiryValue_zero_iff
#print axioms QLF.LatentPrediction.settled_question_least
#print axioms QLF.LatentPrediction.joint_inquiry_ge
#print axioms QLF.LatentPrediction.copied_answer_adds_nothing
#print axioms QLF.LatentPrediction.inquiry_needs_cooperation
#print axioms QLF.BigIdeas.dp_run_le
#print axioms QLF.BigIdeas.dp_block_le
#print axioms QLF.BigIdeas.dp_blocks_le
#print axioms QLF.BigIdeas.bounded_ways_le
#print axioms QLF.BigIdeas.card_level
#print axioms QLF.BigIdeas.all_ways
#print axioms QLF.BigIdeas.bounded_share_tendsto_zero
#print axioms QLF.BigIdeas.held_open_adds
#print axioms QLF.BigIdeas.closed_parts_max
#print axioms QLF.BigIdeas.closed_parts_within
#print axioms QLF.BigIdeas.long_and_quick
#print axioms QLF.BigIdeas.dialectic
#print axioms QLF.BigIdeas.antithesis_exists
#print axioms QLF.Rationalization.every_conclusion_closes
#print axioms QLF.Rationalization.free_support_says_nothing
#print axioms QLF.Rationalization.fixed_records_decide
#print axioms QLF.Rationalization.allowance_iff
#print axioms QLF.Rationalization.one_invented_twist
#print axioms QLF.Rationalization.accounts_right_le_records
#print axioms QLF.Rationalization.forgotten_zero_iff
#print axioms QLF.Rationalization.forgotten_uniform
#print axioms QLF.Rationalization.card_way
#print axioms QLF.Rationalization.way_closes
#print axioms QLF.Rationalization.closed_idea_forgets
#print axioms QLF.Rationalization.story_of_closed_idea
#print axioms QLF.Rationalization.square_commutes
#print axioms QLF.Rationalization.square_operators
#print axioms QLF.Rationalization.no_story_for_all_six
#print axioms QLF.Rationalization.any_five_have_a_story
#print axioms QLF.ClosureInference.closure_infers_complement
#print axioms QLF.ClosureInference.term_ge
#print axioms QLF.ClosureInference.term_eq
#print axioms QLF.ClosureInference.kl_nonneg
#print axioms QLF.ClosureInference.kl_eq_zero_iff
#print axioms QLF.ClosureInference.cond_nonneg
#print axioms QLF.ClosureInference.sum_cond
#print axioms QLF.ClosureInference.kl_cond_decomp
#print axioms QLF.ClosureInference.closure_conditioning_minimizes_kl
#print axioms QLF.ClosureInference.inference_composes
#print axioms QLF.ClosureInference.closure_information_gain
#print axioms QLF.ClosureInference.binary_closure_information_special_case
#print axioms QLF.ClosureInference.query_answer_iff_closure
#print axioms QLF.ClosureInference.query_answers_form_abstraction
#print axioms QLF.ClosureInference.query_refinement_distinguishes_models
#print axioms QLF.ClosureInference.query_composition
#print axioms QLF.RequisiteVariety.variety_bound
#print axioms QLF.RequisiteVariety.ashby_law
#print axioms QLF.RequisiteVariety.perfect_regulation_needs_variety
#print axioms QLF.RequisiteVariety.regulation_iff_closure
#print axioms QLF.RequisiteVariety.ashby_on_closures
#print axioms QLF.RequisiteVariety.requisite_variety_from_balance
#print axioms QLF.RequisiteVariety.netAction_wordOf
#print axioms QLF.RequisiteVariety.ledger_regulator_closes
#print axioms QLF.RequisiteVariety.requisite_variety_tight
#print axioms QLF.RequisiteVariety.one_response_absorbs_two_disturbances
#print axioms QLF.RequisiteVariety.l1_netAction_le_length
#print axioms QLF.RequisiteVariety.response_length_ge
#print axioms QLF.RequisiteVariety.pushforward_nonneg
#print axioms QLF.RequisiteVariety.pushforward_pos_iff
#print axioms QLF.RequisiteVariety.pushforward_comp
#print axioms QLF.RequisiteVariety.negMulLog_pos_of
#print axioms QLF.RequisiteVariety.condEntropy_eq_zero_iff
#print axioms QLF.RequisiteVariety.entropy_pushforward_injective
#print axioms QLF.RequisiteVariety.predictiveLoss_eq_condEntropy
#print axioms QLF.RequisiteVariety.predictive_loss_nonneg
#print axioms QLF.RequisiteVariety.abstraction_preserves_predictive_information_iff
#print axioms QLF.RequisiteVariety.invariant_preserves_predictive_information
#print axioms QLF.RequisiteVariety.forgetting_relevant_distinction_costs
#print axioms QLF.RequisiteVariety.closure_queries_see_exactly_ledger
#print axioms QLF.RequisiteVariety.ledger_sufficient_for_closure
#print axioms QLF.RequisiteVariety.ledger_minimal_sufficient
#print axioms QLF.RequisiteVariety.Inquiry.inquiry_bound
#print axioms QLF.RequisiteVariety.Inquiry.identification_needs_depth
#print axioms QLF.SocialPrinciples.requisite_variety_cooperation
#print axioms QLF.SocialPrinciples.clones_add_no_variety
#print axioms QLF.SocialPrinciples.clone_collective_bound
#print axioms QLF.SocialPrinciples.diversity_regulates_what_no_member_can
#print axioms QLF.SocialPrinciples.minimal_capable_coalition
#print axioms QLF.SocialPrinciples.irreducible_obligation_needs_everyone
#print axioms QLF.SocialPrinciples.minimal_coalition_not_unique
#print axioms QLF.SocialPrinciples.constraint_release_expands_cooperation
#print axioms QLF.SocialPrinciples.released_options_were_excluded
#print axioms QLF.SocialPrinciples.forgiveness_enables_new_option
#print axioms QLF.SocialPrinciples.unsafe_forgetting_admits
#print axioms QLF.SocialPrinciples.replication_adds_no_information
#print axioms QLF.SocialPrinciples.independent_evidence_can_resolve
#print axioms QLF.SocialPrinciples.synthesis_exceeds_fixed_alternatives
#print axioms QLF.SocialPrinciples.synthesis_example
#print axioms QLF.SocialPrinciples.anchored_ideation_adds_no_information
#print axioms QLF.SocialPrinciples.forks_preserve_dissent
#print axioms QLF.SocialPrinciples.coercion_admits_only_objected_options
#print axioms QLF.SocialPrinciples.scoped_delegation_dominates
#print axioms QLF.SocialPrinciples.revocable_delegation_never_worse_than_self
#print axioms QLF.SocialPrinciples.scoped_delegation_strict
#print axioms QLF.ViableSystem.netAction_append
#print axioms QLF.ViableSystem.netAction_nil
#print axioms QLF.ViableSystem.closes_iff
#print axioms QLF.ViableSystem.netAction_flatten
#print axioms QLF.ViableSystem.l1_eq_zero_iff
#print axioms QLF.ViableSystem.central_regulation_cost
#print axioms QLF.ViableSystem.local_regulation_cost
#print axioms QLF.ViableSystem.autonomy_gap
#print axioms QLF.ViableSystem.netAction_correct
#print axioms QLF.ViableSystem.netAction_correct_iterate
#print axioms QLF.ViableSystem.single_corrector_iff
#print axioms QLF.ViableSystem.l1_smul
#print axioms QLF.ViableSystem.l1_correct_iterate
#print axioms QLF.ViableSystem.two_correctors_oscillate
#print axioms QLF.ViableSystem.metasystem_absorbs_residual
#print axioms QLF.ViableSystem.units_closed_whole_closed
#print axioms QLF.ViableSystem.whole_closed_every_unit_open
#print axioms QLF.ViableSystem.layered_requisite_variety
#print axioms QLF.ViableSystem.audit_certifies_iff
#print axioms QLF.ViableSystem.threshold_sound_iff_zero
#print axioms QLF.ViableSystem.silent_units_loud_whole
#print axioms QLF.ViableSystem.length_wordOf
#print axioms QLF.ViableSystem.anticipation_iff
#print axioms QLF.ViableSystem.forecast_closes_iff
#print axioms QLF.ViableSystem.one_response_two_demands
#print axioms QLF.ViableSystem.policy_needed
#print axioms QLF.ViableSystem.Holon.everyWhole_closes
#print axioms QLF.ViableSystem.Holon.everyWholes_close
#print axioms QLF.ViableSystem.Holon.every_whole_closes_iff_every_level
#print axioms QLF.ViableSystem.Holon.every_wholes_iff
#print axioms QLF.ViableSystem.Holon.outer_closed_part_open
#print axioms QLF.ViableSystem.Holon.words_append
#print axioms QLF.ViableSystem.Holon.exchange_part_iff
#print axioms QLF.ViableSystem.allowances_safe_iff
#print axioms QLF.ViableSystem.reserve_not_enough
#print axioms QLF.ActiveInference.posterior_sum
#print axioms QLF.ActiveInference.posterior_nonneg
#print axioms QLF.ActiveInference.freeEnergy_eq
#print axioms QLF.ActiveInference.freeEnergy_min
#print axioms QLF.ActiveInference.evidence_restrict
#print axioms QLF.ActiveInference.posterior_restrict
#print axioms QLF.ActiveInference.closure_freeEnergy_min
#print axioms QLF.ActiveInference.half_closes_log_two
#print axioms QLF.ActiveInference.mem_completions
#print axioms QLF.ActiveInference.ways_succ
#print axioms QLF.ActiveInference.ways_pos_iff
#print axioms QLF.ActiveInference.closureSurprise_eq
#print axioms QLF.ActiveInference.uniform_freeEnergy_min
#print axioms QLF.ActiveInference.surprise_le_iff
#print axioms QLF.ActiveInference.evidence_stepModel
#print axioms QLF.ActiveInference.posterior_stepModel
#print axioms QLF.ActiveInference.step_posterior_unique
#print axioms QLF.ActiveInference.stepShare_nonneg
#print axioms QLF.ActiveInference.stepShare_sum
#print axioms QLF.ActiveInference.pathProb_mul
#print axioms QLF.ActiveInference.ways_zero
#print axioms QLF.ActiveInference.pathProb_closed
#print axioms QLF.ActiveInference.pathProb_open
#print axioms QLF.ActiveInference.step_information_zero_iff
#print axioms QLF.ActiveInference.last_step_forced
#print axioms QLF.ActiveInference.oddsAt_eq_exp
#print axioms QLF.ActiveInference.count_is_precision_one
#print axioms QLF.ActiveInference.kl_eq_neg_entropy_sub
#print axioms QLF.ActiveInference.efe_decomposition
#print axioms QLF.ActiveInference.predicted_answer
#print axioms QLF.ActiveInference.ambiguity_answer
#print axioms QLF.ActiveInference.efe_deterministic
#print axioms QLF.ActiveInference.flat_preference_asks
#print axioms QLF.ActiveInference.inquiry_silenced_iff
#print axioms QLF.ActiveInference.inquiry_threshold
#print axioms QLF.ActiveInference.blanket_iff_refines_ledger
#print axioms QLF.ActiveInference.ways_joint_ge
#print axioms QLF.ActiveInference.ways_joint_gt_iff
#print axioms QLF.ActiveInference.joint_surprise_le
#print axioms QLF.ActiveInference.joint_surprise_lt_iff
#print axioms QLF.ActiveInference.closable_only_together
#print axioms QLF.ActiveInference.precise_error_zero_iff
#print axioms QLF.ActiveInference.ignored_axis_hides_error
#print axioms QLF.InformationSelection.forgetting_untested_keeps_options
#print axioms QLF.InformationSelection.useful_forgetting_witness
#print axioms QLF.InformationSelection.noGauge_twist_projection
#print axioms QLF.InformationSelection.listener_horizon_twists
#print axioms QLF.InformationSelection.advantage_eq
#print axioms QLF.InformationSelection.creators_outpersist_iff
#print axioms QLF.InformationSelection.free_rider_keeps_pace
#print axioms QLF.InformationSelection.targeted_harm_wins_iff
#print axioms QLF.InformationSelection.targeted_harm_witness
#print axioms QLF.InformationSelection.joint_closure_defeats_targeted_harm
#print axioms QLF.InformationSelection.stronger_share_tendsto_one
#print axioms QLF.InformationSelection.mass_vanishes_of_weight_lt_one
#print axioms QLF.InformationSelection.no_uniform_horizon
#print axioms QLF.InformationSelection.net_destruction_exhausts
#print axioms QLF.InformationSelection.net_destruction_extinct
#print axioms QLF.InformationSelection.net_creation_grows
#print axioms QLF.SantaClosure.christmas_closes
#print axioms QLF.SantaClosure.christmases_closes
#print axioms QLF.SantaClosure.santa_way_closes
#print axioms QLF.SantaClosure.santa_parents_equivalent
#print axioms QLF.SantaClosure.no_closure_observable_decides
#print axioms QLF.SantaClosure.reports_add_nothing
#print axioms QLF.SantaClosure.independent_record_decides
#print axioms QLF.CulturalExistence.effect_through_closure
#print axioms QLF.CulturalExistence.thought_exists_content_open
#print axioms QLF.CulturalExistence.christmas_irreducible
#print axioms QLF.CulturalExistence.answering_closes
#print axioms QLF.CulturalExistence.tradition_survives_turnover
#print axioms QLF.CulturalExistence.lost_tradition_stays_lost
#print axioms QLF.CulturalExistence.no_gift_no_closure
#print axioms QLF.CulturalExistence.manifests_iff
#print axioms QLF.CulturalExistence.closure_has_complement
#print axioms QLF.CulturalExistence.solo_cannot_close
#print axioms QLF.CulturalExistence.closure_is_cooperative
#print axioms QLF.CulturalExistence.attribution_indistinguishable
#print axioms QLF.CulturalExistence.santa_every_way
#print axioms QLF.CulturalExistence.santa_ways_card
#print axioms QLF.CulturalExistence.santa_more_than_one_way

/-! `QLF_ProperVelocityAlpha` — the proper-velocity reading of α, audited. Expected: no QLF axiom. -/

#print axioms QLF.ProperVelocityAlpha.coordOfProper_inv
#print axioms QLF.ProperVelocityAlpha.half_alpha_shift
#print axioms QLF.ProperVelocityAlpha.reverse_shift
#print axioms QLF.ProperVelocityAlpha.equalWeight_eq
#print axioms QLF.ProperVelocityAlpha.transformed_equalWeight_bounds
#print axioms QLF.ProperVelocityAlpha.marked_words_eq
#print axioms QLF.ProperVelocityAlpha.ratio_blind_to_resummation
#print axioms QLF.ProperVelocityAlpha.gf_ratio_cancels
#print axioms QLF.ProperVelocityAlpha.closure_net_displacement_zero
#print axioms QLF.ProperVelocityAlpha.axis_marks_equal
#print axioms QLF.ProperVelocityAlpha.spatial_eq_three_gauge
#print axioms QLF.ConsciousFacets.abstract_dynamics_iff
#print axioms QLF.ConsciousFacets.faithful_iff_descends
#print axioms QLF.ConsciousFacets.faithful_family_iff
#print axioms QLF.ConsciousFacets.self_model_preserves_continuations
#print axioms QLF.ConsciousFacets.self_model_predicts
#print axioms QLF.ConsciousFacets.listenerEq_equivalence
#print axioms QLF.ConsciousFacets.listenerEq_congr
#print axioms QLF.ConsciousFacets.listenerEq_isBisim
#print axioms QLF.ConsciousFacets.bisim_le_listenerEq
#print axioms QLF.ConsciousFacets.faithful_model_refines_listener
#print axioms QLF.ConsciousFacets.world_abstraction_faithful_iff
#print axioms QLF.ConsciousFacets.effective_model_not_forgettable
#print axioms QLF.ConsciousFacets.perceive_act
#print axioms QLF.ConsciousFacets.proper_part_uninformative
#print axioms QLF.ConsciousFacets.irreducible_integration
#print axioms QLF.ConsciousFacets.and_binding_count
#print axioms QLF.ConsciousFacets.and_binding_le_left
#print axioms QLF.ConsciousFacets.and_binding_le_right
#print axioms QLF.ConsciousFacets.or_binding_ge_left
#print axioms QLF.ConsciousFacets.or_binding_ge_right
#print axioms QLF.ConsciousFacets.or_add_and
#print axioms QLF.ConsciousFacets.or_binding_ge_bind
#print axioms QLF.ConsciousFacets.or_binding_exact_of_dvd
#print axioms QLF.ConsciousFacets.two_three_or
#print axioms QLF.ConsciousFacets.two_three_and
#print axioms QLF.ConsciousFacets.thought_closure_not_content_closure
#print axioms QLF.ConsciousFacets.closed_thought_invisible
#print axioms QLF.ConsciousFacets.thought_changes_continuations_iff_open
#print axioms QLF.ConsciousFacets.words_forget_completions
#print axioms QLF.ConsciousFacets.feeling_not_reconstructible_from_words
#print axioms QLF.ConsciousFacets.invariant_survives_renewals
#print axioms QLF.ConsciousFacets.ledger_renewal
#print axioms QLF.ConsciousFacets.self_survives_renewal
#print axioms QLF.ConsciousFacets.renewal_forgets_history
#print axioms QLF.FrequencyGradient.gradient_bends_mean
#print axioms QLF.FrequencyGradient.weight_swap_ge
#print axioms QLF.FrequencyGradient.rightWeight_antitone
#print axioms QLF.FrequencyGradient.front_loaded
#print axioms QLF.FrequencyGradient.interval_eq
#print axioms QLF.FrequencyGradient.null_iff_straight
#print axioms QLF.FrequencyGradient.rest_maximizes_interval
#print axioms QLF.FrequencyGradient.no_gradient_equal_weight
#print axioms QLF.FrequencyGradient.box_ways_even
#print axioms QLF.StraightLineKakeya.straight_line_law
#print axioms QLF.StraightLineKakeya.closure_iff_full_turning
#print axioms QLF.StraightLineKakeya.closure_not_straight
#print axioms QLF.StraightLineKakeya.slower_iff_reversal
#print axioms QLF.StraightLineKakeya.first_step_leaves_origin
#print axioms QLF.StraightLineKakeya.kakeya_plane
#print axioms QLF.StraightLineKakeya.straight_line_closes
#print axioms QLF.StraightLineKakeya.mean_visits
#print axioms QLF.StraightLineKakeya.mean_position_straight
#print axioms QLF.StraightLineKakeya.position_sum_eq
#print axioms QLF.StraightLineKakeya.cube_diagonal
#print axioms QLF.StraightLineKakeya.unit_cube_ways
#print axioms QLF.StraightLineKakeya.cube_two_ways
#print axioms QLF.StraightLineKakeya.ways_closed
#print axioms QLF.StraightLineKakeya.ways_turning
#print axioms QLF.StraightLineKakeya.closure_mean_at_origin
#print axioms QLF.StraightLineKakeya.no_way_irrational
#print axioms QLF.StraightLineKakeya.no_way_sqrt_two
#print axioms QLF.StraightLineKakeya.every_direction_approached
#print axioms QLF.StraightLineKakeya.ways_recursion
#print axioms QLF.StraightLineKakeya.card_ways_first
#print axioms QLF.StraightLineKakeya.corner_conj
#print axioms QLF.StraightLineKakeya.histories_hypercube
#print axioms QLF.StraightLineKakeya.way_dc
#print axioms QLF.StraightLineKakeya.way_energy
#print axioms QLF.StraightLineKakeya.pair_sum_eq
#print axioms QLF.StraightLineKakeya.autocorrelation_flat
#print axioms QLF.StraightLineKakeya.pair_count
#print axioms QLF.StraightLineKakeya.mean_sq_visits
#print axioms QLF.FrequencyGradient.card_timed_fiber
#print axioms QLF.FrequencyGradient.timed_sum_eq
#print axioms QLF.FrequencyGradient.timed_ways_bend
#print axioms QLF.FrequencyGradient.cut_free_action_opposite
#print axioms QLF.FrequencyGradient.gradient_cut_residue_nonneg
#print axioms QLF.FrequencyGradient.weight_pow
#print axioms QLF.FrequencyGradient.weight_exp_double
#print axioms QLF.FrequencyGradient.clock_and_ruler_bend
#print axioms QLF.RulerClock.ric_offdiag
#print axioms QLF.RulerClock.ric_diag_sub
#print axioms QLF.RulerClock.hessian_scalar
#print axioms QLF.RulerClock.bounded_quadratic
#print axioms QLF.RulerClock.first_diff_zero
#print axioms QLF.RulerClock.const_of_D_zero
#print axioms QLF.RulerClock.clock_ruler_gap_const
#print axioms QLF.RulerClock.gamma_one
#print axioms QLF.RulerClock.fieldEqs_satisfiable
#print axioms QLF.Deflection.anti_hasDerivAt
#print axioms QLF.Deflection.pull_integrable
#print axioms QLF.Deflection.anti_atTop
#print axioms QLF.Deflection.anti_atBot
#print axioms QLF.Deflection.bend_integral
#print axioms QLF.Deflection.index_gradient
#print axioms QLF.Deflection.deflection_eq
#print axioms QLF.Deflection.deflection_gamma_one
#print axioms QLF.Deflection.deflection_clock_only
#print axioms QLF.Deflection.solar_limb_deflection
#print axioms QLF.FrequencyGradient.delay_energy_expansion
#print axioms QLF.FrequencyGradient.ways_flow_to_lower_energy
#print axioms QLF.ClausiusFromCounting.clausius_identity
#print axioms QLF.ClausiusFromCounting.cell_clausius_of_counting
#print axioms QLF.ClausiusFromCounting.cellCount_of_clausius
#print axioms QLF.ClausiusFromCounting.einstein_from_counting
#print axioms QLF.ClausiusFromCounting.einstein_from_counting_8piG
#print axioms QLF.ClausiusFromCounting.area_law_saturated_iff
#print axioms QLF.ClausiusFromCounting.cutEntropy_eq_area_iff
#print axioms QLF.ClausiusFromCounting.space_from_entanglement
#print axioms QLF.EntanglementMetric.contract_ricci_isoPert
#print axioms QLF.EntanglementMetric.probe_null
#print axioms QLF.EntanglementMetric.focusing_entMetric
#print axioms QLF.EntanglementMetric.bits_eq_deficit
#print axioms QLF.EntanglementMetric.mass_is_deficit
#print axioms QLF.EntanglementFirstLaw.entanglement_first_law
#print axioms QLF.EntanglementFirstLaw.clausius_of_gibbs
#print axioms QLF.EntanglementFirstLaw.detailed_balance
#print axioms QLF.EntanglementFirstLaw.maximally_mixed_no_first_law
#print axioms QLF.EntanglementFirstLaw.cell_clausius_of_modular
#print axioms QLF.EntanglementFirstLaw.gibbs_maximizes_entropy
#print axioms QLF.EntanglementFirstLaw.gibbs_boost_units
#print axioms QLF.ClosurePeriod.cboost_real
#print axioms QLF.ClosurePeriod.star_exp_angle
#print axioms QLF.ClosurePeriod.cboost_imag
#print axioms QLF.ClosurePeriod.unit_of_angle
#print axioms QLF.ClosurePeriod.rotZ_fixes_all_iff
#print axioms QLF.ClosurePeriod.rotZ_eq_one_iff
#print axioms QLF.ClosurePeriod.sq_eq_one_iff
#print axioms QLF.ClosurePeriod.form_closes_iff
#print axioms QLF.ClosurePeriod.spinor_closes_iff
#print axioms QLF.ClosurePeriod.form_least_period
#print axioms QLF.ClosurePeriod.spinor_least_period
#print axioms QLF.ClosurePeriod.half_turn_sign
#print axioms QLF.ClosurePeriod.unruh_of_period

-- Access quotient (#296), previously kernel-verified at a6421717.
#print axioms QLF.AccessQuotient.access_quotient_iff
#print axioms QLF.AccessQuotient.access_signature_coarsest
#print axioms QLF.AccessQuotient.query_refinement
#print axioms QLF.AccessQuotient.forget_point
#print axioms QLF.AccessQuotient.forget_surjective
#print axioms QLF.AccessQuotient.forget_comp
#print axioms QLF.AccessQuotient.phase_access_refinement
#print axioms QLF.AccessQuotient.perspective_equivariance
#print axioms QLF.AccessQuotient.singleton_action_injective
#print axioms QLF.AccessQuotient.completing_twist_unique
#print axioms QLF.AccessQuotient.one_step_reachable
#print axioms QLF.AccessQuotient.complete_prefix_access_injective
-- Target recovery (#349), previously kernel-verified at 65203fc7.
#print axioms QLF.TargetRecovery.record_local_preserves_collision
#print axioms QLF.TargetRecovery.record_local_iff_factors
#print axioms QLF.TargetRecovery.fresh_witness_not_local
#print axioms QLF.TargetRecovery.target_recovery_iff
#print axioms QLF.TargetRecovery.joint_redundancy_iff
#print axioms QLF.TargetRecovery.redundant_pool_same_fibers
#print axioms QLF.TargetRecovery.refinement_not_target
#print axioms QLF.TargetRecovery.pairwise_not_joint_independence
#print axioms QLF.TargetRecovery.prune_add
#print axioms QLF.TargetRecovery.residual_permanent_for_pruning
#print axioms QLF.TargetRecovery.horizon_family_iff
#print axioms QLF.TargetRecovery.shallow_verdict_not_permanent
-- Antigravity first, then gravity from it (antimatter falls like matter).
#print axioms QLF.Antigravity.antimatter_falls_like_matter
#print axioms QLF.Antigravity.closure_iff_odd_sources_vanish
#print axioms QLF.Antigravity.odd_source_vanishes
#print axioms QLF.Antigravity.annihilation_doubles_even
#print axioms QLF.Antigravity.no_repulsive_antimatter
#print axioms QLF.Antigravity.universality_iff_proportional
-- Gravity propulsion: destroy vacuum above, regenerate below.
#print axioms QLF.VacuumDrive.drive_flow
#print axioms QLF.VacuumDrive.balanced_no_far_flow
#print axioms QLF.VacuumDrive.hover_iff
#print axioms QLF.VacuumDrive.river_newton
#print axioms QLF.VacuumDrive.point_sink_not_newton
#print axioms QLF.VacuumDrive.hover_fraction
#print axioms QLF.PoleDrive.poleDrive_eq_drive
#print axioms QLF.PoleDrive.poleDrive_signs
#print axioms QLF.PoleDrive.poleDrive_flow
#print axioms QLF.PoleDrive.one_frequency_hovers
#print axioms QLF.PoleDrive.inverted_stack_reverses
#print axioms QLF.PoleDrive.two_frequency_balance_iff
#print axioms QLF.SortingGrating.standing_pumps_nothing
#print axioms QLF.SortingGrating.mirror_reverses
#print axioms QLF.SortingGrating.travelling_pump_eq
#print axioms QLF.SortingGrating.travelling_pumps
#print axioms QLF.SortingGrating.reverse_travel_reverses
#print axioms QLF.SortingGrating.sort_ledger
#print axioms QLF.SortingGrating.sorted_vacuum_drives
#print axioms QLF.SortingGrating.sorted_vacuum_signs
#print axioms QLF.SortingGrating.unsorted_vacuum_no_drive
#print axioms QLF.SortingGrating.pump_neg
#print axioms QLF.SortingGrating.pump_add
#print axioms QLF.SortingGrating.sortCurrent_eq
#print axioms QLF.SortingGrating.lone_scalar_no_sort
#print axioms QLF.SortingGrating.lone_coupled_no_sort
#print axioms QLF.SortingGrating.flip_coupled_reverses
#print axioms QLF.SortingGrating.cotravelling_sorts
#print axioms QLF.SortingGrating.cross_smul
#print axioms QLF.SortingGrating.sortCurrent_amplitudes
#print axioms QLF.SortingGrating.laser_angle_signature
#print axioms QLF.SortingGrating.laser_angle_parallel
#print axioms QLF.SortingGrating.laser_angle_crossed
#print axioms QLF.SortingGrating.laser_angle_reverses
#print axioms QLF.SortingGrating.travelling_cross_eq
#print axioms QLF.SortingGrating.sortCurrent_travelling
#print axioms QLF.SortingGrating.quadrature_no_sort
#print axioms QLF.SortingGrating.quadrature_each_pumps
#print axioms QLF.CavityCurrent.closed_classes_carry_no_current
#print axioms QLF.CavityCurrent.reweighting_changes_nothing
#print axioms QLF.CavityCurrent.current_needs_open_class
#print axioms QLF.CavityCurrent.current_is_open_part
#print axioms QLF.CavityCurrent.hop_and_return_closed

-- The Whitescarver Clock (#376 FE1–FE3, signed ledger).
#print axioms QLF.WhitescarverClock.listeners_complementary
#print axioms QLF.WhitescarverClock.tick_is_or
#print axioms QLF.WhitescarverClock.tick_synthesizes_bit
#print axioms QLF.WhitescarverClock.relation_certain_sides_open
#print axioms QLF.WhitescarverClock.xor_record_does_not_select_side
#print axioms QLF.WhitescarverClock.side_record_resolves_binary
#print axioms QLF.WhitescarverClock.ticks_eq
#print axioms QLF.WhitescarverClock.vacuum_ratchet_ticks
#print axioms QLF.WhitescarverClock.bounded_memory_forgets
#print axioms QLF.WhitescarverClock.gate_free
#print axioms QLF.WhitescarverClock.load_fed_by_supply
#print axioms QLF.WhitescarverClock.vacuum_supply_feeds_nothing
#print axioms QLF.WhitescarverClock.load_scales_with_supply
#print axioms QLF.WhitescarverClock.clock_switch
#print axioms QLF.WhitescarverClock.circuit_closes_iff
#print axioms QLF.WhitescarverClock.tick_controlled_circuit

-- Discrete twistors (#406 T1).
#print axioms QLF.DiscreteTwistor.incident_null
#print axioms QLF.DiscreteTwistor.history_twistor_null
#print axioms QLF.DiscreteTwistor.closed_iff_omega_zero
#print axioms QLF.DiscreteTwistor.countBalanced_iff_disp_zero
#print axioms QLF.DiscreteTwistor.helicity_of_complex_point
#print axioms QLF.DiscreteTwistor.gaussian_helicity_int
#print axioms QLF.DiscreteTwistor.gaussian_no_half_helicity
#print axioms QLF.DiscreteTwistor.no_single_twist_null
#print axioms QLF.DiscreteTwistor.null_pair_iff
#print axioms QLF.DiscreteTwistor.null_pairs_card
#print axioms QLF.DiscreteTwistor.conj_history_omega
#print axioms QLF.DiscreteTwistor.histForm_det
#print axioms QLF.DiscreteTwistor.one_spinor_not_enough
#print axioms QLF.DiscreteTwistor.null_pair_vectors_card
#print axioms QLF.DiscreteTwistor.gaussian_no_neg_half_helicity
#print axioms QLF.DiscreteTwistor.act_eq_mulVec
#print axioms QLF.DiscreteTwistor.tnorm_eq_two_helicity
#print axioms QLF.DiscreteTwistor.helicity_neg
#print axioms QLF.DiscreteTwistor.conj_defect_helicity

-- Discrete amplituhedron positivity: midpoint cells (#406 T2).
#print axioms QLF.ZFAHedron.fold_rc
#print axioms QLF.ZFAHedron.sum_words_add
#print axioms QLF.ZFAHedron.census_eq_int
#print axioms QLF.ZFAHedron.census_eq_gram
#print axioms QLF.ZFAHedron.gram_eq_cells
#print axioms QLF.ZFAHedron.census_reflection
#print axioms QLF.ZFAHedron.census_psd
#print axioms QLF.ZFAHedron.cell_axis
#print axioms QLF.ZFAHedron.census_trace_ge_two
#print axioms QLF.ZFAHedron.signedCensus_pos
#print axioms QLF.ZFAHedron.history_sign_flips
#print axioms QLF.VacuumHelicity.perspective_agree
#print axioms QLF.VacuumHelicity.perspectives_differ
#print axioms QLF.VacuumHelicity.vacuum_net_action
#print axioms QLF.VacuumHelicity.vacuum_net_area
#print axioms QLF.VacuumHelicity.vacuum_net_helicity
#print axioms QLF.VacuumHelicity.Pf_mirror
#print axioms QLF.VacuumHelicity.helicity_needs_four_axes
#print axioms QLF.VacuumHelicity.helicity_one_witness
#print axioms QLF.VacuumHelicity.A_mirror
#print axioms QLF.VacuumHelicity.area_antisymm
#print axioms QLF.VacuumHelicity.fold_mirror0
#print axioms QLF.VacuumHelicity.fold_blind_to_helicity
#print axioms QLF.VacuumHelicity.census_helicity_split
#print axioms QLF.VacuumHelicity.Pf_mirror_any
#print axioms QLF.VacuumHelicity.mirror_invariant_blind
#print axioms QLF.VacuumHelicity.perspectives_differ_B
#print axioms QLF.VacuumHelicity.norm_agree
#print axioms QLF.VacuumHelicity.fold_mirrorPartner
#print axioms QLF.VacuumHelicity.joint_fold_blind
#print axioms QLF.InsightSynergy.closes_with_rc
#print axioms QLF.InsightSynergy.gauge_partner_fails
#print axioms QLF.InsightSynergy.verdict_needs_partner
#print axioms QLF.InsightSynergy.verdict_needs_first
#print axioms QLF.InsightSynergy.integration_narrows

-- The uncertainty bound is one-sided.
#print axioms QLF.TwoSidedUncertainty.var2_eq_variance
#print axioms QLF.TwoSidedUncertainty.one_sided_varZ
#print axioms QLF.TwoSidedUncertainty.one_sided_varX
#print axioms QLF.TwoSidedUncertainty.one_sided_spin_bound
#print axioms QLF.TwoSidedUncertainty.two_sided_spin_sharp
#print axioms QLF.TwoSidedUncertainty.average_over_future
#print axioms QLF.TwoSidedUncertainty.count_sharp_phase_flat
#print axioms QLF.TwoSidedUncertainty.phaseAmp_phaseState
#print axioms QLF.TwoSidedUncertainty.two_sided_count_phase_sharp
#print axioms QLF.TwoSidedUncertainty.gaussian_fusion
#print axioms QLF.TwoSidedUncertainty.fuse_pos
#print axioms QLF.TwoSidedUncertainty.fuse_comm
#print axioms QLF.TwoSidedUncertainty.fuse_lt_left
#print axioms QLF.TwoSidedUncertainty.two_sided_product_lt
#print axioms QLF.TwoSidedUncertainty.two_sided_below_bound
#print axioms QLF.TwoSidedUncertainty.two_sided_can_exceed_bound
#print axioms QLF.TwoSidedUncertainty.symmetric_below_iff
#print axioms QLF.TwoSidedUncertainty.symmetric_floor
#print axioms QLF.TwoSidedUncertainty.no_two_sided_floor
#print axioms QLF.TwoSidedUncertainty.info_pos
#print axioms QLF.TwoSidedUncertainty.fuse_eq_exp_info
#print axioms QLF.TwoSidedUncertainty.two_sided_information_gain
#print axioms QLF.TwoSidedUncertainty.sgn_sq
#print axioms QLF.TwoSidedUncertainty.corr_self
#print axioms QLF.TwoSidedUncertainty.corr_perm
#print axioms QLF.TwoSidedUncertainty.corr_const
#print axioms QLF.TwoSidedUncertainty.corr_row_sum
#print axioms QLF.TwoSidedUncertainty.corr_offdiag
#print axioms QLF.TwoSidedUncertainty.card_prefix
#print axioms QLF.TwoSidedUncertainty.sum_net_sq
#print axioms QLF.TwoSidedUncertainty.closure_bridge
#print axioms QLF.TwoSidedUncertainty.free_walk
#print axioms QLF.TwoSidedUncertainty.closure_sharpens_count
#print axioms QLF.TwoSidedUncertainty.closure_bridge_four
#print axioms QLF.Uncertainty.binning_mean_square
#print axioms QLF.Aether.fixed_by_boost
#print axioms QLF.Aether.no_invariant_rest_frame
#print axioms QLF.Aether.one_boost_fixes_metric
#print axioms QLF.Aether.own_frame_law
#print axioms QLF.Aether.unboost_eT
#print axioms QLF.Aether.reach_pos_of_word
#print axioms QLF.Aether.disp_toBoosted
#print axioms QLF.Aether.disp_toUnboosted
#print axioms QLF.Aether.tick_disagreement_symmetric
#print axioms QLF.Aether.l1_neg
#print axioms QLF.Aether.joint_tick_cost
#print axioms QLF.Aether.int_zero_of_irrational
#print axioms QLF.Aether.incommensurate_no_joint_closure
#print axioms QLF.Aether.half_light_example
#print axioms QLF.Aether.disp_conj
#print axioms QLF.Aether.shared_frame_always_closes
#print axioms QLF.Aether.perp_time_unique
#print axioms QLF.Aether.michelson_null_iff_contraction
#print axioms QLF.Aether.light_clock_slows
#print axioms QLF.Aether.lorentz_aether_is_boost
#print axioms QLF.Aether.mink_self
#print axioms QLF.Aether.mink_smul_right
#print axioms QLF.Aether.mink_smul_left
#print axioms QLF.Aether.mink_add_left
#print axioms QLF.Aether.spatialIn_add
#print axioms QLF.Aether.equalOpposite_iff
#print axioms QLF.Aether.timelike_add
#print axioms QLF.Aether.zfa_picks_frame
#print axioms QLF.Aether.pair_frame_covariant
#print axioms QLF.Aether.exchange_purely_spatial
#print axioms QLF.Aether.null_total_no_frame
#print axioms QLF.Aether.full_closure_every_frame
#print axioms QLF.Aether.pairs_need_different_frames
#print axioms QLF.Aether.half_light_pair_frame
#print axioms QLF.Aether.closure_forces_rational_scale
#print axioms QLF.Aether.disp_append
#print axioms QLF.Aether.disp_replicate
#print axioms QLF.Aether.rational_scale_closes
#print axioms QLF.Aether.own_frame_closure_iff_rational
#print axioms QLF.Aether.three_ticks_close
#print axioms QLF.Aether.scales_multiply
#print axioms QLF.Aether.equal_pair_scale
#print axioms QLF.Aether.pair_frame_can_block
#print axioms QLF.Aether.tick_and_step_null
#print axioms QLF.Aether.light_step_scale
#print axioms QLF.Aether.light_path_zero_every_frame
#print axioms QLF.Aether.transport_count
#print axioms QLF.Aether.transport_closes_iff
#print axioms QLF.Aether.transport_loop
#print axioms QLF.Aether.one_light_step_not_elastic
#print axioms QLF.Aether.light_step_each_way
#print axioms QLF.Aether.scale_eq_exp
#print axioms QLF.Aether.exchange_iff_within_horizon
#print axioms QLF.Aether.no_exchange_iff_rapidity
#print axioms QLF.Aether.horizon_mutual
#print axioms QLF.Aether.horizon_before_light_speed
#print axioms QLF.Aether.relay_in_pair_frame
#print axioms QLF.Aether.horizon_not_transitive
#print axioms QLF.Aether.relays_bridge
#print axioms QLF.Aether.edge_single_step
#print axioms QLF.Aether.off_axis_no_shift
#print axioms QLF.Aether.relay_iff
#print axioms QLF.Aether.unequal_pair_frame_relay_fails
#print axioms QLF.Aether.hops_iff
