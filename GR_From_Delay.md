# General relativity from closure delay: the chain, link by link

Part of [Quantum Logical Framework (QLF)](README.md). Lean module:
[`lean/QLF_LatticeRaychaudhuri.lean`](lean/QLF_LatticeRaychaudhuri.lean) (no axioms). Companions:
[`Einstein_Equations.md`](Einstein_Equations.md) (the three arrows),
[`Gravity_From_Delay.md`](Gravity_From_Delay.md) (Newton from the area law),
[`Universe_Quantum_Computer.md`](Universe_Quantum_Computer.md) (the premise).

**Result.** At linear order (weak fields and gravitational waves), the Einstein equations
`G_ab + Λ g_ab = 8πG T_ab` now follow on the substrate lattice `ℤ⁴` from one physical premise:
every one-cell local horizon is in equilibrium, `δQ = T δS`. Every other step is a Lean theorem
with no axioms. The clock delay `Φ = h_tt/2` then obeys Poisson's equation `∇²Φ = 4πGρ`, so the
delay is Newtonian gravity. Full nonlinear general relativity is not derived; §4 names exactly
which steps remain.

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

## 2. Arrow 1, proved on the lattice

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

**Clausius ⟹ the null equation** (`first_arrow`). Suppose each one-cell horizon is in equilibrium:
the heat crossing it, `κ_s T_kk`, equals the Unruh temperature `κ_s/2π` times the entropy change,
the entropy density `η` times the focusing. The surface gravity `κ_s` cancels and

```
(R_ab − (2π/η) T_ab) k^a k^b = 0     on all nine probes.
```

On the lattice the smallest horizon is one cell, so Clausius per cell is already the pointwise
statement Jacobson reaches by shrinking the pencil.

## 3. The three arrows composed

* `einstein_from_clausius`: Clausius on every cell horizon plus conservation `∇^a T_ab = 0` give
  `G_ab + Λ g_ab = (2π/η) T_ab` with **one** `Λ` for the whole lattice.
* `einstein_from_clausius_8piG`: with the Bekenstein–Hawking density `η = 1/(4G)`, the coupling is
  `8πG` (`einstein_coupling_from_thermodynamics`).
* `delay_poisson`: for a static perturbation and a dust source of density `ρ`, the field equations
  make the delay potential `Φ = h_tt/2` satisfy the lattice Poisson equation
  `Σ_i Δ_i Δ_i Φ = (κ/2) ρ + Λ`. A static clock runs at `dτ/dt = √(1 + h_tt) ≈ 1 + Φ`, so `Φ` is its
  fractional delay; with `κ = 8πG` and `Λ = 0` this is `∇²Φ = 4πGρ`. **Time delay is the Newtonian
  potential**, which is how general relativity ties delay to gravity.

All eight anchors are in [`lean/QLF_AxiomAudit.lean`](lean/QLF_AxiomAudit.lean); each consumes only
Lean's own `propext`, `Classical.choice`, `Quot.sound`, no QLF axiom.

## 4. What is derived, and what is not

| Link | Status |
|---|---|
| The universe computes (Fredkin gates, native universality) | Proved; the premise of [`Universe_Quantum_Computer.md`](Universe_Quantum_Computer.md) |
| Raychaudhuri focusing on `ℤ⁴`, nine probes, any gauge with null generators | **Proved** (this module) |
| Clausius `δQ = T δS` at each cell horizon | **Hypothesis** (Jacobson's equilibrium premise). QLF's reading: zero free energy, ZFA, at the horizon. Not derived from closure counts |
| Unruh temperature `κ_s/2π` | Known fact (Unruh 1976); QLF reads the `2π` as the loop phase ([`QLF_HorizonTemperature`](lean/QLF_HorizonTemperature.lean)) |
| Entropy density `η = 1/(4G)` | Bekenstein–Hawking; the substrate gives `log 2` per cell, and the coarse-graining factor between them is open ([`Gravity_From_Delay.md`](Gravity_From_Delay.md)) |
| Null-cone equation ⟹ metric form | Proved ([`QLF_NullTensorReconstruction`](lean/QLF_NullTensorReconstruction.lean)) |
| Contracted Bianchi, linearized | Proved ([`QLF_LatticeBianchi`](lean/QLF_LatticeBianchi.lean)) |
| Conservation `∇^a T_ab = 0` | Hypothesis, as in GR (equivalent to a constant `Λ`, `conservation_iff_constant_lambda`). Conservation of a source counted from closures is not derived |
| Clock delay obeys Poisson | **Proved** (`delay_poisson`) |
| `h_ab` is the substrate's own delay field | Reading. Only `h_tt` is identified with clock delay; the other nine components are not yet read off closures |
| Nonlinear (strong-field) GR | **Open.** The lattice theory here is linear; a nonlinear lattice Ricci tensor (Regge) satisfies Bianchi only approximately |
| Lattice ⟹ smooth metric | Bridge `order_metric_continuum_limit` ([`QLF_OrderMetric`](lean/QLF_OrderMetric.lean)) |

So the honest label is: **linearized general relativity is derived on the substrate lattice from
horizon equilibrium, with no axioms; "general relativity emerges from constructing delay" in full
remains a well-supported conjecture.** The three named gaps are the nonlinear theory, Clausius as
a consequence of closure counting rather than a premise, and reading all ten components of the
metric off closure delays.

## 4a. Gravity is differential delay, not delay

[`Common_Manifestation.md`](Common_Manifestation.md) (P30) tests "gravity and time delay are one
phenomenon" exactly. Static gravity keeps the same distinctions as **differential** delay
(`gravity_iff_differential_delay`), a uniform delay is invisible to gravity
(`uniform_delay_no_gravity`), and curvature can exist with no clock delay at all
(`curvature_without_delay`).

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
