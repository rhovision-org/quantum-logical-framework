# QLF Flow Chart — a visual map of the framework

> **This is a navigation map of the [Quantum Logical Framework (QLF)](README.md)** — one substrate, five
> families, twelve domains, and the documents that derive each. The **Jump to** and **Open** links are the
> navigation; the visual diagrams live in the rendered version linked below.

The taxonomy: **one substrate → five domain families → twelve domains → the individual results.**

---

## Master map — the substrate and its twelve domains

```mermaid
flowchart LR
  S["The QLF Substrate 8-twist alphabet - ZFA closure - synthesized spacetime"]
  S --> FND["Foundations"]
  S --> MAT["Matter and forces"]
  S --> EMR["Emergent matter"]
  S --> GRV["Gravity and the cosmos"]
  S --> FRN["Frontiers"]
  FND --> D1["1 Space, time and the continuum"]
  FND --> D2["2 The fundamental constants"]
  FND --> D12["12 Quantum field theory and renormalization"]
  MAT --> D3["3 Forces"]
  MAT --> D4["4 Atoms and QED"]
  MAT --> D7["7 Particles and the Standard Model"]
  EMR --> D11["11 Chemistry, molecules and folding"]
  GRV --> D5["5 Gravity and GR"]
  GRV --> D6["6 Cosmology and the dark sector"]
  FRN --> D8["8 Quantum-gravity / TOE pillars"]
  FRN --> D9["9 The Millennium Prize program"]
  FRN --> D10["10 Beyond the SM"]
  FND --> MTH["Methods and evidence: Paper I v0.3"]
  FND --> SL["Two-phase / strange-loop bootstrapping"]
  FND --> REL["Relativity: free Dirac-walk boost covariance F; tree-level contact amplitudes covariant to O(κ²) (N); loops untested; interacting return NOT_STARTED (#207)"]
  FND --> LEP["Lepton mass-ratio protocol (#140): B-OPEN; delta not derived; L=8 filter / L=10 ambiguity"]
  FND --> MAP["Map ≡ territory under ZFA (B-OPEN interpretation; issue #213)"]
  SL -.->|frames| MTH
  MTH -.->|audits| D2
  MTH -.->|audits| D6
  MTH -.->|audits| D8
  click MTH "#methods-and-evidence-paper-i-v03"
  click SL "https://github.com/rhovision-org/quantum-logical-framework/blob/main/Strange_Loops.md" _blank
  click REL "https://github.com/rhovision-org/quantum-logical-framework/blob/main/Relativity_Principle.md" _blank
  click LEP "https://github.com/rhovision-org/quantum-logical-framework/blob/main/Lepton_Mass_Ratio_Protocol.md" _blank
  click MAP "https://github.com/rhovision-org/quantum-logical-framework/blob/main/Map_Is_Territory.md" _blank
  click MT "https://github.com/rhovision-org/quantum-logical-framework/issues/213" _blank
  click KNW "https://github.com/rhovision-org/quantum-logical-framework/blob/main/Strange_Loops.md#3a-the-deeper-loop-closure-knowledge-and-the-immanent-self-model" _blank
  click AIB "https://github.com/rhovision-org/quantum-logical-framework/blob/main/verification/strange-loop/self_knowledge_target.md" _blank
  click EVT "https://github.com/rhovision-org/quantum-logical-framework/blob/main/Strange_Loops.md#2a-the-primitive-event-mutual-satisfaction-not-recursion" _blank
  click RHO "https://github.com/rhovision-org/quantum-logical-framework/blob/main/Strange_Loops.md#2b-the-ρ-calculus-analogy-capabilities-join-and-reflection" _blank
  click QKB "https://github.com/rhovision-org/quantum-logical-framework/pull/216" _blank
```

