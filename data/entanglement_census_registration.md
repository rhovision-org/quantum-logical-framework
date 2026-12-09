# Registration: non-product joint closures of a nucleon word and a mediator (2026-12-09)

Part of the [Quantum Logical Framework (QLF)](../README.md). Issue
[#396](https://github.com/rhovision-org/quantum-logical-framework/issues/396). Written and committed
before any code.

## Background, checked

[`lean/QLF_QuantumComputer.lean`](../lean/QLF_QuantumComputer.lean) proves that two gauge-free closed
pairs `> <` and `^ v`, carried or not (presence bits `a`, `b`), interleave into a closure
(`interleaved_closes`) whose fold is the separated fold times `(−1)^{ab}` (`joint_closure_is_cz`),
and that this diagonal is entangling (`cz_entangling`). The phase comes from anticommutation: two
twists on different spatial axes anticommute, so reordering them costs a sign. The theorem is on
classical presence configurations; a linear action on superpositions is not proved there.
[`lean/QLF_PerspectiveAction.lean`](../lean/QLF_PerspectiveAction.lean) `particle_words_open`: the
nucleon words are open.

## Population

Nucleon words `u ∈ {P, N}` (`P = >^/+`, `N = >^+/+`, `protonW`, `neutronW`). Mediators: every twist
word `m` with `|u| + |m| ≤ 8` such that `u ++ m` is count-balanced (a joint closure). Joint
histories: every interleaving `h ∈ shuffles u m` (each word's order kept).

For each `h`, the **interleaving phase** `ε(h)` is defined by `fold h = ε(h) · fold u · fold m`.
Since every fold is a signed Pauli monomial and reordering only costs signs, `ε(h) = ±1`.

## Questions and nulls

- **Q1.** Is there a closing pair `(u, m)` whose interleavings are non-product, meaning some
  `h` has `ε(h) = −1`? **Null: none.** Prediction, stated so it can fail: the null fails for every
  closing pair, because a closing `m` must carry the opposite twists on `u`'s three spatial axes,
  and those anticommute with `u`'s twists on the other axes. If so, the CZ-like phase is generic for
  nucleon closures, not rare.
- **Q2.** Does any closing pair exist for `N` within the bound? **Null: none**, because
  `|act N|₁ = 5` forces `|m| ≥ 5` and so `|h| ≥ 10`.
- **Q3.** For each closing pair, is the interleaving sum `Σ_h ε(h)` (the CH4 dressed amplitude,
  in units of `fold u · fold m`) zero? Recorded, no null: it says whether interleaving the nucleon
  with its closing mediator cancels or builds.
- **Q4.** What quark number `N(m)` do the closing mediators carry? **Null: never zero**, by
  `no_lepton_closes_proton`.

## Relation to `Chemical_Fusion.md` §22

§22 found that strands with `N = 0` lift the `D + T` entrance zero catalytically, without closing a
nucleon. This census asks a different question: whether the closure of a nucleon with a mediator
carries a non-product phase. Q4 says its mediators always carry quark number, so an entangling
closure of a nucleon is with antiquark content, not with chemistry.

## Method and scope

[`entanglement_census.py`](../entanglement_census.py) enumerates all mediator words, the shuffles and
their folds with the exact Pauli arithmetic of [`cross_length_census.py`](../cross_length_census.py).
Results go to [`entanglement_census.json`](entanglement_census.json). A non-product phase on
classical configurations is not a gate on superpositions (the open step named above), and nothing
here touches #376 FE5.
