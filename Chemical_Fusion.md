# Chemical Fusion: can chemical organization take part in a nuclear closure?

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

**Status.** A research program with its algebraic gates proved. CH0–CH2 are theorems in
[`lean/QLF_ChemicalCoupling.lean`](lean/QLF_ChemicalCoupling.lean) (no axioms). CH3–CH8, which carry
the physics, are open. No fusion-enabling chemistry is claimed, and no fusion number is registered.

## 1. The question

[`Fusion.md`](Fusion.md) §3d turns the cold-fusion question around: instead of explaining palladium
after the fact, ask which chemical organization the closure requirements would select, and predict
its nuclear response before measuring it. The sharper form is a cooperative-closure question
([`Cooperative_Intelligence.md`](Cooperative_Intelligence.md)): is there a nuclear closure that two
isolated nuclei cannot reach but that becomes reachable when a chemical organization takes part in
the joint history?

[`Chemistry.md`](Chemistry.md) reads a bond as a shared closure, and
[`lean/QLF_SharedClosure.lean`](lean/QLF_SharedClosure.lean) gives its two-site resolvent. The
program here extends that algebra from two sites to two **sectors**, a nuclear one and a chemical
one, and asks what the coupling between them can and cannot do.

**What the data show, and what they do not.** Two measurements show that a metal environment
changes D–D fusion rates in beam-driven experiments (sources and details in [`Fusion.md`](Fusion.md)
§3d):

