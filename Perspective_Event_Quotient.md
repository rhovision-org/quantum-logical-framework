# Event quotient compatibility with prefix accessibility (#296)

## Frozen protocol

Base: 9bb06aaf80d37d6a210838bb56ce2b66a8d95bde. Use the existing
Perspective_Causal_Identity and Perspective_Continuation_Accessibility
domains. Enumerate all first ZFA leaves through length 6, prefixes of
lengths 1--3, and at most 3 appended twists, with the existing successor
rule and four previously defined masks.

For a terminal word e, the Boolean access signature over all (prefix,mask)
queries is determined by prefix inclusion, remaining length at most 3,
and every remaining token belonging to the mask.

G1: Compare incidence with independent direct continuation enumeration
for every query, including terminal phase.
G2: Test quotients by phase, (length,phase), and (length,phase,signed ledger).
Report any mixed classes and concrete counterexamples. Do not assume failure.
G3: Group events by access signature; verify access is constant on each
class. Independently test whether (first three tokens, length, suffix
token sets after positions one, two and three) determines access.
Report compression and whether this candidate is strictly finer than
the signature quotient.
G4: Check for each candidate whether every query is a union of quotient
classes iff the quotient determines the access signature. Retain a
nonempty false-positive witness from lifting a mixed class back to events.

The signature quotient is coarsest for this fixed query family only.
No physical event equivalence, physical face ID, observer access, metric,
horizon count or entropy is derived.


## Result

Protocol: `0e373e673e191abd629e594fb10475a996f08c4e`.
Run `python3 perspective_event_quotient.py`; the retained result is
[data/perspective_event_quotient.json](data/perspective_event_quotient.json).

All 1,824 query sets match direct enumeration (including terminal phase),
over 1,248 terminal words and 2,276,352 event-query incidence comparisons.

| Quotient | Classes | Mixed classes | Queries with false positives |
|---|---:|---:|---:|
| Phase | 2 | 2 | 872 |
| Length and phase | 4 | 4 | 872 |
| Length, phase and signed ledger | 4 | 4 | 872 |
| Prefix and suffix-token sets | 528 | 0 | 0 |
| Access signature | 504 | 0 | 0 |
| Full word identity | 1248 | 0 | 0 |

For example, under the full mask and prefix up, the length-four,
phase +1 terminal words `^+v-` and `+/-\\` have the same zero signed
ledger but only the former is reachable. The second is a false positive
if the quotient class is lifted back wholesale. Every candidate's
mixed-class verdict agrees with direct saturation checks.

For any event set E and query family A, define s(e) = (1[e in Q]) over
Q in A. A quotient q preserves every query precisely when q(e)=q(f)
implies s(e)=s(f). Necessity follows by testing the distinguishing query;
sufficiency follows because every query is then a union of whole
q-fibers. Hence s is the coarsest such partition. This elementary
set-theoretic argument is not a new Lean theorem.

The prefix/suffix-set key is sufficient because it determines prefix
membership, remaining length and mask inclusion separately. It is strictly
finer than the access signature here. This equivalence preserves only
Boolean access, not terminal phase, multiplicity, identity or any other
observable unless it is separately included and tested. The physical
event quotient and causal access relation remain B-OPEN.

## Abstraction and refinement (review follow-up)

Lost information leaves an abstraction: a perspective's record denotes
the fiber of histories compatible with it, not a selected history.
Objective closures are not removed by their indistinguishability.
For a family A of Boolean queries, write s_A(e) for the tuple of their
answers and E_A for its image. Any record q sufficient for those queries
factors onto E_A: the map q(e) -> s_A(e) is well-defined, unique on the
image and surjective. Thus the fibers of s_A are the coarsest sufficient
partition relative to A. For A contained in B, restriction defines a
surjection E_B -> E_A, and for A contained in B contained in C the two
successive restrictions equal the direct restriction E_C -> E_A.

This is a finite model of the abstraction left by restricted access, not
a derivation of irreversible loss, a universal half-information law, or
a Bennett–Landauer cost. It preserves Boolean access only; phase,
multiplicity and interference-sensitive observables need separate
sufficiency conditions. No measurement changes the objective event set.

### Review follow-up protocol

The independent census in Jim's review of #354 is already known; this
is a retrospective replication, not a blind prediction. Preserve the
original frozen result and test unchanged. Enumerate the same first
closures and construct signatures directly from the continuation
enumerator. Count phase-mixed fibers of the access and prefix/suffix-set
partitions and refine access by terminal phase. Retain the two explicit
words from the review and check equality of their access signatures and
inequality of their phases. For a richer query family, add each leaf's
penultimate prefix with full mask and one-step horizon. Check that the
direct enumeration returns precisely the corresponding leaf, and that
the augmented signatures separate all leaves. Check restriction
surjectivity and composition for the nested families of full-mask
queries, original queries, and augmented queries. These are finite
checks, not general Lean proofs or physical access derivations.

### Follow-up result

Run `python3 perspective_event_abstraction.py`; see the separate
[retained result](data/perspective_event_abstraction.json) and
[regression](tests/test_perspective_event_abstraction.py).
The original 1,248 leaves and 1,824 queries reproduce the review counts.

| Record | Classes | Phase-mixed fibers |
|---|---:|---:|
| Full-mask queries only | 432 | not measured |
| Original access signature | 504 | 240 |
| Prefix and suffix-token sets | 528 | 216 |
| Access signature and terminal phase | 744 | 0 |
| Original queries plus one-step queries | 1248 | 0 (singleton fibers) |

The words `^^<vv>` and `^^<v>v` share the original Boolean signature
but have phases -1 and +1. The augmented phase record retains both
observables, not all interference or multiplicity data. The 1,248 added
one-step queries each isolate one leaf; the augmented family recovers
word identity on this finite domain. Restriction of the signature images
is surjective at both steps (1248 -> 504 -> 432), and the direct and
composed restrictions agree for every augmented signature.

The proposed general Lean gates (sufficiency, refinement, composition,
phase refinement, complete-prefix injectivity and joint transformation
of queries and histories) remain a separate formal follow-up.
The physically derived access relation, metric/horizon reconstruction
and cosmology remain B-OPEN; #296 is not closed.
