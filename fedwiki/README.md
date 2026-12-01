# QLF origin story as Federated Wiki pages

Part of the [Quantum Logical Framework (QLF)](../README.md). The story these pages tell, with the status of each step, is [`Origin_Story.md`](../Origin_Story.md).

Six pages in [Federated Wiki](http://fed.wiki.org)'s own `{ title, story, journal }` JSON, plus [`system/sitemap.json`](system/sitemap.json):

| Page | File |
|---|---|
| Welcome Visitors | [`welcome-visitors.json`](welcome-visitors.json) |
| My Dad's Physics | [`my-dads-physics.json`](my-dads-physics.json) |
| The Ladder of Principles | [`the-ladder-of-principles.json`](the-ladder-of-principles.json) |
| Kitada Local Time and Electrodynamic Closure | [`kitada-local-time-and-electrodynamic-closure.json`](kitada-local-time-and-electrodynamic-closure.json) |
| Why Space Is Not a Planck Lattice | [`why-space-is-not-a-planck-lattice.json`](why-space-is-not-a-planck-lattice.json) |
| From Quantum Logic to Collective Intelligence | [`from-quantum-logic-to-collective-intelligence.json`](from-quantum-logic-to-collective-intelligence.json) |

**Do not edit the JSON by hand.** The texts live in [`scripts/build_fedwiki.py`](../scripts/build_fedwiki.py); run `python3 scripts/build_fedwiki.py` to rebuild. Each journal is a `create` and one `add` per item, so it replays to the story; item ids and dates are fixed, so an unchanged rebuild changes nothing. Slugs follow fedWiki's rule, and the script checks every `[[Link]]` names a page in the set.

## Using them

- **A fedWiki server:** copy the files, without the `.json` extension, into the wiki's `pages/` folder.
- **A static fedWiki site:** serve this folder at a site root, so a page is at `<site>/<slug>.json` and the sitemap at `<site>/system/sitemap.json`.
- **A [quantum-os](https://github.com/rhovision-org/quantum-os) room:** `/wiki import` with no address, then pick a file. Import by address expects a page at a site root (`site/slug.json`), so the copies GitHub Pages serves under `/quantum-logical-framework/fedwiki/` cannot yet be imported by URL; that, and importing a whole site from its sitemap, are proposed in a quantum-os issue.
