# Latent world models and QLF: what can be predicted, what can be checked, what must be asked

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

A joint-embedding predictive architecture (JEPA; LeCun 2022) hides part of its input and predicts an
*embedding* of the hidden part from the visible part. It does not try to reproduce the raw input. QLF
has the same structure exactly: a history fixes the **ledger** of whatever completes it, and leaves the
route open. This page states what that match proves, what it does not, and what is missing.

Jim (2026-12-27): *"key missing pieces are intelligence, cooperation, ?"* The third piece proposed here
is **inquiry**: asking where the answer is not already settled (§4).

The proofs are in [`QLF_LatentPrediction`](lean/QLF_LatentPrediction.lean), with no axioms. Registry
entries: P40, P41 (proved) and C47 (conjecture) in [`Principles.md`](Principles.md). Tracked in
[#455](https://github.com/rhovision-org/quantum-logical-framework/issues/455).

## 1. The exact case

Take a closed history `c ++ m`. The context `c` is visible and `m` is masked. `E` is the embedding of
the mask, and a predictor sees only `c`.

| Statement | Theorem |
|---|---|
| A constant embedding is predicted perfectly, whatever the world does | `collapse_predicts` |
| If any mask can follow any context, *only* a constant embedding is predicted exactly | `unconstrained_only_collapse` |
| Under closure, `E` is exactly predictable iff it depends on `m` only through the ledger | `latent_predictable_iff` |
| The ledger is predicted by negation: `A(m) = −A(c)` | `ledger_predicts` |
| The mask itself is not predictable, and neither is its phase (`^>` against `>^`) | `mask_not_predictable`, `phase_not_predictable` |

The first row is the collapse problem, which JEPA training needs a regularizer to avoid. The second says
why low prediction error is not evidence of a world model on its own. The third says what a constraint
in the world buys: closure makes something non-trivial predictable, and it says exactly what.

These are short proofs. They rest on `query_answer_iff_closure`
([`QLF_ClosureInference`](lean/QLF_ClosureInference.lean)), and P28 in
[`Requisite_Variety.md`](Requisite_Variety.md) is the same idea with a probability measure.

## 2. The check

A predictor proposes; something must decide. A test on the two embeddings decides closure iff the
embedding refines the ledger (`gate_iff_refines_ledger`), so a collapsed latent checks nothing
(`collapsed_cannot_gate`). The theorem says such a relation on embeddings exists. It does
not give a procedure for computing it from an arbitrary embedding. For the ledger itself the test is
executable: compare two integer vectors (`latent_gate_sound`). Put the two halves together:

> **An embedding is both exactly predictable and able to check a proposal iff it has exactly the
> ledger's classes** (`predictable_and_checkable_iff_ledger`).

Predictability alone allows latents that are too coarse. Checkability alone allows latents that are too
fine. Only the ledger, up to renaming, is both.

This gives a two-part design:

1. A learned model (a JEPA, a quantum JEPA, or an LLM) proposes a completion.
2. The ledger test accepts or rejects it. Passing gives the whole ZFA condition, Pauli closure included
   (`latent_gate_sound`). An accepted history can be kept as a token
   ([`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) §5); a rejected one is not installed.

The design is **not built**. It also inherits the open problem of every such design: mapping real
inputs to twists ([`AI.md`](AI.md), "The Semantic Alphabet"). The test checks closure, not whether that
map was right.

## 3. What the literature says, and what is not claimed

- **JEPA as active inference.** Arnez & Gomez-Villa (2026) show that the choice of anti-collapse
  regularizer decides whether a JEPA objective is a valid variational free energy. With a constant-noise
  encoder and successful SIGReg enforcement (isotropic Gaussian embeddings) it is one, and an exact
  information bottleneck. VICReg leaves a second-order term. The paper is theoretical and leaves
  empirical tests to other work. Its Lean development covers the algebraic core; SIGReg success is a
  hypothesis there, and Hadamard's determinant inequality is an axiom.
- **Quantum-JEPA.** Liu, Liu & Wu (2026) use a conditional quantum circuit Born machine as the prior
  over latent actions. It is competitive with classical priors on two controlled benchmarks, and
  inference ran on a 24-qubit processor. At the fixed depth used, the circuit can be simulated
  efficiently on a classical computer.
- **Hamiltonian-native JEPA.** Guo, Huo & Pan (2026) let a classical encoder set the fields and couplings
  of an Ising Hamiltonian and sample it with a fixed quantum schedule, so no quantum circuit is trained.

Not claimed here:

- The SIGReg objective is **not** shown to equal QLF's per-closure `−log 2`
  (`zfa_closure_minimizes_free_energy`, [`QLF_FreeEnergy`](lean/QLF_FreeEnergy.lean)). That is a finite
  identity about a two-way choice. Where it matches Friston's free energy, and where it does not, is in
  [`Cooperative_Intelligence.md`](Cooperative_Intelligence.md) §5 (CC5).
- Quantum circuits that sample latents are not evidence that the substrate selects by closure. QLF's
  physics results are not evidence about JEPA, or the reverse.

## 4. The three pieces

| Piece | What it does | What fails without it |
|---|---|---|
| **Intelligence** | Keeps the distinctions that predict and can be checked | A collapsed latent predicts perfectly and knows nothing (`collapse_predicts`) |
| **Cooperation** | Resolves what no member can | Every proper coalition is blind to a parity (`parity_coalition_blind`) |
| **Inquiry** | Asks where the answer is not settled | Consensus with no observation is the same in every world (`unobserved_consensus_world_free`) |

The last two anchors are in [`QLF_CooperativeClosure`](lean/QLF_CooperativeClosure.lean).

**Inquiry, made exact.** For a question with a definite answer `a`, the expected information is
`H(X) − H(X | a X)`.

- It equals the entropy of the answer (`inquiryValue_eq`).
- It is zero iff every live possibility gives the same answer (`inquiryValue_zero_iff`).
- A settled question has no prediction error and the least value (`settled_question_least`). So
  minimizing prediction error alone gives no reason to ask.

This is the finite, noiseless counterpart of the **state-epistemic value** `h(Z | π) − C`, the one
active-inference term that Arnez & Gomez-Villa find in no current JEPA world model. The two have the same
form, the entropy of what will be seen. For finite, noiseless questions the information term of expected free energy
is this value exactly (`efe_deterministic`, [`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md) §4).

**The pieces interlock.** Another's answer never lowers the value of asking (`joint_inquiry_ge`), and a
copy of one's own adds nothing (`copied_answer_adds_nothing`). About the parity of two bits, either bit
alone is worth nothing and both are worth `log 2` (`inquiry_needs_cooperation`). An agent that values only
what its own answer tells about the parity would never ask for either one.

**What is conjecture.** That these three are the missing pieces, for minds or for AI, is C47. The theorems
show that each has its own failure, each in its own model. They do not show the list is complete. The
questions and the prior here are supplied from outside; an inquiry that arises from a network's own
closures is open, as it is for agency ([`Principle_Ladder.md`](Principle_Ladder.md) §9).

## 5. A small learner

[`masked_twist_learner.py`](masked_twist_learner.py) trains a small float network by masked prediction on
closed histories of eight twists. It is told nothing about ledgers. The criteria were committed before
the first full run. There are three seeds, and the closed histories used to evaluate it are built from
held-out words.

| Test | Criterion | Result | |
|---|---|---|---|
| T1 closed data, penalty on | variance inside ledger classes below 5 % | 7.6 to 9.2 % | **fail** |
| | ranks closed above one-twist errors, AUC above 0.95 | 0.982 to 0.990 | met |
| T2 shuffled data (no closure) | AUC between 0.45 and 0.55 | 0.500 to 0.507 | pass |
| T3 closed data, penalty off | collapses | error and variance below 10⁻⁴ | pass |

**Corrected evaluation** (added after review; the table above is the registered one). In the registered
AUC the closed pairs were held out but 74 to 76 % of the one-twist errors were words seen in training,
and ties counted in favour of the closed side. With errors drawn only from held-out words and ties
counted as one half, on the same trained models:

| Test | Corrected AUC | Closed pairs with a held-out one-twist error | |
|---|---|---|---|
| T1 closed data, penalty on | 0.982 to 0.990 | at least 99.8 % | AUC met; T1 still **fails** on the variance |
| T2 shuffled data | 0.487 to 0.502 | at least 99.7 % | pass |

T3 has no AUC criterion and is unchanged. The few pairs without a held-out error are left out.

T1 needed both parts, so it fails. The learner checks closure well on words it has not seen, but its latent
is not cleanly the ledger. For scale, about 70 % of the variance sits inside ledger classes when the data are shuffled.
Trained longer (20,000 steps, run after seeing the result), one seed reaches 1.8 % and the other two stay near
8 %. The penalty is of the VICReg kind; SIGReg was not tried.

## 6. Open

1. A learner whose own state is integer ledgers, not floats
   ([#65](https://github.com/rhovision-org/quantum-logical-framework/issues/65)).
2. A value for unsettled questions that comes from the network's own closures.
3. Any exact relation between the SIGReg objective and closure.
4. The gate for C47: remove each piece in turn from one learner, with the criterion fixed first.

## References

- LeCun, Y. (2022). *A Path Towards Autonomous Machine Intelligence*. OpenReview.
- Arnez, F., Gomez-Villa, A. (2026). *The SIGReg Objective as Variational Free Energy: A Theoretical
  Active-Inference Account of JEPA World Models*. [arXiv:2607.13612](https://arxiv.org/abs/2607.13612).
- Liu, Z., Liu, S., Wu, H. (2026). *Quantum-JEPA: Quantum Born Priors for Latent-Action JEPA World
  Models*. [arXiv:2610.27921](https://arxiv.org/abs/2610.27921).
- Guo, Z., Huo, X., Pan, Z. (2026). *Hamiltonian-Native Joint-Embedding Predictive Architectures*.
  [arXiv:2612.27936](https://arxiv.org/abs/2612.27936).

Related: [`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) ·
[`Active_Inference_Mathematics.md`](Active_Inference_Mathematics.md) ·
[`Requisite_Variety.md`](Requisite_Variety.md) · [`Blind_Spots.md`](Blind_Spots.md) ·
[`Open_Problems.md`](Open_Problems.md)
