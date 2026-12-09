"""Non-product joint closures of a nucleon word and a mediator.

Registered in data/entanglement_census_registration.md. Part of the Quantum Logical Framework (QLF),
see README.md.
"""
import itertools, json
import cross_length_census as c

WORDS = {'P': '>^/+', 'N': '>^+/+'}

def fold(w):
    k, lab = 0, 0
    for t in w:
        k, lab = c.TAB[(k, lab, t)]
    return k, lab

def fmul(a, b):
    dk, lab = c.pmul(a[1], b[1])
    return ((a[0] + b[0] + dk) % 4, lab)

def shuffles(u, v):
    if not u: return [v]
    if not v: return [u]
    return [u[0] + s for s in shuffles(u[1:], v)] + [v[0] + s for s in shuffles(u, v[1:])]

def main():
    out = {'registration': 'data/entanglement_census_registration.md', 'pairs': {}}
    for name, u in WORDS.items():
        au = c.act_vec(u)
        pairs = []
        for L in range(1, 8 - len(u) + 1):
            for m in itertools.product(c.TW.keys(), repeat=L):
                m = ''.join(m)
                if tuple(x + y for x, y in zip(au, c.act_vec(m))) != (0, 0, 0, 0):
                    continue
                base = fmul(fold(u), fold(m))
                eps = []
                for h in shuffles(u, m):
                    f = fold(h)
                    assert f[1] == base[1]
                    d = (f[0] - base[0]) % 4
                    assert d in (0, 2)
                    eps.append(1 if d == 0 else -1)
                am = c.act_vec(m)
                pairs.append({'m': m, 'N_m': am[0] + am[1] + am[2], 'n_shuffles': len(eps),
                              'n_minus': eps.count(-1), 'sum_eps': sum(eps)})
        out['pairs'][name] = pairs
        nonprod = [p for p in pairs if p['n_minus'] > 0]
        print(name, 'closing pairs', len(pairs), 'non-product', len(nonprod),
              'N_m values', sorted({p['N_m'] for p in pairs}),
              'sum_eps values', sorted({p['sum_eps'] for p in pairs}))
    json.dump(out, open('data/entanglement_census.json', 'w'), indent=1)

if __name__ == '__main__':
    main()
