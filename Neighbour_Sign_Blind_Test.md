# Neighbour-sign blind test

> Part of the [Quantum Logical Framework (QLF)](README.md). Home of magnetism: [Magnetism.md](Magnetism.md) (§2.8b holds the census this tests).

## 1. What is tested

[`neighbour_sign_census.py`](neighbour_sign_census.py) counts how two neighbouring atoms can exchange units. Its rule R1 is exclusion plus each atom keeping its own like-alignment (Hund). R1 says the pair prefers **opposite** orientation (antiferromagnetic) when the shell holds 5 units, and **like** orientation (ferromagnetic) for 1–4 and 6–9. R1 was fixed in [PR #401](https://github.com/rhovision-org/quantum-logical-framework/pull/401), and its five textbook cases were known then, so it has not been tested blind. This file is the blind test.

## 2. Pre-registration (frozen before any data row was read)

The commit that adds this file and [`neighbour_sign_blind_test.py`](neighbour_sign_blind_test.py) is the freezing point. The code between the `FROZEN` markers is the whole procedure. Results go in §3 in a later commit; the frozen code and this section are not changed after that.

**Data.** Court & Cole, *Auto-generated materials database of Curie and Néel temperatures via semi-supervised relationship extraction*, [Sci. Data 5, 180111 (2018)](https://www.nature.com/articles/sdata2018111), [figshare 5702740](https://springernature.figshare.com/articles/dataset/Materials_database_of_Curie_and_N_el_magnetic_phase_transition_temperatures/5702740), file `phase_transitions.csv`. It is text-mined from the literature, so labels are measured but noisy. Before freezing, only the column header and the totals of the `Type` column (28,482 Curie, 11,340 Néel records) were looked at.

**Labels.** Records are grouped by reduced formula. A compound with only Curie records is labelled *like*; one with only Néel records is labelled *opposite*; one with both is excluded.

**Which compounds are scored.** The formula must parse, have at least two elements, and contain exactly one of Ti, V, Cr, Mn, Fe, Co, Ni, Cu. It must contain no 4d/5d metal that commonly carries a moment (Nb, Mo, Tc, Ru, Rh, Pd, Ta, W, Re, Os, Ir, Pt), no lanthanide Ce–Yb and no actinide. The d count is the group number minus the oxidation state from pymatgen's most probable `oxi_state_guesses()` guess; it must be an integer from 1 to 9.

**Criteria.**

- **P1 (primary): direction.** The fraction labelled *opposite* is higher at d⁵ than at all other d counts, by a one-sided Fisher exact test at p < 0.01.
- **P2 (secondary): sign.** R1's accuracy (d⁵ → opposite, otherwise like) is strictly higher than the majority-class baseline on the same compounds.
- Also reported, with no pass mark: R0's accuracy (always opposite) and the per-d table.

**What a pass would and would not mean.** The census is a *direct* pair of atoms. Most scored compounds are insulators whose moments couple through a ligand (superexchange), so this tests whether the d-count sign carries over to a geometry the census does not model. That is an extrapolation. A pass supports "R1's d⁵ sign agrees with measured order" in this domain, and nothing about magnitudes, ordering temperatures or whether order forms. A failure is recorded as an exception to R1, not a refutation of the census.

**Known noise, stated in advance.**

- Ferrimagnets (antiparallel coupling) report Curie temperatures, so they are labelled *like*. Many are Fe³⁺ (d⁵) ferrites, so this noise works against P1.
- Text-mining errors; Curie–Weiss temperatures mistaken for ordering temperatures.
- Low-spin ions (for example Co³⁺, d⁶), which R1's maximal alignment does not model.
- Bond angle: the Goodenough–Kanamori rules make 90° bonds ferromagnetic for the same d count. R1 has no angle.
- Mixed valence that the oxidation guess resolves to a single integer state.

**Blindness.** The rule and the procedure are mechanical, so prior knowledge of textbook magnetism cannot move a prediction once frozen. No row of the dataset had been read when they were frozen.

## 3. Results

The freezing point is commit `0086171`. Run: `python3 neighbour_sign_blind_test.py phase_transitions.csv --json data/neighbour_sign_blind_test.json` (output in [`data/neighbour_sign_blind_test.json`](data/neighbour_sign_blind_test.json), every scored compound listed).

**One deviation from the frozen code.** The first run scored nothing, because the `Names` column holds a list of aliases, not one name. The fix keeps a record only when its parseable aliases give exactly one reduced formula. It is marked `DEVIATION` in the script. It was made after looking at that column's format and at three names, and before any label was read. Nothing else changed.

**312 compounds scored.** Excluded: 16,469 records with no parseable formula, 1,981 whose aliases disagree, 3,040 with another magnetic ion, 1,999 without exactly one 3d element, 1,044 with no oxidation guess, 467 compounds with both Curie and Néel records, and smaller groups (see the JSON).

| d count | like (Curie only) | opposite (Néel only) | opposite fraction |
|---|---|---|---|
| 1 | 8 | 7 | 0.47 |
| 2 | 13 | 7 | 0.35 |
| 3 | 12 | 24 | 0.67 |
| 4 | 9 | 10 | 0.53 |
| **5** | **19** | **64** | **0.77** |
| 6 | 13 | 21 | 0.62 |
| 7 | 7 | 31 | 0.82 |
| 8 | 16 | 19 | 0.54 |
| 9 | 9 | 23 | 0.72 |

- **P1 passes, narrowly.** Opposite at d⁵: 64 of 83 (0.77). Opposite elsewhere: 142 of 229 (0.62). One-sided Fisher p = 0.0083, against the 0.01 threshold.
- **P2 fails.** R1 is right on 48% of compounds; always answering "opposite" (the majority class, which is also R0) is right on 66%.
- **The per-d table shows why.** Opposite is the majority at d³, d⁵, d⁶, d⁷, d⁸ and d⁹, and d⁷ (0.82) is higher than d⁵. R1's "like everywhere except half filling" is wrong for most d counts in this domain. What survives is the weaker statement that d⁵ leans opposite more than the average.

**Verdict.** The sign half of R1 fails blind: in ligand-bridged compounds, opposite pairing is the default at most fillings, not only at half filling. The direction half (d⁵ is more opposite than the rest) agrees, at p = 0.0083 with a text-mined label set. This is an **exception** to R1, restricting its domain: the like sign off half filling is not supported outside direct metal pairs, where its only evidence remains the retrospective Fe, Co, Ni match. Two readings of the failure are open and were not tested here:

- the census has no ligand, and superexchange through a closed-shell ligand is known to favour antiparallel moments for most fillings (Anderson 1959);
- R0 (pure exclusion, always opposite) does as well as the majority baseline here, so for bridged pairs the simpler rule fits better.

Neither reading is promoted by this result, because both were formed after seeing it. A further blind test would freeze a census with a ligand between the two atoms before looking at new data.
