# Thought as Experiment — query, closure, and recursive active inference

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

**Status.** Synthesis and proof program. This note extends C31–C33 without adding a second law or
an observer-potency assumption. The thought/content distinction is a schema; the update of
accessible continuations has a finite dynamic shadow in `B`. The proposed Lean targets in §5 are
**not** claimed as proved.

**One law.** QLF assumes equal and opposite logical action and nothing else. The universe is the
quantum computer that runs that law. Mental activity and physical activity are not two kinds of
substance: both are logical synthesis subject to the same closure condition. The identification of
the felt inside view with this process remains the consciousness hypothesis, not a theorem.

---

## 0. The claim

> **Thought itself is an experiment within the universal quantum computation.**

A thought is not merely a description of reality. It is a realized logical relationship *within*
reality. That does not mean its content is true or its wish is executed. It means the thought has
happened, has a record, and changes the conditions under which subsequent closures occur.

This stronger bridge between intelligence and consciousness rests on three separations:

1. **existence of the thought** vs **realization of its content**;
2. **thought as question** vs **closure as answer**;
3. **a changed internal context** vs **direct external selection**.

The last separation is A06: no observer potency. The first two are the subject of this note.

---

## 1. Thought and content

Let `t` be a realized thought closure, and let `Q(t)` be the query or content expressed by it. Then
the schema is

\[
\operatorname{ZFA}(t)\not\Rightarrow\operatorname{Resolved}(Q(t)).
\]

