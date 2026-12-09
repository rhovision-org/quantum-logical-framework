"""Action-exchanging completer census, registered in data/merger_census_registration.md.

Part of the Quantum Logical Framework (QLF), see README.md.
"""
import itertools, json
import cross_length_census as c

P, N, E = '>^/+', '>^+/+', '^<v>+'

def add(a, b): return tuple(x + y for x, y in zip(a, b))
def qn(a): return a[0] + a[1] + a[2]          # N = net spatial count (act axes y, x, z)
def mixed(v): return (v[0] * v[1] + v[0] * v[2] + v[1] * v[2]) % 2 == 1
def l1(v): return sum(abs(x) for x in v)

def main():
    aP, aN, aE = c.act_vec(P), c.act_vec(N), c.act_vec(E)
    b = add(add(aP, aN), add(aP, add(aN, aN)))   # act D + act T
    words = [''.join(w) for L in range(1, 5) for w in itertools.product(c.TW.keys(), repeat=L)]
    assert len(words) == 4680
    # Q1: closing completers of the proton residue
    q1_closing = [m for m in words if add(aP, c.act_vec(m)) == (0, 0, 0, 0)]
    q1_N0 = [m for m in q1_closing if qn(c.act_vec(m)) == 0]
    # Q2-Q4: catalytic completers, grouped by act class
    classes = {}
    for m in words + [E]:
        classes.setdefault(c.act_vec(m), []).append(m)
    amp = {}
    for a in classes:
        v = add(b, a)
        n0 = l1(v)
        S = c.as_matrix_coeffs(c.stratum_sums(v, {n0})[n0])
        amp[a] = S
    rows = []
    for a, ms in sorted(classes.items()):
        v = add(b, a)
        rows.append({'act_m': a, 'N': qn(a), 'boundary': v, 'mixed': mixed(v), 'first_length': l1(v),
                     'amplitude': {k: list(x) for k, x in amp[a].items()}, 'lifted': bool(amp[a]),
                     'n_words': len(ms), 'example': min(ms, key=len)})
    q2 = [r for r in rows if r['N'] == 0 and r['lifted']]
    q3 = [r for r in rows if not r['mixed'] and not r['lifted']]
    q3_mixed_nonzero = [r for r in rows if r['mixed'] and r['lifted']]
    q4 = next(r for r in rows if r['act_m'] == aE)
    out = {'registration': 'data/merger_census_registration.md (commit 12f71cd)',
           'b': b, 'act_P': aP, 'act_N': aN, 'act_e': aE, 'n_words': len(words), 'n_classes': len(rows),
           'Q1_closing_completers': len(q1_closing), 'Q1_closing_with_N0': q1_N0,
           'Q2_lifting_classes_N0': [(r['act_m'], r['example'], r['n_words']) for r in q2],
           'Q3_unmixed_zero': [r['act_m'] for r in q3],
           'check_mixed_but_nonzero': [r['act_m'] for r in q3_mixed_nonzero],
           'Q4_electron': {'act': aE, 'mixed': q4['mixed'], 'lifted': q4['lifted']},
           'lifting_classes_total': sum(r['lifted'] for r in rows),
           'lifting_words_total': sum(r['n_words'] for r in rows if r['lifted'] and r['example'] != E),
           'rows': rows}
    json.dump(out, open('data/merger_census.json', 'w'), indent=1)
    for k in ('b', 'n_classes', 'Q1_closing_completers', 'Q1_closing_with_N0', 'Q3_unmixed_zero',
              'check_mixed_but_nonzero', 'Q4_electron', 'lifting_classes_total', 'lifting_words_total'):
        print(k, out[k])
    print('Q2 N=0 lifting classes:', len(q2), [(r['act_m'], r['example']) for r in q2][:12])

if __name__ == '__main__':
    main()
