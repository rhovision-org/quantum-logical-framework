# A substrate measure for local quantum statistics (issue #318)

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal
> and opposite quantum logical action with zero free energy, the principle of QLF.

Tracking issue: [#318](https://github.com/rhovision-org/quantum-logical-framework/issues/318).
Follows [Locality.md](Locality.md) (issue #315). Lean: [`QLF_SubstrateMeasure`](lean/QLF_SubstrateMeasure.lean).

## 0. Pre-registration

This section was committed **before** the Lean module or any computation existed. The predictions
below were derived by hand from the definitions. Nothing in this section is edited after the
results are in; results go in §1 onward.

### 0.1 The candidate measure `M1`: the pair-relative signed joint census

Everything is defined on twist lists. No matrix, Hilbert-space vector or Born weight appears in
the definition.

* **A way** is one twist. **A setting** is a finite multiset of ways (a list of twists, read as the
  ways a body's local continuation can take, each with its multiplicity). Settings here are
  **spatial**: no `+` or `−` ways.
* **Outcome as record.** Outcome `+` leaves the setting's ways in the body's record; outcome `−`
  leaves their conjugates (`t ↦ t†`). The outcome is which member of each conjugate pair the
  record holds.
* **Joint sign of two ways.** `pairSign t u = +1` if `t = u`, `−1` if `u = t†`, `0` otherwise. This
  is the scalar that the two-twist word `[t, u]` folds to when it folds to a scalar, and `0` when
  it does not (different axes). The `−1` entries are exactly the two-twist ZFA closures.
* **Joint census of two records.** `census r s = Σ_{t ∈ r} Σ_{u ∈ s} pairSign t u`, over all pairs
  of ways, closing or not, each weighted by its signed joint-closure value. Self-census
  `N(r) = census r r`.
* **Pair relativity.** A shared pair's halves are a word and its conjugate (`pair_shared_closure`;
  the pair state is the one fixed by every shared pair, `closed_iff_singlet`,
  `splitPair_singlet_sign`). So Bob's record is read against Alice's through conjugation:
  `Ê(r, s) = census r (s†) / √(N(r) N(s))`.
* **The measure.**
  `μ(α, β | A, B) = (1 + Ê(rec_α A, rec_β B)) / 4`,
  with `rec_+ A = A`, `rec_− A = A†`.

The only operations that are not integer counting are the square root of the self-census
(normalization) and the uniform `1/4` baseline.

### 0.2 The counterexample family `F` (P6-style)

1. The P6 instance itself: Alice's setting `{/}`, Bob's setting restricted to `{/, \}` (z) or
   `{<, >}` (x).
2. Every pair of settings drawn as single twists from the alphabet, all `8⁴` CHSH configurations.
3. Every pair of finite spatial settings (arbitrary multisets), and every restriction of Bob's
   admissible ways to a sub-multiset.
4. The two-way settings `{/, >}` and `{/, <}` for Bob against `{/}` and `{>}` for Alice (the CHSH
   configuration).

### 0.3 Predictions (derived by hand before any code)

* **R1 (no-signalling).** For every pair in `F`, `Σ_β μ(α, β | A, B) = 1/2`, independent of `B`.
  Expected to **pass**, and to pass *structurally*: the measure has the moment form
  `(1 + αβ E)/4`, which cannot shift a marginal. The content is not the pass but that the P6
  mechanism (post-selection on a joint closure) is absent: every pair of ways counts, with its
  sign, instead of only the closing pairs.
* **R2 (alphabet settings are classical).** With every setting a single twist, `|CHSH| ≤ 2` for all
  `8⁴` configurations. Expected to **pass as a no-go**: on single-twist settings the measure fires
  kill condition 2. Tsirelson's bound needs settings that are not in the alphabet.
* **R3 (two-way settings reach Tsirelson).** With `A₀ = {/}`, `A₁ = {>}`, `B₀ = {/, >}`,
  `B₁ = {/, <}`, `CHSH = −2√2` exactly. Expected to **pass**. The `√2` comes only from the
  self-census `N({/, >}) = 2`.
* **R4 (bridge).** For every spatial setting, `census r s` equals the Euclidean inner product of the
  two records' signed action vectors (the count-balance vector on `ℤ⁴`), and
  `μ(α, β | A, B)` equals the operator layer's `probT` on the singlet for the observables
  `X_A = Σ_{t∈A} t.toMatrix / √N(A)` (normalized by the singlet norm `2`). Expected to **pass**.
* **R5 (depth aggregation).** `μ` depends on a setting only through its action vector, so
  multiplying every multiplicity by `k > 0` (a deeper census with the same proportions) leaves `μ`
  unchanged. Aggregation over depths is then cutoff independent exactly when the per-depth action
  vectors are parallel. Expected to **pass** as a theorem; it does not say which depth weights the
  substrate selects.

### 0.4 Kill conditions (from the issue)

* **K1 signalling:** any member of `F` with a marginal that depends on the remote setting.
* **K2 classical:** `|CHSH| ≤ 2` on the pair construction for every admissible setting.
* **K3 circular:** the measure defined as the Born weight in disguise. Audit: the definition must
  not mention a matrix, a state vector, a trace or a projector. The bridge to `probT` must be a
  separate theorem, not a definitional unfolding.

`M1` survives only if R1, R3 and R4 hold, and K3 is answered by the audit. R2 is predicted to be a
partial firing of K2 (single-twist settings), which would be reported as a no-go, not hidden.

## 1. Results

All five predictions held. Every result below is a theorem in
[`QLF_SubstrateMeasure`](lean/QLF_SubstrateMeasure.lean), with no axioms; the footprints are in
[`QLF_AxiomAudit`](lean/QLF_AxiomAudit.lean) and
[`axiom_footprints.expected.json`](lean/axiom_footprints.expected.json).

| Prediction | Verdict | Theorem |
|---|---|---|
| R1 no-signalling on `F` | **Pass** (structural) | `no_signalling_substrate`, `marginal_setting_independent`, `p6_repaired` |
| R2 single-twist settings classical | **Pass, a no-go** | `alphabet_chsh_int`, `alphabet_chsh_le_two` |
| R3 two-way settings reach `2√2` | **Pass** | `two_way_chsh`, `two_way_exceeds_classical` |
| R4 bridge to `probT` | **Pass** | `census_eq_dot`, `pairSign_trace`, `census_trace`, `corr_bridge`, `probT_bridge`, `probT_eq_mu` |
| R5 proportional deepening | **Pass** | `corr_of_act`, `act_replicate`, `corr_scale`, `mu_scale` |

The weights are genuine probabilities: `mu_nonneg` (by Cauchy–Schwarz on the census,
`census_sq_le`) and `mu_sum`.

### 1.1 What the census is

`census_eq_dot`: the joint census of two records is the Euclidean inner product of their signed
action vectors on `ℤ⁴`, the same vector whose vanishing is count balance. So the self-census of a
setting is the squared length of its net action, and it is zero exactly when the setting's ways
are already count-balanced among themselves (`selfCensus_eq_zero_iff`). Such a setting is no
setting: it closes on its own and carries no direction.

### 1.2 Why the P6 counterexample does not apply

`census_postselection_signals` counts only the joint closures, unsigned, and conditions on them.
That is post-selection on a joint fact, and it shifts Alice's marginal. `M1` counts every pair of
ways, closing or not, with its signed closure value, on top of a uniform baseline. On the P6
configuration itself (`p6_repaired`) the four weights are `(0, 1/2, 1/2, 0)` under Bob's `z` and
`1/4` each under his `x`, and Alice's marginal is `1/2` under both.

The no-signalling theorem is structural. Any table of the form `(1 + αβE)/4` has uniform marginals
whatever `E` is, so kill condition K1 could not fire on `M1` once the moment form was chosen. The
content of R1 is the absence of the P6 mechanism, not the identity.

### 1.3 The alphabet alone is classical

With every setting a single twist, the correlations take values in `{−1, 0, 1}`, and all `8⁴`
CHSH configurations satisfy `|CHSH| ≤ 2` (`alphabet_chsh_le_two`, decided case by case). This is a
partial firing of K2, and it is the measure-level form of a known fact: Pauli measurements on a
stabilizer state are classically simulable (Gottesman 1998). Tsirelson's bound needs a setting
whose ways span two axes. `two_way_chsh` gives `CHSH = −2√2` with Bob's settings `{/, >}` and
`{/, <}`; the only irrational number is `√2`, the square root of their self-census `2`.

### 1.4 The bridge

The atom is `pairSign_trace`: twice the signed joint-closure value of two ways is the trace of
their two-twist fold. `census_trace` extends it bilinearly to setting matrices (sums of the ways'
Pauli matrices). For spatial settings, `corr_bridge` shows `corr` is the singlet's normalized
operator correlation `singletCorr` of the normalized setting matrices, and `probT_bridge` shows the
operator layer's singlet probability is `2 · mu`, the `2` being the singlet's squared norm
(`singlet_norm`). `settingDichotomic` shows the bridge is not vacuous: every spatial setting with
nonzero self-census is a dichotomic observable (`settingMatrix_sq`, `settingMatrix_herm`), so
`probT_eq_mu` holds unconditionally on those settings.

### 1.5 Kill condition K3: is it the Born weight in disguise?

The definition passes the audit: §1 of the module mentions only twist lists, integer sums, one
square root and one rational constant. No matrix, trace, state vector or projector appears, and
the bridge is a separate theorem that needs the trace computation of `pairSign_trace` and the
Cauchy–Schwarz bound.

The audit does not make the measure assumption-free. Three inputs carry the quantum structure, and
they are named here rather than hidden:

1. **The square-root normalization.** `corr` divides the joint census by `√(N(A) N(B))`. This is
   the only step that is not counting. It is what turns a two-way setting into the `45°`
   observable; a different normalization would not give `2√2`.
2. **The moment form.** `μ = (1 + αβ E)/4` is the unique distribution on `{±1}²` with uniform
   marginals and correlation `E`; choosing uniform marginals is the input.
3. **Pair relativity.** Bob's record enters through its conjugate, because a shared pair's halves
   are a word and its conjugate (`pair_shared_closure`), and the state every shared pair fixes is
   the singlet (`closed_iff_singlet`; `splitPair_singlet_sign` in
   [`QLF_SharedPairSign`](lean/QLF_SharedPairSign.lean)). That pairs are born this way is the
   shared-pair birth posit (PR #219), now used rather than derived.

Measurement independence is a fourth input, as in the operator layer: settings are free variables.

### 1.6 Depth aggregation

`corr` depends on a setting only through its action vector (`corr_of_act`), and multiplying every
multiplicity by `k > 0` changes nothing (`corr_scale`, `mu_scale`). Together they give a
**sufficient** condition for an aggregation over depths to be cutoff independent: the cumulative
action vectors at every cutoff are positive integer multiples of one fixed nonzero vector (they
stay on one positive ray). The condition is not necessary. Against a fixed Bob setting `z`, Alice's
cumulative vectors `x` and `x + y` are not parallel, yet both have correlation `0` with `z`, so all
four probabilities are unchanged. Nor is unsigned parallelism enough, because a cumulative vector
that reverses sign flips the correlation and one that cancels to zero sets it to `0`. A necessary
condition would have to quantify over a separating family of counterpart settings, and none is
proved here. So the "exactly when" clause of prediction R5 in §0.3 was stronger than what the
theorems give; the theorems are the sufficient condition above.

This is a theorem about aggregation, not a choice of depth weights: why the substrate gives a
setting's ways the multiplicities it does, and whether the first-closure census keeps the
cumulative vectors on one ray, is not derived. If the contextual census's depth aggregation is
modelled as cumulative settings of this kind, its cutoff drift
([`Open_Problems.md`](Open_Problems.md), contextual-census section) is consistent with the
cumulative vectors leaving one ray. That reading is conditional on the model and is not a result.

## 2. Status and what is open

`μ_QLF` remains **B-OPEN**. `M1` meets the issue's four targets on **free pairs with spatial
settings**: no-signalling (target 1), the singlet correlations and `2√2` (target 2), marginals
computable from one body's record (target 3, trivially: they are `1/2`), and a theorem equating it
with `probT` (target 4). The joint correlation is still not available to either body alone
(`zfa_not_from_one_body`); it needs both records.

Open:

* **Derive the inputs.** The square-root normalization, the uniform moment form and the pair
  birth. A derivation of the normalization from closure counting would be the strongest next
  result; the MRE quantum (`binary_kl_delta_uniform` in
  [`QLF_FreeEnergy`](lean/QLF_FreeEnergy.lean)) maximizes per-event information at the uniform
  marginal, which is a candidate reason for input 2, not a proof of it.
* **Multi-twist ways.** Ways here are single twists. A way that is a longer word folds to a phase
  times an axis matrix, and its contribution needs the phase rule
  ([`QLF_PhaseRule`](lean/QLF_PhaseRule.lean)).
* **Interacting histories.** After birth the pair is free. With local evolution the operator layer
  is covered by `perspective_locality`; the census side is not.
* **Gauge ways, more than two bodies, the first-closure weights of §1.6.**

## 3. Overclaims to avoid

* "The closure census derives the Born rule." `M1` reproduces it on free pairs with three named
  inputs, one of which (the square-root normalization) is the Born structure's own shape.
* "No-signalling is derived from closure counting." It is structural in the moment form.
* "The twist alphabet violates Bell's inequality." Single-twist settings are classical
  (`alphabet_chsh_le_two`); the violation needs settings that superpose ways on two axes.
