#!/usr/bin/env python3
"""Build the Federated Wiki pages in fedwiki/ from the texts below.

Part of the Quantum Logical Framework (QLF); see Origin_Story.md.

Each page is fedWiki's own { title, story, journal } JSON. The journal is a
`create` followed by one `add` per item, so replaying it gives the story.
Item ids are 16 hex characters derived from the slug and position, and dates
are fixed, so a rebuild with unchanged text changes nothing. Writes
fedwiki/<slug>.json and fedwiki/system/sitemap.json, and checks that every
[[Link]] names a page in the set.

    python3 scripts/build_fedwiki.py
"""
import hashlib
import json
import re
from pathlib import Path

REPO = "https://github.com/rhovision-org/quantum-logical-framework/blob/main/"
QOS = "https://github.com/rhovision-org/quantum-os"
BASE_DATE = 1796083200000  # 2026-12-01T00:00:00Z, in ms


def ref(path, label=None):
    """A fedWiki external link to a file in the QLF repository."""
    return f"[{REPO}{path} {label or path}]"


def as_slug(title):
    """fedWiki's slug rule (wiki-client lib/wiki.coffee asSlug)."""
    return re.sub(r"[^A-Za-z0-9-]", "", re.sub(r"\s", "-", title)).lower()


P, M = "paragraph", "markdown"

