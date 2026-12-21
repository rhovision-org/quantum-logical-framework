# Dirac's large numbers in [Quantum Logical Framework (QLF)](README.md)

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

> **Summary.** Dirac (1937, 1938) noticed that several dimensionless ratios in physics are close to
> `10⁴⁰` or its square, and conjectured that the coincidence is a law, which forces the gravitational
> constant to fall as `G ∝ 1/t`. QLF sorts each of Dirac's numbers into one of two kinds. A
> **closure invariant** is fixed by what closes and does not depend on how deep the census runs. A
> **capacity count** grows with the depth `n` of the census (its capacity, the horizon in steps). The
> coincidence `N₁ ≈ N₂` pairs one of each kind, so it holds at one epoch only and is not a law. QLF
> keeps `G` fixed, which is what lunar laser ranging measures. Every number below is computed in
> [`large_numbers.py`](large_numbers.py) from CODATA 2022 and Planck 2018 inputs.

Places on the [Theory of Everything index](Theory_Of_Everything.md) as a boundary (§6), beside
[Possibility_Growth.md](Possibility_Growth.md): both are about what large numbers do and do not
license.

## 1. Dirac's list

| # | Ratio | Definition | Value today |
|---|---|---|---|
| `N₁` | electric / gravitational force, proton–electron | `e²/(4πε₀ G m_p m_e)` | `2.27 × 10³⁹` |
| `N₂` | age of the universe in atomic time units | `t₀ / (r_e/c)`, `r_e = α ħ/(m_e c)` | `4.63 × 10⁴⁰` |
| `N₃` | baryons in the Hubble volume (Eddington's number) | `Ω_b ρ_c (4π/3) R_H³ / m_p` | `2.7 × 10⁷⁸` |

Dirac's large numbers hypothesis (LNH): `N₁ ~ N₂` and `N₃ ~ N₂²` are laws. Because `N₂ ∝ t₀`,
keeping `N₁ ~ N₂` for all time needs `G ∝ 1/t`, a fractional drift of `Ġ/G = −1/t₀ ≈ −7.2 × 10⁻¹¹`
per year. Lunar laser ranging gives `Ġ/G = (−0.7 ± 3.8) × 10⁻¹³` per year (Hofmann, Müller and
Biskupek 2010), about 190 times smaller than the LNH drift and consistent with zero. Teller (1948)
had already argued that a stronger gravity in the past would have made the early Earth too hot.

## 2. Each number in QLF terms

Write `n = t₀/t_P` for the census depth in Planck steps (the step is the Planck tick,
[Gravity_From_Delay.md](Gravity_From_Delay.md) §8: `L_P` is a primitive and `G = L_P² c³/ħ` is its
calibration). Then Dirac's numbers factor exactly:

```
N₁ = α · (m_P/m_p)² · (m_p/m_e)
N₂ = n · (m_e/m_P) / α
N₃ ~ n²  (a volume count over the horizon, with Ω_b and m_p as inputs)
```

| Factor | Kind | QLF status | Anchor |
|---|---|---|---|
| `α⁻¹ ≈ 137` | closure invariant | leading `128 + 9` derived, rigid within its grammar; the `0.036` residual open | [Alpha.md](Alpha.md) §6a |
| `m_p/m_e ≈ 1836` | closure invariant | `6π⁵ = 1836.118` vs `1836.153` (19 ppm), the Lenz (1951) coincidence given a substrate reading | [`QLF_LenzMassRatio`](lean/QLF_LenzMassRatio.lean), [Proton_Resonance_R_e.md](Proton_Resonance_R_e.md) |
| `m_P/m_p ≈ 1.30 × 10¹⁹` | closure invariant | dimensional transmutation `ln(m_P/m_p) = 14π = 43.98` vs `44.01` (0.07% in the log, 3% in the value); rests on the `α_s` posit | [Per_Qubit_Mass_Quantum.md](Per_Qubit_Mass_Quantum.md) §3.3b, [Mysteries_Of_Physics.md](Mysteries_Of_Physics.md) |
| `n = t₀/t_P ≈ 8.1 × 10⁶⁰` | **capacity count** | grows by one per step; not derived (the cosmic tick count is open) | [AgeOfUniverse.md](AgeOfUniverse.md), [HadronicDepth.md](HadronicDepth.md) |

So `N₁` is built from closure invariants only, and `N₂` carries one power of the capacity `n`. That
is the whole sorting:

- **`N₁` does not change with depth.** In QLF nothing in the census makes the step length depend on
  `n`, so `G` and `N₁` are fixed. This is a consequence that could fail: a measured `Ġ/G ≠ 0` at the
  `10⁻¹³` per year level would contradict "the step is the Planck tick". The data agree.
- **`N₂` grows as `n`.** It is a count of steps, read in atomic units.
- **`N₃` and the horizon count grow as `n²`.** The holographic horizon count
  `4π(R_H/L_P)² ≈ 9.1 × 10¹²²` (a definition, `holographic_event_count`,
  [Holography_Audit.md](Holography_Audit.md)) bounds every count of distinguishable things inside
  the horizon, and Eddington's `10⁷⁸` sits far below it.

## 3. Why the coincidence holds now

`N₁ = N₂` exactly would need `n = α²(m_P/m_p)³(m_p/m_e)² ≈ 4.0 × 10⁵⁹`. The actual depth is
`8.1 × 10⁶⁰`, so today `N₂/N₁ ≈ 20`: within Dirac's tolerance, and true only for an epoch. The
classical explanation is Dicke's (1961): observers made of carbon exist only while stars burn, and
Dicke showed that a main-sequence lifetime, in atomic time units, is itself of order `N₁`. So we
read `n` at the epoch where it matches a combination of invariants. That is a selection
effect, and the credit is Dicke's.

QLF's contribution is the sorting rule behind it, stated as a reading resting on the factorization
above: **a coincidence between a closure invariant and a capacity count is an epoch, not a law.**
Promoting it to a law makes an invariant track the capacity, which is the move LNH made and the
measurement excludes. The Weinberg estimate `n ~ (m_P/m_p)³ ≈ 2.2 × 10⁵⁷` in
[HadronicDepth.md](HadronicDepth.md) is the same Dicke-type statement at lower precision (it
undershoots the geometric depth by about 3,700).

## 4. Large numbers suppress rarity, they do not make coincidences

Two readings of "large `N`" stay apart.

1. **Frequency.** As the census deepens, the high-multiplicity strata dominate the frequencies
   (a closure's frequency is its multiplicity), so deep, low-multiplicity closures stay rare at a
   fixed capacity. The [Law of Exceptions](Law_Of_Exceptions.md) is capacity-relative for this
   reason: the exception to a capacity-`R` law is a closure that needs capacity `R + 1`
   (`law_of_exceptions`), and it has the fewest ways.
2. **Coincidence.** A bare split of a closed word is a trivial co-incidence (`co0_trivial_split`,
   [Coincidence_QLF.md](Coincidence_QLF.md)); a meaningful one needs typed provenance and a first
   joint closure. A numerical match between two ratios is neither: it is a match, and §3 shows how
   to tell an epoch from a law.

## 5. What this note does not claim

- It does not derive `n`. The age of the universe in steps is an input, as in standard cosmology.
- It does not derive `m_P/m_p` without the `α_s` posit, or the `α` residual.
- Matching `N₃ ~ N₂²` adds no content beyond `N₃ ∝ n²` (a volume over an area, both counted in
  steps), and the prefactor (`Ω_b`, `m_p`) is measured.

## References

- P. A. M. Dirac, *The cosmological constants*, Nature **139** (1937) 323. doi:10.1038/139323a0
- P. A. M. Dirac, *A new basis for cosmology*, Proc. R. Soc. Lond. A **165** (1938) 199–208. doi:10.1098/rspa.1938.0053
- E. Teller, *On the change of physical constants*, Phys. Rev. **73** (1948) 801–802. doi:10.1103/PhysRev.73.801
- F. Lenz, *The ratio of proton and electron masses*, Phys. Rev. **82** (1951) 554.
- R. H. Dicke, *Dirac's cosmology and Mach's principle*, Nature **192** (1961) 440–441. doi:10.1038/192440a0
- F. Hofmann, J. Müller, L. Biskupek, *Lunar laser ranging test of the Nordtvedt parameter and a possible variation in the gravitational constant*, A&A **522** (2010) L5. doi:10.1051/0004-6361/201015659
- J.-P. Uzan, *The fundamental constants and their variation*, Rev. Mod. Phys. **75** (2003) 403.
