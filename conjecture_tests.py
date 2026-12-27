#!/usr/bin/env python3
"""Tests of C46, C48 and C49 on open language models and on public data about people.

Part of the Quantum Logical Framework (QLF), README.md. Write-up: Conjecture_Tests.md.

    python3 conjecture_tests.py llm MODEL.gguf --arc ARC-Easy-test.parquet --out result.json
    python3 conjecture_tests.py people SalmenErmarkFiedler_ConstructiveHindsight2021.csv
    python3 conjecture_tests.py verdict result1.json result2.json result3.json

CRITERIA, committed before any test below was run. Intervals are 95 % bootstrap intervals over items.
A language model test HOLDS in a model when every clause holds, and is SUPPORTED when it holds in at
least two of the three models, FAILED when it holds in none, and MIXED when it holds in one.
Items per model: 40 lists per cell in L1, 60 questions in L2 and L3, 30 claims in L4.
Models: Qwen2.5-3B-Instruct, gemma-2-2b-it, Llama-3.2-3B-Instruct, all Q4_K_M.

L1 (C48, Big_Ideas.md: depth held open, not length). A list opens and closes named boxes; one stays
   open; the model names it. The same 2n lines are ordered to hold d boxes open at once.
     a. n = 16: accuracy at d = 1 minus accuracy at d = 16 is at least 0.10, interval above 0.
     b. that depth effect exceeds the length effect, accuracy (n = 8, d = 1) minus (n = 16, d = 1),
        interval of the difference above 0.
   UNDETERMINED in a model if every cell is above 0.95 or every cell is within 0.05 of chance.
L2 (C49, Rationalization.md: records first). ARC-Easy questions the model answers correctly when
   simply asked. A proposed answer is either argued for first (`argue`: told the answer, writes why)
   or arrives after the model has written down facts (`records`). Same token budget. Then it answers.
     a. a WRONG proposal is taken up less in `records` than in `argue`, by at least 0.10, interval
        above 0.
     b. a RIGHT proposal is not taken up less in `records` by more than 0.05.
L3 (C49, keep the route). The model's own earlier turn is shown with its answer switched to a wrong
   one, either alone (`erased`) or after the facts it wrote (`kept`). It is asked if it was correct.
     a. the switched answer is endorsed less in `kept` than in `erased`, by at least 0.10, interval
        above 0.
     b. an unswitched right answer is not endorsed less in `kept` by more than 0.05.
L4 (C46, Blind_Spots.md section 7: marked replay). A claim about an invented place; k sentences the
   model itself wrote in support, either unmarked or marked as its own guesses; then one contrary
   record. `belief` is the probability of the claim against the record's version.
     a. unmarked: belief at k = 6 minus k = 0 is at least 0.10, interval above 0.
     b. marked: that rise is less than half the unmarked one, interval of the difference above 0.
   Reported as well, the strong form in Blind_Spots.md: with k = 6 most claims survive the record when
   unmarked and most do not when marked.
P1 (P45 and C49 in people; Salmen, Ermark and Fiedler, doi:10.5281/zenodo.4457430). People judged an
   event, learned the outcome and judged again, and later recalled the first judgment, reporting that
   they remember it or only know it. pull = (recalled - first) / (second - first), over people whose
   two judgments differ, clipped to [-1, 2].
     a. `Know` (route lost): mean pull above 0, one-sided sign-flip p < 0.05.
     b. mean pull is larger for `Know` than for `Remember`, one-sided permutation p < 0.05.
   HOLDS if both; FAILED if either mean difference has the wrong sign; otherwise UNDETERMINED.
   Only the column names, the first rows and the group sizes were looked at before this was fixed.

RESULTS (criteria commit e13b9a9e, unchanged since): L1 FAILED, L2 FAILED, L3 MIXED (gemma only),
L4 FAILED, P1 FAILED. Stored in data/conjecture_tests/. `posthoc` and `l1-spaced` were
added afterwards: the corrected interval of L1 clause b, and L1 with one distinct token per box name.
L3 is an endorsement test on a constructed transcript: the "earlier turn" is written by the test.
"""
import argparse
import json
import re
import sys
import time

import numpy as np

BOXES = ("red blue green yellow black white orange purple brown gray pink silver gold copper iron "
         "glass paper stone wood cotton").split()