PAGES = [
    ("Welcome Visitors", [
        (P, "Welcome to a working notebook on foundational physics, machine-checked proof, and "
            "collective intelligence, built on the " + ref("README.md", "Quantum Logical Framework (QLF)") + "."),
        (P, "The thread through all of it began in childhood with [[My Dad's Physics]]: no tiny "
            "geometric blocks, only quantum events, energy as inverse size, and everything waving "
            "like a clock."),
        (P, "Turning that intuition into proofs meant climbing [[The Ladder of Principles]]: keep the "
            "quantum of action fixed, let size and period scale with energy, and say at every step "
            "what is proved and what is still a bridge."),
        (M, "### Start exploring\n\n"
            "* [[My Dad's Physics]]: the seed, three rules learned as a child.\n"
            "* [[The Ladder of Principles]]: seven steps from events to gravity.\n"
            "* [[Kitada Local Time and Electrodynamic Closure]]: how local clocks come to share a world.\n"
            "* [[Why Space Is Not a Planck Lattice]]: what is granular in QLF, and what is priced out.\n"
            "* [[From Quantum Logic to Collective Intelligence]]: the same pattern in peer-to-peer tools."),
    ]),
    ("My Dad's Physics", [
        (P, "When I was a child, my dad taught me three rules about how the physical world works:"),
        (M, "1. **The only thing happening is quantum events.**\n"
            "2. **Energy is inverse size.**\n"
            "3. **Everything waves like a clock.**"),
        (P, "Take those three seriously and quantizing gravity by chopping empty space into "
            "Planck-length pixels looks backwards. If energy is inverse size (E·R = ħc) and every "
            "system carries its own clock (E·τ = ħ), everyday low-energy reality is not tiled out "
            "of Planck-scale bricks."),
        (M, "### What the rules became in QLF\n\n"
            "* **Quantum events** → closures. ZFA, equal and opposite quantum logical action with "
            "zero free energy, is QLF's one conjecture, and the histories it balances are the events.\n"
            "* **Energy is inverse size** → a closure of depth R has energy 1/R and is localized "
            "within its Compton radius. This is a bridge: an identification, stated and used, not "
            "derived.\n"
            "* **Everything waves like a clock** → a closure of depth R is a local clock with period "
            "R ticks, after Hitoshi Kitada's local times. See [[Kitada Local Time and Electrodynamic Closure]]."),
        (P, "It took years to see how many steps someone trained in continuum physics needs to "
            "follow that leap. Those steps are [[The Ladder of Principles]]. The full write-up is "
            + ref("Origin_Story.md") + "."),
    ]),
    ("The Ladder of Principles", [
        (P, "Seven steps from [[My Dad's Physics]] to QLF's results on spacetime, with no continuum "
            "or Planck grid smuggled in. Each step says what is proved. The formal, bottom-up order "
            "of QLF's principles is " + ref("Principle_Ladder.md") + "."),
        (M, "### 1. Events, not bricks\nThe primitive is the event: a history of twists that "
            "closes. Space is read off the closures, not a container they sit in."),
        (M, "### 2. Local time\nThere is no universal metronome. Each closure is a local clock whose "
            "period is its depth (Kitada's local times). See [[Kitada Local Time and Electrodynamic Closure]]."),
        (M, "### 3. Closure synchronizes clocks\nClocks share a world when they share closures. A "
            "joint closure is entanglement, and Coulomb's law is read as a count of joint closures; "
            "no event is ever charged."),
        (M, "### 4. The quantum of action belongs to the closure\nEvery closure carries one quantum "
            "of action at every depth, with no temperature in it. A low-energy closure is a deep "
            "one: the same quantum over a longer period and a larger region. Squeezing it into "
            "radius r costs energy at least ħc/r. Proved, no axioms (C41)."),
        (M, "### 5. Planck-localized closures are priced out\nA closure localized within one Planck "
            "length costs the Planck energy. Ordinary matter sits 79 to 123 orders of magnitude "
            "below the Planck energy density, and at room temperature the Boltzmann weight is "
            "exp(−4.7 × 10²⁹). See [[Why Space Is Not a Planck Lattice]]."),
        (M, "### 6. Gravity from delay\nQLF counts events and reads the stage off them. Newton's law "
            "is derived Verlinde-style, and the form of Einstein's equations follows Jacobson's local "
            "route, one local clock at a time. Linearized general relativity follows from equilibrium "
            "at every cell horizon, so *general relativity from delay* is derived at linear order "
            "and a well-supported conjecture beyond it."),
        (M, "### 7. The Law of Exceptions\n*No Planck-localized closure in ordinary space* is a "
            "restrictive law, so it has exceptions at greater capacity: near the Planck temperature, "
            "and at the point where a closure's Compton radius meets its Schwarzschild radius, the "
            "floor of horizons. They are rare because they are the histories with the fewest ways."),
    ]),
    ("Kitada Local Time and Electrodynamic Closure", [
        (P, "Steps 2 and 3 of [[The Ladder of Principles]]: how separate rhythms become one shared, "
            "measurable world without a background clock."),
        (M, "### Kitada's local time\n\nStandard physics often treats time as one parameter ticking "
            "everywhere. Hitoshi Kitada's theory of local times "
            "([https://arxiv.org/abs/gr-qc/9612043 gr-qc/9612043]) gives each local system its own "
            "proper time from its own dynamics, much closer to [[My Dad's Physics]]. QLF names the "
            "matching identity: a closure of depth R is a clock with period R ticks. "
            + ref("Kitada_Local_Time_GR.md") + " §3."),
        (M, "### Closure\n\nA clock alone is not a universe. Clocks share a world through closures "
            "where equal and opposite action balances:\n\n"
            "* **Shared closures.** A joint closure is entanglement; pairs, relays and phase transfer "
            "are proved in " + ref("lean/QLF_SharedReality.lean", "QLF_SharedReality") + ".\n"
            "* **Electrodynamics.** The electron is a closed periodic mode, charge is the residue of "
            "non-closure, no event is ever charged, and Coulomb's law is read as a count of joint "
            "closures (" + ref("lean/QLF_ElectronClosure.lean", "QLF_ElectronClosure") + ").\n"
            "* **Constructing delay.** Two clocks of different frequency take Δt = R/f to share a "
            "closure (" + ref("Frequency_Synchronization.md") + ").\n"
            "* **Gravity.** Newton's law from a holographic event count "
            "(" + ref("Gravity_From_Delay.md") + "), and the Einstein equations as each local "
            "clock's equation of state (Jacobson), derived at linear order from equilibrium at every "
            "cell horizon. The nonlinear theory is open."),
        (P, "Because energy is inverse size, low-energy closures span large regions and high-energy "
            "closures compress inward, which leads to [[Why Space Is Not a Planck Lattice]]."),
    ]),
    ("Why Space Is Not a Planck Lattice", [
        (P, "A common assumption is that because action comes in quanta of ħ, space must be tiled "
            "with Planck-length cells (ℓ_P ≈ 1.6 × 10⁻³⁵ m). QLF separates the two."),
        (M, "### What is granular\n\nThe step of QLF's walk is the Planck tick, and the smallest "
            "coherent closure sits at √2 Planck lengths, where its Compton radius meets its "
            "Schwarzschild radius (" + ref("Planck_Scale.md") + "). What QLF does not have is a "
            "background grid that space is made of: space is read off closures."),
        (M, "### 1. Action is fixed, size is free\n\nEvery closure carries one quantum of action "
            "whatever its depth or temperature. Since E·τ = ħ and E·R = ħc, a low-energy closure "
            "simply spans a long period and a large region. Counting events needs no Planck cells. "
            "Proved without axioms in QLF_ActionLocalization "
            "([https://github.com/rhovision-org/quantum-logical-framework/issues/369 issue #369])."),
        (M, "### 2. Energy\n\nConfining a closure within one Planck length costs the Planck energy "
            "(E_P ≈ 1.96 × 10⁹ J); the Planck energy density is ρ_P ≈ 4.6 × 10¹¹³ J/m³. Plain "
            "arithmetic on measured densities:\n\n"
            "* cosmic mean, about 8 × 10⁻¹⁰ J/m³: 123 orders of magnitude below;\n"
            "* water, about 9 × 10¹⁹ J/m³: 94 orders below;\n"
            "* nuclear matter, about 2 × 10³⁴ J/m³: 79 orders below."),
        (M, "### 3. Temperature\n\nOn the boiling-water scale θ = T / 373.15 K, the Planck "
            "temperature is θ_P ≈ 3.8 × 10²⁹. At 300 K a Planck-energy closure has Boltzmann weight "
            "exp(−4.7 × 10²⁹). Over all ~10²⁴⁶ Planck 4-cells in the observable universe's history, "
            "fewer than one is expected at any temperature below about T_P/566. The Boltzmann weight "
            "is borrowed physics, not yet derived from the census."),
        (P, "By the Law of Exceptions (" + ref("Law_Of_Exceptions.md") + "), the Planck scale still "
            "matters where capacity reaches it: the early universe and the floor of horizons. See "
            "[[The Ladder of Principles]] and [[From Quantum Logic to Collective Intelligence]]."),
    ]),
    ("From Quantum Logic to Collective Intelligence", [
        (P, "The pattern that gives nature no central clock also lets people and AI agents "
            "coordinate without central servers."),
        (M, "### One pattern in physics and software\n\nIn [[My Dad's Physics]] and "
            "[[The Ladder of Principles]], shared order comes from local clocks sharing balanced "
            "closures, not from a master controller. The same pattern runs these tools:\n\n"
            "* **[" + QOS + " QuantumOS]**: peer-to-peer rooms in the browser, a ZFA kernel in "
            "Rust/WASM, WebRTC transport, and capability tokens in place of accounts and servers.\n"
            "* **[https://github.com/rhovision-org/rhogov RhoGov]** and liquid democracy: authority "
            "delegated through verifiable local relationships.\n"
            "* **Federated Wiki**: a forkable knowledge commons where every reader can fork and "
            "remix a page. QuantumOS rooms keep fedWiki pages with every voice side by side (`/wiki`)."),
        (P, "In QLF a closure is a shared event (" + ref("Game_Theory_QLF.md", "game theory from QLF")
            + "), and the aim is humanity acting with collective intelligence. Return to "
            "[[Welcome Visitors]]."),
    ]),
]


