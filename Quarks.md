# Quarks in QLF — colour, charge, flavour, and confinement

What the [Quantum Logical Framework](README.md) (QLF) can and cannot say about quarks, read off the
**nucleon knot** of [`Atomic_Structure_QLF.md`](Atomic_Structure_QLF.md) §7: a baryon is a 3-axis
Borromean closure whose three internal qubits are the three colour directions, threaded by charge. This
doc collects the proven core, the dynamical reading, the open frontier, and the predictions — with the
standard three-tier scope (✓ proven / ⚠ structural reading / ✗ open).

A quark in QLF is not a standalone particle — only hadrons are closure observables
([`QLF_QuarkMass`](lean/QLF_QuarkMass.lean), `quark_not_closed`). In the knot picture a quark is a
**junction** where two internal colour dimensions meet and the closure turns — interior to one closure,
with no free end. That single fact is most of confinement.

---

## 1. Colour — the three axes (finite colour algebra ✓; physical SU(3) identification conditional)

> **What is the colour structure of μ and τ?** Split **net charge** from **content**. *Net charge:*
> leptons are colour **singlets** (`B = 0`, `singlet_closure`) — no net colour, hence *free* (a
> net-coloured lepton would be confined); this holds for all generations. *Content:* a singlet is not
> structureless — the electron loop `^<v>` is machine-verified to engage **two** axes (x,y, not z:
> `interleaved_xlvr_folds_to_negI`). So the real, open question is **each generation's axis/colour
> content** — which axes μ and τ occupy (the electron's is `{x,y}`) — keeping `B = 0`. The open target is
> the `(R, axis) → mass-ratio` map, not a hidden *charge*. Full argument:
> [`Particle_Ladder.md`](Particle_Ladder.md) § *Colour content vs colour charge*.

- **Colour = the three spatial axes.** `axOf` ([`QLF_BaryonWinding`](lean/QLF_BaryonWinding.lean)):
  `<>`→x, `^v`→y, `/\`→z; gauge `+−` carries no axis. R/G/B = (x,y,z).
- **SU(3) = the traceless 3-axis directional tensor** ([`QLF_StrongAlgebra`](lean/QLF_StrongAlgebra.lean):
  `trace_commutator_zero`, `gluon_commutator_nonzero`); the eight gluons are its off-diagonal couplings —
  i.e. the **connectors** where the closure hops between colour axes.
- **The Borromean three-colour necessity** ([`QLF_QuarkStructure`](lean/QLF_QuarkStructure.lean),
  `baryon_needs_all_three_axes`): `B ≠ 0` requires a twist on **every** colour axis; remove any one colour
  and `B = 0`. So a baryon needs all three quarks/axes — no one- or two-colour baryon. The minimal baryon
  `>^/` carries exactly one twist per axis (`minimal_baryon_one_per_axis`): three quarks = three axes.

This proves the finite colour structure: three colour axes, the traceless `sl(3)` algebra, the three-axis
necessity of winding, and zero total `F₃²` colour on every closure (`closure_is_colour_singlet`,
[`QLF_ColourClosure`](lean/QLF_ColourClosure.lean)). Zero `F₃²` colour is not yet a physical
SU(3)-invariant singlet; that identification is conditional.

## 2. Confinement — the colour-closure obstruction (proven ✓); dynamical confinement (open)

The **colour-closure obstruction** is proven: net colour never closes. Dynamical confinement (a
separation-dependent cost) is not ([`QLF_Confinement`](lean/QLF_Confinement.lean),
[`QLF_ColourClosure`](lean/QLF_ColourClosure.lean)):

- **`charged_not_closed`** — a state carrying a net annihilation-odd charge (electric, or the strong
  instance **colour**) is **not** a ZFA closure. A lone quark carries net colour ⟹ it **cannot close** ⟹
  it is not a physical state.
- **`singlet_closure`** — every ZFA closure has zero net charge (the binary charge weight).
  **`closure_is_colour_singlet`** proves the colour statement on the `F₃²` labels themselves: only
  colour singlets close. The converse fails: `>^/` is a singlet and not a closure.
- **`baryon_needs_all_three_axes`** — nonzero baryon number needs a twist on all three axes. Many
  distinct closures realise it: 576 of the 720 minimal orderings
  (exact computational, [`borromean_census.py`](borromean_census.py) `--minimal`), and the winding is read from the first event
  (`winding_not_rotation_invariant`). **`single_colour_not_baryon`** — a history on a single colour axis has `B = 0`: a lone quark's
  colour content is not a baryon. Together: physical hadrons are colour-neutral, and a baryon is exactly
  a three-axis winding — no lone or two-colour baryon.

**The dynamical reading — confinement as the 3-body threshold (⚠ cited dynamics, QLF-native bridge).**
The closure ladder is the n-body integrability ladder:

| internal dimensions | n-body | behaviour |
|---|---|---|
| 1 (neutrino) | 1-body | trivially closes |
| 2 (electron, positronium, muonium) | 2-body, **integrable** | always closes — leptons are free, **no confinement** |
| 3 (baryon) | 3-body, **chaotic** (Poincaré) | winding needs all three axes; wound closures are common, not a special lock |

*Reading, not established:* that a generic 3-axis history is chaotic and therefore non-terminating and
pruned, with the Borromean triple as an integrable island (the prime-3 lock,
[`QLF_PrimeResonance`](lean/QLF_PrimeResonance.lean)). Neither the census nor the three-body analogy
establishes it, and `full_zeno_prune` on the binary pos/neg projection does not remove colour at all
(`binary_projection_blind`); the eight-twist balance does. The **flux tube / linear potential
`V(r) ∝ r`** is likewise a reading: the closing delay grows linearly with separation but is
colour-blind (`delay_colour_blind`), so it is not a flux tube. Its *value* and the
asymptotic-freedom→confinement RG flow stay open (`confinement_in_progress`).

**Checked against the exact census ([`Colour_Closure.md`](Colour_Closure.md)).** What is proved: every
closure is a colour singlet (`closure_is_colour_singlet`), so net colour never closes, and the spatial
three-gluon vertex is exactly the Borromean triple (`spatial_vertex_iff_borromean`). What the census does
**not** support is the reading that wound three-axis histories are a rare island: wound (`B ≠ 0`)
closures are 31 % at length 6 and 77 % at length 14, more often among first closures. The closure cost
does grow linearly with separation (`distance_eq_delay`), but for every open history, coloured or not
(`delay_colour_blind`), so it is not yet a string tension.

**Confinement as a phase of the weighted census** ([`Carbon_Superconductivity.md`](Carbon_Superconductivity.md)
§19–§24). Weighting closed colour lines by `w` per step turns confinement into a computable phase.
* Without phases, ℤ_N lines deconfine above `w* = 1/(1+√N)`: computed at 0.4147 for ℤ₂ and 0.3683 for ℤ₃.
* Transient q q̄ pairs turn that transition into a crossover, as in QCD.
* With the histories' phases, the half-spin π flux for ℤ₂ and a defined 2π/3 flux for colour, every line weighted
  below equal weight per way is confined.
* QLF's own baryon winding fixes the colour ℤ₃ as the cyclic relabelings of the three axes. That is Lean-verified:
  `baryon_cyc_invariant` and `baryon_swap_odd` in [`QLF_BaryonWinding`](lean/QLF_BaryonWinding.lean).
* The colour *flux* is defined, not derived.

## 3. Charge — conservation, neutrality, quantisation

- **Proven ✓:** electric charge = signed gauge-phase count (`chargeWeight`,
  [`QLF_BMinusL`](lean/QLF_BMinusL.lean)); conserved (`signed_count_conserved`); **zero on every closure**
  (`wcount_zero_on_ZFA`) — global neutrality; annihilation-odd; `charged_not_closed` (a bare charge needs
  its completer — the proton needs its electron, [`Weak_Force.md`](Weak_Force.md) §4a).
- **Quantisation in thirds, from colour (✓ proven).** The charge quantum is `1/n` for `n` colours:
  **`charge_quantum_from_colours`** ([`QLF_QuarkStructure`](lean/QLF_QuarkStructure.lean)) — tracelessness
  `n·q + L = 0` with an integer-charge remainder `L` forces `q = −L/n`. With QLF's `n = 3` colours
  (= 3 spatial axes) and the SU(5) `5̄` (three `d^c` colour copies + a lepton doublet of net charge `−1`),
  **`down_quark_charge_third`** gives `3q − 1 = 0 ⟹ q = 1/3` — the down quark is `−1/3`. So the **thirds
  are forced by the three colours** (the SU(5) multiplet content, [`QLF_SU5`](lean/QLF_SU5.lean), is the
  input; the *thirds* are the theorem). The absolute up/down value is then the §4 split.

## 4. Flavour — the settled bookkeeping vs the mass puzzle

Flavour is the label for *which* of the six quark fields an excitation is. As in the SM it splits cleanly
into a **settled gauge-quantum-number bookkeeping** and the **open mass/Yukawa puzzle** — and QLF
reproduces the first (some of it now proven) and *reframes* the second.
[`diagrams/flavor_grid.svg`](diagrams/flavor_grid.svg) shows the 3×2 grid with the CKM transitions.

**Settled — the gauge bookkeeping (QLF reproduces; some proven ✓).**
- **Charge:** up-type `+2/3`, down-type `−1/3` — **proven** thirds from the three colours (§3).
- **Weak isospin** `T₃ = ±1/2` *within* a generation = the weak `SU(2)` doublet (the 2-state "bit";
  `weak_isospin_su2` in [`BraKetRhoQuCalc`](lean/BraKetRhoQuCalc.lean); `u,d` doublet in
  [`QLF_QuarkMass`](lean/QLF_QuarkMass.lean)). `u↔d` is one gauge-fold pair-flip — charge changes by 1
  (`uud=+1`, `udd=0`, §7).
- **Three generations** = the three spatial axes of Q₈ (`num_generations_eq_three`, [`QLF_Generations`](lean/QLF_Generations.lean)); for neutrinos the reading is 1/2/4-axis closures ([`Lepton_Generations_Fourier.md`](Lepton_Generations_Fourier.md) §6).
- **CKM:** flavour changes *only* via the W charged current; unitarity = closure, near-diagonal (Cabibbo),
  3 angles + 1 CP phase, CP needing ≥3 generations (Kobayashi–Maskawa) — [`QLF_CKM`](lean/QLF_CKM.lean),
  [`QLF_FlavorMixing`](lean/QLF_FlavorMixing.lean). The angle *values* stay open. (GIM / no tree-level FCNC
  is *consistent-with*, not derived.)

**The puzzle — mass / Yukawa.** In the SM each quark's mass is a free Yukawa coupling to the Higgs, and the
"flavor puzzle" is *why* three tiers spanning five orders of magnitude. This is the genuinely open part —
and the one place QLF goes past "free input."

**Folds demystify mass, so QLF can go further.** In QLF mass is not a coupling but the **gauge-fold delay**
`m = 1/R` — the constructing delay of the closure (`mass_is_gauge_fold_delay`,
[`QLF_HiggsMechanism`](lean/QLF_HiggsMechanism.lean); `m=1/R` in [`QLF_QuantumBlackHole`](lean/QLF_QuantumBlackHole.lean)).
So the SM's free Yukawa **is** a closure depth — structural, not dialled. The flavour mass puzzle becomes
**"why these fold depths,"** and QLF has partial answers:

- The **three generations = three fold-depth tiers**, and the charged-lepton tier is **Koide-constrained**:
  `Q = 2/3` from `N=3 ∧ A²=2`, predicting `m_τ` to **0.006%** (`koide_two_thirds`,
  [`QLF_Koide`](lean/QLF_Koide.lean)) — a real relation *among* the three masses the SM has no handle on.
- **One scale.** Every mass is the **proton scale times a ratio**, `m = m_p · (ratio)` (`spectrum_one_scale`,
  [`QLF_MassSpectrum`](lean/QLF_MassSpectrum.lean)) — the SM's ~13 mass parameters collapse to **one**
  absolute input, `m_p`. ([`diagrams/flavor_grid.svg`](diagrams/flavor_grid.svg) gives the six quark masses
  in `m_p` units.) And that one ratio span is **exponentially natural**, not fine-tuned: dimensional
  transmutation gives `ln R = 14π = 2π·b₀` ([`QLF_AlphaS`](lean/QLF_AlphaS.lean)) — the huge hierarchy is
  `e^{14π}` from a single integer, not a tuned coupling.
- For **quarks specifically**, confinement intervenes: bare quark masses are not closure observables
  (`quark_not_closed`); the observable is the hadron-mass *splitting* `m_n−m_p` (the d↔u step), the
  well-posed target (the down is *less* charged yet *heavier* — mass ≠ charge,
  [`Weak_Force.md`](Weak_Force.md) §5e).

**Quark masses in proton-mass units** (`m_p = 938.27 MeV`, the single QLF scale):

| Quark | Gen | Charge | Mass | Mass / `m_p` |
|---|---:|---:|---:|---:|
| u (up) | 1 | +2/3 | 2.16 MeV | 0.0023 |
| d (down) | 1 | −1/3 | 4.67 MeV | 0.0050 |
| s (strange) | 2 | −1/3 | 93.4 MeV | 0.100 |
| c (charm) | 2 | +2/3 | 1.27 GeV | 1.35 |
| b (bottom) | 3 | −1/3 | 4.18 GeV | 4.45 |
| t (top) | 3 | +2/3 | 172.7 GeV | 184 |

Values are PDG (MS-bar for `u,d,s,c,b`; pole mass for `t`). These are **running, scale- and
scheme-dependent** numbers *extracted* from high-energy data (there is no free quark to weigh): a quark
mass is defined at a reference scale and *decreases* toward higher energy (RG running), and it shifts with
scheme — the top alone moves ~6% between pole (≈173 GeV) and MS-bar (≈163 GeV). Mass *ratios* are nearly
RG-invariant, so the relative pattern is robust; but a bare-quark mass being tied to the extraction scale
is exactly why it is **not** a QLF observable (`quark_not_closed`: the closure observable is the *hadron*,
not the bare quark). The
`m_p` column is the QLF reading: every mass `= m_p ×` (a ratio) (`spectrum_one_scale`,
[`QLF_MassSpectrum`](lean/QLF_MassSpectrum.lean)); and since `m = 1/R`, it is the **inverse fold-depth**
ratio (lighter = deeper closure). The ~5-orders-of-magnitude span `0.0023 → 184` is the flavor puzzle —
exponentially natural in the closure-depth picture, not six independently tuned couplings.

**Charged leptons in proton-mass units** (the clean Koide tier — the sharp example):

| Lepton | Gen | Charge | Mass | Mass / `m_p` |
|---|---:|---:|---:|---:|
| e (electron) | 1 | −1 | 0.511 MeV | 0.000545 |
| μ (muon) | 2 | −1 | 105.66 MeV | 0.1126 |
| τ (tau) | 3 | −1 | 1776.86 MeV | 1.894 |

Unlike quarks, charged-lepton masses **are** clean closure observables, and the three obey **Koide**
exactly: `Q = (Σm) / (Σ√m)² = 0.6667 = 2/3` (`koide_two_thirds`, [`QLF_Koide`](lean/QLF_Koide.lean)),
which predicts `m_τ` to **0.006%** from `m_e, m_μ` — the sharpest case of the depth-ratio reduction (the
tier collapses to `{m_p, δ}`, with the Koide angle `δ` the one open input). Neutrinos are **Majorana**
with sub-eV masses — ν₁ is Majorana (`one_axis_majorana`), ν₂ and ν₃ Dirac in most ways; normal ordering with Σm ≈ 0.059 eV ([`Lepton_Generations_Fourier.md`](Lepton_Generations_Fourier.md) §6; [`QLF_NeutrinoMass`](lean/QLF_NeutrinoMass.lean)).

**Honest residual (still open ✗):** the Koide **angle `δ`** (which fixes the individual masses within a
tier), the absolute scale, the per-flavour **twist signature**, and the quark CKM/Yukawa angle *values*.
"Flavour = the Yukawa structure" — and in QLF that structure is **fold depth**: demystified, partly
derived (Koide tier relation + exponential hierarchy), not yet fully.

### 4a. Electron capture — flavour changes inside a preserved colour knot

The `u↔d` pair-flip above is the whole of what electron capture does, seen from inside the hadron.
`p + e⁻ → n + ν_e` is, at the quark level,

```
    uud + e⁻ → udd + ν_e        globally
    u   + e⁻ → d   + ν_e        locally, the one edge that moves
```

and the charge arithmetic is why the electron is the right partner. From §3's proven thirds,

```
    q_d − q_u = −1/3 − (+2/3) = −1
```

which is exactly the electron's charge — so the electron **supplies exactly the gauge unit the
`u → d` flip costs**. Note what that does *not* say: it does not single the electron out. Any `−1`
lepton serves, which is why **muon capture** `μ⁻ + p → n + ν_μ` is the same vertex with a heavier
completer, exactly as `Weak_Force.md` §4a's completing-lepton table would predict. And the electron
need not be pictured as a small object inserted into a quark: the joint neutral closure supplies the
unit, and the residual weak relation leaves as the neutrino.

**What does *not* change is the sharper half of the statement.** §1 and §2 make the baryon a
three-axis Borromean colour closure, and a nonzero baryon needs all three axes
(`baryon_needs_all_three_axes`). `uud → udd` still has three confined colour components; the knot is
not untied, not loosened, not re-tied. So:

> **Electron capture is an internal rethreading of gauge/flavour through the same `B = 1` colour
> knot.** The weak interaction changes flavour without untying colour.

That is what separates it cleanly from the other ways a proton's stability can be exceeded
([`Law_Of_Exceptions.md`](Law_Of_Exceptions.md) §4a.1):

| | colour knot | flavour | baryon winding |
|---|---|---|---|
| **electron capture** | **preserved** | one `u → d` | **conserved** |
| deconfinement | **destroyed** — no hadron closure at all | — | conserved (quarks carry it) |
| sphaleron | — | — | **violated** |

The bookkeeping — and the two levels must be kept apart, because the embedded vertex is
**charge-conserving, not neutral**:

| Level | process | baryon | charge |
|---|---|---:|---:|
| **global** | `uud + e⁻ → udd + ν` | `1 → 1` | `0 → 0` |
| **local** (the one edge) | `u + e⁻ → d + ν` | `ΔB = 0` | `−1/3 → −1/3` |

Reading the local row: `q_u + q_e = 2/3 − 1 = −1/3` and `q_d + q_ν = −1/3 + 0 = −1/3`. Conservation
holds at *both* scales, which is a stronger statement than neutrality at one — the global reaction
is neutral, the vertex inside it merely conserves. Stage by stage on the global line:

| Stage | organization | `B` | charge |
|---|---|---:|---:|
| proton | `uud` | 1 | `+1` |
| electron | external completer | 0 | `−1` |
| joint neutral system | `uud + e⁻` | 1 | `0` |
| neutron + neutrino | `udd + ν` | 1 | `0` |

**Machine-verified, and only this far** ([`lean/QLF_ChargeBalance.lean`](lean/QLF_ChargeBalance.lean)):
`up_to_down_one_charge_unit` (`q_d − q_u = −1`, so the electron supplies exactly the unit),
`local_capture_charge_conserved` (the vertex, `−1/3` both sides) alongside
`electron_capture_charge_balanced` (the global reaction, `0` both sides), `capture_flips_exactly_one`
(the up-count falls by one and the down-count rises by one — one edge moves, not two), and
`capture_changes_exactly_one_slot`.

That last one is where the colour claim actually lives, and it is worth being exact about the
division of labour. A statement about the *length* of the flavour lists would say nothing about
colour — `[u,u,d].length = [u,d,d].length` is `3 = 3`, true of any two triples whatever. So the
nucleon is represented as three **colour slots** carrying flavour, `Ax → Flavour` over the same
`Ax = {x,y,z}` the baryon winding uses. That every axis stays occupied is then true **by
construction of the representation**, not discovered — a modelling choice, made explicit. What is
*proved* on top of it is that the flip moves exactly one slot and leaves the other two literally
equal. The representation supplies the frame; the theorem supplies the claim.

Together these say **capture is allowed by QLF's invariants**. They say nothing whatever about the *rate* — the
weak transition amplitude is the open flavour-vertex question of §4 and §6, and isolating the two is
the point of proving only the first.

The same edge run the other way is β decay (`d → u + e⁻ + ν̄`), so capture and β decay are one
pair-flip read in two directions ([`Weak_Force.md`](Weak_Force.md) §4b). Where nature runs this at
macroscopic scale, and what it leaves, is [`Decay.md`](Decay.md) §2.4a.

### 4b. Low-energy nucleons as simple ZFA closures — an open density gate

**Status:** proposed framing, not a theorem and not an experimental result. This is PR 1 of
[#377](https://github.com/rhovision-org/quantum-logical-framework/issues/377): documentation only,
with no Lean module and no numerical claim. The gate and its kill conditions live in
[`Open_Problems.md`](Open_Problems.md#qm-dis--density-dependent-hadron-unfolding-issue-377); the
eventual pre-registered comparison is described in [`Experimental_Consistency.md`](Experimental_Consistency.md#9b-the-qm-dis-pre-registered-target--not-a-result).

**Scope:** this sequence models **nucleons/baryons** only. Mesons are two-endpoint closures and are
not covered here; they remain a separate open front, and PR 6 is nucleon DIS rather than meson
structure functions.

**Stable versus simple.** A **stable** hadron is massive and its simplicity is in its external
**electron/neutrino interface**, not in a simple interior; the stable proton is not the minimal
closure. A **simple** hadron is short-lived. Stability is not a property of the bare closure — it
is an interface/dynamics question — so Part 1 uses the minimal closure only as a short-lived
simple-closure witness, not as a stability claim.

**Muonium control.** Muonium (`μ⁺e⁻`) is a colour-singlet, `B = 0` joint closure with no
three-axis colour winding. It has a hydrogen-like charged light-proton **interface** but no
three-axis Borromean interior, so it is the pure-leptonic control that must remain simple at
every `ρ`: it has no colour junction to unfold. The anti-neutrino is the separate **neutral
topological dual** (no Coulomb shell), not a light-proton analog. See [`Particles.md`](Particles.md)
and [`Beta_Decay_Neutrino_Nature.md`](Beta_Decay_Neutrino_Nature.md) §2; the formal muonium
control is [`QLF_Muonium.lean`](lean/QLF_Muonium.lean), PR B of [#377](https://github.com/rhovision-org/quantum-logical-framework/issues/377).

**Scale-free unfolding cross-link.** The same “no pre-existing microscopic structure” principle
at the Planck floor is `planck_length_floor` ([`Planck_Scale.md`](Planck_Scale.md)): there is no
pre-existing Planck lattice or Wheeler foam at macroscopic scales, just as there are no
pre-existing free partons at low `ρ`.

**Lean Part 1** ([`QLF_EffectiveHadron.lean`](lean/QLF_EffectiveHadron.lean)) anchors that
minimal witness: `simple_hadron_zfa` (the minimal six-twist closure is ZFA; the same word appears
as the proton witness in `QLF_Manifestation`, but is not identified with the stable proton),
`simple_hadron_baryon` (the `B = +1` label), `effective_embeds_in_singlet` (its colour image is
zero, via `closure_is_colour_singlet`), the append-preserving bridge
`effectiveEmbedding_append`, and `simple_hadron_spin_half` (the odd three-quark junction folds to
the spinor sign `−I`, with no hand-inserted spinor field).

**Part 2 threshold (PR 3).** `rhoCritical R = b₀/(4πR²)` uses the verified `b₀ = 7` and the
Markov-blanket depth `R` from `QLF_QuantumBlackHole`; it imports no measured hadron mass,
`Λ_QCD`, or DIS data. The probe is `rhoFromDIS Q² x M² = (W²−M²)/M²` with
`W² = M² + Q²(1−x)/x`, so the high-`Q²` elastic point `W² = M²` is exactly zero and remains a
low-density control. `high_Q2_elastic_is_low_rho` records that control.

**Part 3 structural layer (PR 4).** `high_rho_unfolds_borromean`,
`unfolding_preserves_baryon_charge`, `unfolding_preserves_colour_singlet`, and
`reclosure_below_rho_c` record the model-level bookkeeping: the unfolded representative keeps
the baryon/charge labels and colour neutrality, and re-closure returns the ground state rather
than an arbitrary excited endpoint. This is **not** a derivation of the QCD parton map; that
physical bridge remains B-OPEN. **Part 4 (PR 5)** adds the jet-multiplicity bookkeeping:
`unfolding_preserves_jet_multiplicity`, `reclosure_preserves_jet_multiplicity`, and
`hadron_phase_conservation` keep the jet label through the structural unfold/re-close cycle.
This is still model-level, not a jet-physics derivation. The empirical tests remain PR 6a/6b.

At ordinary logical density, a **short-lived simple** hadron is modelled here as a **completed ZFA
closure**, not as a bag containing pre-existing free quarks or free colour-charged junctions. The
stable massive hadron is treated separately through its simple electron/neutrino interface; the
minimal closure is not asserted to be the stable proton. This is an effective reading of the
closure, not a claim that a different microscopic description is impossible.
What is already fixed is the closure bookkeeping: a bare quark is not a closure (`quark_not_closed`),
every count-balanced history has total colour zero (`closure_is_colour_singlet`), a non-zero baryon
needs all three axes (`baryon_needs_all_three_axes`), and a net charge is not closed
(`charged_not_closed`).

The open claim is **density-dependent unfolding**. A high-energy probe raises the logical density
`ρ = ρ(Q², x)` (equivalently `ρ(Q², W²)`) until complementary action becomes accessible and the
three-axis Borromean form is induced. `Q²` sets spatial resolution and
`W² = M² + Q²(1−x)/x` sets inelastic phase space, so a high-`Q²` **elastic** event (`W² = M²`) is a
low-`ρ` control, not an automatic crossing. On this reading, deep-inelastic scattering is a
**synthesizer** of partonic/massive complexity, not a passive microscope revealing partons that were
already free inside the low-energy nucleon. The low-`ρ` closure is a lossless topological loop in the
Fredkin/ZFA sense; no net free-energy extraction is claimed below the critical density `ρ_c`.

**Non-circularity is a condition of the proposal, not a detail.** `ρ_c` and its scaling must be
derived from invariants already present in QLF before any comparison with data: the `b₀ = 7`
closure-depth scale used by the strong beta function, the Planck-scale Markov-blanket radius of the
hadron-as-horizon reading in [`Hadron_BlackHoles.md`](Hadron_BlackHoles.md), and the logical-density
threshold of [`Fusion.md`](Fusion.md) §2. Fitting `ρ_c` or its scaling to Bjorken scaling, `F₂`
moments, or any DIS observable is forbidden. PR 3 formalizes the derivation and, if it uses the
Markov-blanket radius, imports `QLF_QuantumBlackHole.lean`; PR 6 may pre-register only after PR 3
locks the threshold and PR 4 supplies the unfolded phase.

**Spin-1/2 is a gate, not an assumption.** Callan–Gross (`F₂ = 2xF₁`) tests spin-1/2 scattering
centers, so the low-`ρ` closure must carry spin-1/2 and the high-`ρ` phase must produce spin-1/2
partonic degrees of freedom without hand insertion. PR 2 must tie the representation to
[`QLF_SpinorInformation`](lean/QLF_SpinorInformation.lean), [`QLF_Minkowski`](lean/QLF_Minkowski.lean),
[`QLF_LorentzCover`](lean/QLF_LorentzCover.lean), and [`QLF_StabilizerZi`](lean/QLF_StabilizerZi.lean),
with the octonion/G₂ material ([`Octonion_G2_Unification.md`](Octonion_G2_Unification.md)) as
applicable. If it cannot, the Callan–Gross target in PR 6 is withdrawn rather than assumed.

**Reverse process.** PR 4 must include `reclosure_below_rho_c`: high-`ρ` unfolded configurations
cool back to colour-neutral asymptotic hadrons/jets without dangling colour charges. PR 5's ledger
must account for the emitted action. PR 6 must also include the parity-violating neutrino DIS
`xF₃` valence/sea check; otherwise it cannot claim to distinguish valence-like asymmetry at
intermediate `Q²` from sea-dominated pairs at small `x`.

The existing anchors are not replaced by the high-`ρ` phase. The proposed compatibility bridge
`effective_embeds_in_singlet` (PR 2) must map the minimal low-energy closure homomorphically into the
singlet closure, and the bifurcation in PR 4 must carry both `unfolding_preserves_baryon_charge` and
the unchanged β⁺ keystone. The full sequence is tracked in
[#377](https://github.com/rhovision-org/quantum-logical-framework/issues/377); the related
perspective-action and gluon fronts are [#376](https://github.com/rhovision-org/quantum-logical-framework/issues/376)
and [#286](https://github.com/rhovision-org/quantum-logical-framework/issues/286).

## 5. Predictions

Graded honestly — what is a **genuine/falsifiable** prediction vs a **reproduction with a new reason**.

1. **Dimensional confinement — the 3-body threshold (falsifiable).** No confined sub-three-colour state
   (no lone-quark or diquark baryon); confinement turns on at *exactly* three axes = three spatial
   dimensions. *Skeleton proven* (`baryon_needs_all_three_axes`; `single_colour_not_baryon` and
   `baryon_zero_of_missing`: fewer than three colours ⟹ `B=0`); the chaos cause is cited. **Falsifier:** a
   stable two-colour bound state, or confinement in a genuinely 2D system.
2. **Exotic hadrons are molecular, not fundamental (falsifiable).** The only nonzero-`B` Borromean closure
   is the three-axis triple, so tetra-/penta-quark states must be two colour-singlets loosely bound, not
   new fundamental closures — matching the emerging experimental "molecular" reading. **Falsifier:** a
   compact, deeply-bound exotic with no two-singlet substructure.
3. **No fourth generation — exactly three (proven prediction).** Three axes ⟹ three generations
   ([`QLF_Generations`](lean/QLF_Generations.lean), `num_generations_eq_three`) — the same "3" as colour.
4. **The charge quantum is `1/n` for `n` colours (proven).** `charge_quantum_from_colours`: tracelessness
   `n·q + L = 0` ⟹ `q = −L/n`, so the charge quantum is exactly `1/`(number of colours); QLF's three
   colours give the **thirds** (`down_quark_charge_third`: `q = 1/3`). The sharp counterfactual ("`1/d` in
   `d` spatial dimensions, since colours = spatial axes") is the one speculative step; the `1/3`-from-3
   itself is now a theorem.

The strongest *new* ones are **1** (proven skeleton + falsifiable) and **2** (current experimental
relevance). **3** and the `1/3`-from-three-colours of **4** are proven; the dimensional counterfactual in
**4** is the soft part.

---

## Honest scope

- ✓ **Proven:** colour = 3 axes and the finite `sl(3)` colour algebra (physical SU(3) conditional); the
  three-axis necessity of winding; the colour-closure obstruction (only `F₃²` singlets close,
  `closure_is_colour_singlet`, `charged_not_closed`; no lone-quark baryon, `single_colour_not_baryon`); charge
  conservation, neutrality, `charged_not_closed`, and **quantisation in thirds from the three colours**
  (`charge_quantum_from_colours`, `down_quark_charge_third`); three generations.
- ⚠ **Structural reading:** the integrability/chaos cause of confinement (*chaotic ⇒ non-terminating ⇒
  pruned* is not established; 3-body chaos itself is cited Poincaré); the flux-tube linear potential
  (the delay is colour-blind); the quark-as-junction picture; the `1/d`-in-`d`-dimensions counterfactual.
- ⚠ **Proposed:** the per-flavour twist signature. The up quark is the positive twist on its colour axis, the down quark is that twist followed by `+`, so `Q = (2/3)N − n_g`, and the W is a single gauge twist ([Carbon_Superconductivity.md](Carbon_Superconductivity.md) §30). It is derived from the electron's charge twist and the ℤ₆ lock, and picked by beta decay as a twist transfer.
- ✗ **Open:** quark masses; the string-tension value and the
  asymptotic-freedom→confinement RG flow.

## 2026 update

2026 results: LHCb observed the doubly charmed `Ξcc⁺` (above 7σ) and `Ωcc⁺` (8.7σ). Their charges follow
from the signature, `3Q = 6 − 3k` (`baryon_charge_ladder`), since generation does not enter the word
([Discoveries_2026 §2](Discoveries_2026.md#p2)). STAR's evidence that baryon number rides on the gluon junction exposed
a flaw here: the windowed `baryonNumber` reads the neutron word as `0`. Read on the junction, both
nucleons have `B = 1`, and no gauge twist can change it (`junction_insert_gauge`)
([§1](Discoveries_2026.md#p1)). CMS excluded quark substructure up to 17–37 TeV; in QLF a quark is one twist and is
point-like down to the event scale ([V9](Discoveries_2026.md#v9)). BESIII reads `X(2370)` as
mostly glueball. In QLF a three-gluon triple joined to its mirror closes with `B = 0` and `Q = 0`
(`borromean_mirror_neutral`, [`QLF_ColourClosure`](lean/QLF_ColourClosure.lean)), but a word does not yet say whether its spatial twists are gluons or
quarks ([§15](Discoveries_2026.md#p15)).

## References

### Internal (QLF)

- [`Atomic_Structure_QLF.md`](Atomic_Structure_QLF.md) §7 — the nucleon knot the quark reading comes from;
  [`diagrams/hydrogen_proton_quarks.svg`](diagrams/hydrogen_proton_quarks.svg).
- [`Forces_From_Three_Axes.md`](Forces_From_Three_Axes.md) — colour = the 3 axes; the open flavour sector.
- [`Weak_Force.md`](Weak_Force.md) §5 — the `d↔u` step, `m_n−m_p`, electron-out vs electron-in.
- Lean: [`QLF_QuarkStructure`](lean/QLF_QuarkStructure.lean), [`QLF_Confinement`](lean/QLF_Confinement.lean),
  [`QLF_BaryonWinding`](lean/QLF_BaryonWinding.lean), [`QLF_StrongAlgebra`](lean/QLF_StrongAlgebra.lean),
  [`QLF_QuarkMass`](lean/QLF_QuarkMass.lean), [`QLF_BMinusL`](lean/QLF_BMinusL.lean),
  [`QLF_SU5`](lean/QLF_SU5.lean), [`QLF_Generations`](lean/QLF_Generations.lean),
  [`QLF_PrimeResonance`](lean/QLF_PrimeResonance.lean).

### External

- Gell-Mann, M. (1964). *A schematic model of baryons and mesons.* Phys. Lett. **8**, 214 — quarks.
- Greenberg, O. W. (1964). *Spin and unitary-spin independence in a paraquark model.* Phys. Rev. Lett.
  **13**, 598 — colour.
- Fritzsch, H., Gell-Mann, M., Leutwyler, H. (1973). *Advantages of the color octet gluon picture.*
  Phys. Lett. B **47**, 365 — QCD / SU(3) colour, the eight gluons.
- Gross, D. J., Wilczek, F. (1973); Politzer, H. D. (1973). *Asymptotic freedom* — the high-energy
  vanishing of the strong coupling (the deconfined limit).
- Wilson, K. G. (1974). *Confinement of quarks.* Phys. Rev. D **10**, 2445 — the Wilson loop and the
  linear (flux-tube) potential `V(r) ∝ r`.
- Georgi, H., Glashow, S. L. (1974). *Unity of all elementary-particle forces.* Phys. Rev. Lett. **32**,
  438 — SU(5); the tracelessness charge-quantisation argument behind the *thirds-from-three-colours* (§3).
- Skyrme, T. H. R. (1962). *A unified field theory of mesons and baryons.* Nucl. Phys. **31**, 556 —
  baryon number as a topological winding (QLF's `junctionBaryon`).
- Poincaré, H. (1890). *Sur le problème des trois corps et les équations de la dynamique.* Acta Math.
  **13**, 1 — non-integrability of the three-body problem (the chaos behind the 3-axis confinement
  threshold, §2).
- Zhukov, M. V. et al. (1993). *Bound state properties of Borromean halo nuclei.* Phys. Rep. **231**, 151
  — Borromean three-body binding (bound only as a triple, no two-body sub-bound state).
- Chen, H.-X., Chen, W., Liu, X., Zhu, S.-L. (2016). *The hidden-charm pentaquark and tetraquark states.*
  Phys. Rep. **639**, 1 — the multiquark / molecular-vs-compact debate (Prediction 2).
