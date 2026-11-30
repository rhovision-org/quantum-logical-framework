"""Retrospective finite replication of the #354 review; not a physical bridge."""
from collections import defaultdict
import json

from perspective_continuation_access import MASKS, direct, prefixes, terminal_phase
from twist_core import get_successor_twists, is_zfa, pauli_fold


def run():
    leaves = {}

    def walk(word):
        if word and is_zfa(word):
            leaves[word] = terminal_phase(pauli_fold(word))
            assert leaves[word] is not None
            return
        if len(word) < 6:
            for token in get_successor_twists(word[-1:]):
                walk(word + token)

    walk("")
    events = sorted(leaves)
    original = {(p, name, 3) for p in prefixes() for name in MASKS}
    full = {q for q in original if q[1] == "full"}
    added = {(e[:-1], "full", 1) for e in events}
    signatures = {e: set() for e in events}
    for p, name, horizon in sorted(original | added):
        for suffix, phase in direct(p, MASKS[name], horizon):
            e = p + suffix
            assert e in leaves and leaves[e] == phase
            signatures[e].add((p, name, horizon))
    for e in events:
        q = (e[:-1], "full", 1)
        assert direct(q[0], MASKS["full"], 1) == {(e[-1], leaves[e])}
        assert q in signatures[e]

    def sig(e, family):
        return frozenset(signatures[e] & family)

    def groups(key):
        result = defaultdict(list)
        for e in events:
            result[key(e)].append(e)
        return result

    access = groups(lambda e: sig(e, original))
    prefix = groups(lambda e: (e[:3], len(e),
                              *(frozenset(e[i:]) for i in (1, 2, 3))))
    refined = groups(lambda e: (sig(e, original), leaves[e]))

    def mixed_phase(partition):
        return sum(len({leaves[e] for e in g}) > 1 for g in partition.values())

    a, b = "^^<vv>", "^^<v>v"
    assert sig(a, original) == sig(b, original)
    assert leaves[a] != leaves[b]
    assert all(len({sig(e, original) for e in g}) == 1 for g in prefix.values())
    assert mixed_phase(refined) == 0
    families = [full, original, original | added]
    images = [{sig(e, f) for e in events} for f in families]
    assert {s & full for s in images[1]} == images[0]
    assert {s & original for s in images[2]} == images[1]
    assert all((s & original) & full == s & full for s in images[2])
    assert len(images[2]) == len(events)
    return {
        "events": len(events),
        "original_queries": len(original),
        "access_classes": len(access),
        "prefix_suffix_classes": len(prefix),
        "access_phase_mixed_classes": mixed_phase(access),
        "prefix_suffix_phase_mixed_classes": mixed_phase(prefix),
        "access_plus_phase_classes": len(refined),
        "phase_witness": {"words": [a, b], "phases": [leaves[a], leaves[b]],
                          "equal_boolean_signature": True},
        "one_step_queries": len(added),
        "augmented_classes": len(images[2]),
        "nested_family_classes": [len(i) for i in images],
        "restriction_surjectivity_and_composition": True,
        "scope": "retrospective bounded replication; physical accessibility B-OPEN",
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2, sort_keys=True))
