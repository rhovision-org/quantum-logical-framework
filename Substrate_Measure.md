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
