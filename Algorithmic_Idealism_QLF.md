# Algorithmic idealism and zero worlds, read in QLF

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF. Placed on the
> [Theory of Everything](Theory_Of_Everything.md) index under the possibilist ontology.

Jim, 2026-12-14: *"I want to relate algorithmic idealism, zero worlds."*

## 1. The proposal being compared

Markus P. Müller's **algorithmic idealism** (Müller, *Law without law*, Quantum 4, 301 (2020), [arXiv:1712.01826](https://arxiv.org/abs/1712.01826);
*Algorithmic idealism: what should you believe to experience next?*,
[arXiv:2412.02826](https://arxiv.org/abs/2412.02826), 2024–2025) starts from the first person and
assumes no external world. It has two postulates:

1. **Self states.** Everything about an observer at a moment is fixed by an abstract pattern, its
   self state. Observers are not primitive; momentary states are.
2. **State change.** The next self state is random, with an objective probability given by
   algorithmic probability conditioned on the current state (Solomonoff induction in the bit model).

Simple histories dominate that measure. Müller proves that an observer will therefore, with high
probability, *see* an external world with simple probabilistic laws, without one being assumed.
With several observers, objective reality is an approximate, emergent regularity, and it can fail.

In a 2021 interview Müller called it a **"zero-worlds" theory**: *"I agree that there is not 'one
world', but I'm proposing the other possibility: a 'zero-worlds' theory"* (Busstra, Essentia
Foundation, [This 'zero-worlds' theory might just be crazy enough to be true](https://www.essentiafoundation.org/this-zero-worlds-theory-might-just-be-crazy-enough-to-be-true/reading/)).
One world is the classical picture, many worlds is Everett's, and zero worlds is his.

## 2. Where QLF already says "zero worlds"

QLF does not posit a world either. What it posits is possibility, a priori, and one selection rule.

| Zero-worlds statement | QLF form | Status |
|---|---|---|
| There is no fundamental external world | Possibility space is a priori and unconstructed; reality is what closes under ZFA ([Philosophy.md](Philosophy.md) §3) | Possibilist premise |
| "Not many worlds, many observers" | QLF's standing reading of Everett ([CLAUDE.md](CLAUDE.md), measurement without collapse) | Reading |
| From the absolute, nothing happens | Over all closures of a length, net displacement, net area and net helicity are each zero (`vacuum_net_action`, `vacuum_net_area`, `vacuum_net_helicity`, [`QLF_VacuumHelicity`](lean/QLF_VacuumHelicity.lean)) | Proved, no QLF-specific axioms. Holds for any mirror-closed set, so it is a symmetry statement |
| Action exists only for a perspective | Free action appears only where a perspective cuts a closure ([Free_Action_Research_Plan.md](Free_Action_Research_Plan.md)); a 3D perspective's `E` and `B` differ between perspectives (`perspectives_differ`) | Proved on the models stated |

So in QLF the "zero" has a precise content: the a priori census carries no net action, and a world
(a record with action in it) is a perspective's cut. Jim's 13:39 sentence says the same: *"inaction
is perceived as action only by perspective interaction."* Calling QLF a zero-worlds theory in
Müller's sense is a reading. The theorems under it are the cancellations in the table.

## 3. The shared mathematics: a prefix-free measure that does not add up to one

Algorithmic probability is a Kraft sum over prefix-free programs, `M(x) = Σ 2^{−|p|}`. It is a
**semimeasure**: its total is below 1, because some programs never halt. Chaitin's `Ω` is that
halting mass.

QLF's first-closure census has the same shape, proved rather than chosen:

* The first closures of one experiment are a prefix-free set, so their cylinder mass
  `Σ 8^{−|h|}` is at most 1 (`twist_kraft`, [`QLF_KraftMeasure`](lean/QLF_KraftMeasure.lean)).
* The total is strictly below 1. At least a quarter of possibility never returns
  (`at_least_quarter_never_closes`, [`QLF_FirstReturn`](lean/QLF_FirstReturn.lean)); the measured
  value is Pólya's `p₄ = 0.19320`, so 80.7 % never closes ([Closure_Walk.md](Closure_Walk.md)).

Non-halting programs and non-closing histories play the same role: each is the defect that keeps
the measure a semimeasure. That parallel is exact at the level of structure (prefix-free Kraft
measure with a defect). It is not an identity: Solomonoff's measure runs over programs of a
universal machine and is only lower semicomputable, while QLF's runs over histories of a fixed
eight-letter alphabet and is computable to any depth.

## 4. Where the two differ

1. **What is assumed.** Müller assumes the self state and the algorithmic-probability law. QLF
   assumes ZFA. Neither assumes a world.
2. **What "next" means.** In algorithmic idealism the next state is drawn by probability, so the
   most probable continuation is what to expect. In QLF what happens first is what *closes* first
   (`closedAtHorizon_mono`), and multiplicity does not decide priority (`depth_one_not_modal`;
   [MostWays_First.md](MostWays_First.md)). Frequency is multiplicity; priority is first closure.
   Müller's postulate 2 corresponds to QLF's frequency, not to its priority.
3. **Simplicity.** Müller's simplicity is program length (Kolmogorov complexity). QLF's weight is
   history length under one alphabet. Whether QLF's closure depth plays the role of Kolmogorov
   complexity is undetermined.
4. **Agreement between observers.** Algorithmic idealism's weak point is intersubjectivity:
   objective reality is approximate and can fail. QLF has proved invariants that every observer
   shares:
   * occurrence is the same from every perspective (`observers_agree`,
     [`QLF_MultiObserver`](lean/QLF_MultiObserver.lean));
   * every 3D perspective on a closure finds the same `E·B` up to sign, the Pfaffian
     (`perspective_agree`, [`QLF_VacuumHelicity`](lean/QLF_VacuumHelicity.lean));
   * two perspectives share exactly what their overlap carries (`shared_iff_overlap`,
     [`QLF_SharedReality`](lean/QLF_SharedReality.lean)).

   These are the QLF candidates for what Müller's framework lacks: a fact shared because it is a
   joint closure, not because a world contains it.

## 5. What would make this more than a comparison

* **Encode postulate 2 as closures.** Take Müller's bit model, encode the next-state rule over
  twist histories, and ask whether the conditional first-closure measure from a seed (the
  `qucalc_search.py` query) agrees with conditional algorithmic probability on simple seeds. Verdict
  open (undetermined).
* **Boltzmann brains.** Müller's answer is that simple histories outweigh freak fluctuations. The
  QLF counterpart would be a count: compare the first-closure mass of a long self-consistent record
  against a short one that ends in the same state. Not computed.
* **Ω and the pruning boundary.** QLF already reads Chaitin's `Ω` as the information content of the
  pruning boundary ([CLAUDE.md](CLAUDE.md)). §3 gives that reading a concrete number on the QLF
  side, the non-closing mass `1 − p₄`. Relating the two numbers is open.

## 6. Insight and consciousness as compression by two branches

Jim, 2026-12-14: *"It leads me [to] memory and consciousness as data compression by the synergy of
two branches,"* then *"insight not memory."* This is his reading. Insight is the synergistic fact
that only the pair holds (item 3); a memory is one branch's record (item 1). The pieces QLF has
already proved are these.

1. **Compression is abstraction, already done (Principles P26).** A record `R` forgets two
   histories when it maps them to the same value (`forgets_iff_not_injective`,
   [`QLF_RecordForgetting`](lean/QLF_RecordForgetting.lean)); lost information leaves an
   abstraction (`loss_leaves_abstraction`), whose entropy is at most that of what it abstracts
   (`abstraction_entropy_le`); every closure forgets its route (`closure_not_injective`, all in
   [`QLF_Abstraction`](lean/QLF_Abstraction.lean); [Principles.md](Principles.md) P26). Jim,
   2026-12-14: *"abstraction has been done."* What §6 adds is items 2 to 4: how two abstractions
   combine. Algorithmic
   idealism's self state is also a compressed record: its weight is set by the length of its
   shortest description.
2. **A second branch helps only if it is different.** Two records together tell apart exactly what
   both do (`joint_record_separates_iff`). A record that is a function of the first, a copy however
   often repeated, recovers nothing (`redundant_record_adds_nothing`,
   `identical_collaborator_useless`). A second record recovers some forgotten distinction **iff** it
   is not a function of the first (`recovers_iff_independent`).
3. **Synergy: a fact neither branch holds and the pair does.** In the Whitescarver clock the
   relation `A ⊕ B = 1` is certain on every event, while each listener alone takes both values
   (`relation_certain_sides_open`, [`QLF_WhitescarverClock`](lean/QLF_WhitescarverClock.lean)).
   XOR is the standard example of pure synergy in partial information decomposition (Williams and
   Beer, [arXiv:1004.2515](https://arxiv.org/abs/1004.2515)): one bit, none of it held by either
   source. Likewise, neither body's record decides two-body ZFA (`zfa_not_from_one_body`) and the
   joint record does (`territorial_record_reconstructs`,
   [`QLF_SharedReality`](lean/QLF_SharedReality.lean)); for three bodies, no pair decides it and all
   three do (`global_zfa_not_from_pair`, `global_zfa_from_all`).
4. **The compression is real.** The tick keeps one bit for the pair and drops the side
   (`xor_record_does_not_select_side`): the joint fact is stored without either branch's content.

So "insight as compression by the synergy of two branches" has a proved skeleton: a memory is a
record that forgets; two branches recover more than one only when they differ; and an insight is a
fact that exists only in the pair, kept at the cost of each branch's detail. Calling that fact an
insight, and the step to *consciousness*, are readings, resting
on [Consciousness.md](Consciousness.md) (binding raises frequency; qualia as self-awareness coupled
to a shared ground, §6) and on [`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean).

Open: a synergy measure on closures (how many bits of a joint closure no single branch holds),
computed over the census rather than on one clock; and whether the two branches of an insight are
the two passes of §2C of [Strange_Loops.md](Strange_Loops.md) (action and reaction) or two
perspectives. Both are undetermined.

## 7. Synergy census for insight: registration

Jim chose this step on 2026-12-14. This section is frozen in the commit that adds it, before any
number below was computed. Results go in §7a, and this text is not edited afterwards.

**Question.** §6 shows one clock in which a fact is held only by the pair. Over all pairs of
branches, how much of a joint closure fact is synergistic, held by neither branch alone?

**Setup.** Two branches `A` and `B` are independent uniform words of length `n` over the eight
twists (`8^n` each). The joint history is `A ++ B`. Exact rational counts, no sampling, `n = 1..8`.

**Targets.**

* **T1, the joint closure verdict:** `T1 = [A ++ B is count-balanced]`, so by
  `count_balanced_pauli_closed` it is ZFA.
* **T2, the joint closure sign:** on the event `T1 = 1`, `T2` = the joint fold, which is `+I` or `−I`
  by the keystone. It is scored only at `n` where `H(T2) > 0`.

**Sources.** Each branch's full word. `T1` depends on a word only through its displacement and `T2`
only through (displacement, fold), so the information quantities are computed on those sufficient
statistics. They are equal to the full-word values.

**Measure.** Williams and Beer (2010) partial information decomposition with `I_min`:
`Syn = I(T; A,B) − I(T;A) − I(T;B) + I_min(T; A,B)`. The synergy fraction is `Syn / I(T; A,B)`, and
`I(T; A,B) = H(T)` for both targets, since each is a function of the pair. All logs base 2.

**Predictions (kill conditions).**

* **P1.** `Syn(T1)/H(T1) ≥ 1/2` at every `n = 1..8`. Fails if any `n` is below.
* **P2 (abstraction).** Each branch abstracted to its fold alone loses part of the insight:
  `I(T1; fold A, fold B) < H(T1)` at every `n = 1..8`. Fails if equality holds at any `n`.
  (Abstracting each branch to its displacement keeps all of it. That is structural, not a test.)
* **P3.** `Syn(T2)/H(T2) ≥ 1/2` at every `n` with `H(T2) > 0`. Fails if any is below.

**Controls (code checks, not tests).** `T0 = [A is count-balanced]` must give `Syn = 0` and
`Unique_A = H(T0)`. The XOR of two uniform bits must give `Syn = 1` bit.

**What a result would mean.** Passing supports reading insight as mostly synergistic across the
census, not only in one clock. Failing at the lengths computed is incomplete, not negative:
physical closures are far deeper than `n = 8`.

## References

* M. P. Müller, *Law without law: from observer states to physics via algorithmic information
  theory*, Quantum 4, 301 (2020).
* M. P. Müller, *Algorithmic idealism: what should you believe to experience next?*,
  [arXiv:2412.02826](https://arxiv.org/abs/2412.02826).
* K. Sienicki, *Algorithmic Idealism I*, [arXiv:2412.20485](https://arxiv.org/abs/2412.20485) (a
  survey of the framework).
* H. Busstra, interview with M. Müller, Essentia Foundation, 2021 (the "zero-worlds" quote above).
* P. L. Williams and R. D. Beer, *Nonnegative decomposition of multivariate information*,
  [arXiv:1004.2515](https://arxiv.org/abs/1004.2515) (2010).
* R. Solomonoff (1964); G. Chaitin (1975); M. Li and P. Vitányi, *An Introduction to Kolmogorov
  Complexity and Its Applications* (semimeasures).
