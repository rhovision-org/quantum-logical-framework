# Antigravity first, then gravity from it

Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Lean:
[`lean/QLF_Antigravity.lean`](lean/QLF_Antigravity.lean), no axioms. Context:
[Gravity.md](Gravity.md), [GR_From_Delay.md](GR_From_Delay.md),
[Gravity_From_Delay.md](Gravity_From_Delay.md), [Annihilation.md](Annihilation.md).

## Result

**Antigravity exists, and it is ZFA's own ledger.** A coupling that antimatter would feel with the
opposite sign is a conjugation-odd source. The odd sources are exactly the four net handedness
components and their combinations, and a history closes **iff every one of them is zero**
(`closure_iff_odd_sources_vanish`). So antigravity is real as bookkeeping and is zero on every event.

**Gravity is what is left.** On a closure, every additive source equals its even part
(`closure_sees_even_part`), and so **a closure and its antimatter conjugate carry the same source for
every additive coupling whatsoever** (`antimatter_falls_like_matter`). Antimatter falls the way matter
falls, with the same magnitude. Repulsion is impossible unless the source is zero
(`no_repulsive_antimatter`). Reading free fall as passive gravitational source over inertial source,
both additive and the inertial one non-zero, the two accelerations are equal
(`free_fall_ratio_equal`); that acceleration map is a premise (§4).