The thought can close while its content remains an open obligation. [`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean) proves a concrete instance: the record `q ++ mirror(q)` always closes, while the query `[^]` does not (`thought_closure_not_content_closure`). A coherent thought can be false;
a consistent self-model can misrepresent the world. This is not a defect added to the model. It is
what distinguishes a **record of a query** from the **resolution of that query**.

C31 already states the positive half: a thought is a closure with consequences. D11 states the
negative half: the thought does not directly select an external closure. This note adds the middle
term: **the thought can be an answer to a previous query and the introduction of a new query at the
same time.**

| Item | Status |
|---|---|
| the thought event exists | finite-model shadow: it is an entry in `B` |
| its content is resolved | not implied; separate closure required |
| it can be false | allowed; independent closure can correct it |
| it can change later access | modeled by `B' = U(B,t)` |

---

## 2. Experiment and thought

Scientific experimentation and thinking share the same abstract shape:

| Scientific experiment | Thought |
|---|---|
| construct an apparatus | construct a logical relationship |
| establish experimental conditions | establish a context of possibilities |
| pose a question to nature | pose an unresolved logical obligation |
| listen for an answer | listen for complementary synthesis |
| observe a result | experience a closure |
| revise a theory | revise an internal model |

Neither operation requires an external source of potency. Both participate in the computation they
interrogate. The difference is the **record and the domain**, not a different kind of causation.

The experiment table is a **reading of shared structure**, not a proof that every thought is a
controlled experiment. A thought can be a question without being well-posed, and a query can remain
unresolved.

---

## 3. The three models

Self-awareness involves more than a model of oneself. The observer is modeled as a Markov blanket
maintaining three interlocking models ([`TheBigProblem.md`](TheBigProblem.md)):

1. a model of the **self**;
2. a model of the **environment**;
3. a model of their **interaction**.

These models are abstractions of logical histories. They need not be complete or accurate. Their
consistency is a target, not a given; a self-model can be coherent and still false. The listener
quotient of [`Listener_Equivalence_QLF.md`](Listener_Equivalence_QLF.md) is the finite form of the
abstraction: distinctions that no declared continuation can recover are dropped.

---

## 4. The recursive experimental cycle

```
existing model (self | environment | interaction)
        │
        ▼
thought: synthesize a new question or possibility
        │
        ▼
listening: outstanding logical obligations await complements
        │
        ▼
closure: a compatible relationship becomes an event
        │
        ▼
experience: the perspective receives an accessible record
        │
        ▼
abstraction: relevant information is retained, the rest is forgotten
        │
        ▼
updated model → new possibilities for thought and agency
```

The loop is not merely self-reference. It is a system **continually experimenting with its
understanding of itself and its environment**. That is the active-inference reading of the strange
loop already modeled in [`Conscious_Dynamics_QLF.md`](Conscious_Dynamics_QLF.md) §1a and D8.

The identification of this loop with **subjective experience** remains the two-factor qualia
hypothesis of [`Consciousness.md`](Consciousness.md) §6. The loop itself is a functional architecture.

---

## 5. Formal shadow

Some facets are already proved in [`QLF_ConsciousFacets`](lean/QLF_ConsciousFacets.lean); the table
separates those from the targets.

| Proposed target | Intended content | Current grade |
|---|---|---|
| `thought_is_realized_closure` | a thought is an actual entry in `B` | finite model; no Lean theorem |
| `thought_closure_not_content_closure` | `ZFA(t)` does not imply `Resolved(Q(t))` | **proved** (`QLF_ConsciousFacets`) |
| `thought_opens_logical_obligation` | a thought can introduce a new query | schema; Lean target |
| `thought_changes_continuations` | which count-balanced continuations close | **proved with scope**: closed thought invisible, open thought changes continuations (`closed_thought_invisible`, `thought_changes_continuations_iff_open`) |
| `thought_changes_accessible_class` | `B'=U(B,t)` changes `Ω_R(h\|B)` | finite dynamic shadow; Lean target |
| `representation_not_realization` | imagination represents without requiring external realization | schema; Lean target |
| `self_model_is_quotient` | the self-model is an abstraction of a history class | **proved for deterministic systems** (`abstract_dynamics_iff`, `faithful_model_refines_listener`); general listener target |
| `interaction_model_preserves_relations` | the interaction model preserves the relevant relations | partial (`faithful_family_iff`); general form open |
| `experience_updates_model` | an experience can revise the model | finite update shadow; Lean target |
| `endogenous_self_query` | reflection interrogates internal computation | open |
| `self_environment_interaction_consistency` | the three models must be jointly consistent | open |
| `recursive_thought_inference` | conscious intelligence is recursive experimentation | reading; open |

Each Lean claim is marked; the unmarked rows are not proofs. The table makes the proposal falsifiable
and prevents a prose bridge from being mistaken for a theorem.

---

## 6. The essential exception

The essential exception is not that a thought fails to exist. It is that **a coherent thought can be
false**, and a consistent self-model can misrepresent reality. This is why the recursive experiment
needs independent shared closures: a closure that another perspective can also reach is the test that
distinguishes an internally coherent model from a shared fact.

That is the same structure as C32: a deeper closure can enable an outcome without the thought
commanding it. The experiment is real; the result is not guaranteed by the hypothesis.

---

## 7. Relation to the existing principles

- **C31** — a thought is a closure with consequences, not a command.
- **C32** — apparent wish realization is a candidate deeper-closure reading, with a base-rate kill
  condition.
- **C33** — a feeling is a deep closure not exhausted by words.
- **C42** — thought is an experiment within the universal quantum computation.

The sequence is deliberate:

```
reality computes
intelligence synthesizes
thought interrogates
experience informs
abstraction preserves
self-awareness reflects
```

The structural relationships are amenable to proof. Their identification with subjective experience
remains the consciousness hypothesis, not an additional fundamental law.

---

## 8. Non-goals

- No claim that a thought directly actualizes its content outside the listener.
- No claim that a coherent thought is true.
- No claim that a consistent self-model is accurate.
- No claim that every thought is a controlled experiment or a well-posed query.
- No claim of observer potency, psychokinesis or libertarian free will.
- No claim that the qualia hypothesis is proved.

---

## 9. Falsification and next work

The finite claims can be checked in the existing `conscious_dynamics.py` model. The stronger claims
need:

1. a formal distinction between a thought token and its content query;
2. a formal update `B' = U(B,t)` whose accessibility class demonstrably changes;
3. an independent shared-closure test for model correction;
4. a pre-registered experiment distinguishing ordinary action, deeper closure and selection bias.

Until then, the correct status is **synthesis with a finite shadow and an explicit proof program**.
