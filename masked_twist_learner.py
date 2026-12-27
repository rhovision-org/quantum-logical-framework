#!/usr/bin/env python3
"""A small masked-prediction learner on closed twist histories (JEPA_QLF.md §5).

Part of the Quantum Logical Framework (QLF), README.md. Issue #455.

The world is the set of closed histories c ++ m, with context c and masked part m of four twists
each. One encoder embeds both, a linear predictor maps E(c) to E(m), and the loss is the squared
latent error plus a variance/covariance penalty on E (the VICReg form of anti-collapse, not SIGReg).
Nothing about the ledger is given to the learner.

What lean/QLF_LatentPrediction.lean proves about the exact case, and what is measured here:
  latent_predictable_iff    an exactly predictable latent is constant on each ledger class
                            -> `within`: share of the variance of E inside ledger classes
  gate_iff_refines_ledger   a latent can check closure iff it refines the ledger
                            -> `auc`: ranking closed above near-miss proposals by latent error
  collapse_predicts, unconstrained_only_collapse   -> the two controls

CRITERIA, fixed before the first full run, and must hold for every seed. Closed pairs and `within` use
words held out of training; for the registered `auc`, see CORRECTED below:
  T1  closed data, penalty on:   within < 0.05 and auc > 0.95
  T2  shuffled data, penalty on: 0.45 < auc < 0.55   (no closure, nothing to learn)
  T3  closed data, penalty off:  latent error < 1e-3 and total variance of E < 1e-2   (collapse)
Near misses differ from a closed proposal in one twist, so length and most of the content agree.

RESULT (default settings, three seeds): T1 FAILS, T2 and T3 pass. In T1 the check criterion holds
(auc 0.982 to 0.990) but 8 to 9 % of the latent variance stays inside ledger classes (criterion 5 %).
CORRECTED evaluation, added after review on PR #456, same models and closed pairs: the registered near
misses were 74 to 76 % training words, and ties counted for the closed side. With held-out near misses
and ties at one half, auc is 0.982 to 0.990 in T1 and 0.487 to 0.502 in T2 (coverage at least 99.7 %).
No verdict changes: T1 still fails, T2 and T3 still pass.
Post hoc, --steps 20000 brings one seed to 0.018 and leaves the other two at 0.08.
This is a toy: it shows whether gradient descent finds the ledger here, not that it does at scale.
"""
import argparse
import itertools

import numpy as np

STEP = np.array([[1, 0, 0, 0], [-1, 0, 0, 0], [0, 1, 0, 0], [0, -1, 0, 0],
                 [0, 0, 1, 0], [0, 0, -1, 0], [0, 0, 0, 1], [0, 0, 0, -1]])
L, HID, DIM = 4, 128, 8
WORDS = np.array(list(itertools.product(range(8), repeat=L)))
LEDGER = STEP[WORDS].sum(1)
KEY = ((LEDGER + L) * (2 * L + 1) ** np.arange(4)).sum(1)
NEG = ((-LEDGER + L) * (2 * L + 1) ** np.arange(4)).sum(1)
X = np.eye(8)[WORDS].reshape(len(WORDS), -1)


class Pairs:
    """Uniform closed pairs drawn from a set of word indices."""

    def __init__(self, idx):
        self.idx = idx[np.argsort(KEY[idx], kind="stable")]
        self.keys = KEY[self.idx]
        self.live = idx[np.searchsorted(self.keys, NEG[idx], "right")
                        > np.searchsorted(self.keys, NEG[idx], "left")]

    def draw(self, rng, n):
        c = rng.choice(self.live, n)
        lo = np.searchsorted(self.keys, NEG[c], "left")
        hi = np.searchsorted(self.keys, NEG[c], "right")
        return c, self.idx[lo + (rng.random(n) * (hi - lo)).astype(int)]


def encode(p, x):
    h = np.maximum(x @ p["W1"] + p["b1"], 0)
    return h, h @ p["W2"] + p["b2"]


def grads(p, xc, xm, lam):
    n = len(xc)
    hc, zc = encode(p, xc)
    hm, zm = encode(p, xm)
    r = zc @ p["P"] + p["q"] - zm
    gc, gm = 2 * r @ p["P"].T / n, -2 * r / n
    g = {"P": 2 * zc.T @ r / n, "q": 2 * r.sum(0) / n}
    loss = (r ** 2).sum(1).mean()
    if lam:                                   # push the covariance of each embedding to the identity
        for z, gz in ((zc, gc), (zm, gm)):
            a = z - z.mean(0)
            d = a.T @ a / n - np.eye(DIM)
            loss += lam * (d ** 2).sum()
            gz += lam * 4 * a @ d / n
    g.update({k: 0 for k in ("W1", "b1", "W2", "b2")})
    for x, h, gz in ((xc, hc, gc), (xm, hm, gm)):
        gh = (gz @ p["W2"].T) * (h > 0)
        g["W2"] = g["W2"] + h.T @ gz
        g["b2"] = g["b2"] + gz.sum(0)
        g["W1"] = g["W1"] + x.T @ gh
        g["b1"] = g["b1"] + gh.sum(0)
    return loss, g


def init(rng):
    return {"W1": rng.normal(0, (2 / (8 * L)) ** .5, (8 * L, HID)), "b1": np.zeros(HID),
            "W2": rng.normal(0, HID ** -.5, (HID, DIM)), "b2": np.zeros(DIM),
            "P": rng.normal(0, DIM ** -.5, (DIM, DIM)), "q": np.zeros(DIM)}


