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
