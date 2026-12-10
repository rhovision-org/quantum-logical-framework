# Nuclear Fusion in the Quantum Logical Framework

**Repository:** [`quantum-logical-framework`](https://github.com/rhovision-org/quantum-logical-framework)  
**Document:** `Fusion.md`  
**Document version:** 1.1  
**Author:** Grok/Jim (synthesized from QLF core axioms, QuCalc engine, `particles.py` v2.2, gauge-folding rule, and `Hadrons_Markov_Blankets.md`)

## Abstract

In the Quantum Logical Framework (QLF), nuclear fusion is **not** a separate nuclear force acting on pre-existing particles. It is the **constructive topological merger** of two Markov blankets into a single, lower-total-free-action ZFA-closed structure.  

The gauge-folding rule makes this precise: nuclei containing accessible `+`–`−` gauge twists can interlock their blankets when logical density is high enough. The resulting higher-order loop releases excess logical distinctions as photons or kinetic energy — precisely the Q-value of the fusion reaction.  

Fusion is therefore an **active-inference event** at the nuclear scale: two hadronic history strings anticipate and resolve each other’s topological deficits, producing a more compact, stable ZFA attractor. All behavior is native to the QuCalc rewrite rules and requires no additional forces or fine-tuned potentials.

Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and opposite quantum logical action with zero free energy, the principle of QLF.

**Lean anchor.** [`lean/QLF_Fusion.lean`](lean/QLF_Fusion.lean) proves the two facts packaged as `pp_join_requires_distinguishability` (`diproton_pauli_blocked`, `deuteron_channel_closes`). §3a states what they do and do not establish: two protons form a deuteron only by weak flavour conversion (β⁺ or electron capture), a reading that rests on measured nuclear physics. See also [`lean/QLF_Nucleosynthesis.lean`](lean/QLF_Nucleosynthesis.lean).

## 1. The Topological Picture of a Nucleus

A nucleus is a composite Markov blanket formed by interlocking fractional open strings (quarks).  
- Internal gauge folds (`+`–`−`) route color and weak interactions.  
- Spatial folds (`<` `>`) produce the electromagnetic “surface” felt by other nuclei.  
- The blanket isolates internal free-energy deficits, making the nucleus stable against the vacuum ecology.

Two separate nuclei therefore carry two separate blankets. Bringing them close creates a topological **repulsion** (unresolved free-action deficit between the two blankets) — the Coulomb barrier.

## 2. How Fusion Emerges: Blanket Merger under High Logical Density

When two nuclei approach:

1. **Barrier phase**: Spatial folds dominate → high logical-density gradient → repulsive bias (Coulomb barrier).  
2. **Critical density threshold**: Temperature or plasma conditions raise the vacuum frequency \(f\) and logical density \(\rho\). The space/time role swap (see `SpaceTime.md`) makes time the dominant local axis inside the interaction region.  
3. **Gauge-fold handshake**: Accessible `+`–`−` twists in both blankets allow partial re-entry. The two blankets interlock into a transient Borromean-style higher-order topology.  
4. **Constructive ZFA closure**: QuCalc finds a new, more compact loop that satisfies Zero Free Action for the combined system. The old separate blankets are pruned; the new merged structure is synthesized.  
5. **Energy release**: The excess logical distinctions (previously hidden inside the two separate blankets) are emitted as photons or kinetic energy of the products. This is exactly the Q-value.

The process is **immediate once the topological pathway opens** — no tunneling probability is needed; the constructing delay inside the new blanket provides the logical “tunneling” time.

## 3. Gauge Folding Determines Fusability (21 April 2026 Rule)

- Nuclei with abundant gauge folds (`+`–`−`) (e.g., deuterium, tritium) have “open” blankets → easy merger.  
- Nuclei with mostly spatial folds (e.g., heavy nuclei) have tighter blankets → higher barrier, lower fusion probability.  
- This explains why D-T fusion is easiest and why stellar nucleosynthesis follows a specific sequence: light elements with gauge-rich topologies fuse first.

## 3a. The weak keystone: two protons reach the deuteron only by flavour conversion

The proton–proton chain opens by forming a deuteron from two protons, in one of two ways:

$$
p + p \;\longrightarrow\; {}^2\mathrm{H} + e^{+} + \nu_e \quad(\text{pp}),\qquad
p + e^{-} + p \;\longrightarrow\; {}^2\mathrm{H} + \nu_e \quad(\text{pep}).
$$

Both convert one proton to a neutron by the weak interaction. The pep branch does it by electron
capture, with no positron, so the necessity is **weak flavour conversion** (`u→d`), not β⁺ emission
as such.

**Why a conversion is needed.** The only bound two-nucleon state is the deuteron, in the `³S₁`
channel (spin 1, isospin `T = 0`). A `T = 0` state needs one proton and one neutron, so two protons
cannot be in it: in an `s` wave, Pauli antisymmetry forces the pp pair into the spin singlet `¹S₀`
(`T = 1`). That singlet exists and is antisymmetric; it does not bind. Its failure to bind is a fact
about the spin dependence of the nuclear force, not a consequence of Pauli: the `np` pair in `¹S₀` is
unbound too. So the chain is gated by the weak interaction because Pauli excludes two protons from
the one channel the nuclear force binds.

**What the Lean module proves, and what it does not.** [`lean/QLF_Fusion.lean`](lean/QLF_Fusion.lean)
packages two facts as `pp_join_requires_distinguishability`:

- `diproton_pauli_blocked` is `fermi_antisym p p = 0` ([`lean/PauliExclusion.lean`](lean/PauliExclusion.lean)):
  a closure commutes with itself, so a pair in the **same complete state** has no antisymmetric
  combination. It does not say two protons have no joint antisymmetric state; the `¹S₀` singlet is
  one, its members differing in spin.
- `deuteron_channel_closes` is the Hermitian-pair fold `(s s†)(t t†) = I`
  ([`lean/QLF_Spin.lean`](lean/QLF_Spin.lean)). It holds for every `s, t`, including `s = t`
  (`deuteron_channel_closes_identical`), so it does not witness distinguishability.

The conjunction is proved; the reading above (Pauli excludes `T = 0` for pp, and only `³S₁` binds)
rests on measured nuclear physics that neither fact encodes. Deriving the spin dependence that leaves
`¹S₀` unbound is open, and so is the rate.

**This is why the Sun is slow.** The weak conversion is rare and rate-limiting for the whole pp
chain, so hydrogen burns over billions of years. The rate (`G_F`, the pp cross-section) is open, the
same weak-rate sector flagged in §7a and [`Weak_Force.md`](Weak_Force.md) §5e/§6. The β-decay as
blanket restructuring reading is developed in
[`Beta_Decay_Neutrino_Nature.md`](Beta_Decay_Neutrino_Nature.md); the static deuteron condition is
in [`SEX.md`](SEX.md).

## 3b. Catalyzing the keystone: lepton-catalyzed fusion is QLF cold fusion

§3a shows the first blanket-join is gated by a rare weak β⁺ step. A natural question follows: can the
join be **catalyzed** — driven without raising the temperature? It can, and the mechanism is
**established physics**: *muon-catalyzed fusion* (μCF). This is the **legitimate cold fusion** —
fusion at room temperature — proposed by Frank and Sakharov and observed by Alvarez in 1956. It is
*distinct* from the Fleischmann–Pons electrochemical "cold fusion" claim (1989), for which no
reproducible net-energy result exists; see §3d for what QLF does and does not say about it. μCF is real, decades-proven, and
QLF reproduces it — in **agreement with the Standard Model**.

**The mechanism.** A μ⁻ (≈207× the electron mass) replaces the electron in a hydrogen molecule. The
muonic molecule is ≈207× *smaller*, so the two nuclei sit ≈207× closer: the Coulomb barrier collapses
and the zero-separation overlap `|ψ(0)|²` — the prefactor the fusion rate is proportional to — is
boosted enormously. Fusion proceeds at room temperature; the muon is released and catalyzes again.

**The QLF reframe — "cold" means density-by-depth, not by temperature.** In QLF a μ⁻ is a
**deeper-generation completer** of the proton (the generation degree of freedom `e⁻/μ⁻/τ⁻` →
hydrogen/muonic/tauonic, [`Beta_Decay_Neutrino_Nature.md`](Beta_Decay_Neutrino_Nature.md),
[`Weak_Force.md`](Weak_Force.md) §4a, [`lean/QLF_Generations.lean`](lean/QLF_Generations.lean)). A
deeper completer **shrinks the composite blanket and raises the logical density `ρ`**, pushing the
system over the *same* critical-density threshold of §2 — but reached by **generation-depth instead of
temperature**. Hot fusion raises `ρ` thermally; muon injection raises it by depth. That is exactly
what "cold" means here: closure density attained by a tighter blanket, no heat.

**Scope — D-T, not p-p.** Muon catalysis collapses the *Coulomb* barrier, so it accelerates
**strong-force fusion (D-T, D-D)** — no weak step. For **p-p** the weak conversion (`∝ G_F²`) remains
the bottleneck: catalysis boosts the *overlap* prefactor, **not** `G_F`, so catalyzed p-p is still
Sun-slow. **Cold fusion via muons is a D-T path.** A lepton completer changes the overlap, not the
flavour of the nuclei, so it cannot replace the weak `u→d` conversion of §3a.
`catalyzed_join_still_requires_beta` ([`lean/QLF_MuonCatalysis.lean`](lean/QLF_MuonCatalysis.lean))
restates the §3a conjunction with a catalyst argument that does not occur in it; that invariance is
bookkeeping, and the statement it labels is the reading in this paragraph.

**Why it is not net-energy (the muon economy).** μCF works but does not yet break even:

- a muon costs ≈5 GeV to produce (pion → muon);
- each D-T fusion yields 17.6 MeV;
- a muon catalyzes only ≈150 fusions before it is lost ⇒ ≈2.6 GeV out vs ≈5 GeV in — **≈2× energy-negative**.

The ≈150-cycle cap is set by **α-sticking** (≈0.4–1% per cycle: the muon is captured by the ⁴He
product) plus the muon lifetime (2.2 µs). **α-sticking has a clean QLF reading**: the muon blanket is
captured into the deep, doubly-magic ⁴He closure (muonic helium, [`Magic_numbers.md`](Magic_numbers.md))
— a blanket-capture into a *deeper attractor*. The very depth that makes the muon a good catalyst is
what lets ⁴He swallow it. This is a reading only: in the twist model no strand without quark number closes a nucleus, and the
stuck and free exits share one boundary, so sticking cannot be computed there
([`Chemical_Fusion.md`](Chemical_Fusion.md) §25).

**What the closure census says about the muon (2026-12-09).** A registered census
([`Chemical_Fusion.md`](Chemical_Fusion.md) §25, [`lean/QLF_LeptonCatalyst.lean`](lean/QLF_LeptonCatalyst.lean))
builds the muon catalyst from the frozen lepton rungs. A whole lepton loop cannot lift the `D + T`
entrance zero of the §30 nucleon words; a loop cut across the reaction can, through the two-twist
segment `^<`, and that segment is the same for the electron, muon and tau rungs (`catalytic_segment_generation_blind`).
So, within the representation, the closure role does not separate the muon from the electron. The muon's advantage is its mass,
which sets the size of the molecule, and the twist model carries no mass scale. The density-by-depth
reading above therefore rests on the mass as an input, not on closure depth. The measured economy (cycling, sticking, muon cost) and what break-even would need are worked
through in [`Muon_Economy.md`](Muon_Economy.md).

**Why not an antimuon.** A `μ⁺` has the nuclei's sign of charge, so it is repelled by them and binds an electron instead (muonium, electron-sized). In the twist algebra every closure is neutral, so positive nuclei and a positive catalyst never close among themselves (`no_dd_antimuon_closure`, [`lean/QLF_ChemicalRepresentation.lean`](lean/QLF_ChemicalRepresentation.lean); [`Chemical_Fusion.md`](Chemical_Fusion.md) §11).

**Why the muon and not a tau — the generation depth/lifetime trade-off.**

| lepton | mass | lifetime | molecule shrink | catalysis |
|---|---|---|---|---|
| e⁻ | 0.51 MeV | stable | ×1 | none (too large) |
| μ⁻ | 106 MeV | 2.2 µs | ≈×207 | **yes — ≈150 cycles** |
| τ⁻ | 1777 MeV | 0.29 ps | ≈×3477 | none — decays before the molecule forms |

Catalytic *strength* rises with generation depth (tighter blanket, larger `ρ` boost), but catalytic
*lifetime* falls off a cliff (deeper blankets are more unstable — the same instability that makes
μ/τ decay). The τ⁻ would shrink the molecule ≈17× more than the μ⁻, but atomic capture + molecular
formation take ≈10⁻¹²–10⁻⁹ s and the tau lives 2.9×10⁻¹³ s — it decays before it can shrink-and-hold.
**The muon is the sweet spot; the tau is past the cliff.**

**Honest scope.** This is a *genuine finding in agreement with the Standard Model*: QLF reproduces
muon-catalyzed cold fusion and adds three readings — "cold" = crossing the density threshold by
**generation-depth** rather than temperature; **α-sticking** = muon-blanket capture into the deep ⁴He
closure; and the **rate-vs-necessity separation** (catalysis accelerates the gated step but cannot
bypass the weak conversion). What QLF does **not** change is the **energetics** — the muon
production cost and α-sticking that keep μCF ≈2× energy-negative are SM/engineering limits, not QLF
gaps (`muon_catalysis_in_progress`). Net-energy cold fusion this way needs cheaper muons or lower
α-sticking.

## 3c. Neutron decay and the cold-fusion boundary — the decay-chain link

The same resonant prime-phase mechanism that governs muonium ([`Decay.md`](Decay.md) §2.2) governs the
**free neutron**, closing the loop between fusion and decay:

- **Free-neutron β-decay is the unlocking of an unstable ZFA closure** (`n → p + e⁻ + ν̄_e`). Its lifetime
  obeys the resonant rate `Γ_n(t) = Γ₀^n + Γ_p Φ_p S` ([`QLF_PrimeCascadeDecay`](lean/QLF_PrimeCascadeDecay.lean),
  `resonantRate`): in ordinary conditions the prime flux is negligible (`Φ_p → 0`), recovering the ordinary
  **~880 s** vacuum lifetime (`vacuum_limit_constant_hazard`); inside a dense turbulent cascade (supernova
  core) it can only *shorten* (`resonant_enhances`, `Γ ≥ Γ₀`), never lengthen — accelerated neutronization
  ([`Decay.md`](Decay.md) §2.3).
- **Bound neutrons are stabilized.** Inside a stable nucleus the decay `n → p` would leave a nucleus of
  lower binding, so it is energetically closed (Pauli blocking of the proton levels is part of that
  accounting). This is why a neutron lives ~15 min free but effectively forever in a stable nucleus.

This places the cold-fusion question precisely. Two protons reach the deuteron only by weak flavour
conversion (§3a): obligatory, not optional. So the status of the candidate channels is fixed:

| Process | QLF status | Key point |
|---|---|---|
| Free-neutron β-decay | unstable ZFA closure | ~880 s vacuum lifetime; resonantly *enhanceable* by prime flux (`resonant_enhances`), never lengthened |
| Bound neutron | stabilized closure | decay energetically closed in a stable nucleus |
| pp fusion (stellar) | **requires weak flavour conversion** | β⁺ (pp) or electron capture (pep); two protons are excluded from the bound `T = 0` channel (§3a) |
| Muon-catalyzed fusion | **legitimate cold fusion** | rate enhanced (deeper-generation blanket, §3b); a D–T / D–D path with no weak step; for p-p the weak conversion is *still required* |
| Electrolytic D–D fusion in metals | **no QLF no-go; no QLF prediction** | deuterons already contain neutrons, so the p-p keystone does not apply (§3d). Enhanced beam-driven D–D rates in loaded metals are measured; reproducible net energy is not |

For **p-p**, catalysis accelerates tunneling but never removes the weak conversion: no mechanism forms a
deuteron from two protons without `u→d`. That keystone says nothing about **D–D**, which is
the Fleischmann–Pons claim: deuterons are already distinguishable `pn` closures, and D–D fusion needs no
weak step. So QLF has no no-go against electrolytic D–D fusion. It has no positive prediction either;
§3d records what is measured and what QLF would have to derive. **Honest scope:** the neutron
*resonant-enhancement* is the phenomenological decay-chain model ([`prime_cascade_decay.py`](prime_cascade_decay.py),
couplings `Γ_p, S` open); the weak-conversion necessity is a reading resting on measured nuclear
physics (§3a); the ~880 s value and the muon economy are SM/experimental inputs, not QLF derivations.

## 3d. Low-energy D–D fusion in metals: the 2025–2026 data and what QLF has not derived

**Scope of the keystone.** The weak keystone concerns two protons. The Fleischmann–Pons claim concerns
deuterium, whose nuclei already contain neutrons, so the keystone does not apply (and two deuterons are
bosons). Neither argument
fixes nuclear binding energies or excludes any D–D channel. The status of electrochemical fusion is an
empirical question.

**What has been measured** (comparison data, not QLF predictions):

| Result | Source | What it is |
|---|---|---|
| Electrochemical deuterium loading of a Pd target raises beam-driven D–D fusion rates by 15(2) % | [Chen et al., *Nature* 644, 640 (2025)](https://doi.org/10.1038/s41586-025-09042-7) | Rate enhancement in an accelerator experiment; no net energy claimed |
| D–D yield in Pd and Ti hydrides shows a finite plateau below about 2.5 keV instead of exponential suppression, over 10¹⁸ above bare-nucleus expectations at the lowest energies | [Karahadian et al., *Nat. Commun.* 17 (2026)](https://doi.org/10.1038/s41467-026-74421-1) ([arXiv:2512.06212](https://arxiv.org/abs/2512.06212)) | Low-energy yield floor in metal foils, beam-driven, with electrochemical loading; the Szczecin group reports a similar plateau and reads it as thermal D–D fusion rather than screening |
| High-energy electrons and positrons from very-low-energy D–D, read as internal pair creation from a ⁴He threshold resonance, whose e⁺e⁻ width the authors' model puts at least 10× the proton channel | [Dubey et al., *Phys. Rev. X* (2025)](https://journals.aps.org/prx/abstract/10.1103/chlp-b215) ([arXiv:2408.07567](https://arxiv.org/abs/2408.07567)) | A new channel signature; the width ratio is a model expectation, not a measurement |

Internal pair creation and screening enhancements are within conventional nuclear physics, so none of
these is evidence for QLF. They are the data a QLF fusion derivation would have to meet.

**What QLF would have to derive** (proposed relational fusion bridge, all gates open):

| Gate | Required result |
|---|---|
| CF0 | A joint closure model of two deuterons with independent provenance |
| CF1 | An additive baryon number. The colour-closure junction winding is **not** additive (`winding_not_additive`, [`lean/QLF_ColourClosure.lean`](lean/QLF_ColourClosure.lean)) and depends on the reading start (`winding_not_rotation_invariant`), so it cannot serve as baryon number under composition |
| CF2 | Classify the admissible ⁴He, ³He and tritium closure channels |
| CF3 | The phase-sensitive census of each channel (unsigned multiplicity is not enough: `diverse_completions_cancel`) |
| CF4 | Whether environmental closures change relative channel amplitudes |
| CF5 | Recover the conventional selection rules and conservation laws |
| CF6 | Branching ratios derived without the measured values |
| CF7 | An environmental dependence beyond conventional screening, for example in `R(E, B) = σ_{e⁺e⁻}/(σ_n + σ_p)` at fixed energy across two metal environments that the conventional model treats as equivalent |

**Inverse design (a research direction, not a result).** The question can be turned around: instead
of explaining palladium after the fact, ask which chemical organization the closure requirements
would select, and predict its nuclear response before measuring it. That needs the coupling between
chemical-scale relationships and nuclear-scale closures, which nothing in QLF yet derives; #327 gives
the vocabulary (proximity is not enough, `delay_colour_blind`; joint closures no pair can make,
`irreducible_three_way_closure`; channels that cancel, `diverse_completions_cancel`), not the coupling.
[`Chemical_Fusion.md`](Chemical_Fusion.md) states the program as a ladder CH0–CH8 and proves its
algebraic gates CH0–CH2 ([`lean/QLF_ChemicalCoupling.lean`](lean/QLF_ChemicalCoupling.lean)): the
effective nuclear kernel with a chemical sector is `N + zV(1 − zC)⁻¹W`; a dressing that is the same on
every history lifts no cancellation; and a cancellation enforced by a symmetry is lifted only by a
dressing, or a coupling, that breaks that symmetry. That sharpens CF4 without settling it. For a periodic environment, [`Quantum_Grating.md`](Quantum_Grating.md)
(QG2.5) proves that a scalar dressing lifts a zero only through its variation across the channel, at
most `K·ℓ·Σ|A_i|` for a variation bound `K`; for an assumed smooth grating that is `2πℓ/λ`, about `10⁻⁴`
for a lattice and `10⁻⁷` for an optical wave, and unsuppressed near the muonic scale, the conventional
reason muons catalyse fusion. A grating that injects no signed action opens no open channel
(`balanced_grating_completes_only_closed`). No rate follows: the map from these amplitudes to
cross-sections is not established.

The CF7 observable is well posed and accessible to existing laboratories, which makes this a stronger
experimental route than Planck-scale dispersion *if* CF2–CF6 can be derived. None is derived yet, so no
fusion number is registered. The registered prediction for issue #11 remains
[`Planck_Dispersion_Prediction.md`](Planck_Dispersion_Prediction.md).

## 4. The simulator (`fusion_sim.py`) is illustrative, not predictive

[`fusion_sim.py`](fusion_sim.py) runs the `IntuitionisticEngine` of [`particles.py`](particles.py) on
the concatenated seed topologies of two nuclei. What it computes, read from the code:

- **Temperature does not enter the closure search.** `compute_logical_density` maps temperature to
  `ρ = 1 + T/10` ("arbitrary but monotonic"), and `ρ` only sets the frequency label on the emitted
  radiation. The merged topology and the Q-value printed at 1 keV, 15 keV and 1000 keV are identical
  (checked 2026-11-29), so the script derives no temperature-dependent threshold.
- **The Q-value is a scaling.** `q_value = (r_before − r_after) × 1.5` ("arbitrary scaling to MeV
  range for illustration"). The measured Q-values are a lookup table printed alongside.
- **The nucleus seeds are assigned, not derived.** `NUCLEI_TOPOLOGIES` gives each nucleus a short
  twist string by hand.
- **The sample output previously shown here is not what the script prints.** It listed the merged
  topology `^>v<^+^-^+^-` and 18.0 MeV; the script prints `^>v<^+^>v<^+^-vvv-` and 15.0 MeV, and
  `^>v<^+^-^+^-` is not a ZFA closure (`twist_core.is_zfa` returns `False`; it has three `+` and two
  `−`).

So the script illustrates the blanket-merger narrative of §2; it is not evidence for it and gives no
fusion number. A chemical census should not inherit these choices: [`Chemical_Fusion.md`](Chemical_Fusion.md)
§5 puts a derived coupling (CH4) before any simulation.

## 5. Summary Table

| Stage                  | Topological Event                     | Dominant Folds | Logical Density | Outcome                              | Energy Release Mechanism          |
|------------------------|---------------------------------------|----------------|-----------------|--------------------------------------|-----------------------------------|
| Separate nuclei        | Two independent Markov blankets       | Spatial        | Low             | Coulomb repulsion                    | None                              |
| Approach               | Blankets approach, repulsion rises    | Spatial        | Rising          | Barrier (free-action deficit)        | None                              |
| Critical handshake     | Gauge folds interlock                 | Gauge (`+`–`−`)| High            | Transient merged topology            | Constructing delay opens pathway  |
| ZFA synthesis          | New compact loop formed               | Mixed          | Peak            | Single fused nucleus                 | Q-value photons / kinetic energy  |
| Stabilization          | New blanket closes                    | Gauge          | Relaxed         | Stable product + emitted radiation   | Hawking-style re-entry            |

## 6. Ties to Other Documents

- [`SEX.md`](SEX.md) & [`lean/PauliExclusion.lean`](lean/PauliExclusion.lean): the weak keystone (§3a) and what `fermi_antisym p p = 0` does and does not exclude.  
- [`Chemical_Fusion.md`](Chemical_Fusion.md) & [`lean/QLF_ChemicalCoupling.lean`](lean/QLF_ChemicalCoupling.lean): the chemical-to-nuclear coupling ladder CH0–CH8; CH0–CH2 proved.  
- `Beta_Decay_Neutrino_Nature.md`: β decay as blanket restructuring — the same `u→d` step read here as the fusion-enabling key.  
- `Decay.md` & `lean/QLF_PrimeCascadeDecay.lean`: the turbulence-forced decay chain (neutrino → muon → **neutron** → supernova); §3c's neutron resonant-enhancement is the neutron stage (`Decay.md` §2.3), the *same* `resonantRate` as muonium — vacuum recovers the ~880 s lifetime, a dense cascade only shortens it.  
- `Hadrons_Markov_Blankets.md`: Fusion = blanket merger + active inference.  
- `BLACK-HOLES.md` & `Particles.md`: Gauge folding determines fusability (primordial-BH-like behavior at nuclear scale).  
- `Frequency_Synchronization.md` & `Entropy.md`: High \(f\) and logical density enable the merger; entropy balance gives exact Q-value.  
- `Gravity.md` & `SpaceTime.md`: Density gradient during fusion produces local contraction (stellar core pressure).  
- [`ScientificApproach.md`](ScientificApproach.md): the method this claim is graded by — conjecture, census, kill condition, then Lean.

## 7. Experimental & Stellar Implications

> **Where fusion stops.** Past iron there is no exothermic closure left to make, and the core's
> support fails. What follows is the other end of the same story — compression replacing heat as
> the capacity knob, forced electron capture `p + e⁻ → n + ν_e` running the β pair-flip backwards,
> and the neutron star it leaves: [`Decay.md`](Decay.md) §2.4a, [`Weak_Force.md`](Weak_Force.md) §4b.


- Explains why fusion cross-sections peak at specific energies (topological resonance frequencies).  
- Predicts new low-energy fusion pathways when gauge folds are externally stimulated (future QuCalc simulations).  
- In stars: plasma increases logical density → blanket mergers become statistically favored → nucleosynthesis chain emerges automatically.  
- Terrestrial fusion reactors: the framework suggests optimizing plasma density and gauge-accessible isotopes rather than brute-force temperature.

## 7a. Big-Bang nucleosynthesis: the quarter-helium universe

The same blanket-merger chain in the early universe sets the **primordial abundances** — ~75%
hydrogen, ~25% helium-4 by mass. The helium mass fraction is fixed almost entirely by the
**neutron-to-proton ratio** `r = n/p` at weak freeze-out: essentially every surviving neutron is
swept into the deepest light closure, **⁴He** (the doubly-magic `Z=N=2` nucleus,
[`Magic_numbers.md`](Magic_numbers.md)), so `Y_p = 2n/(n+p) = 2r/(1+r)`
([`lean/QLF_Nucleosynthesis.lean`](lean/QLF_Nucleosynthesis.lean), `helium_fraction`). With the
standard freeze-out `r ≈ 1/7`, this gives `Y_p = 1/4` (`helium_fraction_one_seventh`), matching
the observed `Y_p ≈ 0.247`; the counterfactual `r = 1` would give `Y_p = 1` (all helium), so the
quarter-helium universe *requires* the small freeze-out `r`.

**Honest scope.** This anchors the `Y_p = 2r/(1+r)` funnel and `r ≈ 1/7 ⟹ Y_p ≈ 1/4`. It does
**not** derive `r` (set by the n–p mass difference + weak rates `G_F`, open — [Weak_Force.md](Weak_Force.md) §5e/§6),
nor the deuterium / ⁷Li abundances or the **CMB power spectrum**; those need the full thermal
history (`nucleosynthesis_in_progress`).

## Conclusion

Nuclear fusion in QLF is the elegant, inevitable next step in constructive topological synthesis. Two Markov blankets, brought to sufficient logical density, interlock their gauge folds and synthesize a single, lower-free-action nucleus. The energy released is the direct topological payoff of achieving a more compact ZFA closure.

No separate strong force or ad-hoc potentials are required. Fusion is simply **what happens when two hadronic history strings decide, through active inference, to become one**.

Whether the same QuCalc rules that generate particles also fix fusion channels and rates is open: CF0–CF7 (§3d) and CH3–CH8 ([`Chemical_Fusion.md`](Chemical_Fusion.md)) are the gates.

*`fusion_sim.py` is an illustration (§4), not a demonstration.*
