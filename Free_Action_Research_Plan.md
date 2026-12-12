# Free action in the perspective hierarchy: clocks, focusing and cold fusion — research plan

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Jim, 2026-12-06: *"I want to tackle the emergence of free action in the hierarchy of 3D perspectives
and frequency. How can atoms clock perpetually? How can it be focused for cold fusion and free
energy. This is a major research area for QLF."*

This page maps what the repository already proves about those three questions, adds the first new
results ([`QLF_PerpetualClock`](lean/QLF_PerpetualClock.lean), no axioms), and lays out the program
as four tracks with gates. It is the research map; the free-energy gates **FE0–FE10** stay in
tracking issue [#376](https://github.com/rhovision-org/quantum-logical-framework/issues/376), and the
chemical–nuclear gates **CF0–CF7 / CH0–CH8** stay in [`Chemical_Fusion.md`](Chemical_Fusion.md).
Nothing here starts a rival ladder to either.

Rule for every claim below: *no proof, no bs*. Each statement is a theorem (named), an exact
computation, a known fact with its source, a well-supported conjecture (labelled), or open.

## 0. Three ledgers, kept apart

Every question on this page has to say which ledger it is about. Mixing them is the main way a
free-energy argument goes wrong.

| Ledger | Unit | Conserved? | Anchor |
|---|---|---|---|
| **Signed action** — the boundary state `disp h ∈ ℤ⁴` of a history | twist counts, exact | Yes, by every local event | [`QLF_Morphogenesis`](lean/QLF_Morphogenesis.lean) `events_conserve_ledger`, `hop_flux` |
| **Information / variational free energy** | nats | No: closure is many-to-one, and a forgotten distinction stays forgotten | [`QLF_FreeEnergy`](lean/QLF_FreeEnergy.lean) `binary_kl_delta_uniform` (a binary identity); [`QLF_RecordForgetting`](lean/QLF_RecordForgetting.lean) `forgotten_stays_forgotten` |
| **Thermodynamic free energy / work** | joules, relative to a bath and allowed operations | Energy yes; exergy no | Not derived in QLF. Comparators: Landauer, Szilard, Bennett, Pusz–Woronowicz passivity (cited in #376) |

The bridge from the first two ledgers to the third is **open** (#376 FE5). Until it is built, a
theorem about signed action or nats is not a theorem about joules, in either direction.

## 1. What the repository already proves

### 1a. Free action is relative to a perspective

| Result | Theorem | Reading |
|---|---|---|
| Closed parts make a closed whole | `ledger_zero_of_all_balanced` ([`QLF_Morphogenesis`](lean/QLF_Morphogenesis.lean)) | Free action cannot appear by aggregating closures |
| A closed whole with an open part forces another open part | `forced_sharing` ([`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean)) | Cutting a closure leaves equal and opposite residues on the two sides |
| Two strands close jointly iff they exchange opposite signed action | `joint_closure_iff_exchange`, `cross_closure_exists` ([`QLF_CrossCoupling`](lean/QLF_CrossCoupling.lean)) | Transfer between perspectives is possible; it is an exchange, not a creation |
| A region can be closed away iff its ledger is zero; an imbalance persists | `region_closes_iff`, `imbalance_persists`, `surviving_mass_ge_ledger` ([`QLF_Morphogenesis`](lean/QLF_Morphogenesis.lean)) | Only transport moves a residue; closure cannot erase it |
| ZFA is zero net handedness on every axis | [`QLF_Handedness`](lean/QLF_Handedness.lean) | The ledger has four components; charge is the gauge one |
| Three-body closures that no pair closes | `irreducible_three_way_closure` ([`QLF_PerspectiveNetwork`](lean/QLF_PerspectiveNetwork.lean)) | Some free action is resolved only by three perspectives together |
| Global ZFA is not visible from a pair; it is from all | `global_zfa_not_from_pair`, `global_zfa_from_all` ([`QLF_SharedReality`](lean/QLF_SharedReality.lean)) | A perspective sees free action that the whole does not have |

**Answer already available to the first question.** In the signed-action ledger, free action does
not *emerge* upward in a hierarchy. Closed parts always make a closed whole. Free action appears
where a perspective boundary cuts a closure, and it appears in equal and opposite pairs
(`forced_sharing`). "Emergence of free action" is therefore the emergence of *perspectives*, not of
new action.

### 1b. Frequency and depth

| Result | Theorem |
|---|---|
| Closure depth is the first-passage time; equal length, unequal latency | `firstPassageAt_iff_maxExcursion`, `same_census_different_latency` ([`QLF_ClosureDepthTime`](lean/QLF_ClosureDepthTime.lean)); `event_count_cannot_determine_first_passage` ([`QLF_ZFAFirstPassageClock`](lean/QLF_ZFAFirstPassageClock.lean)) |
| A capacity-`R` horizon hears exactly the closures of excursion `≤ R` | `closedAtHorizon_iff_maxExcursion_le` ([`QLF_ClosureDepthLaw`](lean/QLF_ClosureDepthLaw.lean)) |
| Internal frequency `1/R`; depth alone does not fix a duration | `depth_does_not_determine_delay` ([`QLF_FrequencyBridge`](lean/QLF_FrequencyBridge.lean)) |
| Exact return period `N` of the substrate phase | `exact_first_positive_return` ([`QLF_SubstratePeriodicClock`](lean/QLF_SubstratePeriodicClock.lean)) |
| One action quantum per closure at every depth; a lighter closure is a longer one | `closureAction_eq_one`, `lighter_closure_longer_period` ([`QLF_ActionLocalization`](lean/QLF_ActionLocalization.lean)) |
| Prime frequencies are irreducible modes | `prime_freq_irreducible`, `higher_freq_dominates` ([`QLF_PrimeResonance`](lean/QLF_PrimeResonance.lean)) |
| Clock-ratio and redshift algebra | [`QLF_ClockRedshift`](lean/QLF_ClockRedshift.lean), [`QLF_ClockIntervention`](lean/QLF_ClockIntervention.lean) |
| Cross-frequency Lorentz reading | [`Cross_Frequency_Lorentz.md`](Cross_Frequency_Lorentz.md) (a reading, not a Lean result) |

### 1c. Persistence: why a mode keeps ticking

| Result | Theorem |
|---|---|
| After a closure, the closing futures are the vacuum's; one sign survives | `closure_renewal` ([`QLF_ClosureRenewal`](lean/QLF_ClosureRenewal.lean)) |
| A sector mode is stable iff it does not leak; otherwise its width is the leak | `stable_iff_no_leak`, `resonance_balance` ([`QLF_Resonance`](lean/QLF_Resonance.lean)) |
| The electron's internal cycle `^<v>` is closed and folds to `−I` | `electronCycle_countBalanced`, `electronCycle_folds_negI` ([`QLF_ElectronClosure`](lean/QLF_ElectronClosure.lean)) |
| A rest mass is a closed null circulation; inertia `F = −(E/c²)a` | `inertial_reaction_mass`, `force_scales_with_shift` ([`QLF_Inertia`](lean/QLF_Inertia.lean)) |
| A reversible (Fredkin) run costs nothing; the bill is the garbage | `reversible_run_cost_zero`, `garbageBill_eq_closures` ([`QLF_Fredkin`](lean/QLF_Fredkin.lean)) |
| The local clock receipts `log 2` per tick | `local_clock_tick_is_log_two` ([`QLF_LocalClock`](lean/QLF_LocalClock.lean)) |

### 1d. Fusion and chemistry

Summarised from [`Fusion.md`](Fusion.md) and [`Chemical_Fusion.md`](Chemical_Fusion.md); the status
table there is authoritative.

- `pp_join_requires_distinguishability` ([`QLF_Fusion`](lean/QLF_Fusion.lean)) packages two facts; the
  weak flavour-conversion necessity is a reading resting on the measured nuclear force.
- **CH0–CH2 proved**: block resolvent `N_eff = N + zV(1 − zC)⁻¹W`; uniform or symmetry-preserving
  dressing keeps every protected zero ([`QLF_ChemicalCoupling`](lean/QLF_ChemicalCoupling.lean)).
- **CH4 derived**: coupling is exchange of signed action; count coupling sees only the charge.
- **Colour-blind iff gauge-only** (`colour_blind_iff_gauge`, [`QLF_ColourBlindCoupling`](lean/QLF_ColourBlindCoupling.lean)).
- **CH6 decided for colour-blind chemistry** as a rogue wave: perfect focus iff gauge-only; no lifting
  of fixed-length zeros; mixed-length channels can be lifted (`cross_length_channel_lifted`,
  [`QLF_RogueFocusing`](lean/QLF_RogueFocusing.lean)).
- **Open**: CH3 (independent representations), CH5 (conservation under the couplings), CH7 (the
  conventional screening limit), CH8 (a testable materials prediction or a no-go).
- Known facts with sources: muon-catalysed fusion is established low-temperature fusion, not net
  power; Chen et al., *Nature* **644**, 640 (2025) report a 15(2)% enhancement of **beam-driven** D–D
  rates in a loaded metal. Neither is evidence of spontaneous excess heat or uniquely of QLF.

## 2. New in this plan: a closed clock ticks forever and is not a source

[`QLF_PerpetualClock`](lean/QLF_PerpetualClock.lean), no axioms (footprint `propext`,
`Classical.choice`, `Quot.sound` only). A **clock** is a closed cycle `c` run `k` times.

| ID | Theorem | Statement |
|---|---|---|
| PC1 | `ticks_balanced`, `ticks_renew` | Every completed tick is a closure, for every `k`, and leaves the vacuum's futures. Nothing in the counts wears the cycle out. |
| PC2 | `ticks_fold`, `ticks_fold_even` | The fold of `k` ticks is `σ(c)^k · I`, so every clock is back at `I` after an even number of ticks. |
| PC2e | `electron_clock_two_turns` | The electron cycle `^<v>` folds to `−I` after one turn and `I` after two: the spinor `4π` as a clock period. |
| PC3 | `clock_residue_bounded`, `clock_prefix_residue_bounded` | At any moment after any number of ticks, the unbalanced action a clock holds is at most one cycle's length, `l1 (disp p) ≤ |c|`. The bound does not grow with `k`. |
| PC4 | `open_ticks_disp`, `open_residue_unbounded` | An open strand repeated `k` times carries `k` times its residue, so it exceeds any bound; with `events_conserve_ledger` and `hop_flux`, whatever a load receives from it the strand loses. |

**What this answers, in the signed-action ledger.**

- *How can atoms clock perpetually?* A closed cycle is renewed by its own completion (PC1). It does
  no net work in the action ledger per tick, and it carries one action quantum per closure
  (`closureAction_eq_one`). Persistence needs no supply. What can end it is leakage into an open
  channel (`stable_iff_no_leak`): an atom's lowest closed mode persists because it has no lower closed
  channel to leak into. That last clause is a **well-supported conjecture** (it is the ground state's
  stability, measured), not yet a census theorem: see T2.
- *Can that clocking be focused into free energy?* Not from the clock. A closed cycle buffers at most
  one cycle's action no matter how long it runs (PC3). Unbounded supply requires an open strand, which
  is spent one for one (PC4). This is a **no-go for the action ledger**, stated plainly. It does not
  yet say anything about joules: that needs the FE5 bridge. It does not forbid *transfer* of a
  conserved resource between perspectives, which `cross_closure_exists` shows is possible, and which
  is what every real engine does.

## 3. The research program: four tracks

Each track lists its questions, the gate theorems (proposed names are not results until they build),
and its kill condition. Status words follow [`ScientificApproach.md`](ScientificApproach.md).

### T1 · Emergence of free action in the hierarchy of 3D perspectives and frequency

The hierarchy is nested perspectives: nucleus inside atom inside molecule inside lattice inside
observer. Each level is a capacity `R` (a horizon) and so a frequency band.

| Gate | Statement | Status |
|---|---|---|
| H0 | Partition additivity: `A_B + A_{B̄} = 0` for a closed history, for any partition of its occurrences; a residue is not by itself a completion | **Proved** (`perspective_action_additive`, `closed_complement_opposite`, `local_nonzero_global_zero`, `free_action_not_implies_accessibility`, [`QLF_PerspectiveAction`](lean/QLF_PerspectiveAction.lean)) |
| H1 | Closed parts never make free action at a higher level | **Proved** (`ledger_zero_of_all_balanced`) |
| H2 | Free action at capacity `R` is the residue of closures deeper than `R`: a capacity-`R` horizon fails to close a balanced history iff some moment carries a residue larger than `R`; every moment's residue is at most the depth, and the depth is attained | **Proved** for the one-axis gauge-free walk (`horizon_residue_iff`, `horizon_resolves_iff`, `prefix_residue_le_excursion`, `excursion_attained`, [`QLF_PerspectiveAction`](lean/QLF_PerspectiveAction.lean)); the four-axis version is open |
| VG1 | **Splitting a closure between perspectives** (issue [#396](https://github.com/rhovision-org/quantum-logical-framework/issues/396), the grating in the hierarchy of perspectives): a perspective holds an order-preserving strand. Merging strands raises depth by at most the sum of their depths, `N` strands closed at capacity `R` resolve the joint history at `N·R`, and `d` capacity-1 strands make the depth-`d` fold, which no capacity-1 perspective closes (the bound is attained). Pooling listeners that each hear the whole history gives only the largest capacity (`pooled_capacity`). A split adds no signed action, so it resolves only balanced histories; a finer split can break closure | **Proved** for the one-axis gauge-free walk (`maxExcursion_interleave_le`, `split_resolves`, `cooperative_depth_witness`, `splits_close_only_balanced`, `refinement_can_break_closure`, [`QLF_PerspectiveAction`](lean/QLF_PerspectiveAction.lean)); on four axes with `ℓ¹` depth as capacity (`split_resolves4`, `nest_depth_le`). On the nucleon and electron words of [`QLF_QuarkSignature`](lean/QLF_QuarkSignature.lean): each word is open, so it cannot be a closing strand (`particle_words_open`); closed by its conjugate it splits into one Hermitian pair per twist, with the bound attained for the nucleons and slack for the electron (`particle_nest_depths`). That a physical perspective can hold a strand is a bridge |
| H3 | **Frequency reading of H2**: a perspective sees as free action exactly the low-frequency (deep) closures it cannot resolve; raising capacity converts free action into closed, bound action | Reading of H2 (the depth statement is the theorem; depth ↔ frequency is `internalFrequency R = 1/R`) |
| H4 | Three spatial axes: the smallest perspective set that resolves every closure of an `n`-axis history; is three the bound for spatial closures (`irreducible_three_way_closure` gives a lower bound) | Open |
| H5 | Cross-level residue: the residue a level hands up is bounded by the ℓ¹ ledger of the level below (`surviving_mass_ge_ledger` generalised to nested regions) | Proposed |
| H6 | **Flowchart annotation**: mark each level of the hierarchy in [`FlowChart.md`](FlowChart.md) (via its source, [`tools/flowchart_source.md`](tools/flowchart_source.md)) with the free-action residue it leaves to the next larger perspective, and the theorem that bounds it | Planned; one-axis H2 is proved, labels for multi-axis levels wait on the four-axis H2 |

Kill condition: if H2 fails (a closure with zero residue below its own depth), free action is not
tied to resolution and T1's frequency reading is dropped.

### T2 · Perpetual clocking

| Gate | Statement | Status |
|---|---|---|
| PC1–PC4 | §2 above | **Proved** |
| P5 | Ground state: in the first-closure census of a seeded strand, the shallowest closed mode has no admissible lower closed channel, so its leak term in `resonance_balance` is zero | Open; needs the sector projector from census data, not chosen by hand |
| P6 | Nested clocks: an outer cycle built from `m` inner ticks has sign `σ_inner^m` (from PC2) and frequency `1/(m|c|)`; does the hierarchy of PC2 signs reproduce the integer/half-integer spin ladder of composites | Proposed |
| P7 | Clock comparison across levels: the ratio of two nested clocks is fixed by counts (`exact_relative_period`), seconds are not | Proved for the ratio; seconds open (`action_does_not_fix_tick`) |

Kill condition for P5: if the shallowest closure of some seeded census leaks, the persistence reading
must be restricted to the domains where it does not, and that is recorded as an exception.

### T3 · Focusing: from the clock to work (energy track, gates in #376)

This track is #376's FE0–FE10; this page only fixes how they connect to T1 and T2.

- **Already a no-go in the action ledger**: PC3 + PC4 + `events_conserve_ledger`. A closed cycle,
  including any vacuum closure, is not a source of signed action.
- **What remains possible and worth proving**: accessibility. Cooperative closure can make a
  completion reachable that no part reaches alone (#376 `cooperative_accessibility_exists`; the
  witness `[^]`, `[v]` already exists in `cross_closure_exists`). That is focusing in the honest
  sense: organisation changes *which* resource can be reached, not how much exists.
- **FE1–FE2, the Whitescarver Clock as the vacuum ratchet** (Jim, 2026-12-10: *"The vacuum ratchet
  is an or gate that ticks when it gets an up or down"*; *"Bits are synthesized by logical
  operations"*). Registered in [`data/whitescarver_clock_registration.md`](data/whitescarver_clock_registration.md);
  proved in [`QLF_WhitescarverClock`](lean/QLF_WhitescarverClock.lean), no axioms. Listener `A` hears
  an up and `B` a down. On every event exactly one fires, so `A ⊕ B = 1` (`listeners_complementary`) and
  the tick is their OR (`tick_is_or`). The logical operation synthesizes a certain bit from two
  indeterminate ones (`tick_synthesizes_bit`, `relation_certain_sides_open`). The record does not
  select the side (`xor_record_does_not_select_side`); a side record does
  (`side_record_resolves_binary`). Ticks are the unsigned count, not action: on a closed (vacuum)
  environment the clock ticks `2k` times at zero signed action (`vacuum_ratchet_ticks`). If the side
  stays with the environment (a premise, as are the renewal dynamics), the clock has none of it to
  forget. A clock that kept the sides of arbitrary binary inputs itself would need `2ⁿ` records, and
  a finite memory must merge histories (`bounded_memory_forgets`). That is non-injectivity of a
  record, not by itself an erasure or an energy cost. All four registered predictions held.
- **FE3 as a transistor, in the signed ledger** (Jim: *"Quantum action takes no energy, like a
  transistor"*; registered as X1–X5 in the same file). A supply strand, the clock's closed tick
  history as the gate, and a load, in any order. The gate adds zero net signed displacement
  (`gate_free`); that is not zero switching energy. *If* the whole circuit history closes, the load's
  signed displacement is the negative of the supply's (`load_fed_by_supply`), and `k` supply quanta
  give `k` quanta whatever the tick count (`load_scales_with_supply`). A closed supply gives the load
  nothing (`vacuum_supply_feeds_nothing`). These are closure-ledger statements, not proofs of delivery
  or of causal transfer. Switch semantics: `circuit on` is a Boolean-selected connection, and with
  supply `[^]` and load `[v]` (neither closes alone) the circuit closes iff it is on
  (`circuit_closes_iff`). Letting the clock's tick on an environment event select the connection
  closes it iff the event is an up or a down (`tick_controlled_circuit`). Signed action is not work.
  Open: what the supply is physically, side retention and renewal dynamics (premises), and FE5–FE6.
- **The receiving grating** (Jim: *"how do we design the grating to receive vacuum fluctuations?"*).
  Design spec and predictions V1–V6 are in [`data/vacuum_receiver_registration.md`](data/vacuum_receiver_registration.md).
  The design is a time-modulated line of mirror-phase `A`/`B` sublattices: the dynamical Casimir effect
  with a stated (premise) encoding of the clock onto pair detection. The measured single-phase devices
  (Wilson 2011; Lähteenmäki 2013) agree with V1–V3 as observable statements. V4, V5 and V7 need a
  device model (dispersion, modulation wavevector, finite length) before they are predictions of a
  real line. None is evidence for QLF on its own.
- **FE5** (energy rendering of the `log 2` quantum) gates every statement in joules.
- **FE8** (exceptions to emergent energy conservation) must start from PC3: any candidate has to name
  an open resource and show where it is replenished, or exhibit a closed organisation that escapes
  PC3, which the theorem says cannot happen in the action ledger.

Kill condition: none needed for the no-go. For any positive extraction claim, the kill condition is
a complete energy ledger with an unaccounted residual below the measurement uncertainty.

### T4 · Cold fusion as accessibility in a nested perspective

Cold fusion here means: can a chemical organisation (lattice, electrons) make a nuclear closure
channel accessible at low energy? That is the same accessibility question as T3, at the
nucleus-in-atom-in-lattice level of T1. It runs on the existing gates.

| Gate | Next step | Depends on |
|---|---|---|
| CH5 | Prove that the CH4 exchange couplings conserve the action ledger and the symmetries CH2 protects; CH2 then says exactly which zeros chemistry can lift | **Proved** ([`Chemical_Fusion.md`](Chemical_Fusion.md) §18): fixed-length channels are a no-go for colour-equivariant chemistry |
| CH3 | Independent nucleon and lattice representations that close as atoms (`hydrogen_words_not_closed` is the current blocker) | — |
| CH7 | Recover electron screening as the conventional limit of the gauge-only coupling; compare to measured screening potentials | CH3, CH5 |
| CH6b | Mixed-length channels (`cross_length_channel_lifted`): find a physical channel pair of different lengths that the lattice can reweight | Registered census null for D–D and D–T on the §30 words ([`Chemical_Fusion.md`](Chemical_Fusion.md) §19–§20); D–T vanishes at every length (`mixed_channel_zero`) |
| CH6c | Action-exchanging completers on the §30 words (the sum-frequency analogue): registered census, [`data/merger_census_registration.md`](data/merger_census_registration.md) | **Run** ([`Chemical_Fusion.md`](Chemical_Fusion.md) §22): no `N = 0` word closes a nucleon (null holds); `N = 0` catalytic strands (odd on exactly two spatial axes; unrestricted mediators need at least two) lift the `D + T` entrance zero (null fails, as predicted); unmixed ⇔ nonzero across all 321 classes |
| CH6d | Non-product (CZ-like) joint closures of a nucleon word and a mediator, length ≤ 8: registered census, [`data/entanglement_census_registration.md`](data/entanglement_census_registration.md) | **Run** ([`Chemical_Fusion.md`](Chemical_Fusion.md) §23): every closing pair is non-product (24 proton mediators, all `N = −3`; Lean witness `proton_joint_non_product`); no neutron pair within the bound; the interleaving sum is never zero. A gate on superpositions stays open; separate from FE5 |
| VG-D | Frequency doubling from the vacuum grating (Jim's intuition): registered D1–D5, [`data/doubling_registration.md`](data/doubling_registration.md) | **Run** ([`Chemical_Fusion.md`](Chemical_Fusion.md) §24): same-phase mergers cannot double (`same_phase_no_doubling`), phase-matched mergers do (`phase_matched_doubling`); the simple peak bound fails for 4.9% of pairs (D3); a closed vacuum cascade carries no action, closes no nucleon and keeps the `D + T` zero (`vacuum_cascade_keeps_dt_zero`); photostripping `(αμ)⁺` costs 9 GeV per strip even at the diffraction limit, against 3.5 GeV returned (kill met). Resonant stripping and FE5 open |
| CH8 | One materials-dependent prediction, e.g. the CF7 ratio `R(E,B) = σ_pair/(σ_n + σ_p)`, or a no-go | CH5–CH7 |

Energy accounting for T4 is the ordinary one: nuclear binding energy is a real, known resource. A
lifted channel would change a *rate*, not create energy, and PC3/PC4 do not restrict it. Physical
tests belong in licensed facilities; the work here is formal and analysis of published data.

Kill condition: if CH5 shows every ledger-conserving coupling is uniform on the relevant channels,
CH1 says no zero is lifted and T4 ends in a no-go for count-level chemistry.

**Periodic organization is bounded** ([`Quantum_Grating.md`](Quantum_Grating.md), #394, proved in
[`QLF_QuantumGrating`](lean/QLF_QuantumGrating.lean)). A lattice acting as a scalar periodic dressing
lifts a nuclear zero only through its variation across the channel's own sites, at most `K·ℓ·Σ|A_i|`
for a variation bound `K`; if the lattice dressing is smooth on its own scale (an assumption), that is
`2πℓ/λ ≈ 10⁻⁴`. A grating that injects no signed action opens no open nuclear channel
(`balanced_grating_completes_only_closed`). So "organization alone lifts the barrier" is not a route
within this model; T4's remaining routes are CH5/CH6b (reweighting mixed-length channels), a non-smooth
or non-scalar coupling (CH3), and nuclear-scale structure, of which muons are the conventional case.

## 4. Candidate principle rows (not yet registered)

For [`Principle_Ladder.md`](Principle_Ladder.md), in its schema. These go into
[`Principles.md`](Principles.md) only when this PR is reviewed.

| Principle | Stated on closures | What is proved | Domain and known exceptions | Status |
|---|---|---|---|---|
| Closed cycles renew | A closed cycle repeated any number of times is a closure, leaves the vacuum's futures, and its phase returns every two cycles | PC1, PC2 | `unknown` | Proved (bookkeeping) |
| Clocks are not sources | The action a closed cycle holds unbalanced is bounded by one cycle, independent of run length; unbounded supply needs an open strand, spent one for one | PC3, PC4, `events_conserve_ledger` | Signed-action ledger only; joules need FE5 | Proved (bookkeeping) |
| Free action is perspectival | Closed parts make a closed whole; free action appears only where a perspective cuts a closure, in opposite pairs | `ledger_zero_of_all_balanced`, `forced_sharing` | `unknown` | Proved (bookkeeping) |

## 5. Order of work

1. This PR: the map, the plan, `QLF_PerpetualClock`, and H0 and H2 in `QLF_PerspectiveAction`.
2. H2 on four axes (the twist alphabet's `ℤ⁴` walk), so H6 can label every level.
3. CH5 (the cold-fusion track is blocked on it).
4. P5, the ground-state census test, pre-registered before it is run.
5. H6, the flowchart annotation, once H2 builds.
6. #376 PR A (`Free_Energy.md`) can then cite PC1–PC4 and H0–H2 instead of restating them.