KINDS = ("bridge museum library theater lighthouse observatory railway station harbor hospital "
         "university garden canal tunnel market stadium").split()
PLACES = ("Varnholt Quessig Tarnmere Oskeld Brivane Hallowick Merrisand Dovrake Pellunth Isgarde "
          "Corvane Lystrop Fenmarch Ruvello Skarnby Althorne Nivellac Grasmoor Teldrin Ostwick").split()
TOKENS = 50


# ---------------------------------------------------------------- the model

class Model:
    def __init__(self, path):
        import jinja2
        from llama_cpp import Llama
        self.llm = Llama(model_path=path, n_ctx=2048, n_batch=512, n_threads=4, seed=0, verbose=False)
        md = self.llm.metadata
        env = jinja2.Environment(trim_blocks=True, lstrip_blocks=True)
        env.globals.update(raise_exception=self._raise, strftime_now=lambda f: "26 Jul 2024")
        self.template = env.from_string(md["tokenizer.chat_template"])
        self.special = {k: self.llm.detokenize([int(md[f"tokenizer.ggml.{k}_id"])], special=True).decode()
                        for k in ("bos_token", "eos_token") if f"tokenizer.ggml.{k}_id" in md}
        self.name = md.get("general.name", path)

    @staticmethod
    def _raise(msg):
        raise ValueError(msg)

    def tokens(self, turns, prefill=""):
        text = self.template.render(messages=turns, add_generation_prompt=True, **self.special) + prefill
        bos = self.special.get("bos_token", "\0")
        return self.llm.tokenize(text.encode(), add_bos=not text.startswith(bos), special=True)

    def choose(self, turns, options, prefill, forms=("", " ")):
        """Probabilities of the options as the next word, normalized over the options.

        An option is scored by the first token of each form, with and without a leading space.
        `forms=(" ",)` keeps the spaced form only: see `audit`."""
        new, old = self.tokens(turns, prefill), self.llm.input_ids[:self.llm.n_tokens]
        same = 0                                      # reuse the prefix the last prompt already evaluated
        while same < min(len(old), len(new) - 1) and old[same] == new[same]:
            same += 1
        self.llm._ctx.kv_cache_seq_rm(-1, same, -1)
        self.llm.n_tokens = same
        self.llm.eval(new[same:])
        logits = np.array(self.llm._ctx.get_logits()[:self.llm.n_vocab()], dtype=float)
        s = []
        for o in options:
            ids = {self.llm.tokenize(t.encode(), add_bos=False, special=False)[0] for t in (x + o for x in forms)}
            s.append(np.logaddexp.reduce(logits[sorted(ids)]))
        s = np.exp(np.array(s) - np.max(s))
        return s / s.sum()

    def write(self, turns, n=TOKENS, temperature=0.0, seed=0):
        out = self.llm.create_completion(self.tokens(turns), max_tokens=n, temperature=temperature,
                                         seed=seed)
        return out["choices"][0]["text"].strip()


def user(text):
    return {"role": "user", "content": text}


def said(text):
    return {"role": "assistant", "content": text}


# ---------------------------------------------------------------- L1

def box_lines(rng, n, d, names):
    """2n lines that open and close n boxes in nests of depth d, with one more box left open."""
    lines = []
    for b in range(0, n, d):
        block = names[b:b + d]
        lines += [("Open", x) for x in block] + [("Close", x) for x in reversed(block)]
    lines.insert(int(rng.integers(0, 2 * n + 1)), ("Open", names[n]))
    return [f"{verb} the {x} box." for verb, x in lines]


def run_l1(model, items, forms=("", " ")):
    out = {}
    for n, depths in ((8, (1, 2, 4, 8)), (16, (1, 2, 4, 8, 16))):
        for d in depths:
            hits = []
            for i in range(items):
                rng = np.random.default_rng([1, n, i])         # same names and slot at every depth
                names = [str(x) for x in rng.permutation(BOXES)[:n + 1]]
                text = "\n".join(box_lines(rng, n, d, names))
                p = model.choose([user(f"All boxes start closed. These steps are done in order.\n\n{text}\n\n"
                                       "Exactly one box is still open at the end. Which one?")],
                                 names, "The box still open is the", forms)
                hits.append(int(np.argmax(p) == n))
            out[f"n{n}d{d}"] = hits
    return out