- electrochemical loading of a Pd target raised beam-driven D–D rates by 15(2) %
  ([Chen et al., *Nature* 644, 640 (2025)](https://doi.org/10.1038/s41586-025-09042-7));
- D–D yields in Pd and Ti hydrides level off below about 2.5 keV rather than falling exponentially,
  over 10¹⁸ above bare-nucleus expectations
  ([Karahadian et al., *Nat. Commun.* 17 (2026)](https://doi.org/10.1038/s41467-026-74421-1),
  [arXiv:2512.06212](https://arxiv.org/abs/2512.06212)).

Both used externally accelerated deuterons, and both report rates far too small for energy. They do
not show spontaneous electrochemical fusion, and screening-type explanations are within conventional
physics, so neither is evidence for QLF. They are what a QLF derivation would have to meet.

## 2. What is proved (CH0–CH2)

### CH0. The block resolvent

Let `N` be the nuclear closure kernel, `C` the chemical one, `V` the coupling from chemistry into the
nuclear sector and `W` the reverse. The coupled kernel is `K = [[N, V], [W, C]]`, of any finite size.
Eliminating the chemical block gives the effective nuclear kernel

```
N_eff(z) = N + z·V(1 − zC)⁻¹W .
```

Precisely: if `[X; Y]` is the first block column of `(1 − zK)⁻¹`, then `(1 − z·N_eff)·X = 1`
(`block_resolvent_entry`; `block_resolvent_fromBlocks` states it on the full block matrix, and
`schur_elimination` is the underlying Schur step). With one site in each sector this is exactly the
denominator of `feshbach_entry` (`feshbach_is_block_case`). With no feedback (`V = 0` or `W = 0`),
`N_eff = N` (`decoupled_no_dressing`): an exactly separable algebra leaves the nuclear sector bare,
which is the first kill condition of §4.

This is the Schur complement (Schur 1917) and Feshbach's projection (*Ann. Phys.* **5**, 357 (1958)).
The new content is not the identity but where it puts the open problem: everything the chemistry can
do to the nucleus passes through the self-energy `Σ(z) = V(1 − zC)⁻¹W`.

### CH1. Uniform dressing preserves interference zeros

Model a channel as a finite set of histories with amplitudes `A_i` whose sum cancels, and let the
environment multiply history `i` by `w_i`. The dressed amplitude is `Σ w_i A_i`.

- If every `w_i` equals the same `c`, a cancelled channel stays cancelled
  (`uniform_dressing_preserves_zero`); over a field with `c ≠ 0` the zero is neither created nor
  removed (`uniform_dressing_zero_iff`).
- Kernel form: a scalar self-energy `Σ = c·1` commutes with everything `N` commutes with
  (`scalar_self_energy_keeps_symmetry`). It moves all levels together.

### CH2. Which dressings change a zero

- **All zeros.** A dressing preserves every cancellation if and only if it is uniform
  (`preserves_all_zeros_iff_uniform`). For two opposite histories, `w₁ − w₂ ≠ 0 ↔ w₁ ≠ w₂`
  (`two_history_lifted_iff`).
- **Symmetry-protected zeros.** Suppose the amplitudes are odd under an involution `σ` of the
  histories, `A(σi) = −A(i)`, so the channel cancels because of a symmetry. Any `σ`-invariant dressing
  keeps the zero (`invariant_dressing_keeps_protected_zero`), and the dressings that keep **every**
  `σ`-protected zero are exactly the `σ`-invariant ones (`preserves_protected_zeros_iff_invariant`).
- **Kernel form.** If the coupling intertwines a nuclear symmetry `P` with a chemical one `Q`
  (`P·V = V·Q`, `W·P = Q·W`) and `Q` commutes with `C`, then `Σ` commutes with `P`
  (`equivariant_self_energy_commutes`), and so does `N_eff` whenever `N` does
  (`equivariant_coupling_keeps_symmetry`).

**What CH2 means for the program.** An environment lifts a cancellation that a symmetry enforces only
by breaking that symmetry, in the coupling or in its own kernel. This turns CH5 and CH6 against each
other: a zero protected by a conserved quantity (charge, baryon number, total angular momentum,
parity where it holds) cannot be lifted by any coupling that conserves it. What chemistry can lift
is limited to (a) cancellations that are accidental rather than symmetry-enforced, and (b) zeros
protected by a symmetry the chemical organization genuinely breaks, such as the continuous
translations and rotations a lattice reduces to a discrete group. Case (b) is the reading under which
a lattice absorbs momentum or angular momentum, which conventional physics already uses. A QLF result
would have to find a case the conventional treatment misses. This paragraph is a reading of the
theorems, not a theorem about nuclei.

## 3. The ladder

| Gate | Required result | Status |
|---|---|---|
| CH0 | Extend the shared-closure resolvent to interacting sectors | **Proved** (`block_resolvent_entry`, `block_resolvent_fromBlocks`) |
| CH1 | Uniform environmental dressing preserves interference zeros | **Proved** (`uniform_dressing_preserves_zero`, `scalar_self_energy_keeps_symmetry`) |
| CH2 | Classify when nonuniform dressing changes zeros without breaking symmetries | **Proved** for finite channels and involutive symmetries (`preserves_all_zeros_iff_uniform`, `preserves_protected_zeros_iff_invariant`, `equivariant_coupling_keeps_symmetry`) |
| CH3 | Derive chemical and nuclear state representations independently | Open |
| CH4 | Derive the cross-sector couplings `V`, `W` from the primitive twist operations | Open, and the gate everything after depends on |
| CH5 | Prove conservation and symmetry preservation under those couplings | Open; CH2 says what preservation will cost CH6 |
| CH6 | Decide whether the nuclear response distinguishes chemical organizations | Open |
| CH7 | Recover the conventional limit (screening, lattice recoil) | Open |
| CH8 | An independently testable materials-dependent prediction, or a no-go | Open |

CH3–CH8 run alongside the nuclear gates CF0–CF7 of [`Fusion.md`](Fusion.md) §3d; CH6 is the
environmental question CF4 asks, and CH8 would supply CF7's observable.

## 4. What would kill the hypothesis

| Kill condition | Where it is decided |
|---|---|
| The algebra makes the sectors exactly separable | `decoupled_no_dressing`: then `N_eff = N`. CH4 decides whether the derived `V`, `W` vanish |
| The environment can only dress every history alike | CH1: then no cancellation changes |
| The only couplings that lift a zero break a conservation law | CH2 with CH5 |
| The model needs coupling constants chosen to give the wanted result | Excluded by method: `V`, `W`, `C` must come from CH4 |
| Its independent predictions fail | CH8, registered before the data are read |

## 5. What was not done, and why

- **No chemical census script.** A finite census of environmental closure classes would have to
  choose the dressing factors `w_i`, and with no derived coupling that choice is the tuned coupling the
  method forbids. The census comes after CH4.
- **No simulator.** [`fusion_sim.py`](fusion_sim.py) is illustrative, not predictive
  ([`Fusion.md`](Fusion.md) §4: temperature does not enter its closure search, and its Q-value is a
  fixed scaling). A chemical simulator should not inherit those choices.
- **No registered test.** CH6–CH8 will need one, written down before any data are read.

## 6. Corrections made alongside

[`Fusion.md`](Fusion.md) §3a now states what [`lean/QLF_Fusion.lean`](lean/QLF_Fusion.lean) proves.
`fermi_antisym p p = 0` says a pair in the same complete state has no antisymmetric combination; it
does not exclude the pp spin singlet, which exists. What Pauli excludes for two protons is the
deuteron's `³S₁`, `T = 0` channel, and that `¹S₀` does not bind is a fact about the nuclear force
(the `np` singlet is unbound too). The weak necessity is flavour conversion, β⁺ in pp or electron
capture in pep, not β⁺ as such. And the binding fold `deuteron_channel_closes` holds for identical
twist pairs (`deuteron_channel_closes_identical`), so it does not witness distinguishability.

## 7. CH4 census, registered before running (2026-11-29)

**Setup.** The only coupling the twist algebra gives two strands is a joint history: the nuclear
word `u` and the chemical word `v` interleaved, closing when the joint word is count-balanced
(so, by `count_balanced_pauli_closed`, Pauli-closed). Its amplitude is the Pauli fold of the joint
word, the substrate's own amplitude rule, so no dressing factor is chosen. A nuclear **order
channel** is the set of distinct orderings of one multiset of twists; it is *cancelled* when the
folds of its orderings sum to zero (as `^>` and `>^` do: `σyσx + σxσy = 0`). The census takes every
order channel of length `n ≤ 3` that cancels, every chemical word `v` of length `m ≤ 3` that
completes it to a joint closure, and sums the fold over all interleavings of every ordering with
`v`. The channel is *lifted* when that sum is non-zero.

**Registered expectations.**

- **R1 (theorem check).** If every twist of `v` commutes with every twist of the channel, no channel
  is lifted. Zero exceptions are required; one exception means the Lean theorem or the script is
  wrong.
- **R2 (theorem check).** Placing `v` after `u` (concatenation, no interleaving) lifts nothing. Zero
  exceptions required.
- **R3 (exploratory, no value registered).** The fraction of cancelled channels that some
  completing `v` lifts, and the fraction of (channel, `v`) pairs that lift. Reported whatever it is.

**What this can and cannot show.** It decides which joint histories the algebra lets change a
nuclear cancellation. It says nothing about whether real nuclear or chemical states are such words
(CH3), and it carries no energy scale.
