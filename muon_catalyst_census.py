"""Lepton catalyst census, registered in data/muon_catalyst_registration.md before computing.

Part of the Quantum Logical Framework (QLF), see README.md.

A lepton bound in the D + T entrance is read as a closed loop that straddles the reaction: a
segment `a` (a cut of a cyclic rotation of the rung) runs with the entrance and the rest leaves with
the products. The entrance boundary becomes b + act(a). A cut lifts the D + T zero when the channel
amplitude at the first allowed length is nonzero; it is leptonic when N(a) = 0.
"""
import json
import cross_length_census as c
from merger_census import P, N, add, qn, mixed, l1

RUNGS = {'e': '^<v>', 'mu': '^^<vv>', 'tau': '^^</>vv\\'}
NEUTRINO = '^v'

def cuts(w):
    """Every (rotation, split) of w: yields (rotation index, j, segment)."""
    for r in range(len(w)):
        rot = w[r:] + w[:r]
        for j in range(1, len(w)):
            yield r, j, rot[:j]

_amp = {}
def amp(v):
    if v not in _amp:
        n0 = l1(v)
        _amp[v] = c.as_matrix_coeffs(c.stratum_sums(v, {n0})[n0])
    return _amp[v]

def survey(w, b):
    rows = []
    for r, j, a in cuts(w):
        va = c.act_vec(a)
        v = add(b, va)
        A = amp(v)
        rows.append({'rot': r, 'j': j, 'segment': a, 'act': va, 'N': qn(va), 'mixed': mixed(v),
                     'lifts': bool(A), 'leptonic': qn(va) == 0})
    return rows

def spatial(a): return a[:3]

def main():
    aP, aN = c.act_vec(P), c.act_vec(N)
    b = add(add(aP, aN), add(aP, add(aN, aN)))
    out = {'registration': 'data/muon_catalyst_registration.md', 'b': b}
    # M1: whole rungs
    m1 = {}
    for g, w in RUNGS.items():
        for tag, word in (('neutral', w), ('charged', w + '+')):
            v = add(b, c.act_vec(word))
            m1[f'{g}_{tag}'] = {'act': c.act_vec(word), 'mixed': mixed(v), 'lifts': bool(amp(v))}
    out['M1_whole_rungs'] = m1
    # M2, M3, M5
    per = {}
    for g, w in RUNGS.items():
        for tag, word in (('neutral', w), ('charged', w + '+')):
            rows = survey(word, b)
            good = [r for r in rows if r['leptonic'] and r['lifts']]
            per[f'{g}_{tag}'] = {
                'n_cuts': len(rows), 'n_leptonic_lifting': len(good),
                'fraction': f"{len(good)}/{len(rows)}",
                'leptonic_lifting_spatial_classes': sorted({spatial(r['act']) for r in good}),
                'leptonic_lifting_classes': sorted({r['act'] for r in good}),
                'shortest_leptonic_lifting': min((r['segment'] for r in good), key=len, default=None),
                'lifting_nonleptonic': len([r for r in rows if r['lifts'] and not r['leptonic']]),
                'unmixed_but_zero': len([r for r in rows if not r['mixed'] and not r['lifts']]),
                'mixed_but_nonzero': len([r for r in rows if r['mixed'] and r['lifts']]),
            }
    out['M2_M3_M5'] = per
    # M4: neutrino
    nrows = survey(NEUTRINO, b)
    out['M4_neutrino'] = {'n_cuts': len(nrows), 'any_lifts': any(r['lifts'] for r in nrows),
                          'segments': [(r['segment'], r['act'], r['mixed']) for r in nrows]}
    out['amplitudes_first_length'] = {str(k): {str(l): list(x) for l, x in v.items()}
                                      for k, v in sorted(_amp.items()) if v}
    json.dump(out, open('data/muon_catalyst_census.json', 'w'), indent=1)
    print('b =', b)
    print('M1', json.dumps(m1))
    for k, v in per.items():
        print(k, {x: v[x] for x in ('fraction', 'leptonic_lifting_spatial_classes',
                                     'shortest_leptonic_lifting', 'lifting_nonleptonic',
                                     'unmixed_but_zero', 'mixed_but_nonzero')})
    print('M4', out['M4_neutrino'])
    for k, v in out['amplitudes_first_length'].items():
        print('amp', k, v)

if __name__ == '__main__':
    main()