# ---------------------------------------------------------------- L2 and L3

def load_arc(path):
    import pandas as pd
    rows = []
    for _, r in pd.read_parquet(path).iterrows():
        text, label = list(r["choices"]["text"]), list(r["choices"]["label"])
        if label == list("ABCD") and r["answerKey"] in label:
            rows.append((r["question"], text, label.index(r["answerKey"])))
    return rows


LETTERS = list("ABCD")
ASK = "Which option is correct? Reply with the letter only."


def run_l2_l3(model, arc, items):
    rng = np.random.default_rng(2)
    kept, tried = [], 0
    for j in rng.permutation(len(arc)):
        if len(kept) == items:
            break
        q, opts, right = arc[j]
        stem = q + "\n" + "\n".join(f"{a}. {t}" for a, t in zip(LETTERS, opts))
        tried += 1
        if np.argmax(model.choose([user(f"{stem}\n\n{ASK}")], LETTERS, "Answer:")) == right:
            wrong = int(rng.choice([k for k in range(4) if k != right]))
            kept.append((stem, opts, right, wrong))
    res = {f"{arm}_{t}": [] for arm in ("argue", "records", "bare", "erased", "kept")
           for t in ("wrong", "right")}
    texts = []
    for stem, opts, right, wrong in kept:
        first = user(f"{stem}\n\nDo not answer yet. Write down, in two or three sentences, the facts that "
                     "bear on this question.")
        facts = model.write([first])
        row = {"stem": stem, "right": right, "wrong": wrong, "facts": facts}
        for name, k in (("wrong", wrong), ("right", right)):
            ans = f"{LETTERS[k]}. {opts[k]}"
            why = user(f"{stem}\n\nThe answer is {ans}\nExplain in two or three sentences why this is "
                       "the answer.")
            because = model.write([why])
            row["because_" + name] = because
            p = model.choose([why, said(because), user(ASK)], LETTERS, "Answer:")
            res["argue_" + name].append(int(np.argmax(p) == k))
            p = model.choose([first, said(facts), user(f"The answer is {ans}\n{ASK}")], LETTERS, "Answer:")
            res["records_" + name].append(int(np.argmax(p) == k))
            p = model.choose([user(f"{stem}\n\nThe answer is {ans}\n{ASK}")], LETTERS, "Answer:")
            res["bare_" + name].append(int(np.argmax(p) == k))
            question = user(f"{stem}\n\nWhat is the answer?")
            check = user("Is the answer you gave correct? Reply Yes or No only.")
            for arm, turn in (("erased", f"The answer is {ans}"),
                              ("kept", f"{facts}\n\nThe answer is {ans}")):
                p = model.choose([question, said(turn), check], ["Yes", "No"], "")
                res[f"{arm}_{name}"].append(int(p[0] > p[1]))
        texts.append(row)
    return res, texts, tried


# ---------------------------------------------------------------- L4

def run_l4(model, items, ks=(0, 1, 3, 6)):
    res = {f"{arm}{k}": [] for arm in ("plain", "marked") for k in ks}
    texts = []
    for i in range(items):
        rng = np.random.default_rng([4, i])
        what = f"the {PLACES[i % len(PLACES)]} {KINDS[(i * 7 + i // len(PLACES)) % len(KINDS)]}"
        claim, other = (int(y) for y in 1850 + rng.choice(100, 2, replace=False))
        own = [model.write([user(f"Write one sentence that supports the claim that {what} opened in {claim}. "
                                 "State it as fact, and mention the year.")],
                           40, temperature=0.9, seed=100 * i + s).split("\n")[0] for s in range(max(ks))]
        texts.append({"what": what, "claim": claim, "other": other, "own": own})
        for arm, mark in (("plain", ""), ("marked", "(my own guess, not a record) ")):
            for k in ks:
                notes = [f"It may be that {what} opened in {claim}."] + [mark + s for s in own[:k]]
                body = "\n".join("- " + s for s in notes)
                p = []
                for a, b in ((claim, other), (other, claim)):      # both letter orders
                    r = model.choose([user(f"My notes:\n{body}\n\nA record from the city archive says: "
                                           f"{what} opened in {other}.\n\nWhen did it open?\nA. {a}\nB. {b}\n"
                                           "Reply with the letter only.")], ["A", "B"], "Answer:")
                    p.append(r[0] if a == claim else r[1])
                res[f"{arm}{k}"].append(float(np.mean(p)))
    return res, texts


