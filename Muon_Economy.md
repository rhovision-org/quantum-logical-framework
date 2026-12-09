# The muon economy: measured inputs, the break-even arithmetic, and which lever QLF leaves

Part of the [Quantum Logical Framework (QLF)](README.md). Follows
[`Chemical_Fusion.md`](Chemical_Fusion.md) §23 and [`Fusion.md`](Fusion.md) §3b. Arithmetic:
[`muon_economy.py`](muon_economy.py) (exact rationals), output
[`data/muon_economy.json`](data/muon_economy.json).

## 1. Two layers, kept apart

The aim is a catalysis route that works. Measured data are used as the universe's own answers (the
universe computing with more bits than any census reaches), so they are inputs, not fits. Two layers
stay separate:

- **Closure algebra (proved, no QLF axioms).** From [`lean/QLF_LeptonCatalyst.lean`](lean/QLF_LeptonCatalyst.lean):
  a catalyst lifts the `D + T` entrance zero only as a loop cut across the reaction, odd on exactly
  two spatial axes, with no quark number; the catalytic segment is the same for the electron, muon
  and tau rungs; a positive catalyst can never be the partner (`no_dd_antimuon_closure`). The model
  carries no mass, length or energy scale.
- **Empirical layer (measured).** Cycling rate, sticking, record yield, lifetime, muon cost. Every
  number in §2 is a measurement or an engineering figure, with its source.

## 2. Measured inputs

