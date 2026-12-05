# General relativity from closure delay: the chain, link by link

Part of [Quantum Logical Framework (QLF)](README.md). Lean module:
[`lean/QLF_LatticeRaychaudhuri.lean`](lean/QLF_LatticeRaychaudhuri.lean) (no axioms). Companions:
[`Einstein_Equations.md`](Einstein_Equations.md) (the three arrows),
[`Gravity_From_Delay.md`](Gravity_From_Delay.md) (Newton from the area law),
[`Universe_Quantum_Computer.md`](Universe_Quantum_Computer.md) (the premise).

**Result.** The linearized focusing identity (Raychaudhuri) is proved exactly on the substrate
lattice `ℤ⁴`. From it, two premises give the linearized field equations
`G_ab + Λ η_ab = 8πG T_ab`, with `η` the flat metric and `Λ` a free integration constant: a
**cell Clausius law** (heat = Unruh temperature × entropy change at every one-cell horizon) and
**conservation** `∇^a T_ab = 0`. Both are hypotheses of the theorem, and both are needed:
with `h = 0` and a varying pure-trace source `T = f(p) η`, every null contraction in the Clausius
premise vanishes while conservation fails. For a static field and dust, the clock delay `Φ = h_tt/2`
obeys the **forward-stencil** lattice Poisson equation. Newtonian gravity, the bridge from Jacobson's
Rindler construction to the cell law, and the nonlinear theory are not derived; §4 names each step.

---

## 1. The question

The claim under test: *general relativity emerges from constructing delay.* The pieces that were
already proved:

* The universe is a quantum computer: the substrate's own gates evaluate every Boolean function
  (`fredkin_complete`) and its native operations are universal (`native_universal`,
  [`Universe_Quantum_Computer.md`](Universe_Quantum_Computer.md)).
* Newton's law from a holographic event count, `log 2` per event
  ([`Gravity_From_Delay.md`](Gravity_From_Delay.md)).
* Jacobson's (1995) route to the field equations runs in three arrows
  ([`Einstein_Equations.md`](Einstein_Equations.md) §6b):

```
horizon equilibrium  →  (R_ab − κT_ab) k^a k^b = 0  →  metric form  →  G_ab + Λ g_ab = κ T_ab
     arrow 1                                 arrow 2               arrow 3
  (Raychaudhuri focusing)              (nine null probes)    (contracted Bianchi)
```

Arrows 2 and 3 were proved: nine integer null probes force the metric form
([`QLF_NullTensorReconstruction`](lean/QLF_NullTensorReconstruction.lean)), and the contracted
Bianchi identity holds exactly on `ℤ⁴` for the linearized curvature
([`QLF_LatticeBianchi`](lean/QLF_LatticeBianchi.lean)). Arrow 1 was the one open link. It is the
step where **expansion and contraction** enter: a horizon's cross-section expands or contracts, and
the rate of contraction (focusing) is what curvature measures.

## 2. Arrow 1 on the lattice: the focusing identity, and a conditional cell law

[`QLF_LatticeRaychaudhuri`](lean/QLF_LatticeRaychaudhuri.lean) works in the same linearized theory
as `QLF_LatticeBianchi`: a metric perturbation `h_ab` on `ℤ⁴`, forward differences along the twist
steps, signature `(+,−,−,−)`.

**Raychaudhuri focusing, exact** (`raychaudhuri_identity`). For each of the nine null probes `k`
(`(1,±1,0,0)` and permutations, `(5,3,4,0)` and permutations), take two spacelike unit vectors
`e₁, e₂` transverse to it. The horizon's linearized **expansion** is

```
θ = −½ D_k h_⊥ + Σ_A D_{e_A} h(e_A, k),        h_⊥ = h(e₁,e₁) + h(e₂,e₂)
```

(the cross-section metric is `−δ_AB + h_AB`, so its area element is `1 − ½h_⊥`; the second term is
the transverse shift of the generators). Then at every site, for every `h`:

```
R_ab k^a k^b = −D_k θ + ½ Σ_A D_{e_A}² h(k,k)
```

The last term is zero when the generators are null in the perturbed metric, `g(k,k) = h(k,k) = 0`.
Lattice differences commute, so the continuum identity holds term for term with no error, as for
Bianchi.

