"""Bounded event quotient discriminator for #296; no physical access claim."""
from collections import defaultdict
import json
from perspective_continuation_access import prefixes, MASKS, direct, terminal_phase
from twist_core import is_zfa, get_successor_twists, pauli_fold, calculate_action


def run():
    leaves = {}
    def walk(w):
        if w and is_zfa(w):
            leaves[w] = terminal_phase(pauli_fold(w))
            assert leaves[w] is not None
            return
        if len(w) < 6:
            for t in get_successor_twists(w[-1:]):
                walk(w + t)
    walk("")
    events = sorted(leaves)
    queries = [(p, name) for p in prefixes() for name in MASKS]
    signatures = {e: set() for e in events}
    access = []
    for i, (p, name) in enumerate(queries):
        mask = MASKS[name]
        observed = {e for e in events if e.startswith(p) and
                    len(e) - len(p) <= 3 and set(e[len(p):]) <= set(mask)}
        expected = {(p + s, phase) for s, phase in direct(p, mask)}
        assert {(e, leaves[e]) for e in observed} == expected, (p, name)
        access.append(observed)
        for e in observed:
            signatures[e].add(i)
    signatures = {e: frozenset(s) for e, s in signatures.items()}
    candidates = {
        "phase": lambda e: leaves[e],
        "length_phase": lambda e: (len(e), leaves[e]),
        "length_phase_ledger": lambda e: (len(e), leaves[e], calculate_action(e)),
        "prefix_suffix_sets": lambda e: (e[:3], len(e), *(frozenset(e[i:]) for i in (1,2,3))),
        "access_signature": lambda e: signatures[e],
        "identity": lambda e: e,
    }
    results = {}
    for name, key in candidates.items():
        groups = defaultdict(set)
        for e in events:
            groups[key(e)].add(e)
        mixed = [g for g in groups.values() if len({signatures[e] for e in g}) > 1]
        violating = 0
        witness = None
        for i, observed in enumerate(access):
            image = {key(e) for e in observed}
            lifted = set().union(*(groups[k] for k in image)) if image else set()
            extra = lifted - observed
            if extra:
                violating += 1
                if witness is None:
                    b = min(extra)
                    a = min(groups[key(b)] & observed)
                    witness = {"prefix": queries[i][0], "mask": queries[i][1],
                               "accessible": a, "false_positive": b,
                               "phases": [leaves[a], leaves[b]]}
        assert bool(mixed) == bool(violating), name
        results[name] = {"classes": len(groups), "mixed_classes": len(mixed),
                         "violating_queries": violating, "witness": witness}
    assert not results["access_signature"]["mixed_classes"]
    assert not results["prefix_suffix_sets"]["mixed_classes"]
    assert results["access_signature"]["classes"] <= results["prefix_suffix_sets"]["classes"]
    return {"events": len(events), "queries": len(queries),
            "incidence_comparisons": len(events)*len(queries),
            "direct_query_matches": len(queries), "access_pairs": sum(map(len, access)),
            "quotients": results,
            "scope": "bounded prefix/mask accessibility; physical face identity B-OPEN"}


if __name__ == "__main__":
    print(json.dumps(run(), indent=2, sort_keys=True))
