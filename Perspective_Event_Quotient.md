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