**The horizon's own gauge** (`horizonGauge_null_on_slice`, `horizon_raychaudhuri`). For every
site `p` and probe there is a discrete gauge transformation (a scalar on the next time slice) after
which the generators are null on the whole slice through `p`. There the focusing `−D_k θ` **is**
`R_kk`. Any other gauge with null generators on the slice gives the same value
(`focusing_eq_ricci_of_null_generators`), because the linearized curvature is gauge invariant
(`linRicci_gauge_invariant`). So "the focusing of the horizon at `p`" is well defined.

**Clausius ⟹ the null equation** (`first_arrow`), conditional. Suppose each one-cell horizon is in
equilibrium in the following pointwise sense, taken as the hypothesis `hclausius`:
the heat crossing it, `κ_s T_kk`, equals the Unruh temperature `κ_s/2π` times the entropy change,
the entropy density `η` times the focusing. The surface gravity `κ_s` cancels and

```
(R_ab − (2π/η) T_ab) k^a k^b = 0     on all nine probes.
```

This cell law is a premise, not a derivation of Jacobson's step. His local Rindler construction
uses an affinely parametrized null congruence, the boost-energy flux across it, and its area
variation. The module proves the focusing identity those ingredients feed and makes the probe null
on the slice through the site (`horizonGauge_null_on_slice`), which removes the transverse leakage
term there. Identifying the cell law's heat, temperature and entropy terms with Jacobson's
boost-energy flux and area variation on the lattice is an open bridge.

## 3. The three arrows composed

* `einstein_from_clausius`: the cell Clausius law plus conservation `∇^a T_ab = 0` give
  `G_ab + Λ η_ab = (2π/η) T_ab` with **one** `Λ` for the whole lattice. In the Lean statement the
  cosmological term is `metricMultiple Λ`, i.e. `Λ` times the **flat** metric; writing `Λ g_ab` with
  `g = η + h` would add `Λ h_ab`, which is second order when `Λ` is itself counted as small. `Λ` is
  a free integration constant here; identifying it with the dimensionless `Ω_Λ = log 2`
  ([`Cosmological_Constant.md`](Cosmological_Constant.md)) needs its own normalization and argument.
* `einstein_from_clausius_8piG`: with the Bekenstein–Hawking density `η = 1/(4G)`, the coupling is
  `8πG` (`einstein_coupling_from_thermodynamics`).
