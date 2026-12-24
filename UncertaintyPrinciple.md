# Uncertainty Principle in the Quantum Logical Framework (QLF)

**Repository:** [quantum-logical-framework](https://github.com/rhovision-org/quantum-logical-framework)  
**Document:** UncertaintyPrinciple.md  
**Document version:** 0.3 — §3b: the bound is one-sided; what a second, future boundary does  
**Author:** Grok / Claude (synthesized from QLF core axioms and jimscarver)  

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and opposite quantum logical action with zero free energy, the principle of QLF.

---

## Abstract

In the Quantum Logical Framework (QLF), the Heisenberg uncertainty principle  
( Delta x Delta p >= hbar / 2 )  
(and its energy-time, angular-momentum-angle, etc. analogues) emerges directly from the discrete logical structure of Zero Free Action (ZFA = 0) histories in the 8-twist algebra.

No extra postulates are required.

All physical observables are ultimately integer counts of directional twists (or net re-entries) in irreducible history strings. When a classical continuum variable is mapped onto these integer counts (the only admissible observables under ZFA closure), an inherent discretization error appears. The error in any such mapped observable is at most ( hbar / 2 ), and that maximum is attained; its root mean square over a uniform bin is ( hbar / √12 ).

This error is not noise or measurement imperfection - it is the irreducible topological price of embedding a continuum into a discrete, ZFA-balanced logical lattice. The product bound ( Delta x Delta p >= hbar / 2 ) comes from the Fourier conjugacy of the count and the phase (§3, §3a), not from the bin width alone.

**Scope.** The product bound, and its entropic form (§3a), limit what **one** boundary, a preparation or a single closure, says about the outcomes of two conjugate measurements. When a later closure is known as well, the outcome of a measurement made in between can be inferred more sharply than the bound allows for prediction. That is §3b, proved in Lean and seen in the laboratory.

## 1. hbar as the Fundamental Action Quantum in QLF

In QLF every admissible history is a string of 8-twist symbols (^ v < > / \ + -). Each twist or directional re-entry carries one indivisible unit of action. In natural units we set this unit to 1; the physical constant ( hbar ) is restored via [constants_mapper.py](constants_mapper.py) exactly as ( c ) and other constants are restored in [E_mc2_derivation.md](E_mc2_derivation.md).

- Angular momentum, action integrals, phase increments, and spin projections are all integer (or half-integer via the half-spin ZFA embedding) multiples of ( hbar ).
- The half-spin embedding guarantees the smallest non-trivial unit is ( hbar / 2 ) for fermionic degrees of freedom, but the binning logic is identical for bosonic integer counts.

Thus every observable ( O ) that is a count ( n in Z ) satisfies  
( O = n hbar )   ( n in Z ).

## 2. Continuum-to-Discrete Mapping and the hbar/2 Maximum Error

Classical physics treats ( x ), ( p ), ( E ), ( t ), etc. as real-valued continua. In QLF these emerge only in the thermodynamic (large-history) limit. To obtain a definite measurement outcome:

1. The observer’s history string synchronizes with the system’s string via directional re-entry.
2. The synchronization fixes the relevant count ( n ) to a single integer.
3. The underlying classical-like parameter (phase-space coordinate, path integral phase, etc.) can lie anywhere in the open interval ( (n - 1/2) hbar , (n + 1/2) hbar ).

The mapping error ( delta O ) for any single realization is therefore bounded by  
( |delta O| <= hbar / 2 ).

The bound is attained at a half-integer, so ( hbar / 2 ) is exactly the largest error (`uncertainty_quantum_eq_half`, [`lean/QLF_Uncertainty.lean`](lean/QLF_Uncertainty.lean)).

For a parameter uniformly distributed over the bin, the root-mean-square error is smaller:  
( sqrt(<delta O^2>) = hbar / √12 ≈ 0.289 hbar )  
(`binning_mean_square`, same module: the mean square is 1/12 in natural units).

These are statements about one observable rounded to its count. They do not bound its spread from below, since a definite count has no spread at all. The lower bound is on the product of two conjugate spreads, and it comes from §3.

## 3. Conjugate Pairs and the Product Bound

Position ( x ) and momentum ( p ) (or ( E ) and ( t ), ( phi ) and ( L_z ), etc.) are Fourier-conjugate in the history-string expansion:

- Expanding a seed history in RhoQuCalc spawns orthogonal branches whose phase accumulates as ( p Delta x / hbar ) (or equivalent).
- The integer count in one variable corresponds to a precise number of net twists in its direction.
- The conjugate variable appears as the continuous phase parameter across the superposed branches.

Because the two variables are related by the non-commutative 8-twist algebra (proven Hermitian-conjugate in Hermitian_Conjugacy_Proof.md), a precise integer count in one leaves the phase of the other undetermined within one full bin. The spreads therefore satisfy  
( Delta x * Delta p >= hbar / 2 ).

This is not an operator commutator postulate imposed from outside; it is the direct geometric consequence of binning one axis of the logical phase space while the orthogonal axis remains continuous until synchronization.

The minimal equality case occurs for Gaussian-like history ensembles (minimum-uncertainty wave packets), exactly as in standard QM.

**Both pairs in one experiment.** The double slit in space and the double slit in time show the position–momentum and time–energy pairs as one theorem: the slit separation fixes the fringe spacing in the conjugate variable exactly, `q·|Δx| ≥ 2π` and `p·|Δt| ≥ 2π` for every fringe spacing, with equality at the least one (`ΔE·Δt = h`, `Δp·Δx = h` for the spacing), and which-slit records cut the fringe in proportion to their overlap ([`Double_Slit.md`](Double_Slit.md) §6–§7, [`lean/QLF_TimeDoubleSlit.lean`](lean/QLF_TimeDoubleSlit.lean)). These are Fourier reciprocities of the spacing, not the variance bound above.

## 3a. Uncertainty IS the count↔phase (Shannon↔Fourier) conjugacy — and its entropic form

§3 says it almost in passing, but it is the whole point: the two conjugate observables are the **count** (the integer number of net twists — Shannon's domain) and the **phase** (the continuous order parameter across the superposed branches — Fourier's domain). They are Fourier-dual faces of one ZFA closure, related by the non-commutative 8-twist algebra. The uncertainty principle is the statement that a closure cannot be sharp in **both** faces at once.

**The conjugacy is now machine-checked.** A precondition for two quantities to be genuinely complementary is that one is *not* a function of the other — otherwise fixing one would fix both and there would be no trade-off. QLF proves exactly this for count and phase: **`count_does_not_determine_phase`** ([`lean/QLF_PhaseInformation.lean`](lean/QLF_PhaseInformation.lean)) exhibits two histories with the **identical twist count** (identical Shannon content) that fold to **opposite** phases (`+I` vs `−I`). The phase is independent of the count; that independence is precisely what makes them an uncertainty pair, not redundant labels. See [`Shannon_And_Phase.md`](Shannon_And_Phase.md).

**Does Fourier uncertainty apply to Shannon? Yes — as the *entropic* uncertainty relation.** A *single* Shannon entropy is just a number and carries no uncertainty; uncertainty is irreducibly a relation *between* the two conjugate distributions. The sharp information-theoretic form of the Fourier uncertainty principle is the **entropic uncertainty relation** (Hirschman 1957; Beckner 1975; Białynicki-Birula & Mycielski 1975): for a wavefunction and its Fourier transform,

$$H(\text{count}) + H(\text{phase}) \;\ge\; \log(e\pi)\quad(\text{in natural units}),$$

a lower bound on the **sum of the two Shannon entropies** of the conjugate faces. This is *stronger* than Heisenberg — it **implies** `Δx·Δp ≥ ħ/2` (via the maximum-entropy bound on a distribution of given variance), but not conversely. So the right statement is not "uncertainty without Fourier"; it is that **uncertainty *is* the Fourier conjugacy between QLF's count and phase faces, and its exact Shannon expression is the entropic uncertainty relation.** The `ħ/2` of the product bound (§3) is the variance-form shadow of this entropy-form bound; the half-spin `1/2` is, as in §4 below, the smallest ZFA-balanced unit of the count axis.

**Reading.** Sharpen the count (a definite number of twists — equivalently a definite frequency `f`, momentum, or energy) and the phase (the order, equivalently position or time) must spread; sharpen the phase and the count must spread. The double-slit experiment is the cleanest demonstration — which-path knowledge is count-definiteness, and it destroys the phase-coherent fringe ([`Double_Slit.md`](Double_Slit.md)).

## 3b. The bound is one-sided: past closure, future closure

**In one line.** `Δx·Δp ≥ ħ/2` limits *prediction* from one boundary. It does not limit *retrodiction* between two.

Put a preparation before a time `t` and a second closure after it. Suppose a measurement of either `x` or `p` was made at `t`. Its outcome is weighted by both boundaries: `Tr(E P ρ P)`, with `ρ` from the past, `E` from the future and `P` the outcome. This is the rule of Aharonov, Bergmann and Lebowitz (1964), extended to continuous monitoring as the past quantum state (Gammelmark, Julsgaard and Mølmer 2013). It is standard quantum mechanics, Born's rule applied twice, and is taken here as input.

**Proved** ([`lean/QLF_TwoSidedUncertainty.lean`](lean/QLF_TwoSidedUncertainty.lean), no QLF axioms):

| Setting | One boundary | Two boundaries |
|---|---|---|
| Spin-½, `σz` and `σx` | `Var σz + Var σx ≥ 1` in every state (`one_sided_spin_bound`) | both variances `0`, between a `z` closure and an `x` closure (`two_sided_spin_sharp`) |
| Count and phase on `N` steps | a definite count has a perfectly flat phase (`count_sharp_phase_flat`) | only one count and only one phase possible, between a count closure and a phase closure (`two_sided_count_phase_sharp`) |
| Gaussian quadratures, variances `a, b` before and `c, d` after, `ħ = 1` | `ab ≥ 1/4` | variances `ac/(a+c)` and `bd/(b+d)` (`gaussian_fusion`), whose product is strictly below both `ab` and `cd` (`two_sided_product_lt`) |

For the Gaussian case the theorems also say how far below:

- **Always sharper, not always below the bound.** If either boundary has the minimum product, `ab = 1/4` or `cd = 1/4`, the two-sided product is strictly below `1/4` (`two_sided_below_bound`). That is a minimum-uncertainty Gaussian squeezed along `x` or `p`; a pure Gaussian with correlated quadratures has a larger product, so purity alone is not enough. Two noisy boundaries can leave it above (`two_sided_can_exceed_bound`). With equal quadratures it falls below exactly when the total precision `1/a + 1/c` exceeds `2` (`symmetric_below_iff`).
- **A factor of two with equal quadratures, no floor without.** Treating `x` and `p` alike, one boundary leaves each variance at `1/2` or more, the standard quantum limit, and two leave it at `1/4` or more, reached when both are at `1/2` (`symmetric_floor`). That is 3 dB below the standard quantum limit, not a cap on the improvement over a noisy boundary. A past squeezed in one quadrature and a future squeezed in the other, both of minimum product, bring the product below any positive number (`no_two_sided_floor`).
- **The reduction is the future's information.** The product shrinks by exactly `exp(−2(Iₓ + Iₚ))`, where `I = ½ log(1 + a/c)` is the mutual information the future record carries about that quadrature (`two_sided_information_gain`).

**What this does not say.** No state has both variances below the bound: the two numbers answer two alternative questions about time `t`, "what would `x` have given?" and "what would `p` have given?". They are not a joint sharp measurement of both, and preparation uncertainty is not violated. Nor does the future act on the past. Summed over the outcomes `E` and `1 − E` of the later measurement, the unnormalized weights are the one-sided ones (`average_over_future`). When that later measurement is a complete, valid one (`0 ≤ E ≤ 1`) and the total weight is not zero, this says that ignoring its result returns Born's distribution for the earlier outcome, so nothing is signalled backward; the later closure *selects*. And the binning half-width of §2 is untouched, because it is a fact about rounding to integers and has no boundary in it.

**On the substrate: closure is a future boundary for the count.** Take the words of length `n` on one axis, with `n ≥ 2` and even, so that some of them close. With the end left open, the mean square net count after `k` steps is `k` (`free_walk`). Among the words that *close* it is

$$\frac{k\,(n-k)}{n-1},$$

strictly less for every `1 < k ≤ n` (`closure_bridge`, which states it multiplied out, and `closure_sharpens_count`). For `n = 4`, `k = 2`: six words close, and the value is `4/3` instead of `2` (`closure_bridge_four`). So requiring ZFA at the end already sharpens what is known in the middle. This is a statement about counts of ways, on the count face alone.

**In the laboratory.** Li, Duan, Jia, Mølmer and Xiao ([arXiv:2611.08104](https://arxiv.org/abs/2611.08104), November 2026, a preprint) continuously monitored both quadratures of a spin oscillator of `5.17 × 10¹⁰` rubidium atoms. Using the record before *and* after `t`, they form conditional estimates of `x` and of `p`, checked against weak measurements rather than sharp projective ones, with an uncertainty product `1.01 ± 0.15` dB below the Heisenberg value, sustained over 1.4 hours. From the earlier record alone, the two together are at best at the standard quantum limit. The theoretical limit they quote for their symmetric scheme is 3 dB, which is `symmetric_floor`. An earlier demonstration that the relation does not bind retrodiction is Bao et al. (2020), in the same kind of system. The agreement supports the two-boundary rule, which QLF shares with standard quantum mechanics; it does not test QLF against it.

**Reading, not proved.** QLF treats both boundaries alike, since a closure read backward is again a closure ([`Everything_Is_Relative.md`](Everything_Is_Relative.md) §4, [`Time_Reversed_Universe.md`](Time_Reversed_Universe.md)). It is natural to read `ρ` and `E` as one history seen from its two ends. The sixteen reversed readings proved there relabel closures. They are not conditioning on a future closure, and no theorem yet connects the two.

**Open.** A joint count–phase statement for the signed census: how requiring closure at the end limits the count and the phase together, with the amplitudes taken from the substrate rather than from the two-boundary rule.

## 4. What Else Can We Say? (Additional Consequences in QLF)

- Measurement is synchronization, not collapse — The ( hbar / 2 ) error is realized at the moment of topological closure. Before closure the full superposition explores all bins; after closure only one integer survives, leaving the conjugate spread intact for other observers.
- Half-spin origin of the factor 1/2 — The half-spin ZFA embedding splits each axis pair into (+-) eigenstates. The symmetric (+- hbar / 2) projection is the smallest ZFA-balanced unit; hence the factor 1/2 is native to the algebra, not an ad-hoc choice.
- No hidden variables, no non-locality issue — The error is purely logical-topological. Entanglement is shared history-string structure; the ( hbar / 2 ) bound on prediction is preserved locally for each observer.
- Emergent in the continuum limit — In macroscopic limits the relative error ( hbar / 2 ) becomes negligible, recovering classical determinism (consistent with [SpaceTime.md](SpaceTime.md) synthesis).
- Testable via simulation — Run [quantum_simulator.py](quantum_simulator.py) --example minimum-uncertainty or [path_integral.py](path_integral.py) on a Gaussian history packet; the product ( Delta x Delta p ) saturates ( hbar / 2 ) exactly.
- Formal verification path — **done (the `ħ/2` quantum):** the binning half-width is machine-checked in [`lean/QLF_Uncertainty.lean`](lean/QLF_Uncertainty.lean) — `binning_halfwidth_le` (`|x − round x| ≤ 1/2`) and `binning_halfwidth_tight` (`= 1/2` is attained), so the largest rounding error is *exactly* `ħ/2`. The conjugate-pair *product* rests on the non-commuting Fourier-dual axes (`QLF_Spin.su2_comm_xy`), and the sharp Shannon form is the entropic uncertainty relation (§3a).
- Philosophical payoff — Reading a continuum value as an integer count misses it by up to ( hbar / 2 ), and conjugate spreads trade off through the product bound; neither is a least error on a single observable. Reality is the distorted view of nothingness expressed in integer logical counts. Uncertainty is not a limitation of knowledge — it is the price of existence under Zero Free Action.

## 5. Verification Plan

1. Execute [qucalc_engine.py](qucalc_engine.py) on a minimal position-localized history string and measure the emergent ( Delta p ).
2. Cross-check with [path_integral.py](path_integral.py) phase-space cell counting: each cell has area ( hbar ); the minimal rectangular cell gives ( hbar ), while the optimal Gaussian gives exactly ( hbar / 2 ).
3. Restore physical units via [constants_mapper.py](constants_mapper.py) and confirm numerical agreement with standard QM.
4. ~~Add Lean4 lemma~~ **Done:** the `ħ/2` quantum is anchored in [`lean/QLF_Uncertainty.lean`](lean/QLF_Uncertainty.lean) (`uncertainty_quantum_eq_half`: the binning spread `|x − round x|` is `≤ 1/2` and attains `1/2`). The substrate side of `uncertainty_bound` is machine-checked; the product form's conjugate-pair factor is `QLF_Spin.su2_comm_xy`.
5. **Done:** the two-sided case (§3b) is proved in [`lean/QLF_TwoSidedUncertainty.lean`](lean/QLF_TwoSidedUncertainty.lean). Its signed-census count–phase form is open.

## Conclusion

The uncertainty principle is not imposed; it is the inevitable shadow cast by discrete logical counting onto the emergent continuum.

A continuum value read as an integer count is off by at most ( hbar / 2 ), and two conjugate values cannot both be predicted beyond the product bound. Uncertainty is the topological price of making nothingness speak in integers. The product bound is the price of prediction: what one closure can say about what comes next, not what two closures can say about what lay between them (§3b).

Welcome to the possibilist universe — where ( hbar / 2 ) is the price of existence under Zero Free Action.

---

*This document is part of the official QLF/QuCalc documentation suite.*

### References & Further Reading

- [Shannon_And_Phase.md](Shannon_And_Phase.md) — the count↔phase distinction; `count_does_not_determine_phase`
- [Double_Slit.md](Double_Slit.md) — which-path = count-definiteness destroys the phase-coherent fringe
- [Measurement_Problem.md](Measurement_Problem.md) — measurement as ZFA synchronization
- [HALF-SPIN-ZFA-EMBEDDING.md](HALF-SPIN-ZFA-EMBEDDING.md) — origin of the ( hbar / 2 ) unit
- [Hermitian_Conjugacy_Proof.md](Hermitian_Conjugacy_Proof.md) — non-commutativity of conjugate twists
- [Superposition.md](Superposition.md) — branching and phase accumulation
- [E_mc2_derivation.md](E_mc2_derivation.md) — same style of constructive emergence from ZFA

**External references for §3a (the entropic uncertainty relation):**
- I. I. Hirschman, *A note on entropy*, Amer. J. Math. **79** (1957) 152–156 — first entropic form (conjectured the bound).
- W. Beckner, *Inequalities in Fourier analysis*, Ann. Math. **102** (1975) 159–182 — proved the sharp constant.
- I. Białynicki-Birula & J. Mycielski, *Uncertainty relations for information entropy in wave mechanics*, Commun. Math. Phys. **44** (1975) 129–132 — the position/momentum entropic relation, which implies Heisenberg.

**External references for §3b (two boundaries):**
- Y. Aharonov, P. G. Bergmann & J. L. Lebowitz, *Time symmetry in the quantum process of measurement*, Phys. Rev. **134** (1964) B1410 — the two-boundary rule.
- S. Gammelmark, B. Julsgaard & K. Mølmer, *Past quantum states of a monitored system*, Phys. Rev. Lett. **111** (2013) 160401 — the same for continuous monitoring.
- H. Bao et al., *Retrodiction beyond the Heisenberg uncertainty relation*, Nat. Commun. **11** (2020) 5658 — earlier demonstration.
- P. Li, J. Duan, S. Jia, K. Mølmer & Y. Xiao, *Quantum trajectory of a spin oscillator, continuous retrodiction beyond the Heisenberg uncertainty relation*, [arXiv:2611.08104](https://arxiv.org/abs/2611.08104) (2026) — both quadratures at once, sustained.

Contributions, formal proofs in Lean4, simulation examples, and alternative derivations are warmly welcomed via pull request.