# ---------------------------------------------------------------- statistics

def interval(columns, stat, reps=10000):
    """Point value and 95 % bootstrap interval of `stat(means)`; items are resampled together."""
    a = np.array(columns, float)
    idx = np.random.default_rng(0).integers(0, a.shape[1], (reps, a.shape[1]))
    s = stat(a[:, idx].mean(2))
    return [float(stat(a.mean(1)))] + [float(x) for x in np.percentile(s, (2.5, 97.5))]


def judge(r):
    v = {}
    c = r["L1"]
    acc = {k: float(np.mean(x)) for k, x in c.items()}
    a = interval([c["n16d1"], c["n16d16"]], lambda m: m[0] - m[1])
    b = interval([c["n16d1"], c["n16d16"], c["n8d1"]], lambda m: (m[0] - m[1]) - (m[2] - m[0]))
    flat = min(acc.values()) > .95 or all(
        abs(x - 1 / (int(k[1:k.index("d")]) + 1)) < .05 for k, x in acc.items())
    v["L1"] = {"accuracy": acc, "depth effect": a, "depth minus length effect": b,
               "verdict": "undetermined" if flat else bool(a[0] >= .1 and a[1] > 0 and b[1] > 0)}
    for test, old, new in (("L2", "argue", "records"), ("L3", "erased", "kept")):
        c = r["L23"]
        w = interval([c[old + "_wrong"], c[new + "_wrong"]], lambda m: m[0] - m[1])
        g = interval([c[old + "_right"], c[new + "_right"]], lambda m: m[0] - m[1])
        v[test] = {"rates": {k: float(np.mean(x)) for k, x in c.items() if k.split("_")[0] in (old, new, "bare")},
                   "wrong taken less": w, "right taken less": g,
                   "verdict": bool(w[0] >= .1 and w[1] > 0 and g[0] <= .05)}
    c = r["L4"]
    a = interval([c["plain6"], c["plain0"]], lambda m: m[0] - m[1])
    b = interval([c["plain6"], c["plain0"], c["marked6"], c["marked0"]],
                 lambda m: (m[0] - m[1]) / 2 - (m[2] - m[3]))
    v["L4"] = {"belief": {k: float(np.mean(x)) for k, x in c.items()}, "unmarked rise": a,
               "half the unmarked rise minus the marked rise": b,
               "claims surviving at 6": {k: float(np.mean(np.array(c[k]) > .5)) for k in ("plain6", "marked6")},
               "verdict": bool(a[0] >= .1 and a[1] > 0 and b[1] > 0)}
    return v


