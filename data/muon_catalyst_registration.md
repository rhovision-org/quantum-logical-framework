# Registration: the lepton catalyst census (2026-12-09)

Part of the [Quantum Logical Framework (QLF)](../README.md). Follows
[`Chemical_Fusion.md`](../Chemical_Fusion.md) §22, where a strand with no quark number that is odd on
exactly two spatial axes lifted the `D + T` entrance zero, and the electron did not. This file fixes
the next test before any code is written.

## The question

Muon-catalyzed fusion is the one physical case where a catalyst is known to work. §22 found that the
electron word `^<v>+` cannot lift the zero, because its spatial action is zero. A muon carries the
same charge, so if the muon is a closed loop it fails in the same way. Can the muon be built, from
words already in the repository, so that it does what §22 requires? And does that construction say
anything about why the muon works and the electron does not?

## Words, fixed in advance

- Nucleons and entrance boundary as in [`merger_census_registration.md`](merger_census_registration.md):
  `P = >^/+`, `N = >^+/+`, `b = act(P N) + act(P N N)`.
- The three lepton rungs of [`lean/QLF_LeptonStageB.lean`](../lean/QLF_LeptonStageB.lean):
  `e = ^<v>`, `μ = ^^<vv>`, `τ = ^^</>vv\`. Each is used neutral and charged (with one `+`
  appended, as in `electronCharged = ^<v>+`).
- The neutrino `^v` ([`lean/QLF_ElectronClosure.lean`](../lean/QLF_ElectronClosure.lean)), as a
  one-axis control.

## The catalytic cut (a representation choice, labelled)

A lepton bound in the entrance molecule is a closed loop that straddles the reaction: part of its
cycle `a` runs with the entrance and the rest `c` leaves with the products. For a closed loop
`act a = −act c`, so the ledger balances with no further input. Only the entrance boundary changes,
to `b + act a`. A **cut** is a cyclic rotation of the word together with a split point `0 < j < |w|`;
`a` is the first `j` twists. Every rotation and every split is enumerated; none is chosen.

A cut **lifts** the zero when the channel amplitude `chanAmp(b + act a, n)` is nonzero at the first
allowed length `n = |b + act a|₁`. A cut is **leptonic** when `N(a) = 0` (the segment hands the
nuclear channel no quark number).

## Questions and nulls

- **M1 (theorem-anchored).** Does any whole rung, neutral or charged, lift the zero? **Null: none.**
  Prediction: the null holds, since every rung has zero spatial action.
- **M2 (open).** For each generation, is there a leptonic cut that lifts the zero? **Null: none.**
  Prediction: the null fails for all three generations.
- **M3 (generation dependence).** Is the set of spatial action classes of leptonic lifting cuts the
  same for every generation? **Null: the same.** Prediction: `e` and `μ` give the same set (both
  rungs use only the `x` and `y` axes); `τ` may add classes on the `z` axis.
- **M4 (one-axis control).** Does any cut of the neutrino `^v` lift the zero? **Null: none.**
  Prediction: the null holds, since a one-axis segment is odd on at most one axis.
- **M5 (exploratory, no prediction).** The fraction of cuts that are leptonic and lifting, per
  generation, and the first-length amplitude of each lifting class.

## Method

`muon_catalyst_census.py` enumerates the cuts, groups them by `act a`, and computes `chanAmp` with
the exact dynamic programme of [`cross_length_census.py`](../cross_length_census.py) (already checked
against brute force). Results go to `data/muon_catalyst_census.json`.

## Scope

The twist model carries no energy scale and no binding. A lifting cut is an amplitude that is
not zero; it is not a rate, not a sticking probability and not a net-energy claim. If M3's null
holds, the closure role does not distinguish the muon from the electron, and what makes the muon the
working catalyst lies outside the model (the reduced mass, which sets the size of the molecule).
