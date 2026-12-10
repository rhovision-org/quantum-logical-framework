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
- **Empirical layer.** Cycling rate, sticking, record yield, lifetime, muon cost. Every number in §2
  carries one of three labels: *measured*, *simulation*, or *engineering assumption*, with its
  source.

## 2. Measured inputs

| Quantity | Value | Kind | Source |
|---|---|---|---|
| Muon lifetime | `τ_μ = 2.1969811 µs`, so `λ₀ = 4.55 × 10⁵ s⁻¹` | measured | Particle Data Group |
| Energy per D–T fusion | `17.6 MeV` (`14.1` neutron, `3.5` alpha); a ⁶Li blanket adds `4.8 MeV` per neutron | measured | standard nuclear data |
| Record fusions per muon | `150 ± 20` (liquid D₂ + DT + T₂, `φ = 1.2`) | measured | S. E. Jones et al., LAMPF; [Jones, *Nature* 321, 127 (1986)](https://doi.org/10.1038/321127a0) |
| Other yields | `113 ± 10` (liquid, 24 K, `φ = 1.20`); `124 ± 10` (solid, 12 K, `φ = 1.45`) | measured | Breunlich et al. (1987), Petitjean et al. (1988), as tabulated in [C. Petitjean, *Muon catalyzed fusion*, PSI](https://www.oecd-nea.org/trw/docs/villigen/vil-3-04.pdf) |
| Effective alpha sticking | `(0.50 ± 0.06)%` (1989) and `(0.47 ± 0.06)%` (1991), PSI, `φ = 0.17`; recommended `(0.5 ± 0.1)%` | measured (at `φ = 0.17`, not the record's `φ = 1.2`) | same PSI review |
| Initial sticking | experiment `≈ 0.8–1.2%` (LAMPF, preliminary); theory `(0.88 ± 0.05)%`; final sticking is lower because some muons are shaken off as `(αμ)⁺` slows (reactivation `R`, `ω_s = ω_s⁰(1 − R)`) | measured (preliminary) and theory | [S. E. Jones, *AIP Conf. Proc.* 181 (1988)](https://physics.byu.edu/download/publication/2031); Petitjean review |
| Density and temperature | dtμ formation is resonant: strongly temperature- and density-dependent (measured 125–800 K); best yields came from dense, cold mixtures | measured | Jones 1988 survey; Petitjean review |
| Muon cost | `4.70 GeV` of beam energy per `π⁻` produced (optimised 3.61 GeV deuteron beam on tungsten, 0.77 `π⁻` per deuteron); delivery of the resulting `μ⁻` to the fuel is not included (the authors assume 50%, labelled arbitrary). Literature `5–6 GeV` | simulation (G4Beamline); literature value an estimate | [Kelly, Hart and Rose, *J. Phys. Energy* 3, 035003 (2021)](https://doi.org/10.1088/2515-7655/abfb4b) |
| Accelerator wall-plug efficiency | `18%` (PSI, used by Kelly et al.) | engineering figure | Kelly et al. 2021 |

## 3. What the measurements say, by arithmetic

With the standard cycle-count relation `X = 1 / (λ₀/(φλ_c) + ω_s)`:

1. **Sticking dominates (a conditional estimate).** Combining the LAMPF record `X = 150` with the
   PSI sticking `ω_s = 0.5%`, measured under different conditions (`φ = 0.17` against `1.2`), implies
   an effective `φλ_c ≈ 2.7 × 10⁸ s⁻¹` and puts the muon's decay at about **25%** of the losses. This
   is arithmetic on two experiments, not a measured decomposition of the record run. The sticking
   ceiling alone is `1/ω_s = 200` fusions per muon.
2. **The sticking ceiling is below scientific break-even.** At `4.70 GeV` per muon (simulated, beam energy per `π⁻`), fusion energy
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

- **The closure layer cannot pick a better catalyst.** The catalyst specification is a negatively
  charged strand with no quark number whose cut segment is odd on two axes, and the electron already
  meets it (`catalytic_segment_generation_blind`). So within the model the candidates are not
  identifiable: the variables that would separate them (mass, lifetime, binding) are absent. This is
  a limit of the model, not a physical exclusion of a cheaper substitute. What does single out the
  muon comes from outside the model: it is the known negative particle without quark number that is
  heavy enough to shrink the molecule and lives long enough to cycle (the tau decays in 0.29 ps;
  negative hadrons are absorbed by nuclei).
- **The cycling-rate levers (density, temperature, resonance) are real but cannot be sufficient.**
  On the conditional estimate of §3.1 they act on the roughly 25% of the loss that is lifetime.
- **What remains is sticking, and the closure layer says where it lives.** A stuck exit `(αμ)⁺ + n`
  and a free exit `α + n + μ` have the same boundary, so the ledger does not distinguish them
  (`Chemical_Fusion.md` §23). Whether the muon is kept is not a question of which history closes
  but of what happens after: the exit piece of the muon's cycle is carried away with the 3.5 MeV
  alpha, and reactivation is the stripping of that piece before the ion stops. In QLF terms the
  lever is to give the exit piece another strand to close with before `(αμ)⁺` thermalises. The
  established form is collisional stripping in the fuel (its density dependence is still disputed
  between experiments); the other is the proposed field-driven stripping noted in the Petitjean
  review and in Kelly et al. Neither has
  reached the `R ≈ 0.9` that §3.3 requires.
- **The cost side is an accelerator and target problem.** The twist model has no energy scale, so
  it says nothing about pion yield per GeV; the best simulated figure is `4.70 GeV` per `π⁻`.

**The working route, stated plainly.** Break-even needs (a) reactivation pushed from about 0.3–0.45 to
about 0.9 or more, which is the only path past the `X = 200` ceiling; and (b) muon cost and
conversion efficiencies near the optimistic rows of §3.3. QLF's part of that map is limited: the
closure layer does not identify any replacement for the muon (it cannot tell candidates apart), and
it places sticking outside the ledger, in what happens to the exit piece after closure. It does not supply a stripping mechanism or a number.

## 5. Principle and exception

- *Principle (closure algebra, proved in this representation):* the catalytic role is a cut of a
  two-axis loop, and the shared segment `^<` makes the three generations non-identifiable in the
  model.
- *Supported statement (empirical, conditional arithmetic on measured inputs):* the loss of muons in
  D–T catalysis is dominated by sticking (about 75% at the record yield, combining experiments run
  under different conditions), and the sticking ceiling `X = 200` is below scientific break-even.
- *Known exception:* the electron meets the closure role and does not catalyse; the missing variable
  is mass.
- *Status:* no rate or net-energy claim is derived. The quantities in §3 are arithmetic on measured
  inputs. The next substrate step that would bear on the lever is a model of the exit piece's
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
only the lifetime share of the losses (about 25% on the conditional estimate of §3). It cannot lift the `X = 200` sticking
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

## 7. Cheaper muons: the floor, the break-even cost, and how far each route lands

The aim behind synthesizing muons is a net gain: the energy put into a muon is conserved, so the
question is how much of it, and of the fusion it catalyses, can be put to use. Arithmetic in
[`muon_production.py`](muon_production.py), output [`data/muon_production.json`](data/muon_production.json).

**Where a muon's energy goes (exact kinematics, PDG masses).** A stopped `π⁻` decays to `μ⁻ ν̄_μ`:
the antineutrino takes `29.8 MeV`, the muon `4.1 MeV` of kinetic energy. A muon that ends its life
by decay gives its electron on average `7/20` of its rest energy, `37.0 MeV`, and its two neutrinos
`68.7 MeV`. So per muon made from a pion, **`98.5 MeV` leaves in neutrinos and cannot be recovered**,
and at most **`41.1 MeV` of decay energy can be put to use**. Energy is conserved, but the neutrino
share is unrecoverable on any route that uses the weak decay. Next to the `2.64 GeV` of D–T fusion a
muon catalyses at the record yield, using the decay energy adds about 1.5%.

**Break-even cost per muon at the measured sticking** (energy invested per muon equal to energy
returned, `X · E_f + 41 MeV`):

| Yield | `E_f` | Scientific (GeV) | Beam energy per muon at `η_acc = η_th = 0.4` (GeV) | at `η_acc = 0.18`, `η_th = 0.4` (GeV) |
|---|---|---|---|---|
| record, `X = 150` | 17.6 MeV | 2.68 | 0.43 | 0.19 |
| record, `X = 150` | 22.4 MeV (⁶Li blanket) | 3.40 | 0.54 | 0.24 |
| sticking cap, `X = 200` | 17.6 MeV | 3.56 | 0.57 | 0.26 |
| sticking cap, `X = 200` | 22.4 MeV | 4.52 | 0.72 | 0.33 |

**How far each route lands** (energy per `μ⁻` or per `π⁻` as stated; ratio to the `2.68 GeV` scientific break-even):

| Route | GeV per μ⁻ | Ratio | Kind of input |
|---|---|---|---|
| Deuteron beam, 3.61 GeV on tungsten, 0.77 `π⁻` per deuteron | 4.70 per `π⁻` produced (higher per `μ⁻` delivered) | 1.75 | simulation (G4Beamline), [Kelly et al. 2021](https://doi.org/10.1088/2515-7655/abfb4b); delivery fraction not simulated |
| Literature estimate for beam-driven pions | 5–6 | 1.9–2.2 | estimate cited by Kelly et al. from Jändel (1989) |
| Stated theoretical limit for beam-driven pions | < 2 | < 0.75 | estimate, [Froelich, *Europhysics News* (c. 1989)](https://www.europhysicsnews.org/articles/epn/pdf/1989/05/epn19892005p61.pdf) |
| Electron beam → bremsstrahlung → `μ⁺μ⁻` pairs (10 GeV, ≈4000 pairs per 100 pC) | ≈ 1.5 × 10⁶ | ≈ 6 × 10⁵ | simulation, [Rao et al.](https://arxiv.org/abs/1804.03886); pair production is suppressed by `(mₑ/m_μ)² ≈ 2.3 × 10⁻⁵` relative to `e⁺e⁻` ([Terzani et al. 2025](https://arxiv.org/abs/2411.02321)), and the muons come out at GeV energies and must still be stopped |
| Photoproduction of pions (`γ N → π N`, threshold ≈ 150 MeV) | not computed | — | photonuclear cross sections are smaller than hadronic ones by roughly `α`; no checked yield per GeV |
| Rest-energy floor, pion route | 0.140 | 0.05 | kinematics |
| Rest-energy floor, pair route | 0.211 | 0.08 | kinematics |

Reading the two tables together:

- **Scientific break-even needs about a factor 1.75 cheaper muons than the best simulation**, or a
  route near Froelich's stated limit. That is within the range of accelerator and target design.
- **Electrical break-even at the measured sticking needs a muon for 0.2–0.7 GeV of beam energy.** That
  is 1.4–5 times the pion rest energy, and roughly 7–25 times cheaper than the best simulated beam
  route. Free nucleon–nucleon collisions need at least `289.5 MeV` of beam kinetic energy to make a
  pion at all, so this target sits close to the kinematic edge. No route in the table reaches it.
- **Pair production and photoproduction are not cheaper routes.** Both are electromagnetic, so their
  yield per GeV is suppressed by powers of `α`; the pair route is about six orders of magnitude off.
- **The breeder changes the target, not the muon.** Froelich (c. 1989) states that a fusion–fission
  hybrid needs only about 100 fusions per muon and runs at a net gain even at 5 GeV per muon,
  because each 14 MeV neutron drives fission or fissile breeding in a blanket. The measured record of
  150 is above that threshold. This is the one route in the literature that crosses break-even at
  today's muon cost and sticking. It does so by adding fission, which brings the fission fuel cycle
  with it. The figure is the source's estimate; it is not recomputed here.

**Does a closure argument favour a cheaper route?** Two do, both narrowing rather than opening:

1. **A `μ⁻` must be created together with something that closes its lepton action.** The cheapest
   closing partner is the massless antineutrino of the weak decay (pion route, floor `139.6 MeV`);
   the alternative is a `μ⁺` (pair route, floor `211.3 MeV`). The pair route spends half its rest
   energy on a `μ⁺`, and a positive muon can never be the catalytic partner of positive nuclei
   (`no_dd_antimuon_closure`, [`lean/QLF_ChemicalRepresentation.lean`](lean/QLF_ChemicalRepresentation.lean)).
   So the closure layer prefers the weak (pion) route, as the data do.
2. **A nucleus cannot make a muon by itself.** A weak conversion inside a nucleus releases at most
   tens of MeV, far below `m_μ`, so a hadron (the pion) has to carry the muon's rest energy. The
   closure ledger agrees with this; it is a conservation statement, not a new route.

Neither argument lowers the cost below the pion route. The closure layer contains no mechanism that
avoids the neutrino loss or the pion's production cost, so cheaper muons are an accelerator and
target problem (pion yield per GeV, `π⁻` collection, in-flight decay and capture). The in-flight
versus stopped decay fraction and the collection efficiency are not given by the simulation cited;
Kelly et al. assume 50% delivery, labelled arbitrary.

**Net assessment.** At the measured sticking, catalysis on its own needs muons about 1.75 times
cheaper for scientific break-even and 7–25 times cheaper for electrical break-even. The decay energy
recovers at most 41 MeV per muon. The routes that close the gap are better stripping (§4), which
raises the yield, a near-threshold pion source, or a fission blanket.