**Jump to:** [1 Space, time and the continuum](#1-space-time-and-the-continuum) &middot; [2 The fundamental constants](#2-the-fundamental-constants) &middot; [3 Forces](#3-forces) &middot; [4 Atoms and QED](#4-atoms-and-qed) &middot; [5 Gravity and GR](#5-gravity-and-gr) &middot; [6 Cosmology and the dark sector](#6-cosmology-and-the-dark-sector) &middot; [7 Particles and the Standard Model](#7-particles-and-the-standard-model) &middot; [8 Quantum-gravity / TOE pillars](#8-quantum-gravity--toe-pillars) &middot; [9 The Millennium Prize program](#9-the-millennium-prize-program) &middot; [10 Beyond the SM](#10-beyond-the-sm) &middot; [11 Chemistry, molecules and folding](#11-chemistry-molecules-and-folding) &middot; [12 Quantum field theory and renormalization](#12-quantum-field-theory-and-renormalization) &middot; [Methods and evidence](#methods-and-evidence-paper-i-v03)

The five families: **Foundations** (1-2, 12) &middot; **Matter and forces** (3, 4, 7) &middot; **Emergent matter** (11) &middot; **Gravity and the cosmos** (5-6) &middot; **Frontiers** (8-10).

The **Methods and evidence** layer is **cross-cutting**, not a sixth domain: it audits claims across the families without changing the taxonomy.

**Two-phase / strange-loop bootstrapping:** the controlled metalanguage ↔ substrate loop, the primitive event as mutual closure of two incomplete perspectives, the ρ-calculus/QKB listener–trigger analogy, the observer self-reference/no-time-loop distinction, and the active-inference/self-knowledge-bisimulation targets are collected in [`Strange_Loops.md`](Strange_Loops.md), with the conservativity resolution in [`Mathematics_From_QLF.md`](Mathematics_From_QLF.md) §2 and the possibility/record distinction in [`Philosophy.md`](Philosophy.md) §3d.

**Map ≡ territory (issue #213):** the formal substrate components are `F`/verified at collaborator tier; the identification itself is `B-OPEN`/conjecture; ZFA exclusivity is an `E-candidate` with kill conditions. Standard QM and classical physics are treated as incomplete maps. This is graded in [`Map_Is_Territory.md`](Map_Is_Territory.md), not asserted as a theorem. See also [#207](https://github.com/rhovision-org/quantum-logical-framework/issues/207) and [#11](https://github.com/rhovision-org/quantum-logical-framework/issues/11).

**Lepton protocol risks:** the #140 pre-registration is `B-OPEN`; `delta` is not derived. The `L = 8` tau uniqueness depends on a load-bearing 3-axis filter, and the parent-continuation rule is ambiguous at `L = 10`. These risks stay visible rather than being resolved by the protocol. See [`Lepton_Mass_Ratio_Protocol.md`](Lepton_Mass_Ratio_Protocol.md), [`claim_records/lepton_mass_ratio.json`](claim_records/lepton_mass_ratio.json), and issue [#140](https://github.com/rhovision-org/quantum-logical-framework/issues/140).

**Gravity and long-range order (B-OPEN):** the orientation-blind count between balanced bodies is a gravity *hypothesis*, not a theorem; the physical return from oriented area to curvature is `NOT_STARTED`. The Peierls wall count is formal, but the contour map to long-range order is not proved. See [`Collective_Electrodynamics.md`](Collective_Electrodynamics.md) §7a, issue [#207](https://github.com/rhovision-org/quantum-logical-framework/issues/207), and [`Open_Problems.md`](Open_Problems.md).

**Relativity split:** free Dirac-walk boost covariance is `F` in the exact-footprint anchor baseline. Interacting stage 4 is done on its grid: tree-level amplitudes of Lorentz-scalar contacts are covariant to `O(κ²)` (`N`), stage-3 conservation holds for a matrix contact ([`QLF_SpinorContact`](lean/QLF_SpinorContact.lean)), and on reading (A) shared pairs give the vector contact ([`QLF_SharedPairSign`](lean/QLF_SharedPairSign.lean)). Stage 5 (loops, the Collins test) was pre-registered and its run is `INVALID`: the Feynman-ordered loop vanishes on the walk ([`QLF_PiDoubler`](lean/QLF_PiDoubler.lean)), so it waits on stage 6. Interacting boost covariance and the conservative return stay `B-OPEN`/`NOT_STARTED`. The census symbol's kinetic reading is an assumption, and the census-vs-walk off-axis sign remains open. See [`Relativity_Principle.md`](Relativity_Principle.md) §7a, [`claim_records/relativity_boost.json`](claim_records/relativity_boost.json), and issue [#207](https://github.com/rhovision-org/quantum-logical-framework/issues/207).

**Evidence layer (cross-cutting, not a sixth domain):** Paper I v0.3's claim-record method separates **`F`** (audited formal statement), **`N`** (reproduced numerical result), **`B-OPEN`** (interpretation bridge) and **`E`** (empirical evidence; none established here), with the **G0–G6** gates and the reviewed exact-footprint anchor baseline ([`lean/axiom_footprints.expected.json`](lean/axiom_footprints.expected.json)). The map below is a navigation map, not a claim that every numerical agreement is a closed physical theorem. See [Methods and evidence: Paper I v0.3](#methods-and-evidence-paper-i-v03), [`Claim_Status.md`](Claim_Status.md), [`Proof_to_Physics.md`](Proof_to_Physics.md), the [Paper I v0.3 Gist](https://gist.github.com/jimscarver/71a87155e7e65099c9bfd8ba710462f1), and [`verification/paper-i-v0.3/`](verification/paper-i-v0.3/README.md).

**Emergent matter** is the one family that is not fundamental physics. The other four ask what the
substrate *is*; this one asks what it **assembles** once atoms exist — and it earns a family of its own
precisely because nothing in it is a new law. Chemistry, polymers and folding all run on the rule domains
3–4 already established, which is the claim being made by putting them on the map at all.

**Open:** [`README.md`](README.md)

Root reading: **everything derives from the 8-twist substrate under Zero Free Action** —
[`Philosophy.md`](Philosophy.md) (possibilist ontology, and §3a the *working method*: things happen every
way that closes; ZFA decides what closes first, and what happens in the most ways happens most often), [`WHITE_PAPER.md`](WHITE_PAPER.md).

**The method's limit, proven:** [`Law_Of_Exceptions.md`](Law_Of_Exceptions.md) — *a system with more
states can always break a finite closure*, so every restrictive law has a real, constructed exception and
no finite closure is final ([`QLF_LawOfExceptions`](lean/QLF_LawOfExceptions.lean)). The law is
**capacity-relative**, not "anything is possible": the exception to a capacity-`R` closure is the fold
`[+^{R+1} −^{R+1}]`, unadmitted at `R` and closing at `R + 1`, and unbounded ZFA has none. The capacity
ladder is also where possibilities grow: closures at length `2n` number at least `16^n/(2n+1)²`, so blind
search over them is exact only at exponential cost, deterministic or randomized
([`Possibility_Growth.md`](Possibility_Growth.md), [`QLF_PossibilityGrowth`](lean/QLF_PossibilityGrowth.lean);
a relativized query bound, so P vs NP and `qlf_cost_model` are untouched). Capacity turns out to
be an **excursion** budget ([`QLF_ClosureDepthLaw`](lean/QLF_ClosureDepthLaw.lean)), which is why the
proton dissolves at `T_c` and baryon number at `T_EW` while electric charge — whose proof carries no
capacity — has no exception at any scale. Corollary for everything below: **construction proves
possibility, not uniqueness.**

**An application of that same capacity machinery:** [`Mpemba.md`](Mpemba.md) — anomalous relaxation, where
relaxation time *is* the maximum excursion, giving a proven no-go (none for the imbalance measure), a
proven enabler (no scalar determines relaxation), and proven **instances** (more energy closing strictly
faster) — while the ensemble effect and the water phenomenon stay open
([`QLF_Mpemba`](lean/QLF_Mpemba.lean)).

**Foundational logic & mathematics:** the substrate's *logic* is **quantum logic** — argued as the correct
foundation of mathematics (bottom-up, sound vs. exploding) in [`Quantum_Logic_Foundations.md`](Quantum_Logic_Foundations.md),
with the minimal quantum logic `MO2` machine-verified on the substrate (orthomodular + non-distributive,
[`lean/QLF_QuantumLogic.lean`](lean/QLF_QuantumLogic.lean)); and ordinary mathematics *emerging* from it (ℕ,
the ring, `μ₄`, su(2)/su(3), the continuum as completion) in the companion [`Mathematics_From_QLF.md`](Mathematics_From_QLF.md).
The **category-theoretic** shape — the causal-set base category, ZFA as an equalizer, the capacity-horizon
**bifibration** whose free prime-factorisation *forces* self-similarity (and closes the log-periodic channel,
so the α-residual weight `w = 1/2` is structural), the Tannakian/anabelian layer, RhoQuCalc as a dagger SMC —
is collected in [`Category_Theory_QLF.md`](Category_Theory_QLF.md) (a description, not an axiom).
**Truth is objective across observers, and in two ways** ([`lean/QLF_MultiObserver.lean`](lean/QLF_MultiObserver.lean),
no axioms): whether a history closes, and the phase it carries, are the *same in every observer's frame*
(the discrete axis-permutation × gauge-swap group) — so two or more perspectives agree on the truth
(`observers_agree`), witnessed by two invariants, the count verdict and the Pauli scalar it entails
(`truth_from_two_perspectives_in_two_ways`). The `/solve` "meeting of minds" consensus is a theorem.
**It from bit:** the unit of information is the two-valued **½-spin closure** — one bit (`log 2` for the spinor
alphabet `{+I,−I}`) vs *zero* for a single-valued vector `{+I}` — the `2π` double-valuedness reproven from the
explicit rotation matrices and grounding the spinor **Cartan** discovered in 1913 as the carrier of information
([`lean/QLF_SpinorInformation.lean`](lean/QLF_SpinorInformation.lean), [`Mathematics_From_QLF.md`](Mathematics_From_QLF.md) §Rung 5a).

**The 2026 discoveries, read on the substrate:** [`Discoveries_2026.md`](Discoveries_2026.md) takes 29
results of 2026: [Part I](Discoveries_2026.md#part-i), the twelve segments of Nap Theory's video
[*The Most Insane Physics Discoveries Of 2026*](https://youtu.be/NwKzvBN9wh4),
[Part II](Discoveries_2026.md#part-ii), thirteen results the video does not cover, and
[Part III](Discoveries_2026.md#part-iii), four from late 2026, and the [pure QLF results](Discoveries_2026.md#p18) of the year, each with its status. For each it gives what QLF already said, what is now proved
([`QLF_Discoveries2026`](lean/QLF_Discoveries2026.lean), no axioms), and a prediction or kill condition.
They land in domains 7, 10 and 11 below. One of them corrected QLF: STAR's baryon junction exposed that the
windowed winding reads the neutron as `B = 0`, so baryon number now lives on the junction, the spatial
projection that no gauge twist can move ([`QLF_BaryonWinding`](lean/QLF_BaryonWinding.lean)).

**Harmonic-closure model:** reality and constructable truth are the *closing spectrum* of frequency-component closures — each frequency `f = 1/R` is one ZFA closure, i.e. a quantum-logical **computation** (a set of Feynman diagrams: path integral = generate, ZFA closure = the firebreak selecting the physical ones) ([`Frequency_Synchronization.md`](Frequency_Synchronization.md) §0).

---

## 1. Space, time, and the continuum

```mermaid
flowchart TD
  S["8-twist substrate - ZFA"]
  S --> R["Closure-reachability pre-geometric causal set"]
  R --> D["3 spatial dimensions"]
  S --> T["Time = per-event Planck tick"]
  D --> SP["Synthesized spacetime"]
  T --> SP
  S --> CN["No continuum / no Choice"]
  CN --> FO["No Wheeler metric foam - Planck closure floor"]
```

**Connectors:** *causal order* &rarr; Closure-reachability (pre-geometric causal s… &middot; *faithful 3-D render* &rarr; 3 spatial dimensions &middot; *logical latency* &rarr; Time = per-event Planck tick &middot; *synthesize* &rarr; Synthesized spacetime &middot; *RCA_0 floor* &rarr; No continuum / no Choice

**Open:** [`README.md`](README.md) · [`SpaceTime.md`](SpaceTime.md) · [`TheContinuum.md`](TheContinuum.md) · [`Aether_QLF.md`](Aether_QLF.md)

**Draft finite slice:** [`Spatial_Response_QLF.md`](Spatial_Response_QLF.md) — independent `ΔS`/`Δd`
ledger; binding does not automatically imply contraction. Gravity, 3D metric and string tension are
out of scope.

`3` is the minimal dimension that renders any relational structure faithfully — and it reappears
everywhere below ([`SpaceTime.md`](SpaceTime.md) §3a).

**Planck floor:** no coherent closure is smaller than `√2` Planck lengths (`planck_length_floor`), so
Wheeler's metric foam has no premise here; the vacuum's virtual activity is kept, and whether the
rendered geometry has Planck-scale structure is open ([`Planck_Scale.md`](Planck_Scale.md),
[#369](https://github.com/rhovision-org/quantum-logical-framework/issues/369)).

---

## 2. The fundamental constants

The `6 spatial + 2 gauge` split (the `3` axes) fixes a family of constants. **α is the flagship.**

```mermaid
flowchart TD
  SP["6+2 split -> 3 spatial axes"]
  SP --> AL["alpha = 1/137 (formal leading; B-OPEN physical map)"]
  SP --> WK["sin^2theta_W = 3/8"]
  SP --> OL["Omega_Lambda ~ log 2 (reported match; B-OPEN)"]
  AL --> AB["B-OPEN: count -> measured coupling at scale; defeater: failed scale map or alpha drift"]
  SP --> NW["Newton 1/r^2"]
  SP --> MG["nuclear magic numbers"]
  S2["3-quark Borromean closure"] --> MP["m_p/m_e = 6pi^5 (structural; B-OPEN)"]
  AL --> MPI["m_pi/m_e = 274"]
```

**Connectors:** *N = 3^2* &rarr; alpha = 1/137 &middot; *spatial 3/8* &rarr; sin^2theta_W = 3/8 &middot; *gauge 2/8* &rarr; Omega_Lambda ~ log 2 (observed match) &middot; *surface ~ r^2* &rarr; Newton 1/r^2 &middot; *l = 3* &rarr; nuclear magic numbers &middot; *6pi^5* &rarr; m_p/m_e = 6pi^5 &middot; *2/alpha* &rarr; m_pi/m_e = 274

**Open:** [`SpaceTime.md`](SpaceTime.md) · [`Alpha.md`](Alpha.md) · [`Weak_Force.md`](Weak_Force.md) · [`Cosmological_Constant.md`](Cosmological_Constant.md) · [`Gravity_From_Delay.md`](Gravity_From_Delay.md) · [`Magic_numbers.md`](Magic_numbers.md) · [`Proton_Resonance_R_e.md`](Proton_Resonance_R_e.md) · [`Pion_QLF.md`](Pion_QLF.md) · [`Genesis.md`](Genesis.md)

The census spectrum explorer [`Genesis.md`](Genesis.md) exercises the constants sector end-to-end: the exact `−p/2` census spectral exponent (Lean-anchored, `QLF_CensusWalk`), census → π, and `α⁻¹ = 128 + d²` (`d = 3 → 137`).

**α's full story** (derivation, IR/3-D scale, the running, the no-drift theorem, 4D/5D
over-determination): [`Alpha.md`](Alpha.md). The current claim record uses the exact formal
comparator-residual band `(1/64, 0.04814)`, not the older strict `137.048` bound; the structural
**`137.032` is reported, not re-derived**, and the count-to-renormalized-coupling map remains
**`B-OPEN`**. Defeater: a failed scale map or a confirmed α variation. See [`Claim_Status.md`](Claim_Status.md)
and [`claim_records/alpha.json`](claim_records/alpha.json).

---

## 3. Forces

One gauge-twist mechanism, seen from three projections of the 3-axis structure.

```mermaid
flowchart TD
  AX["3 spatial axes + 2 gauge"]
  AX --> EM["U1 - electromagnetism"]
  AX --> WK["SU2 - weak"]
  AX --> ST["SU3 - strong"]
  AL["alpha derived"] --> CPL["dimensionless couplings"]
  EM --> UNI["one force, three projections"]
  WK --> UNI
  ST --> UNI
```

**Connectors:** *abelian* &rarr; U(1) - electromagnetism &middot; *non-abelian, chiral* &rarr; SU(2) - weak &middot; *colour, confined* &rarr; SU(3) - strong &middot; *+ one mass = scale* &rarr; dimensionless couplings &middot; *projection* &rarr; one force, three projections

**Open:** [`Forces_From_Three_Axes.md`](Forces_From_Three_Axes.md) · [`Electricity.md`](Electricity.md) · [`Weak_Force.md`](Weak_Force.md) · [`Alpha.md`](Alpha.md) · [`Forces_From_Alpha.md`](Forces_From_Alpha.md)

**Draft finite slice:** [`Gluon_Closure_Dynamics.md`](Gluon_Closure_Dynamics.md) — two-channel `F₃²` vertex-gluing model with a finite `d_G` census. GL7 (logical → physical distance) and GL8 (string tension) are out of scope; no QCD/potential claim.

---

## 4. Atoms and QED

Everything here is **downstream of the derived α** ([`Alpha.md`](Alpha.md) §10).

```mermaid
flowchart TD
  AL["alpha = 1/137"]
  AL --> RY["Rydberg / Bohr"]
  AL --> DI["Dirac fine structure"]
  AL --> LA["Lamb shift"]
  AL --> GM["g-2"]
  AL --> VK["von Klitzing R_K"]
  AL --> HF["hyperfine / 21 cm"]
```

**Connectors:** *1/2alpha^2m_e c^2* &rarr; Rydberg / Bohr &middot; *~ alpha^2* &rarr; Dirac fine structure &middot; *loop alpha* &rarr; Lamb shift &middot; *alpha/2pi* &rarr; g-2 &middot; *Z_0/2alpha* &rarr; von Klitzing R_K &middot; *~ alpha^4* &rarr; hyperfine / 21 cm

**Open:** [`Alpha.md`](Alpha.md) · [`Hydrogen.md`](Hydrogen.md) · [`Dirac_Correction.md`](Dirac_Correction.md) · [`Lamb_Shift.md`](Lamb_Shift.md) · [`g_minus_2.md`](g_minus_2.md) · [`Electricity.md`](Electricity.md) · [`Magnetism_Spatial_Dynamics.md`](Magnetism_Spatial_Dynamics.md)

---

## 5. Gravity and GR

```mermaid
flowchart TD
  EN["Entropy = forgotten record (A02 possibilism; C06; finite census)"]
  HO["Holographic event-counting + log 2"]
  EN --> HO
  HO --> NG["Newton's law + G"]
  NG --> ME["Mercury perihelion"]
  HO --> EE["Einstein equations equation of state"]
  EE --> CV["Curvature"]
  EE --> GW["Gravitational waves"]
  SA["Stationary action = most ways"]
  SA --> EE
  CV --> BH["Falling into black holes: the horizon is a perspective"]
  BH --> RK["1 g rocket: every perspective has a horizon"]
  RK --> ER["Everything is relative: views differ, closures agree"]
```

**Connectors:** *C06 + finite census* &rarr; entropy as forgotten record &middot; *G = L_P^2c^3/hbar* &rarr; Newton's law + G &middot; *43''/century* &rarr; Mercury perihelion &middot; *deltaQ = T deltaS* &rarr; Einstein equations (equation of state) &middot; *causal order -> metric* &rarr; Curvature &middot; *spin-2, v = c* &rarr; Gravitational waves &middot; *Hilbert: delta S = 0 at balance* &rarr; Einstein equations &middot; *river model* &rarr; Falling into black holes &middot; *equivalence principle* &rarr; 1 g rocket &middot; *horizons are relations* &rarr; Everything is relative

**Open:** [`Entropy.md`](Entropy.md) · [`Gravity_From_Delay.md`](Gravity_From_Delay.md) · [`Mercury_Perihelion.md`](Mercury_Perihelion.md) · [`Einstein_Equations.md`](Einstein_Equations.md) · [`Curvature.md`](Curvature.md) · [`Stationary_Action.md`](Stationary_Action.md) · [`Falling_Into_Black_Holes.md`](Falling_Into_Black_Holes.md) · [`Rocket_To_The_Horizon.md`](Rocket_To_The_Horizon.md) · [`Everything_Is_Relative.md`](Everything_Is_Relative.md)

---

## 6. Cosmology and the dark sector

**Perspective holography audit:** [`Perspective_Holography_StageC.md`](Perspective_Holography_StageC.md) records finite-surrogate reconstruction failures and the next formal targets; no physical holography claim is closed.

**Cosmic closure audit:** [`Cosmic_Closure_QLF.md`](Cosmic_Closure_QLF.md) records the finite logical-origin, compression, measure, potential-infinity and clock gates G1–G6. It makes no numerical-age or continuum claim; `N` is not derived, and the physical holography bridge stays B-OPEN.

```mermaid
flowchart TD
  EV["ZFA event synthesis w = -1"]
  EV --> OL["Horizon count closes the 10^122 catastrophe; Omega_Lambda ~ log 2 matched"]
  EV --> IN["Inflation same field"]
  EV --> DM["Dark matter: closure-balance RAR (B-OPEN physical reading)"]
  DM --> SP["SPARC: 147 galaxies / 2696 points; N retrospective benchmark; B-OPEN / G5"]
  SP --> SD["Defeater: reproduced mismatch or failed independent replication"]
  OL --> DE["Dark energy"]
  EV --> AGE["Cosmic age: H0-calibrated; N open"]
  EV --> NS["^4He fraction Y_p ~ 1/4"]
  OL --> CORE["Concordant with LCDM data CMB BBN age Omega_Lambda w = -1"]
  AGE --> CORE
  AGE --> GUPTA["Gupta CCC+TL falsification: B-OPEN"]
  NS --> CORE
  DM --> DIV["Divergent on LCDM interpretation particle CDM and static Lambda"]
  DE --> DIV
  EV --> TG["Thermodynamic gravity Jacobson Bekenstein derives 8piG"]
```

**Connectors:** *gauge 2/8* &rarr; Horizon count closes the 10^122 catastrophe; Omega_Lambda ~ log 2 matched &middot; *high-V epoch* &rarr; Inflation (same field) &middot; *denser logic* &rarr; Dark matter (no particle) &middot; *residual w = -1* &rarr; Dark energy &middot; *event rate* &rarr; H0-calibrated cosmic age; N open &middot; *freeze-out n/p* &rarr; ^4He fraction Y_p ~ 1/4 &middot; *measured values* &rarr; Concordant with LCDM data &middot; *interpretive pillars* &rarr; Divergent on LCDM interpretation &middot; *equation of state* &rarr; Thermodynamic gravity

**Open:** [`Gupta_CCC_TL.md`](Gupta_CCC_TL.md) ([parent #234](https://github.com/rhovision-org/quantum-logical-framework/issues/234)) · [`Cosmological_Constant.md`](Cosmological_Constant.md) · [`Curvature.md`](Curvature.md) · [`DarkMatter.md`](DarkMatter.md) · [`SPARC.md`](SPARC.md) · [`AgeOfUniverse.md`](AgeOfUniverse.md) · [`Fusion.md`](Fusion.md) · [`Mysteries_Of_Physics.md`](Mysteries_Of_Physics.md) §3a

Dark matter is the closure-balance RAR, tested retrospectively on 147 SPARC galaxies (`a₀ = cH₀/2π`, the `2π` derived; [`SPARC.md`](SPARC.md)). The analysis uses target-informed selection and a seal before residual scoring, so it is an **`N` consistency benchmark**, not a blind/independent trial. The physical interpolation/form remains **`B-OPEN`**; G5 is `INCOMPLETE`. `a₀` is constant locally (`a₀/(cH) = 1/2π`) and scales with `H(z)` across redshift; the MUSE-DARK data prefer this expansion clock over the age clock and a constant `a₀` ([`DarkMatter.md`](DarkMatter.md) §5c). On that clock the dark-matter fit votes for the local `H₀ ≈ 72.9`, a conditional vote on the **Hubble tension**, not a resolution (§5a). The dynamical `ρ_Λ ∝ H²` reading is excluded, so QLF is no longer in the early-dark-energy class. **No epoch is special, in the own-clock sense:** every observer sees the same rate profile, faster behind and slower ahead (`QLF_InflationObserver`, pre-registered; a constant `Λ` would break it). **Named tension:** `ρ_Λ ∝ H²` then keeps `Ω_Λ = log 2` at recombination and BBN, far above early dark-energy bounds ([`Curvature.md`](Curvature.md) §8a).

**Convergence with accepted cosmology (the ledger, [`Mysteries_Of_Physics.md`](Mysteries_Of_Physics.md) §3a).** QLF is **concordant with ΛCDM's observational core** — the hot Big Bang, CMB, BBN (`Y_p = 1/4`), the ≈13.8 Gyr age, `Ω_Λ = log 2 ≈ 0.69`, and the `w≈−1` accelerating expansion are all reproduced or left intact (*a Big-Bang-singularity alternative, not a hot-Big-Bang-observation alternative*). It **diverges only on ΛCDM's two interpretive pillars** — particle cold dark matter (→ the RAR/MOND reading above) and a static `Λ` (→ dynamical `ρ_Λ ∝ H²`), i.e. the open, contested questions. Its **deeper convergence** is with accepted **thermodynamic/emergent gravity** (Jacobson 1995, Bekenstein–Hawking, holography), from which it *derives* the Einstein `8πG` coefficient and `Λ = log 2` (`QLF_EinsteinEquations`). **Named exception:** `ρ_Λ ∝ H²` keeps `Ω_Λ = log 2` at early epochs, in tension with CMB/BBN early dark-energy bounds ([`Curvature.md`](Curvature.md) §8a).

---

## 7. Particles and the Standard Model

```mermaid
flowchart TD
  TH["3 spatial axes the same 3"]
  TH --> GEN["3 fermion generations"]
  GEN --> KO["Koide -> m_tau"]
  GEN --> MX["CKM / PMNS mixing"]
  TH --> NU["neutrino is Majorana"]
  NU --> BD["beta-decay / 0nubetabeta"]
  TH --> MS["mass spectrum"]
  SP["spin = the twists"] --> HG["mass Higgs mechanism"]
  SP --> BIT["spin-1/2 = one bit - it from bit"]
  TH --> BJ["baryon number = junction winding"]
  BJ --> DC["charge ladder 3Q = 6 - 3k, B = 1 on every rung"]
  TH --> CPT["antiparticle = time mirror - CPT for every word"]
  TH --> GB["Borromean gluon triple + its mirror: closed, B = 0, Q = 0 (proved)"]
  GB --> X23["X(2370) as a glueball: disputed; a QLF word cannot yet tell gluons from quarks (open)"]
```

**Connectors:** *axis count* &rarr; 3 fermion generations &middot; *Q = 2/3* &rarr; Koide -> m_tau &middot; *3 angles + CP* &rarr; CKM / PMNS mixing &middot; *self-conjugate* &rarr; neutrino is Majorana &middot; *DeltaL = 2* &rarr; beta-decay / 0nubetabeta &middot; *one scale x ratios* &rarr; mass spectrum &middot; *m = 1/R fold delay* &rarr; mass (Higgs mechanism) &middot; *log 2 = one bit* &rarr; spin-1/2 = one bit (it from bit) &middot; *spatial projection (STAR 2026)* &rarr; baryon number = junction winding &middot; *doubly charmed (LHCb 2026)* &rarr; charge ladder 3Q = 6 - 3k &middot; *Hermitian conjugate (BASE 2026)* &rarr; antiparticle = time mirror &middot; *three gluons meet* &rarr; Borromean triple + mirror closes &middot; *BESIII 2026, disputed* &rarr; X(2370) as a glueball

**Open:** [`Standard_Model.md`](Standard_Model.md) · [`Beta_Decay_Neutrino_Nature.md`](Beta_Decay_Neutrino_Nature.md) · [`Per_Qubit_Mass_Quantum.md`](Per_Qubit_Mass_Quantum.md) · [`Spin_QLF.md`](Spin_QLF.md) · [`Higgs.md`](Higgs.md) · [`Mathematics_From_QLF.md`](Mathematics_From_QLF.md) · [`Discoveries_2026.md`](Discoveries_2026.md)

**Muonium control (Issue #377).** On the `neutrino → positronium → muonium → atom` fold-depth
edge, muonium (`μ⁺e⁻`) is the **charged light-proton benchmark**: hydrogen-like atomic interface,
`B = 0`, colour singlet, no three-axis Borromean quarks. It must remain simple at every `ρ`; the
anti-neutrino is the separate **neutral topological dual**. See [`Particles.md`](Particles.md) and
[#377](https://github.com/rhovision-org/quantum-logical-framework/issues/377).

**2026: baryon number moved to the junction.** QLF's own neutron word `>^+/+` reads `B = 0` on the
windowed winding, because each down quark's gauge twist breaks the windows beside it. Read on the
**junction**, the word with its gauge twists removed, both nucleons have `B = 1`, and no gauge-twist
insertion (a W emission, `u ↔ d`) can change it (`junction_insert_gauge`). That is STAR's 2026 claim
that the carrier is the gluon junction, not the valence flavours, reached on the substrate; it agrees on
the carrier, not on STAR's factor-of-two stopping excess. On the same junction LHCb's doubly charmed
baryons sit on `3Q = 6 − 3k` with `B = 1` on every rung, and the antiparticle is the time mirror with the
same length and opposite charge and baryon number, for every word
([`Discoveries_2026.md`](Discoveries_2026.md) §1, §2, V1; [`QLF_BaryonWinding`](lean/QLF_BaryonWinding.lean)).
A three-gluon (Borromean) triple joined to its mirror closes with `B = 0` and `Q = 0`
(`borromean_mirror_neutral`, [`QLF_ColourClosure`](lean/QLF_ColourClosure.lean)); BESIII reads its `X(2370)` as mostly such a glueball, but that is disputed:
a hybrid or a tetraquark also fits. A QLF word does not yet say whether its spatial twists are gluons or valence quarks, so QLF cannot decide it
([`Discoveries_2026.md`](Discoveries_2026.md#p15) §15).

**It from bit — information is the ½-spin closure.** The unit of information is the two-valued spinor closure: one bit (`log 2`) for `{+I,−I}` vs *zero* for a single-valued vector `{+I}` (a single-valued object cannot express a distinction). The `2π` double-valuedness is reproven from the explicit rotation matrices (`spinor_double_valued_vector_blind`: `+I` on the vector `SO(3)` rep, `−I` on the spin-½ `SU(2)` rep), grounding **Cartan**'s 1913 spinor as its carrier. Priority runs *abstraction → physical*: information **is** the distinction, the ½-spin closure its minimal realization ([`lean/QLF_SpinorInformation.lean`](lean/QLF_SpinorInformation.lean), [`Mathematics_From_QLF.md`](Mathematics_From_QLF.md) §Rung 5a).

---

## 8. Quantum-gravity / TOE pillars

**Perspective holography audit:** [`Perspective_Holography_StageC.md`](Perspective_Holography_StageC.md) records finite-surrogate reconstruction failures and the next formal targets; no physical holography claim is closed.

**Cooperative-construction spine:** [`Cooperative_Construction.md`](Cooperative_Construction.md) indexes the proved CC0–CC9 stack in [`Cooperative_Intelligence.md`](Cooperative_Intelligence.md). It is an index, not a TOE upgrade: consensus is not evidence, provenance is conserved, irreducible synthesis and the analogical listener are proved in their stated scopes, count balance is proved order-blind, and first closure is schedule-relative ([`QLF_CooperativeClosure`](lean/QLF_CooperativeClosure.lean), [`QLF_AnalogicalListener`](lean/QLF_AnalogicalListener.lean), [`QLF_CooperativeBridge`](lean/QLF_CooperativeBridge.lean), [`QLF_CooperativeLimits`](lean/QLF_CooperativeLimits.lean), no axioms).

QLF meets the three TOE-candidate programs — and reproduces their wins from the substrate. The merged metric-singlet/lattice-Einstein and Manifestation results are **`F`** as exact named statements, but they strengthen the **ToE claim map**, not the physical bridge: their physical readings remain **`B-OPEN`**, and neither closes G3/G5. The ToE index is a map, not evidence ([`Theory_Of_Everything.md`](Theory_Of_Everything.md), [`Manifestation.md`](Manifestation.md), [`Claim_Status.md`](Claim_Status.md)).

```mermaid
flowchart TD
  S["substrate"]
  S --> LQ["Loop Quantum Gravity"]
  S --> ST["String theory"]
  S --> SU["Supersymmetry"]
  S --> PL["Planck scale"]
  S --> MSM["Metric singlet / lattice Einstein; linearized focusing F; field equations F given cell Clausius + conservation; nonlinear GR B-OPEN"]
  S --> MNF["Manifestation (F formal; physical selection B-OPEN)"]
  S --> OGRAV["Gravity from balanced orientation: B-OPEN; return NOT_STARTED; long-range order open (#207)"]
  MSM --> TOE["ToE claim map"]
  MNF --> TOE
  OGRAV --> TOE
  TOE --> CST["Claim_Status.md / Manifestation.md"]
```

**Connectors:** *j = 1/2 spin network* &rarr; Loop Quantum Gravity &middot; *C(2n,n) modes* &rarr; String theory &middot; *Q = half-spin shift* &rarr; Supersymmetry &middot; *closure floor mu^2=1/2* &rarr; Planck scale

**Open:** [`README.md`](README.md) · [`LQG_QLF.md`](LQG_QLF.md) · [`StringTheory.md`](StringTheory.md) · [`SUSY_QLF.md`](SUSY_QLF.md) · [`Planck_Scale.md`](Planck_Scale.md)

---

## 9. The Millennium Prize program

The thesis: *the continuum and Choice are mathematics' UV catastrophe* — each problem = a constructive
RCA₀ core + one explicit continuum/Choice boundary axiom.

```mermaid
flowchart TD
  CC["Continuum = UV catastrophe RCA_0 core + boundary axiom"]
  CC --> RH["Riemann hypothesis"]
  CC --> YM["Yang-Mills mass gap"]
  CC --> BS["Birch-Swinnerton-Dyer"]
  CC --> HOD["Hodge conjecture"]
  CC --> PN["P vs NP"]
  CC --> NV["Navier-Stokes"]
```

**Connectors:** *critical line* &rarr; Riemann hypothesis &middot; *log 2 gap quantum* &rarr; Yang-Mills mass gap &middot; *rank = ord* &rarr; Birch-Swinnerton-Dyer &middot; *balanced => algebraic* &rarr; Hodge conjecture &middot; *generate != verify* &rarr; P vs NP &middot; *no blow-up* &rarr; Navier-Stokes

**Open:** [`Continuum_Choice_Fallacy.md`](Continuum_Choice_Fallacy.md) · [`Riemann-Conjecture-Proof.md`](Riemann-Conjecture-Proof.md) · [`YangMills_MassGap_QLF.md`](YangMills_MassGap_QLF.md) · [`BSD_QLF.md`](BSD_QLF.md) · [`Hodge_QLF.md`](Hodge_QLF.md) · [`P_vs_NP_QLF.md`](P_vs_NP_QLF.md) · [`NavierStokes_QLF.md`](NavierStokes_QLF.md)

Overview: [`Millennium.md`](Millennium.md).

---

## 10. Beyond the SM

What QLF derives that the SM treats as free input, and the falsifiable predictions it makes.

```mermaid
flowchart TD
  B["Beyond the Standard Model"]
  B --> D1["derived: alpha, Koide, theta-bar=0"]
  B --> P1["Majorana neutrino -> 0nubetabeta"]
  B --> P2["no cosmological drift of alpha0 (conditional null; registration draft)"]
  B --> P3["dark matter is not a particle"]
  P2 --> TH9["Th-229 nuclear clocks: three working (2026); first drift reading consistent with zero; alpha cannot drift"]
  P3 --> LZ["LZ single event: kill condition"]
  B --> P4["B-meson tension resolves inside the SM"]
  B --> P5["CPT null; no objective collapse, no time jitter"]
```

**Connectors:** *not free* &rarr; derived: alpha, Koide, theta-bar=0, Omega_La… &middot; *test now* &rarr; Majorana neutrino -> 0nubetabeta &middot; *scale-free by construction* &rarr; no cosmological drift of alpha(0) &middot; *soft* &rarr; dark matter is not a particle &middot; *kill test (2026)* &rarr; Th-229 nuclear clocks &middot; *test pending* &rarr; LZ single event &middot; *GIM: no new particle* &rarr; B-meson tension &middot; *nulls predicted* &rarr; CPT null; no objective collapse, no time jitter

**Open:** [`Beyond_Standard_Model.md`](Beyond_Standard_Model.md) · [`Beta_Decay_Neutrino_Nature.md`](Beta_Decay_Neutrino_Nature.md) · [`Alpha.md`](Alpha.md) · [`DarkMatter.md`](DarkMatter.md) · [`Discoveries_2026.md`](Discoveries_2026.md)

**The 2026 tests.** Each 2026 result that QLF could fail has its kill condition written down before the
data settle it ([`Discoveries_2026.md`](Discoveries_2026.md)): a nuclear-clock drift of `α`
(`alpha_cannot_drift`, since `α = 1/(128 + d²)` has no time argument), a reproducible proton–antiproton
difference at BASE, a confirmed dark-matter signal at LZ, a new particle behind the `B → Kπμμ` tension,
and a collapse-model signal in large superpositions or a random walk in time. All are predicted null.

**Nuclear clocks, December 2026.** Three thorium-229 clocks now work (TU Wien/PTB, Tsinghua, USTC). The first drift reading, `(2 ± 4)·10⁻¹⁴` per day against Yb⁺, is consistent with zero, as `alpha_cannot_drift` requires. It is not yet the strongest limit: atomic clocks compared over years still are. The step from the structural `α` to the measured one stays `B-OPEN` ([`Discoveries_2026.md`](Discoveries_2026.md#v8) V8).

---

## 11. Chemistry, molecules and folding

The **Emergent matter** family: matter in bulk, from the same one rule — **a bond is a shared closure**,
no forces and no orbitals put in by hand ([`Chemistry.md`](Chemistry.md)). Nothing here is a new law;
everything is domains 3–4 assembled.

```mermaid
flowchart TD
  V["valence = closures an atom can share"]
  V --> BD["shared closure = bond"]
  BD --> MOL["molecules and carbon allotropes"]
  BD --> XL["crystals and condensates"]
  V --> CC["closure count b1 = E - V + 1"]
  CC --> DOU["double bond = ring = one closure"]
  CC --> RX["reaction class = change in molecule count"]
  V --> HP["hydrophobic / polar"]
  V --> CH["divalent -> chains"]
  CH --> FOLD["folding: a contact is a ZFA closure"]
  HP --> FOLD
  V --> W2["water = two closure inventories - density maximum"]
  XL --> POL["polaron = impurity + bath composite closure"]
  V --> MG["morphogenesis: closure erases the balanced part, the conserved ledger segregates"]
```

**Connectors:** *saturate* &rarr; shared closure = bond &middot; *H2O, CO2, graphite, rust* &rarr; molecules and carbon allotropes &middot; *Pauli holds them apart* &rarr; crystals and condensates &middot; *(v-2)/2 each* &rarr; closure count &middot; *b1 counts them* &rarr; double bond = ring = one closure &middot; *only k is free* &rarr; reaction class &middot; *free valence for water?* &rarr; hydrophobic / polar &middot; *valence 2 is neutral* &rarr; divalent chains &middot; *backbone carries none* &rarr; folding &middot; *only H-H pays* &rarr; folding &middot; *two liquids (2026)* &rarr; water = two closure inventories &middot; *impurity + bath* &rarr; polaron = composite closure &middot; *open strands bind by opposite charge* &rarr; morphogenesis

**Open:** [`Chemistry.md`](Chemistry.md) · [`Protein_Folding.md`](Protein_Folding.md) · [`Polarons_QLF.md`](Polarons_QLF.md) · [`lean/QLF_Unsaturation.lean`](lean/QLF_Unsaturation.lean) · [`lean/QLF_Folding.lean`](lean/QLF_Folding.lean) · [`hydrocarbon_census.py`](hydrocarbon_census.py) · [`protein_census.py`](protein_census.py) · [`Morphogenesis.md`](Morphogenesis.md) · [`lean/QLF_Morphogenesis.lean`](lean/QLF_Morphogenesis.lean) · [`Chemical_Fusion.md`](Chemical_Fusion.md) · [`Quantum_Grating.md`](Quantum_Grating.md) (periodic environments: a scalar grating dressing lifts a nuclear zero only through its variation across the channel, at most `2πℓ/λ` for an assumed smooth grating, about `10⁻⁴` on lattice and `10⁻⁷` on optical scales, unsuppressed near the muonic scale; a grating that injects no action opens no open channel, QG2.5, C44)

**The counting layer.** An atom's valence is what it contributes to a molecule's **closure count**,
`(valence − 2)/2`, and the cycle rank `b₁ = E − V + 1` counts the closures the molecule carries. That
identification does three things at once: the textbook **degree of unsaturation** *is* that count (with
oxygen absent from the formula because its contribution is **zero**); a **ring and a double bond are one
phenomenon**, so `C₆H₁₂` is a single census class; and since a balanced reaction pins `V` and `E`, a
reaction's change in closure count **is** its change in molecule count — addition, elimination and
substitution are that one number ([`QLF_Unsaturation`](lean/QLF_Unsaturation.lean), no axioms).

**Up to folding.** Valence 2 is the neutral element of the count, which is why a divalent monomer makes a
**chain** and why the peptide bond — closure-neutral, 2 molecules in and 2 out — leaves a polypeptide
backbone carrying no closure of its own. So **every closure a folded chain has is a contact**, and a
contact is a ZFA closure in the literal sense: zero net displacement, count-balanced, Pauli-closed by the
keystone ([`QLF_Folding`](lean/QLF_Folding.lean)). The lattice-protein parity rule and the `log 2` contact
quantum follow; the **mirror no-go** — counting cannot select a handedness — bounds what the census can
ever answer ([`Protein_Folding.md`](Protein_Folding.md)).

**Morphogenesis: what closure alone can differentiate.** On closures the compatibility graph is
complete, so it sorts nothing; on open strands binding is an opposite-charge rule, and every local
event conserves a region's ledger, so closure erases exactly the balanced part
([`QLF_Morphogenesis`](lean/QLF_Morphogenesis.lean), no axioms). A pre-registered lattice test finds
that this conserved residue segregates a patternless eight-species population into domains in 1D and
2D, the classical `A + B → 0` result; a pattern with a preferred scale is open
([`Morphogenesis.md`](Morphogenesis.md)).

**Polarons as composite closures.** [`Polarons_QLF.md`](Polarons_QLF.md) now has a machine-verified
substrate core in [`QLF_Polarons`](lean/QLF_Polarons.lean): an open impurity plus bath can form one
irreducible, non-factorizable joint ZFA closure; bath openness is forced, the bath exactly compensates
the impurity on all four axes, Pauli closure follows from balance, and prime first closure is unique.
The **physical identification remains open**: Fröhlich/Landau–Pekar behavior and
attractive/repulsive Bose-polaron branches are quantitative targets; a discrete self-trapping
fold-depth jump remains a falsifiable, domain-restricted prediction. The next QuCalc task is the
branch/depth/coherent-weight census before physical labels are assigned.
**Water as two liquids (2026).** The two interconverting structures reported in 2026 read as two closure
inventories: four shared closures in a tetrahedron, or a crowded fifth neighbour. In the two-state model
the density maximum is proved (`density_maximum`, and none without the open structure). It gives
[`Mpemba.md`](Mpemba.md) a concrete hidden census; the census that reproduces 4 °C is still open
([`Discoveries_2026.md`](Discoveries_2026.md) V2).

---

## 12. Quantum field theory and renormalization

A **Foundations** domain: the continuum thesis of domains 1 and 9, applied to physics' most quantitative
framework. **QFT is the continuum limit of the substrate's discrete ZFA-event combinatorics** — it works
because the substrate really is doing sum-over-histories; its infinities appear only where that sum is
pushed to a *continuum* of modes ([`QFT_QLF.md`](QFT_QLF.md)).

```mermaid
flowchart TD
  PT["path integral = the possibility tree - phase-weighted ZFA closures"]
  PT --> ORD["expansion order = closure structure - length, vertices, depth"]
  ORD --> C1["tree level = the closure census"]
  ORD --> C2["one loop = the 2/3pi coefficient"]
  PT --> RG["renormalization = the capacity horizon"]
  RG --> CT["counterterm = one finite term, never a divergence"]
  RG --> RUN["running: QED log = census octave count"]
  PT --> KR["Kraft bound: the series converges"]
  KR --> DYS["Dyson divergence = continuum artefact"]
```

**Connectors:** *grade by closure* &rarr; expansion order &middot; *IsDiagram order 0* &rarr; tree level = the closure census &middot; *single binding* &rarr; one loop = the 2/3pi coefficient &middot; *listen at capacity R* &rarr; renormalization = the capacity horizon &middot; *A_R+1 minus A_R* &rarr; counterterm, one finite term &middot; *Q(R) = Q0 2^R* &rarr; running: QED log = census octave count &middot; *prefix-free code* &rarr; Kraft bound: the series converges &middot; *no mode continuum* &rarr; Dyson divergence = continuum artefact

**Open:** [`QFT_QLF.md`](QFT_QLF.md) · [`Perturbation_Theory_QLF.md`](Perturbation_Theory_QLF.md) · [`lean/QLF_ExactRG.lean`](lean/QLF_ExactRG.lean) · [`lean/QLF_FractalDiagram.lean`](lean/QLF_FractalDiagram.lean) · [`lean/QLF_VacuumPolarization.lean`](lean/QLF_VacuumPolarization.lean) · [`lean/QLF_RunningCouplings.lean`](lean/QLF_RunningCouplings.lean) · [`TheContinuum.md`](TheContinuum.md)

**The perturbation series is the possibility tree**, graded not by an external coupling but by **closure
structure** — continuation length, diagram order (`IsDiagram`, the closure↔Feynman-diagram map), or
closure depth ([`Perturbation_Theory_QLF.md`](Perturbation_Theory_QLF.md)). Two orders are proven against
QED: the **tree level is exactly the closure census** (`order_zero_iff_closure`), and the **one loop is the
`2/(3π)` vacuum-polarization coefficient** (`orderOneWeight_eq`), census-sourced and committed before
comparison ([`QLF_FractalDiagram`](lean/QLF_FractalDiagram.lean), [`QLF_VacuumPolarization`](lean/QLF_VacuumPolarization.lean)).

**Renormalization is Wilsonian and finite.** The regulator is the **capacity horizon** `R` — a listener of
capacity `R` hears the closures of depth `≤ R`; the counterterm for the step `R → R+1` is a single finite
term `A_{R+1} − A_R`, never a subtracted infinity; the running is `Q(R) = Q₀·2^R`, so the QED logarithm
**is** the census octave count ([`QLF_VacuumPolarizationTower`](lean/QLF_VacuumPolarizationTower.lean)).
And the substrate's series **converges absolutely** in its cylinder measure — `twist_kraft` plus
`|A| ≤ W` — so no Borel resummation, and the Dyson divergence is exposed as an artefact of the mode
continuum the substrate does not have ([`QLF_ExactRG`](lean/QLF_ExactRG.lean), the exact-RG recursion +
finiteness + convergence, no axioms). **The α residual is the worked calibration of the bridge line**
([`Alpha_Residual.md`](Alpha_Residual.md) §9c): QLF proves the census space (two-sided bracket) and proves
`w = ½ → 137.032` structural; the open piece is the *multiplicity* — which continuum resummation — not a
census-truncation rule. Existence proven, multiplicity open — the exact shape of every Millennium bridge,
run to convergence in a case with a measured answer. Every substrate mechanism swing is closed; the
turbulence swing produced a side-derivation (She–Léveque `C₀ = 2` from `/solve` axis-minimality).
**Contrast, once:** the rigorous continuum QFT (a Wightman /
Osterwalder–Schrader theory on ℝ⁴) is not constructed here — that step is the Yang–Mills boundary axiom of
domain 9. What the reformulation proves is that the discrete substrate the continuum is the *limit of*, plus
the one explicit crossing, carries QFT's empirical content.

---

## Methods and evidence: Paper I v0.3

This is the cross-cutting evidence layer. It does not add a thirteenth domain; it records **what kind of claim** each result is and which bridge is still missing. The full paper is the [Paper I v0.3 Gist](https://gist.github.com/jimscarver/71a87155e7e65099c9bfd8ba710462f1); the audited snapshot is [`verification/paper-i-v0.3/`](verification/paper-i-v0.3/README.md).

```mermaid
flowchart TD
  MTH["Paper I v0.3: claim-record methodology"]
  MTH --> SL["Two-phase / strange-loop bootstrapping"]
  SL --> MATH["Mathematics_From_QLF.md section 2: conservative return"]
  SL --> PHIL["Philosophy.md section 3d / Time.md section 7a: no time loops"]
  SL --> MT["Map ≡ territory / entanglements are the only effects (B-OPEN conjecture; issue #213)"]
  SL --> KNW["Closure → information → model → self-model (B-OPEN; no E)"]
  KNW --> AIB["Active-inference update + self-knowledge bisimulation (B-OPEN; NOT_STARTED)"]
  SL --> EVT["Primitive event: mutual closure / listening both ways (B-OPEN)"]
  SL --> RHO["ρ-calculus / Rholang: name = capability, join = closure analogue (B-OPEN)"]
  SL --> QKB["QKB (PR #216 draft): ask/answer rendezvous; self-query target NOT_STARTED"]
  MTH --> F["F - audited formal statements (exact-footprint anchors)"]
  MTH --> N["N - reproduced numerical results"]
  MTH --> B["B-OPEN - interpretation bridges"]
  MTH --> E["E - empirical evidence (none established)"]
  F --> G1["G1 PASS: MO2/QuantumLogic + metric/lattice + Manifestation"]
  B --> G3["G3 INCOMPLETE: ZFA histories -> QL -> detector; return map missing"]
  E --> G5["G5 INCOMPLETE: independent / prospective test not supplied"]
  G1 --> DEF["Defeaters and non-promotion rules"]
  G3 --> DEF
  G5 --> DEF
  MTH --> MO2["MO2: 16 finite laws in both namespaces (F; 35 anchors)"]
  MO2 --> TP["Three-polarizer 1/8 (first-order F+N established; return incomplete)"]
  MTH --> BORN["Born uniqueness (first-order F established; return incomplete)"]
  BORN --> BP["Operational probability bridge (B-OPEN)"]
  BORN --> UNC["Uncertainty relation (standard QM): limits what one preparation predicts"]
  UNC --> TWO["Retrodiction between two boundaries, Gaussian: below 1/4 if either has the minimum product (F, conditional; two-boundary rule is an input; signed count-phase B-OPEN)"]
  BORN --> LOCF["Operator locality: perspective_locality, no_signalling_typed, Bell audit, CHSH 2√2 (F; issue #315)"]
  LOCF --> P6C["Uniform joint census signals: census_postselection_signals (F counterexample)"]
  LOCF --> MUQ["Substrate measure mu_QLF (B-OPEN; issue #318)"]
  MUQ --> M1["Candidate M1, pair-relative signed joint census: no-signalling, CHSH 2√2 and probT bridge F on free pairs; alphabet settings classical (F)"]
  MUQ --> MUD["Open directions: first-closure absorbing measure, depth weights, MRE priority of half-spin atoms, interacting histories"]
  MTH --> AL["alpha = 1/137 leading (first-order F+N established; return incomplete)"]
  AL --> SP["SPARC RAR (first-order N established; return incomplete; G5 incomplete)"]
  MTH --> MSM["Metric singlet / lattice Einstein; linearized focusing F; field equations F given cell Clausius + conservation; nonlinear GR B-OPEN"]
  MTH --> MNF["Manifestation (F formal; physical selection B-OPEN)"]
  MTH --> OGRAV
  MSM --> TOE["ToE claim map"]
  MNF --> TOE
  MTH --> LOE["Law of Exceptions: capacity-relative; exception to capacity R closes at R+1; unbounded ZFA exceptionless (F)"]
  LOE --> PG["Possibility growth: 16^n <= (2n+1)^2 #closures(2n); exact blind search costs every candidate; seeds with k queries and no false positives miss some witness (F)"]
  PG --> PGQ["Relativized query bound (Baker-Gill-Solovay): P vs NP open, qlf_cost_model untouched"]
  PG --> PGO["Open: W_L ~ (8/pi^2) 8^L/L^2 in Lean (N to L = 1000); quantum Theta(sqrt N); structured hardness"]
  PG --> SCG["Signed census: never cancels, sign (-1)^m; exact positive formula, growth (2+2 sqrt3)^2 per two steps; coherent share -> 0 (F)"]
  SCG --> CAV["Passive walls: the signed total counts closures avoiding silent sites; no finite cavity gains on average (F)"]
  LOE --> LN["Large numbers: closure invariants vs capacity counts; Dirac N1 ~ N2 is an epoch, not a law"]
  MTH --> LAT["Latent world models (JEPA): predictable and checkable latent = the ledger; a question is worth the entropy of its answer (F); learning open"]
  MTH --> OBA["Coincidence of listeners: one history, one verdict in every frame (F); capacity can still miss it"]
  OBA --> DIA["Dialectic: an open thesis closes only with its exact opposite, which always exists (F)"]
  DIA --> BIG["Why big ideas are slow: a fixed listener receives a vanishing share of the ways a long idea closes (F); minds open"]
  DIA --> RAT["Rationalization: free support closes any conclusion; forgotten entropy is the room for a story (F); people and AI open"]
  LAT --> RAT
  LAT --> AIN["Active inference: free energy of an open history = surprise of its closing; next step weighted by ways to close; ledger = Markov blanket (F); minds open"]
  MTH --> VSM["Viable System Model: a centre needs a product of joint responses, autonomous units a sum; one shared imbalance, one full correction; every whole closes iff every level balances itself (F); organizations open"]
  MTH --> PAPER["Paper I v0.3 integrated draft"]
  PAPER --> GIST["Gist / verification/paper-i-v0.3/"]
```

**Paper and evidence:** [Paper I v0.3 Gist](https://gist.github.com/jimscarver/71a87155e7e65099c9bfd8ba710462f1) · [`verification/paper-i-v0.3/`](verification/paper-i-v0.3/README.md) · [`Claim_Status.md`](Claim_Status.md) · [`Proof_Trust.md`](Proof_Trust.md) · [`Proof_to_Physics.md`](Proof_to_Physics.md) · [`Manifestation.md`](Manifestation.md) · [`Einstein_Equations.md`](Einstein_Equations.md) · [`Paper_I_v0.3_Handoff.md`](Paper_I_v0.3_Handoff.md) · [live HTML](https://rhovision-org.github.io/quantum-logical-framework/FlowChart.html) · [`Strange_Loops.md`](Strange_Loops.md) · [`Map_Is_Territory.md`](Map_Is_Territory.md) · [`verification/strange-loop/`](verification/strange-loop/README.md) · [`rho_correspondence_target.md`](verification/strange-loop/rho_correspondence_target.md) · [`self_knowledge_target.md`](verification/strange-loop/self_knowledge_target.md) · [`tools/strange_loop_observer.py`](tools/strange_loop_observer.py).

**Locality and the substrate measure (issues #315, #318):** operational no-signalling and the Bell audit are `F` in the two-body operator representation ([`QLF_PerspectiveLocality`](lean/QLF_PerspectiveLocality.lean)); uniform counting over joint closures signals (`census_postselection_signals`, `F`). The substrate measure `mu_QLF` stays `B-OPEN`. Its pre-registered candidate M1 weighs every pair of ways by its signed joint-closure value, with Bob's record read through conjugation as a shared pair's halves are. On free pairs it is no-signalling, reaches `2√2` with two-way settings, and equals `probT` on the singlet ([`QLF_SubstrateMeasure`](lean/QLF_SubstrateMeasure.lean), `F`); single-twist settings are classical (`alphabet_chsh_le_two`). The square-root normalization and the moment form are inputs, not derived. See [`Substrate_Measure.md`](Substrate_Measure.md).

**Uncertainty, one-sided and two-sided:** `Δx·Δp ≥ ħ/2` limits what one preparation predicts, and nothing here beats that. Retrodiction is a different question: between two boundaries with positive Gaussian variances, the inferred product is below each one-sided product (`two_sided_product_lt`, `F`), and below the bound when either boundary has the minimum product `1/4` (`two_sided_below_bound`, `F`), though not always (`two_sided_can_exceed_bound`). The two-boundary rule is standard quantum mechanics, taken as input; deriving it from the signed census, and a joint count–phase statement there, stay `B-OPEN`. Li et al. (2026, a preprint) report it in the laboratory, `1.01 ± 0.15` dB below the bound. See [`UncertaintyPrinciple.md`](UncertaintyPrinciple.md) §3b and [`QLF_TwoSidedUncertainty`](lean/QLF_TwoSidedUncertainty.lean).

**Issue #11 boundary:** this layer does not claim a new empirical prediction. It specifies the missing operational return and keeps first-order `F`/`N` results from being promoted to `E`; issue #11 remains open until a prediction or derivation is actually tested.

**Recent additions:** primitive event as reciprocal closure (§2A); ρ-calculus/Rholang capabilities and QKB (§2B); immanent observer/self-model (§3A); active-inference update and self-knowledge-as-bisimulation (§3B). The formal targets [`rho_correspondence_target.md`](verification/strange-loop/rho_correspondence_target.md) and [`self_knowledge_target.md`](verification/strange-loop/self_knowledge_target.md) are `NOT_STARTED`.

**The discipline in one line:** formal closure (`F`) is not physical interpretation (`B-OPEN`) and is not empirical support (`E`). The anchor baseline audits the named formal statements; it does not promote the three-polarizer `1/8`, the α count-to-coupling map, or the SPARC retrospective benchmark to closed physical theorems. A bridge with a first-order `F`/`N` result but no conservative return is `B-OPEN` / `INCOMPLETE`; reserve `INCONCLUSIVE` for a comparator that is ambiguous or fails to discriminate. The defeaters are explicit: a circular bridge, a calibrated mismatch, a failed scale map, or a failed independent replication.

**Capacity and large numbers:** the [Law of Exceptions](Law_Of_Exceptions.md) is capacity-relative
(`law_of_exceptions`, `F`), and possibility growth lives on the same ladder: closures grow exponentially,
so exact blind search costs every candidate, and a randomized search with at most `k` queries and no false positives on the empty instance finds some closure witness with
probability at most `k(2n+1)²/16^n` (`closure_randomized_search`, `F`). The bound is a query bound, so
it is relativized and settles nothing about P vs NP ([`Possibility_Growth.md`](Possibility_Growth.md)).
Counted with their phases, the closures of length `2m ≥ 2` never cancel: the total has sign `(−1)^m`
(`signed_census_floor`, `F`) and grows at exactly `(2+2√3)²` per two steps (`signed_census_growth`, `F`),
while its share of all ways to close tends to zero (`coherent_share_tendsto_zero`, `F`;
[`QLF_SignedCensusGrowth`](lean/QLF_SignedCensusGrowth.lean)). That total is itself a count: the closures that
never visit a silent site (`signed_census_counts_quiet_closures`, `F`), so a wall on the silent sites removes
only what cancels, and a wall of any shape gains nothing on average over a finite cavity
(`cavity_average_le_free`, `F`; [`QLF_CavityBound`](lean/QLF_CavityBound.lean)).
Learned world models meet the framework here: hide part of a closed history, and the only embedding of it that
the rest predicts and that can check a completion is its ledger (`predictable_and_checkable_iff_ledger`, `F`),
while a question is worth the entropy of its answer (`inquiryValue_eq`, `F`;
[`QLF_LatentPrediction`](lean/QLF_LatentPrediction.lean), [`JEPA_QLF.md`](JEPA_QLF.md)). What training finds is open.
Active inference, as computational neuroscience models it, reads the same way: the least free energy of an open
history is the surprise of its closing (`closure_freeEnergy_min`, `F`), the next step is weighted by the ways it
leaves to close (`step_posterior_unique`, `F`), and the ledger is the Markov blanket between the parts of a closure
(`blanket_iff_refines_ledger`, `F`; [`QLF_ActiveInference`](lean/QLF_ActiveInference.lean),
[`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md)). That minds follow it is conjecture.
Listeners in different frames agree about one history (`observers_agree`, `F`), and an open thesis closes only
with its exact opposite (`dialectic`, `F`; [`QLF_BigIdeas`](lean/QLF_BigIdeas.lean)). Big ideas are slow because a
listener of fixed capacity receives a vanishing share of the ways a long idea closes
(`bounded_share_tendsto_zero`, `F`; [`Big_Ideas.md`](Big_Ideas.md)). Wrong conclusions close because support made
to fit closes anything (`free_support_says_nothing`, `F`; [`Rationalization.md`](Rationalization.md)). That minds,
societies and language models follow these theorems is conjecture.
Beer's Viable System Model reads as closure of ledgers: units that close their own need as many responses as
the sum of their varieties, where a centre needs a product of joint responses (`autonomy_gap`, `F`), a shared imbalance closes with one full
correction and oscillates with two (`single_corrector_iff`, `F`), and no partial audit of reports that sum to zero certifies the whole
(`audit_certifies_iff`, `F`; [`QLF_ViableSystem`](lean/QLF_ViableSystem.lean),
[`Viable_System_QLF.md`](Viable_System_QLF.md)). That real organizations are viable for these reasons is conjecture.
Large numbers make deep exceptions rare at fixed capacity; they do not make coincidences.
[`Large_Numbers_QLF.md`](Large_Numbers_QLF.md) sorts Dirac's ratios into closure invariants (`α`, `m_p/m_e`,
`m_P/m_p`) and capacity counts (the census depth `n`), so `N₁ ≈ N₂` is an epoch and `G` stays fixed, as
lunar laser ranging measures.

**Draft finite slice:** [`Coincidence_QLF.md`](Coincidence_QLF.md) — CO0 triviality plus the
CO1/CO2 typed-provenance first-joint-closure schedule. CO3/CO4 remain out-of-scope follow-ups under
#283; no all-events or causation claim.

---

## See also

- [`README.md`](README.md) · [`lean/README.md`](lean/README.md) — project overview + the full Lean module
  table.
- [`Open_Problems.md`](Open_Problems.md) — the honest gap registry (closed / principled-boundary / open).
- [`Beyond_Standard_Model.md`](Beyond_Standard_Model.md) — the derived / predicted / open scorecard.
- [`Alpha.md`](Alpha.md) — one result mapped end to end, as a worked example.
- [`Discoveries_2026.md`](Discoveries_2026.md) — the 2026 physics results read on the substrate: what is
  proved, what is predicted null, and the one correction (baryon number on the junction).
- [`Chemistry.md`](Chemistry.md) · [`Protein_Folding.md`](Protein_Folding.md) — domain 11 end to end: one
  rule (a bond is a shared closure) up through the closure count to a fold as a closure census.
- [`Fredkin_QLF.md`](Fredkin_QLF.md) — conservative logic on the substrate: Fredkin's conservation law
  **is** ZFA count balance ([`QLF_Fredkin`](lean/QLF_Fredkin.lean), no axioms), so a reversible computer
  runs **free** and only erasure is charged. Run it: [`fredkin_machine.html`](fredkin_machine.html).
