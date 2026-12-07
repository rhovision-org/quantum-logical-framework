# The Principle of Common Manifestation

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Lean module: [`lean/QLF_CommonManifestation.lean`](lean/QLF_CommonManifestation.lean) (no axioms).
Registry: P30 in [`Principles.md`](Principles.md); ladder: [`Principle_Ladder.md`](Principle_Ladder.md) §4.
Builds on P26, emergent abstraction ([`lean/QLF_Abstraction.lean`](lean/QLF_Abstraction.lean)).

**Result.** Two observables of the same histories that keep exactly the same distinctions are one
abstraction read two ways: their values correspond by a unique bijection, and neither carries
information the other lacks. Tested on gravity and time delay, the principle holds with a
correction. Gravity is one abstraction with **differential** delay, not with delay itself. A
uniform delay is invisible to gravity, and some curvature carries no clock delay at all.

---

## 1. The principle

Let `A : H → X` and `B : H → Y` be two observables of the histories `H`. They **keep the same
distinctions** when

```
A h₁ = A h₂   ⟺   B h₁ = B h₂     for all h₁, h₂.
```

Proved:

| Theorem | Statement |
|---|---|
| `same_distinctions_iff_equivalent_abstractions` | Same distinctions ⟺ a bijection between realized values carries `A h` to `B h` for every `h` |
| `common_manifestation_unique` | That bijection is unique |
| `proportional_observables_equivalent` | `B = c·A` with `c ≠ 0` keeps the same distinctions |
| `manifestation_equivalence_transitive` | With reflexivity and symmetry, keeping the same distinctions is an equivalence, so several phenomena can join one class |
| `independent_derivation_common_substrate` | Two injective readings `a ∘ S`, `b ∘ S` of one substrate quantity `S` keep the same distinctions |
| `manifestation_exception` | One pair identified by `A` and separated by `B` refutes the correspondence |

This is stronger than correlation or proportionality: within the domain, neither observable
distinguishes anything the other cannot. It does not by itself show a shared mechanism. Two
observables become manifestations of one operation when both are derived from it
(`independent_derivation_common_substrate`), which is the stronger claim the principle is for.

Stated for the ladder:

> **Principle of Common Manifestation (P30).** Observables that keep identical distinctions are
> equivalent abstractions. When both are derived from the same logical operation, they are
> manifestations of that operation within the proved domain. Where the equivalence fails, a
> missing distinction or a domain boundary has been found.

The last sentence is the Law of Exceptions ([`Law_Of_Exceptions.md`](Law_Of_Exceptions.md)) applied
to the principle itself.

## 2. Gravity and time delay

In the weak, static field the clock rate is `dτ/dt ≈ 1 + Φ` and the acceleration is `g = −∇Φ`,
so `g = −∇(dτ/dt)`: gravity is the spatial variation of clock rates. On the lattice of
[`QLF_LatticeRaychaudhuri`](lean/QLF_LatticeRaychaudhuri.lean), with the metric potential `Φ = h_tt/2`
of a static field read as its clock delay. Gravity here is the **modeled observable** `g_i = −Δ_iΦ`,
the weak-field acceleration, not an independently constructed one:

* **Gravity is the clock-rate gradient** (`gravity_is_clock_rate_gradient`): `g_i = −Δ_i(dτ/dt)`.
* **Gravity keeps exactly the distinctions of differential delay**
  (`gravity_iff_differential_delay`): two static fields pull identically everywhere iff their
  delays differ by one constant. The proof is lattice connectedness: a field whose differences
  all vanish is constant (`const_of_differences_zero`).
* **Gravity and relative delay are one abstraction** (`gravity_relative_delay_same_distinctions`):
  with delay measured against a reference clock, the two observables keep the same distinctions.

Both observables read one field, the metric potential `Φ`. The conditional linearized field
equations constrain `Φ` through a forward-stencil Poisson equation (`delay_poisson`,
[`GR_From_Delay.md`](GR_From_Delay.md)); the clock rate reads `Φ` directly, and the modeled gravity
reads its differences. So within this model the correspondence is a common derivation. What stays
open is identifying `Φ` with a **closure delay constructed independently** from the substrate's
closure counts; until that is proved, the result is about the metric potential, not about closure
delay as such.

## 2a. Frequency is the inverse clock

A clock's frequency is its inverse period, and `x ↦ 1/x` is one-to-one on positive periods, so period
and frequency keep the same distinctions (`frequency_period_same_distinctions`). With the
Planck–Einstein relation `E = hf`, energy joins the class (`energy_frequency_same_distinctions`), and by
transitivity **period, frequency and energy are one abstraction** (`clock_energy_one_class`). The
correspondence is exact, not a correlation.

In those terms gravity is the gradient of clock frequency. A static clock of proper frequency `f₀` runs
at `f = f₀(1 + Φ)` in coordinate time, so `g_i = −Δ_i f / f₀` (`gravity_is_frequency_gradient`): a clock
lower in the field has a lower frequency, which is the gravitational redshift. The exception of §3 carries
over: only frequency *differences* pull.

## 3. The exceptions

| Exception | Theorem | What it shows |
|---|---|---|
| Uniform delay | `uniform_delay_no_gravity` | Absolute clock rate and gravity do **not** keep the same distinctions: `Φ = 0` and `Φ = 1` run clocks at different rates and pull identically. The missing distinction is the reference clock |
| Curvature without delay | `curvature_without_delay` | The perturbation `h_xx = t²` has no clock delay anywhere yet `R_tt = 1` at every site. It is an arbitrary perturbation, not a vacuum solution, so it shows only that curvature can exist without clock delay. Reading this as gravitational waves would need its own vacuum example |

So the supported statement is narrower than "gravity is time delay": **static gravity is
differential metric potential**, read as differential clock delay. Curvature outside `h_tt`, such as
tidal or wave curvature, needs the other components of the metric, which [`GR_From_Delay.md`](GR_From_Delay.md) §5 lists as open to reading off closure
delays.

## 4. Candidate applications

Each pair below is a **candidate**, not a result. It becomes one when both observables are derived
from the same closure quantity and shown to keep the same distinctions in a stated domain, with
its exceptions found.

| Apparently separate | Candidate common quantity | Status |
|---|---|---|
| Gravity and differential delay | Metric potential `Φ = h_tt/2` (closure delay: open) | **Proved for the modeled observable (static, linear order)**, §2 |
| Entropy and forgetting | Distinctions a record loses | Proved as P26d (`chain_rule`) for deterministic records |
| Closure and the ledger | The signed count | Proved as P28 (`ledger_minimal_sufficient`) |
| Space and time | Relational completion distance | Candidate |
| Mass and internal recurrence | Persistent closure | Candidate (B07) |
| Energy, frequency and clock period | The clock, read inversely | **Proved** given `E = hf`, §2a; that a clock is a closure rate is the reading |
| Active inference and closure | Resolution of open distinctions | Candidate |

## References

- J. Ladyman and D. Ross, *Every Thing Must Go* (2007), for the structural-realist reading that
  what physics identifies is relations preserved across descriptions; QLF's version is the
  theorem in §1.
- S. M. Carroll, *Spacetime and Geometry* (2004), §7.1 (the weak-field metric `g_tt = 1 + 2Φ`).