| Quantity | Value | Source |
|---|---|---|
| Muon lifetime | `τ_μ = 2.1969811 µs`, so `λ₀ = 4.55 × 10⁵ s⁻¹` | Particle Data Group |
| Energy per D–T fusion | `17.6 MeV` (`14.1` neutron, `3.5` alpha); a ⁶Li blanket adds `4.8 MeV` per neutron | standard nuclear data |
| Record fusions per muon | `150 ± 20` (liquid D₂ + DT + T₂, `φ = 1.2`) | S. E. Jones et al., LAMPF; [Jones, *Nature* 321, 127 (1986)](https://doi.org/10.1038/321127a0) |
| Other yields | `113 ± 10` (liquid, 24 K, `φ = 1.20`); `124 ± 10` (solid, 12 K, `φ = 1.45`) | Breunlich et al. (1987), Petitjean et al. (1988), as tabulated in [C. Petitjean, *Muon catalyzed fusion*, PSI](https://www.oecd-nea.org/trw/docs/villigen/vil-3-04.pdf) |
| Effective alpha sticking | `(0.50 ± 0.06)%` (1989) and `(0.47 ± 0.06)%` (1991), PSI, `φ = 0.17`; recommended `(0.5 ± 0.1)%` | same PSI review |
| Initial sticking | experiment `≈ 0.8–1.2%` (LAMPF, preliminary); theory `(0.88 ± 0.05)%`; final sticking is lower because some muons are shaken off as `(αμ)⁺` slows (reactivation `R`, `ω_s = ω_s⁰(1 − R)`) | [S. E. Jones, *AIP Conf. Proc.* 181 (1988)](https://physics.byu.edu/download/publication/2031); Petitjean review |
| Density and temperature | dtμ formation is resonant: strongly temperature- and density-dependent (measured 125–800 K); best yields came from dense, cold mixtures | Jones 1988 survey; Petitjean review |
| Muon cost (beam energy per μ⁻) | `4.70 GeV` (optimised 3.61 GeV deuteron beam on tungsten, 0.77 π⁻ per deuteron); literature `5–6 GeV` | [Kelly, Hart and Rose, *J. Phys. Energy* 3, 035003 (2021)](https://doi.org/10.1088/2515-7655/abfb4b) |
| Accelerator wall-plug efficiency | `18%` (PSI, used by Kelly et al.) | Kelly et al. 2021 |

## 3. What the measurements say, by arithmetic

With the standard cycle-count relation `X = 1 / (λ₀/(φλ_c) + ω_s)`:

1. **Sticking dominates.** The record `X = 150` with `ω_s = 0.5%` implies an effective
   `φλ_c ≈ 2.7 × 10⁸ s⁻¹`, and the muon's decay accounts for only **25%** of the losses. The sticking
   ceiling alone is `1/ω_s = 200` fusions per muon.
2. **The sticking ceiling is below scientific break-even.** At `4.70 GeV` per muon, fusion energy
   equals beam energy at `X = 267` (`284` at 5 GeV). The record gives `Q = 0.56`; even an infinitely
   fast cycle at the measured sticking gives only `Q = 0.75`. **No improvement of the cycling rate,
   density or temperature alone reaches break-even.** (Kelly et al. report `Q > 1` at 150 only by
   also counting recovered beam energy and tritium breeding in the target shell.)
3. **Electrical break-even needs `X ≈ 900–3700`.** Requiring `X · E_f · η_th ≥ E_μ / η_acc`:

| Accelerator `η_acc` | Thermal `η_th` | `E_f` | `X` needed | `ω_s` ceiling | Reactivation `R` needed (from `ω_s⁰ = 0.88%`) |
|---|---|---|---|---|---|
| 0.18 | 0.40 | 17.6 MeV | 3709 | 0.027% | 0.97 |
| 0.18 | 0.60 | 22.4 MeV | 1943 | 0.051% | 0.94 |
| 0.40 | 0.40 | 17.6 MeV | 1669 | 0.060% | 0.93 |
| 0.40 | 0.60 | 22.4 MeV | 874 | 0.114% | 0.87 |

   (The `η` and `E_f` choices are illustrative engineering cases, not measurements.) Every row needs
   the effective sticking cut by a factor of 4–19 below the measured `0.5%`, which means stripping
   87–97% of the muons that stick initially, against about 30–45% now (`0.88%` initial against `0.5%` effective).

## 4. Which lever QLF picks out

Put the closure layer against the data:

- **There is no better catalyst to find by closure structure.** The catalyst specification is a
  negatively charged strand with no quark number whose cut segment is odd on two axes, and the
  electron already meets it (`catalytic_segment_generation_blind`). What the muon adds is mass,
  which shrinks the molecule. A heavier, longer-lived negative lepton is not available in nature,
  the tau decays in 0.29 ps, and a negative hadron carries quark number and is absorbed by the
  nucleus. So the closure layer says the muon is the catalyst, and closes off the search for a
  cheaper substitute with the same closure role.
- **The cycling-rate levers (density, temperature, resonance) are real but cannot be sufficient.**
  The data show it directly (§3.2): they act on the 25% of the loss that is lifetime.
- **What remains is sticking, and the closure layer says where it lives.** A stuck exit `(αμ)⁺ + n`
  and a free exit `α + n + μ` have the same boundary, so the ledger does not distinguish them
  (`Chemical_Fusion.md` §23). Whether the muon is kept is not a question of which history closes
  but of what happens after: the exit half of the muon's cycle is carried away with the 3.5 MeV
  alpha, and reactivation is the stripping of that half before the ion stops. In QLF terms the
  lever is to give the exit half another strand to close with before `(αμ)⁺` thermalises. The
  established form is collisional stripping in the fuel (its density dependence is still disputed
  between experiments); the other is the proposed field-driven stripping noted in the Petitjean
  review and in Kelly et al. Neither has
  reached the `R ≈ 0.9` that §3.3 requires.
- **The cost side is an accelerator and target problem.** The twist model has no energy scale, so
  it says nothing about pion yield per GeV; the measured best is `4.70 GeV` per muon.

**The working route, stated plainly.** Break-even needs (a) reactivation pushed from about 0.3–0.45 to
about 0.9 or more, which is the only path past the `X = 200` ceiling; and (b) muon cost and
conversion efficiencies near the optimistic rows of §3.3. QLF contributes the negative half of that
map: it rules out a closure-structural replacement for the muon, and places the whole remaining
problem in the stripping of the exit half. It does not supply a stripping mechanism or a number.

## 5. Principle and exception

- *Principle (closure algebra, proved):* the catalytic role is a cut two-axis loop and is
  generation-blind.
- *Supported statement (empirical, measured):* the loss of muons in D–T catalysis is dominated by
  sticking (75% at the record), and the sticking ceiling `X = 200` is below scientific break-even.
- *Known exception:* the electron meets the closure role and does not catalyse; the missing variable
  is mass.
- *Status:* no rate or net-energy claim is derived. The quantities in §3 are arithmetic on measured
  inputs. The next substrate step that would bear on the lever is a model of the exit half's
  stripping that carries a velocity or energy scale, which the twist model does not yet have.

## 6. A spectrum that almost meets nature: the resonance behind fast cycling

The fast dtμ formation that makes the record yields possible is a near-coincidence of two spectra,
found by Vesman (1967): the energy released when `tμ` binds to a deuteron into the loosely bound
`(J = 1, v = 1)` state of `dtμ` is absorbed by a vibrational level of the host complex
`[(dtμ) d e e]`. Where the two ladders almost meet, formation resonates. The classical resolution is
Vesman's; the computation here asks how close a parameter-free spectrum comes to the measured line.

**Construction** ([`vesman_resonance.py`](vesman_resonance.py), output
[`data/vesman_resonance.json`](data/vesman_resonance.json)). Inputs: the D₂ vibrational constants
`ω_e = 3115.50 cm⁻¹`, `ω_e x_e = 61.82 cm⁻¹` (Huber–Herzberg), the `dtμ (1,1)` binding
`0.66033 eV` ([Frolov](https://arxiv.org/abs/1806.05388)), and the particle masses. The complex is
treated as a D₂-like molecule whose heavy nucleus is the `(dtμ)⁺` pseudo-nucleus, on the same
electronic potential, so `ω_e ∝ μ^{−1/2}` and `ω_e x_e ∝ μ^{−1}`. Rotation and hyperfine structure
are neglected. There is no free parameter. The resonance condition is
`E_cm + |ε₁₁| + G_{D₂}(0) = G_complex(ν)`, converted to the `tμ` laboratory energy.

| Complex level `ν` | `E_cm` (eV) | `tμ` lab energy (eV) | |
|---|---|---|---|
| 2 | −0.079 | −0.141 | below threshold |
| **3** | **0.211** | **0.375** | first accessible level |
| 4 | 0.490 | 0.871 | |

**Against the data.** The measured main resonance in D₂ is the `ν = 3` line at
`0.423 ± 0.037 eV` (`tμ` in `F = 1`) and `0.508 ± 0.047 eV` (`F = 0`)
([Fujiwara et al., *Phys. Rev. Lett.* 85, 1642 (2000)](https://ui.adsabs.harvard.edu/abs/2000PhRvL..85.1642F/abstract)).
The crude spectrum picks out the right level (`ν = 3` is the first open one) and places it at
`0.375 eV`, 0.048 eV (11%, 1.3σ) below the `F = 1` line. This was computed after the measured line
was known, so it is a check of the construction, not a blind prediction; it has no parameter that
could have been tuned.

**The working condition it predicts.** In pure D₂ the nearest level below the open ones sits
0.08 eV under threshold, so room-temperature `tμ` (`kT ≈ 0.025 eV`) does not reach a resonance; the
rate must climb as the `tμ` energy distribution is pushed toward 0.4 eV. That agrees with the
measured strong rise of dtμ formation with temperature (§2) and points to epithermal `tμ`
(hot or beam-driven targets) as the condition that resonates.

**Why this does not reach break-even on its own.** Resonant formation acts on `λ_c`, which governs
only the lifetime share of the losses (25% at the record, §3). It cannot lift the `X = 200` sticking
ceiling.

**The same idea applied to the lever that matters (conjecture, not computed).** The stuck ion
`(αμ)⁺` has its own spectrum: hydrogen-like with `Z = 2` and reduced mass `201 mₑ`, so a `1s`
binding of `10.9 keV` and a `2p → 1s` line at `8.2 keV`. Stripping happens when that spectrum is met
by something that delivers the binding energy before the ion stops. A drive constructed to almost meet
the `(αμ)⁺` ladder (for example, excitation to `n = 2`, where the binding is `2.7 keV` and collisional
stripping is easier) is the near-resonance form of the reactivation lever of §4. Whether any such
drive can act within the ion's slowing-down time, at a cost below the energy it saves, is not
computed here; it is the next query, and the kill condition is that the required stripping rate
exceeds what any field or target can supply.