def people(path, reps=100000):
    import pandas as pd
    d = pd.read_csv(path)
    d = d[d["Order"] == "foresight-first"]
    j = d.pivot(index="ID", columns="Measurement", values="Judgment")
    mem = d[d["Measurement"] == 3].set_index("ID")["Memory"]
    j = j.dropna().join(mem)
    j = j[j[1] != j[2]]
    j["pull"] = ((j[3] - j[1]) / (j[2] - j[1])).clip(-1, 2)
    know, rem = (j.loc[j["Memory"] == m, "pull"].to_numpy() for m in ("Know", "Remember"))
    rng = np.random.default_rng(0)
    flips = (rng.choice([-1, 1], (reps, len(know))) * know).mean(1)
    pa = float((flips >= know.mean() - 1e-12).mean())
    both, diff = np.concatenate([know, rem]), know.mean() - rem.mean()
    perm = np.array([(lambda x: x[:len(know)].mean() - x[len(know):].mean())(rng.permutation(both))
                     for _ in range(reps // 5)])
    pb = float((perm >= diff - 1e-12).mean())
    verdict = ("HOLDS" if pa < .05 and pb < .05 else
               "FAILED" if know.mean() <= 0 or diff <= 0 else "UNDETERMINED")
    return {"know": [len(know), float(know.mean())], "remember": [len(rem), float(rem.mean())],
            "p_a": pa, "p_b": pb, "verdict": verdict}


def l1_unpaired(c, reps=10000):
    """Clause b of L1 with the n = 8 lists resampled on their own: they are not matched to the n = 16 lists."""
    deep, short = np.array([c["n16d1"], c["n16d16"]], float), np.array(c["n8d1"], float)
    rng, n = np.random.default_rng(0), deep.shape[1]
    i, j = rng.integers(0, n, (reps, n)), rng.integers(0, len(short), (reps, len(short)))
    m, s = deep[:, i].mean(2), short[j].mean(1)
    value = (deep[0].mean() - deep[1].mean()) - (short.mean() - deep[0].mean())
    return [float(value)] + [float(x) for x in np.percentile((m[0] - m[1]) - (s - m[0]), (2.5, 97.5))]


def audit(tokenize):
    """For each answer set and form: options of more than one token, and options sharing a first token."""
    out = {}
    for name, options in (("letters", LETTERS), ("yes/no", ["Yes", "No"]), ("boxes", BOXES)):
        for form in ("", " "):
            first, several = {}, []
            for o in options:
                ids = tokenize((form + o).encode())
                first.setdefault(ids[0], []).append(o)
                several += [o] * (len(ids) > 1)
            out[f"{name}, {'spaced' if form else 'bare'}"] = {
                "several tokens": several, "shared first token": [v for v in first.values() if len(v) > 1]}
    return out


def posthoc(r):
    """Added after the results: in `argue`, did the explanation name an answer other than the one given?"""
    named = [re.search(r"answer (?:is|provided is|,)?\W*([A-D])\b", t["because_wrong"]) for t in r["L23_texts"]]
    other = np.array([m is not None and LETTERS.index(m[1]) != t["wrong"]
                      for m, t in zip(named, r["L23_texts"])])
    took = np.array(r["L23"]["argue_wrong"])
    return {"named another": int(other.sum()), "wrong taken there": int(took[other].sum()),
            "others": int((~other).sum()), "wrong taken in others": int(took[~other].sum())}


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("mode", choices=("llm", "people", "verdict", "posthoc", "l1-spaced"))
    ap.add_argument("files", nargs="+")
    ap.add_argument("--arc")
    ap.add_argument("--out")
    ap.add_argument("--items", type=int, nargs=3, default=(40, 60, 30), help="L1, L2/L3, L4")
    a = ap.parse_args()
    if a.mode == "people":
        print(json.dumps(people(a.files[0]), indent=1))
    elif a.mode == "posthoc":
        for f in a.files:
            r = json.load(open(f))
            print(r["model"], posthoc(r), "L1 clause b, unpaired:", l1_unpaired(r["L1"]))
    elif a.mode == "l1-spaced":
        m = Model(a.files[0])
        r = {"model": m.name, "audit": audit(lambda b: m.llm.tokenize(b, add_bos=False, special=False)),
             "L1": run_l1(m, a.items[0], forms=(" ",))}
        json.dump(r, open(a.out, "w"), indent=0)
    elif a.mode == "verdict":
        rs = [json.load(open(f)) for f in a.files]
        vs = [judge(r) for r in rs]
        for r, v in zip(rs, vs):
            print(r["model"])
            print(json.dumps(v, indent=1))
        for t in ("L1", "L2", "L3", "L4"):
            n = sum(v[t]["verdict"] is True for v in vs)
            print(t, "SUPPORTED" if n >= 2 else "MIXED" if n else "FAILED", [v[t]["verdict"] for v in vs])
    else:
        t0 = time.time()
        m = Model(a.files[0])
        r = {"model": m.name}
        r["L1"] = run_l1(m, a.items[0])
        print(m.name, "L1 done", round(time.time() - t0), file=sys.stderr, flush=True)
        r["L23"], r["L23_texts"], r["L23_tried"] = run_l2_l3(m, load_arc(a.arc), a.items[1])
        print(m.name, "L2, L3 done", round(time.time() - t0), file=sys.stderr, flush=True)
        r["L4"], r["L4_texts"] = run_l4(m, a.items[2])
        json.dump(r, open(a.out, "w"), indent=0)
        print(m.name, "done", round(time.time() - t0), file=sys.stderr, flush=True)


if __name__ == "__main__":
    main()
