# Registration: action-exchanging completer census (2026-12-09)

Part of the [Quantum Logical Framework (QLF)](../README.md). Issue
[#396](https://github.com/rhovision-org/quantum-logical-framework/issues/396); follows
[`Chemical_Fusion.md`](../Chemical_Fusion.md) §21, where a photon-half mediator lifting the `D + T`
entrance zero was found **after the fact**. This file fixes the test before any code is written.

## Model space and words

Eight-twist histories, `fold` from `Twist.toMatrix`, `act` as in `QLF_CrossCoupling`. Words fixed
in advance: proton `P = >^/+`, neutron `N = >^+/+` (`protonW`, `neutronW`), electron `e = ^<v>+`
(`electronCharged`). `D = P N`, `T = P N N`, entrance boundary `b = act D + act T`.

## Completer class

Every twist word `m` with `1 ≤ |m| ≤ 4` (all `8 + 64 + 512 + 4096 = 4680` words, no symmetry
reduction), plus the electron word. Two roles are tested:

- **Closing completer:** `m` joins a nucleon residue and the joint history closes.
- **Catalytic completer:** `m` enters with `D + T` and leaves with the products, so the ledger is
  balanced by construction (`merger_closes_iff` with the same `m` on both sides). Its only effect is
  on the entrance boundary, which becomes `b + act m`.

Each word is labelled by its quark number `N(m) = nW m` (net spatial count). `N(m) = 0` is the
chemical, leptonic or lattice class; `N(m) ≠ 0` carries quark number.

## Questions and nulls

- **Q1 (closing, theorem-anchored).** Does any `m` with `N(m) = 0` close the proton residue
  (`P ++ m` count-balanced)? **Null: none.** `no_lepton_closes_proton` predicts the null, so this is
  a check of the census code, not a discovery.
- **Q2 (catalytic, open).** Does any catalytic completer with `N(m) = 0` lift the `D + T` entrance
  zero, meaning that the channel amplitude `chanAmp (b + act m) n` is nonzero at the first allowed
  length `n = |b + act m|₁`? **Null: none.** Prediction, stated so it can fail: the null fails. A
  word odd on exactly two spatial axes with opposite signs (such as `^<`) has `N = 0` and unmixes
  `b`, and I expect its channel to be nonzero.
- **Q3 (whether unmixing is enough).** Is every unmixed boundary `b + act m` in the run nonzero at
  its first allowed length? **Null: yes, no unmixed zeros.** A zero here would mean the parity
  theorem does not capture the whole obstruction.
- **Q4 (the electron).** Does the electron word, as a catalytic completer, lift the zero? **Null:
  no** (its spatial action is zero, so `b` stays mixed).

## Method

[`merger_census.py`](../merger_census.py) groups completers by `act m` (the amplitude depends only
on the boundary) and computes `chanAmp` with the exact dynamic programme of
[`cross_length_census.py`](../cross_length_census.py), already checked against brute force.
Results go to [`merger_census.json`](merger_census.json).

## Scope

The model has no energy scale, so a witness says nothing about whether the completer is optical or
nuclear-scale; it is not a rate and not a fusion claim. A null for Q2 would be a no-go for
action-exchanging `N = 0` completers on these words at length `≤ 4`. Nothing here touches the
joule bridge (#376 FE5).