def item_id(slug, i):
    return hashlib.sha256(f"{slug}/{i}".encode()).hexdigest()[:16]


def build(out_dir):
    titles = {t for t, _ in PAGES}
    sitemap = []
    for n, (title, story_spec) in enumerate(PAGES):
        slug = as_slug(title)
        t0 = BASE_DATE + n * 60_000
        story, journal = [], [{"type": "create", "item": {"title": title, "story": []}, "date": t0}]
        for i, (kind, text) in enumerate(story_spec):
            for link in re.findall(r"\[\[([^\]]+)\]\]", text):
                assert link in titles, f"{title}: [[{link}]] names no page"
            item = {"type": kind, "id": item_id(slug, i), "text": text}
            story.append(item)
            action = {"type": "add", "id": item["id"], "item": dict(item), "date": t0 + 1000 * (i + 1)}
            if i:
                action["after"] = story[i - 1]["id"]
            journal.append(action)
        page = {"title": title, "story": story, "journal": journal}
        (out_dir / f"{slug}.json").write_text(json.dumps(page, indent=2, ensure_ascii=False) + "\n")
        synopsis = re.sub(r"\[\[([^\]]+)\]\]", r"\1", story_spec[0][1])
        synopsis = re.sub(r"\[(\S+) ([^\]]+)\]", r"\2", synopsis)
        sitemap.append({"slug": slug, "title": title, "date": journal[-1]["date"], "synopsis": synopsis})
    (out_dir / "system").mkdir(exist_ok=True)
    (out_dir / "system" / "sitemap.json").write_text(json.dumps(sitemap, indent=2, ensure_ascii=False) + "\n")
    return sitemap


if __name__ == "__main__":
    out = Path(__file__).resolve().parent.parent / "fedwiki"
    out.mkdir(exist_ok=True)
    for row in build(out):
        print(f"fedwiki/{row['slug']}.json  {row['title']}")