def train(rng, pairs, steps, lam, shuffle, batch=512, lr=2e-3):
    p = init(rng)
    m1 = {k: np.zeros_like(v) for k, v in p.items()}
    m2 = {k: np.zeros_like(v) for k, v in p.items()}
    for t in range(1, steps + 1):
        c, m = pairs.draw(rng, batch)
        if shuffle:
            m = rng.permutation(m)
        _, g = grads(p, X[c], X[m], lam)
        rate = lr * (1 - t / (steps + 1))
        for k in p:
            m1[k] = .9 * m1[k] + .1 * g[k]
            m2[k] = .999 * m2[k] + .001 * g[k] ** 2
            p[k] -= rate * (m1[k] / (1 - .9 ** t)) / (np.sqrt(m2[k] / (1 - .999 ** t)) + 1e-8)
    return p


def auc_score(good, bad):
    """Chance that a random `good` error is below a random `bad` one. A tie counts one half."""
    bad = np.sort(bad)
    below = np.searchsorted(bad, good, "left")
    upto = np.searchsorted(bad, good, "right")
    return 1 - (below + upto).sum() / (2 * len(good) * len(bad))


def neighbours(idx):
    """The 28 one-twist changes of each word in `idx`."""
    w = WORDS[idx]
    out = np.repeat(w[:, None], 7 * L, axis=1)
    j = np.arange(7 * L)
    out[:, j, j // 7] = (out[:, j, j // 7] + j % 7 + 1) % 8
    return (out * 8 ** np.arange(L - 1, -1, -1)).sum(2)


def held_misses(rng, m, held):
    """For each `m`, a uniform one-twist change that is itself held out. Returns the misses and a mask
    of the entries that have one."""
    is_held = np.zeros(len(WORDS), bool)
    is_held[held] = True
    near = neighbours(m)
    score = np.where(is_held[near], rng.random(near.shape), -1)
    pick = score.argmax(1)
    row = np.arange(len(m))
    return near[row, pick], score[row, pick] >= 0


def evaluate(rng, p, held, n=4000):
    """Held-out latent error, total variance, within-ledger variance share, and two near-miss AUCs.

    `auc` is the evaluation registered before the first run: its near misses may be training words, and
    a tie counts for the closed side. `auc_held` is the corrected one, added after review: near misses
    are held out too and a tie counts one half. Both use the same model and the same closed pairs."""
    c, m = Pairs(held).draw(rng, n)
    bad = WORDS[m].copy()
    pos = rng.integers(0, L, n)
    bad[np.arange(n), pos] = (bad[np.arange(n), pos] + rng.integers(1, 8, n)) % 8
    miss = (bad * 8 ** np.arange(L - 1, -1, -1)).sum(1)
    pred = encode(p, X[c])[1] @ p["P"] + p["q"]
    good_err = ((pred - encode(p, X[m])[1]) ** 2).sum(1)
    miss_err = ((pred - encode(p, X[miss])[1]) ** 2).sum(1)
    order = np.argsort(np.concatenate([good_err, miss_err]), kind="stable")
    rank = np.empty(2 * n)
    rank[order] = np.arange(1, 2 * n + 1)
    auc = 1 - (rank[:n].sum() - n * (n + 1) / 2) / n ** 2
    z = encode(p, X[held])[1]
    total = ((z - z.mean(0)) ** 2).sum()
    inside = sum(((z[KEY[held] == k] - z[KEY[held] == k].mean(0)) ** 2).sum()
                 for k in np.unique(KEY[held]))
    fresh, has = held_misses(np.random.default_rng(len(held)), m, held)
    fresh_err = ((pred - encode(p, X[fresh])[1]) ** 2).sum(1)
    return {"error": good_err.mean(), "variance": total / len(held), "within": inside / total,
            "auc": auc, "auc_held": auc_score(good_err[has], fresh_err[has]), "coverage": has.mean(),
            "miss_seen": 1 - np.isin(miss, held).mean()}


def passes(name, e, auc):
    """The registered criteria, with whichever AUC is given."""
    return {"T1": e["within"] < .05 and auc > .95, "T2": .45 < auc < .55,
            "T3": e["error"] < 1e-3 and e["variance"] < 1e-2}[name[:2]]


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--steps", type=int, default=6000)
    ap.add_argument("--seeds", type=int, default=3)
    a = ap.parse_args()
    runs = [("T1 closed, penalty on", 1.0, False), ("T2 shuffled, penalty on", 1.0, True),
            ("T3 closed, penalty off", 0.0, False)]
    for name, lam, shuffle in runs:
        ok = ok_held = True
        for seed in range(a.seeds):
            rng = np.random.default_rng(seed)
            perm = rng.permutation(len(WORDS))
            held, seen = perm[:len(perm) // 4], perm[len(perm) // 4:]
            e = evaluate(rng, train(rng, Pairs(seen), a.steps, lam, shuffle), held)
            ok &= passes(name, e, e["auc"])
            ok_held &= passes(name, e, e["auc_held"])
            print(f"{name:25s} seed {seed}  error {e['error']:.2e}  variance {e['variance']:.2e}  "
                  f"within {e['within']:.3f}  auc {e['auc']:.3f}  | corrected: auc {e['auc_held']:.3f}  "
                  f"coverage {e['coverage']:.4f}  (registered misses in training: {e['miss_seen']:.2f})")
        print(f"{name:25s} registered {'PASS' if ok else 'FAIL'}   "
              f"corrected {'PASS' if ok_held else 'FAIL'}\n", flush=True)


if __name__ == "__main__":
    main()