**The experiment agrees.** ALPHA-g measured antihydrogen's acceleration toward Earth as
`(0.75 ± 0.13 ± 0.16) g`, and found the probability that the data are consistent with the repulsive simulation below `10⁻¹⁵`
([Anderson et al., *Nature* **621**, 716 (2023)](https://doi.org/10.1038/s41586-023-06527-1)). The
prediction is exactly `1 g`; the measurement is `1.2 σ` from it (uncertainties added in quadrature,
`0.21 g`). This is a retrospective agreement, and by [Framing.md](Framing.md) §2a one agreement
promotes the statement to a physical principle for its domain: neutral atoms in Earth's field at
about 20 % precision.

## 1. Definitions

| Term | Lean | Meaning |
|---|---|---|
| source | `source w h = Σ w t` | any coupling that adds over a history's twists (counts of steps, charge, handedness) |
| antimatter | `anti h = h.map conj` | the Hermitian conjugate: `^↔v`, `<↔>`, `/↔\`, `+↔−` |
| antigravity | `IsOdd w`: `w (conj t) = −w t` | the conjugate carries the opposite sign: antimatter would fall up |
| gravity-type | `IsEven w`: `w (conj t) = w t` | the conjugate carries the same sign |
| split | `evenPart`, `oddPart` | every source is uniquely even + odd (`even_add_odd`, `even_and_odd_zero`) |

## 2. Antigravity first

| Theorem | Statement |
|---|---|
| `odd_source_vanishes` | an antigravity source is zero on every closure |
| `axisSource_eq_handednessOn` | the antigravity source of one axis is that axis's net handedness ([`QLF_Handedness`](lean/QLF_Handedness.lean)) |
| `closure_iff_odd_sources_vanish` | **a history closes iff every antigravity source vanishes on it** |
| `antigravity_on_open_history` | the charged electron (cycle `^<v>` plus `+`) carries gauge antigravity source `1` and does not close ([`QLF_ElectronClosure`](lean/QLF_ElectronClosure.lean)) |
| `odd_source_anti` | under an antigravity source, antimatter is exactly opposite to matter |

So antigravity is the equal and opposite ledger itself. It is non-zero only on histories that do not
close, and what does not close is not an event and has no effect. Charge is one component of it
(`chiralCharge_eq_handednessOn_gauge`), which is why electric attraction and repulsion exist between
open histories and never as a net charge on a closed one.

## 3. Gravity from antigravity

| Theorem | Statement |
|---|---|
| `closure_sees_even_part` | on a closure, every source equals its even part |
| `anti_countBalanced` | the conjugate of a closure is a closure |
| **`antimatter_falls_like_matter`** | for every `w`, a closure and its conjugate have equal source |
| `free_fall_ratio_equal` | with acceleration = passive source / inertial source, both additive, closure and conjugate have the same acceleration |
| `no_repulsive_antimatter` | if the conjugate's source were the negative of the closure's, both are zero |
| `pair_closes` | every history closes with its conjugate, `h ++ anti h` |
| `annihilation_cancels_odd` | annihilation cancels every antigravity source |
| `annihilation_doubles_even` | the pair's source is twice the even part of either member, for any history |
| `no_screening` | with non-negative weights, adding any history only adds source |
| `screen_needs_negative_even` | lowering a source by adding a closure needs a closure of negative even source |
| `antimatter_screen_iff_matter_screen` | antimatter screens exactly when its matter does |
| `universality_iff_proportional` | two sources stand in one ratio on every closure iff their even parts are proportional |

The argument in one line: what changes sign under conjugation is the handedness ledger, ZFA sets that
ledger to zero on every event, so anything an event sources is unchanged under conjugation.
Annihilation unwinds the signed action to the Void and keeps the count: the pair carries twice the
even source of either member, as the photons that carry it away must.

## 4. What is input, what is derived

* **Derived (Lean, no axioms):** everything in §2 and §3.
* **Bridge, stated (three premises together):** (a) the passive gravitational coupling is a source
  *additive over a closure's twists* (extensive and order-blind); (b) the inertial response is also an
  additive source and is non-zero; (c) free-fall acceleration is their ratio times the local field.
  Equality of sources alone is not equality of accelerations; (b) and (c) supply the step. An
  order-sensitive coupling, one that depends on the fold phase for instance, is outside the theorem.
* **Measured, not derived:** that matter's source has the sign that attracts. The theorem transfers
  that sign from matter to antimatter. Apples falling are the universe computing the sign; ALPHA-g is
  the universe computing the transfer.
* **Premise, not derived:** the equivalence principle. `universality_iff_proportional` shows that one
  ratio of gravitational to inertial source on every closure is the same statement as proportional
  even weights. Closure alone does not force it. Its measured agreement is MICROSCOPE,
  `η(Ti, Pt) = (−1.5 ± 2.3 ± 1.5) × 10⁻¹⁵`
  ([Touboul et al., *Phys. Rev. Lett.* **129**, 121102 (2022)](https://arxiv.org/abs/2209.15487)).

**Credit.** That antimatter must fall like matter is not new: Schiff argued it from the virtual pairs
inside nuclei and the Eötvös experiments ([*Phys. Rev. Lett.* **1**, 254 (1958)](https://doi.org/10.1103/PhysRevLett.1.254)),
and CPT together with the weak equivalence principle gives it too. The substrate reason given here is
different: the only couplings that could tell a closure from its conjugate are the handedness ledger,
and ZFA closes that ledger.

## 5. The "Chiral Double Helix" draft, checked

The draft that prompted this note makes these claims.

| Claim | Verdict |
|---|---|
| The electron is the cycle `^<v>` plus one gauge twist; the cycle folds to `−I` | proved, `electronCycle_folds_negI`, `electronCharged` |
| Two cycles return to `+I` (the 720° signature) | proved, `(−I)² = I`; spin double cover in [`QLF_Spin`](lean/QLF_Spin.lean) |
| `^>v<` is right-handed, `^<v>` left-handed | a labelling convention ([Primordial_Entanglement.md](Primordial_Entanglement.md)); the Lean handedness is per twist, not per cycle |
| Apex cancellation, `E + E† ≡ ZFA` | proved for every history, `pair_closes` |
| Annihilation cancels every twist to the Void | **corrected**: the signed ledger cancels, the count does not (`annihilation_doubles_even`) |
| `Δt = R/f` | a definition, not a result |
| Target 1: `1/r²` from a discrete Gauss law | not done here; the existing pieces are `newton_exponent_3d` ([`QLF_GravityFromDelay`](lean/QLF_GravityFromDelay.lean)) and the forward-stencil Poisson `delay_poisson` ([GR_From_Delay.md](GR_From_Delay.md)), with the closure-delay identification open |
| Target 2: equivalence principle from closure count | **undetermined**: equivalent to proportional even weights (`universality_iff_proportional`), a premise with a measured agreement |
| Target 3: a shell of `E/E†` pairs screens gravity | **impossible** for non-negative weights (`no_screening`); every `E/E†` pair adds twice its even source. Screening needs a closure with negative even source, and antimatter is not one |

## 6. Principle and exceptions

| Principle | What it says about closures | Proved | Exception / limit | Status |
|---|---|---|---|---|
| Antimatter falls like matter | a closure and its conjugate carry equal additive source, hence equal acceleration under the §4 map | `antimatter_falls_like_matter`, `free_fall_ratio_equal` | domain: additive passive and inertial sources, acceleration as their ratio; order-sensitive couplings not covered; exceptions: unknown | physical principle (ALPHA-g, retrospective) |
| Antigravity is the ZFA ledger | closure iff every conjugation-odd source vanishes | `closure_iff_odd_sources_vanish` | none: an iff | proved |
| No gravitational screening by closures | adding closures never lowers a non-negative source | `no_screening` | needs non-negative weights | proved under that premise |

**Kill condition for the bridge.** A measured difference between the free-fall acceleration of a
neutral antimatter atom and its matter twin, at any precision ALPHA-g, GBAR or AEgIS reach, would
falsify the combined bridge of §4 (additive passive coupling, additive non-zero inertial response,
acceleration as their ratio), not necessarily source additivity alone. The theorems would stand.