* `delay_poisson`: for a static perturbation and a dust source of density `ρ`, the field equations
  make the metric potential `Φ = h_tt/2` satisfy the **forward-stencil** Poisson equation
  `L₊Φ = Σ_i (E_i − 1)² Φ = (κ/2) ρ + Λ`, with `E_i` the unit shift. A static clock runs at
  `dτ/dt = √(1 + h_tt) ≈ 1 + Φ`, so `Φ` is its fractional delay. This is not yet Newton's equation:
  `L₊` has a bounded, nonconstant vacuum mode, `Φ = cos(π(x − y)/2)`, with `L₊Φ = 0` and, for
  `h_aa = 2Φ`, every Ricci component zero, while the centered Laplacian gives `−4Φ` (found in review
  of PR #373). Recovering `∇²Φ = 4πGρ` needs an explicit continuum limit or an admissibility rule that
  selects the physical solutions.

All eight anchors are in [`lean/QLF_AxiomAudit.lean`](lean/QLF_AxiomAudit.lean); each consumes only
Lean's own `propext`, `Classical.choice`, `Quot.sound`, no QLF axiom.

## 4. What is derived, and what is not

| Link | Status |
|---|---|
| The universe computes (Fredkin gates, native universality) | Proved; the premise of [`Universe_Quantum_Computer.md`](Universe_Quantum_Computer.md) |
| Raychaudhuri focusing on `ℤ⁴`, nine probes, any gauge with null generators on the slice | **Proved** (this module) |
| Cell Clausius law (heat = Unruh `T` × `η` × focusing, pointwise) | **Hypothesis** (`hclausius`). QLF's reading: zero free energy, ZFA, at the horizon. Not derived from closure counts |
| Jacobson's Rindler construction (affine null congruence, boost-energy flux, area variation) ⟹ the cell law | **Open bridge** |
| Unruh temperature `κ_s/2π` | Known fact (Unruh 1976); QLF reads the `2π` as the loop phase ([`QLF_HorizonTemperature`](lean/QLF_HorizonTemperature.lean)) |
| Entropy density `η = 1/(4G)` | Bekenstein–Hawking; the substrate gives `log 2` per cell, and the coarse-graining factor between them is open ([`Gravity_From_Delay.md`](Gravity_From_Delay.md)) |
| Null-cone equation ⟹ metric form | Proved ([`QLF_NullTensorReconstruction`](lean/QLF_NullTensorReconstruction.lean)) |
| Contracted Bianchi, linearized | Proved ([`QLF_LatticeBianchi`](lean/QLF_LatticeBianchi.lean)) |
| Conservation `∇^a T_ab = 0` | Hypothesis, as in GR (equivalent to a constant `Λ`, `conservation_iff_constant_lambda`). Conservation of a source counted from closures is not derived |
| Metric potential obeys the forward-stencil Poisson equation | **Proved** (`delay_poisson`) |
| Forward-stencil Poisson ⟹ Newton's `∇²Φ = 4πGρ` | **Open**: needs a continuum limit or admissibility rule (bounded vacuum mode above) |
| Cosmological term | `Λ` times the flat metric, free constant; the `Ω_Λ = log 2` reading is a proposed identification needing independent normalization and justification |
| `h_ab` is the substrate's own delay field | Reading. Only `h_tt` is identified with clock delay; the other nine components are not yet read off closures |
| Nonlinear (strong-field) GR | **Open.** The lattice theory here is linear; a nonlinear lattice Ricci tensor (Regge) satisfies Bianchi only approximately |
| Lattice ⟹ smooth metric | Bridge `order_metric_continuum_limit` ([`QLF_OrderMetric`](lean/QLF_OrderMetric.lean)) |

So the honest label is: **the linearized focusing identity is proved on the substrate lattice, and
the linearized field equations follow from it conditionally on a cell Clausius law and
conservation, with no axioms; "general relativity emerges from constructing delay" remains a
well-supported conjecture.** The named gaps are the Rindler-to-cell-law bridge, Clausius from
closure counting, the Newtonian limit of the forward stencil, the nonlinear theory, and reading all
ten metric components off closure delays.

## 4a. Gravity is differential delay, not delay

[`Common_Manifestation.md`](Common_Manifestation.md) (P30) tests "gravity and time delay are one
phenomenon" for the modeled observable `g = −ΔΦ`. It keeps the same distinctions as **differential**
metric potential (`gravity_iff_differential_delay`), a uniform potential is invisible to it
(`uniform_delay_no_gravity`), and a perturbation can carry curvature with no clock delay
(`curvature_without_delay`). Identifying `Φ` with independently constructed closure delay is open.

## 5. What would close the rest

1. **Clausius from ZFA.** A horizon cell is a Markov blanket and a Kitada local clock
   ([`Einstein_Equations.md`](Einstein_Equations.md) §6). If the heat across it is the energy side
   of a closure's free-energy balance and the area entropy its `log 2` per cell, zero free energy
   *is* `δQ = T δS`. Making this a theorem needs the heat flux defined as a closure count.
2. **Nonlinear order.** Second-order perturbation theory on the lattice, where Bianchi must be
   checked again because products of fields break the commuting-difference argument.
3. **The full metric from delays.** The tt-component is the clock delay. The space-space and
   time-space components should be the delays of light round trips and of frame dragging; reading
   them off closure counts would make `h_ab` a substrate field rather than an input.

## References

- T. Jacobson, *Thermodynamics of Spacetime: The Einstein Equation of State*, Phys. Rev. Lett.
  **75**, 1260 (1995), [gr-qc/9504004](https://arxiv.org/abs/gr-qc/9504004).
- A. K. Raychaudhuri, *Relativistic Cosmology. I*, Phys. Rev. **98**, 1123 (1955).
- W. G. Unruh, *Notes on black-hole evaporation*, Phys. Rev. D **14**, 870 (1976).
- S. M. Carroll, *Spacetime and Geometry* (2004), §7.1 (linearized gravity).
