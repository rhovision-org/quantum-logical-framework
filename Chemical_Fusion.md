# Chemical Fusion: can chemical organization take part in a nuclear closure?

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

**Status.** A research program with its algebraic gates proved and its coupling derived. CH0–CH2 are
theorems in [`lean/QLF_ChemicalCoupling.lean`](lean/QLF_ChemicalCoupling.lean); CH4, the coupling the
twist algebra gives two strands, is derived in [`lean/QLF_CrossCoupling.lean`](lean/QLF_CrossCoupling.lean)
(§8). CH3 is evaluated on the representations the repository already has, and stops at one named gap
([`lean/QLF_ChemicalRepresentation.lean`](lean/QLF_ChemicalRepresentation.lean), §9). Colour-blind
coupling is proved gauge-only ([`lean/QLF_ColourBlindCoupling.lean`](lean/QLF_ColourBlindCoupling.lean),
§15), and CH6 is worked as a rogue wave ([`lean/QLF_RogueFocusing.lean`](lean/QLF_RogueFocusing.lean),
§16–§17). None of the modules has an axiom. CH5 is proved (§18); CH7 and CH8, which carry the physics, are open; CH6 is decided for colour-blind chemistry (§17). No fusion-enabling chemistry is claimed, and no fusion number is registered.

## 1. The question

[`Fusion.md`](Fusion.md) §3d turns the cold-fusion question around: instead of explaining palladium
after the fact, ask which chemical organization the closure requirements would select, and predict
its nuclear response before measuring it. The sharper form is a cooperative-closure question
([`Cooperative_Intelligence.md`](Cooperative_Intelligence.md)): is there a nuclear closure that two
isolated nuclei cannot reach but that becomes reachable when a chemical organization takes part in
the joint history?

[`Chemistry.md`](Chemistry.md) reads a bond as a shared closure, and
[`lean/QLF_SharedClosure.lean`](lean/QLF_SharedClosure.lean) gives its two-site resolvent. The
program here extends that algebra from two sites to two **sectors**, a nuclear one and a chemical
one, and asks what the coupling between them can and cannot do.

**What the data show, and what they do not.** Two measurements show that a metal environment
changes D–D fusion rates in beam-driven experiments (sources and details in [`Fusion.md`](Fusion.md)
§3d):

- electrochemical loading of a Pd target raised beam-driven D–D rates by 15(2) %
  ([Chen et al., *Nature* 644, 640 (2025)](https://doi.org/10.1038/s41586-025-09042-7));
- D–D yields in Pd and Ti hydrides level off below about 2.5 keV rather than falling exponentially,
  over 10¹⁸ above bare-nucleus expectations
  ([Karahadian et al., *Nat. Commun.* 17 (2026)](https://doi.org/10.1038/s41467-026-74421-1),
  [arXiv:2512.06212](https://arxiv.org/abs/2512.06212)).

Both used externally accelerated deuterons, and both report rates far too small for energy. They do
not show spontaneous electrochemical fusion, and screening-type explanations are within conventional
physics, so neither is evidence for QLF. They are what a QLF derivation would have to meet.

## 2. What is proved (CH0–CH2)

### CH0. The block resolvent

Let `N` be the nuclear closure kernel, `C` the chemical one, `V` the coupling from chemistry into the
nuclear sector and `W` the reverse. The coupled kernel is `K = [[N, V], [W, C]]`, of any finite size.
Eliminating the chemical block gives the effective nuclear kernel

```
N_eff(z) = N + z·V(1 − zC)⁻¹W .
```

Precisely: if `[X; Y]` is the first block column of `(1 − zK)⁻¹`, then `(1 − z·N_eff)·X = 1`
(`block_resolvent_entry`; `block_resolvent_fromBlocks` states it on the full block matrix, and
`schur_elimination` is the underlying Schur step). With one site in each sector this is exactly the
denominator of `feshbach_entry` (`feshbach_is_block_case`). With no feedback (`V = 0` or `W = 0`),
`N_eff = N` (`decoupled_no_dressing`): an exactly separable algebra leaves the nuclear sector bare,
which is the first kill condition of §4.

This is the Schur complement (Schur 1917) and Feshbach's projection (*Ann. Phys.* **5**, 357 (1958)).
The new content is not the identity but where it puts the open problem: everything the chemistry can
do to the nucleus passes through the self-energy `Σ(z) = V(1 − zC)⁻¹W`.

### CH1. Uniform dressing preserves interference zeros

Model a channel as a finite set of histories with amplitudes `A_i` whose sum cancels, and let the
environment multiply history `i` by `w_i`. The dressed amplitude is `Σ w_i A_i`.

- If every `w_i` equals the same `c`, a cancelled channel stays cancelled
  (`uniform_dressing_preserves_zero`); over a field with `c ≠ 0` the zero is neither created nor
  removed (`uniform_dressing_zero_iff`).
- Kernel form: a scalar self-energy `Σ = c·1` commutes with everything `N` commutes with
  (`scalar_self_energy_keeps_symmetry`). It moves all levels together.

### CH2. Which dressings change a zero

- **All zeros.** A dressing preserves every cancellation if and only if it is uniform
  (`preserves_all_zeros_iff_uniform`). For two opposite histories, `w₁ − w₂ ≠ 0 ↔ w₁ ≠ w₂`
  (`two_history_lifted_iff`).
- **Symmetry-protected zeros.** Suppose the amplitudes are odd under an involution `σ` of the
  histories, `A(σi) = −A(i)`, so the channel cancels because of a symmetry. Any `σ`-invariant dressing
  keeps the zero (`invariant_dressing_keeps_protected_zero`), and the dressings that keep **every**
  `σ`-protected zero are exactly the `σ`-invariant ones (`preserves_protected_zeros_iff_invariant`).
- **Kernel form.** If the coupling intertwines a nuclear symmetry `P` with a chemical one `Q`
  (`P·V = V·Q`, `W·P = Q·W`) and `Q` commutes with `C`, then `Σ` commutes with `P`
  (`equivariant_self_energy_commutes`), and so does `N_eff` whenever `N` does
  (`equivariant_coupling_keeps_symmetry`).

**What CH2 means for the program.** An environment lifts a cancellation that a symmetry enforces only
by breaking that symmetry, in the coupling or in its own kernel. This turns CH5 and CH6 against each
other: a zero protected by a conserved quantity (charge, baryon number, total angular momentum,
parity where it holds) cannot be lifted by any coupling that conserves it. What chemistry can lift
is limited to (a) cancellations that are accidental rather than symmetry-enforced, and (b) zeros
protected by a symmetry the chemical organization genuinely breaks, such as the continuous
translations and rotations a lattice reduces to a discrete group. Case (b) is the reading under which
a lattice absorbs momentum or angular momentum, which conventional physics already uses. A QLF result
would have to find a case the conventional treatment misses. This paragraph is a reading of the
theorems, not a theorem about nuclei.

## 3. The ladder

| Gate | Required result | Status |
|---|---|---|
| CH0 | Extend the shared-closure resolvent to interacting sectors | **Proved** (`block_resolvent_entry`, `block_resolvent_fromBlocks`) |
| CH1 | Uniform environmental dressing preserves interference zeros | **Proved** (`uniform_dressing_preserves_zero`, `scalar_self_energy_keeps_symmetry`) |
| CH2 | Classify when nonuniform dressing changes zeros without breaking symmetries | **Proved** for finite channels and involutive symmetries (`preserves_all_zeros_iff_uniform`, `preserves_protected_zeros_iff_invariant`, `equivariant_coupling_keeps_symmetry`) |
| CH3 | Derive chemical and nuclear state representations independently | **Partial** (§9): existing nucleon and electron words evaluated; blocked on a derived ordering of nucleon words |
| CH4 | Derive the cross-sector couplings `V`, `W` from the primitive twist operations | **Derived** for two strands of twist words (§8): the coupling is the exchange of signed action; it changes a cancellation only through interleaved, anticommuting twists. Label-blind, so it does not single out chemistry |
| CH5 | Prove conservation and symmetry preservation under those couplings | **Proved** (§18): the coupling conserves signed action history by history; colour-equivariant chemistry is gauge-only and keeps every zero protected by a length-preserving symmetry. Fixed-length channels are a no-go for it |
| CH6 | Decide whether the nuclear response distinguishes chemical organizations | **Decided for colour-blind chemistry** (§17): it sees only its gauge count and reweights nuclear histories by length, which lifts no zero in a fixed-length channel and can lift one across lengths; non-colour-blind words are distinguished by axis content |
| CH7 | Recover the conventional limit (screening, lattice recoil) | Open |
| CH8 | An independently testable materials-dependent prediction, or a no-go | Open |

CH3–CH8 run alongside the nuclear gates CF0–CF7 of [`Fusion.md`](Fusion.md) §3d; CH6 is the
environmental question CF4 asks, and CH8 would supply CF7's observable. The periodic case, a
quantum grating, is worked in [`Quantum_Grating.md`](Quantum_Grating.md): a scalar grating dressing
lifts a zero only through its variation across the channel, at most `K·ℓ·Σ|A_i|` for a variation bound
`K`, which is `2πℓ/λ` under the assumption of a smooth grating.

## 4. What would kill the hypothesis

| Kill condition | Where it is decided |
|---|---|
| The algebra makes the sectors exactly separable | `decoupled_no_dressing`: then `N_eff = N`. CH4 decides whether the derived `V`, `W` vanish |
| The environment can only dress every history alike | CH1: then no cancellation changes |
| The only couplings that lift a zero break a conservation law | CH2 with CH5 |
| The model needs coupling constants chosen to give the wanted result | Excluded by method: `V`, `W`, `C` must come from CH4 |
| Its independent predictions fail | CH8, registered before the data are read |

## 5. What was not done, and why

- **The census waited for CH4.** A census of environmental closure classes run before the coupling
  was derived would have had to choose the dressing factors `w_i`, which is the tuned coupling the
  method forbids. With CH4 derived (§8), the census uses the Pauli fold and chooses nothing.
- **No simulator.** [`fusion_sim.py`](fusion_sim.py) is illustrative, not predictive
  ([`Fusion.md`](Fusion.md) §4: temperature does not enter its closure search, and its Q-value is a
  fixed scaling). A chemical simulator should not inherit those choices.
- **No registered physical test.** CH6–CH8 will need one, written down before any data are read. §7 registers an algebraic census only.

## 6. Corrections made alongside

[`Fusion.md`](Fusion.md) §3a now states what [`lean/QLF_Fusion.lean`](lean/QLF_Fusion.lean) proves.
`fermi_antisym p p = 0` says a pair in the same complete state has no antisymmetric combination; it
does not exclude the pp spin singlet, which exists. What Pauli excludes for two protons is the
deuteron's `³S₁`, `T = 0` channel, and that `¹S₀` does not bind is a fact about the nuclear force
(the `np` singlet is unbound too). The weak necessity is flavour conversion, β⁺ in pp or electron
capture in pep, not β⁺ as such. And the binding fold `deuteron_channel_closes` holds for identical
twist pairs (`deuteron_channel_closes_identical`), so it does not witness distinguishability.

## 7. CH4 census, registered before running (2026-11-29)

**Setup.** The only coupling the twist algebra gives two strands is a joint history: the nuclear
word `u` and the chemical word `v` interleaved, closing when the joint word is count-balanced
(so, by `count_balanced_pauli_closed`, Pauli-closed). Its amplitude is the Pauli fold of the joint
word, the substrate's own amplitude rule, so no dressing factor is chosen. A nuclear **order
channel** is the set of distinct orderings of one multiset of twists; it is *cancelled* when the
folds of its orderings sum to zero (as `^>` and `>^` do: `σyσx + σxσy = 0`). The census takes every
order channel of length `n ≤ 3` that cancels, every chemical word `v` of length `m ≤ 3` that
completes it to a joint closure, and sums the fold over all interleavings of every ordering with
`v`. The channel is *lifted* when that sum is non-zero.

**Registered expectations.**

- **R1 (theorem check).** If every twist of `v` commutes with every twist of the channel, no channel
  is lifted. Zero exceptions are required; one exception means the Lean theorem or the script is
  wrong.
- **R2 (theorem check).** Placing `v` after `u` (concatenation, no interleaving) lifts nothing. Zero
  exceptions required.
- **R3 (exploratory, no value registered).** The fraction of cancelled channels that some
  completing `v` lifts, and the fraction of (channel, `v`) pairs that lift. Reported whatever it is.

**What this can and cannot show.** It decides which joint histories the algebra lets change a
nuclear cancellation. It says nothing about whether real nuclear or chemical states are such words
(CH3), and it carries no energy scale.

## 8. CH4: the derived coupling, and the census result

**The coupling.** Take two strands, a nuclear word `u` and a chemical word `v`. The twist algebra
offers one way for them to share a closure: a joint history (any interleaving of the two) that is a
ZFA closure. From that alone, with no constant chosen:

- **It is an exchange of signed action.** A joint history closes iff `act u = −act v`
  (`joint_closure_iff_exchange`), and is then Pauli-closed (`joint_closure_pauli_closed`). The
  chemical strand must carry exactly the opposite signed action of the nuclear one. This is ZFA,
  equal and opposite logical action, read across two strands.
- **The sectors are not separable.** `[^]` and `[v]` each fail to close and close together
  (`cross_closure_exists`), so the first kill condition of §4 does not hold here.
- **At the count level it sees only the exchanged charge.** How many words of any finite reservoir
  complete a nuclear history depends on that history only through its signed action
  (`coupling_count_depends_only_on_charge`). Every history of a nuclear transition has the same
  signed action, so by CH1 the count coupling reweights whole channels and changes no cancellation
  within one.
- **Sequential chemistry changes no cancellation.** If `v` follows `u`, the joint fold is
  `fold u · fold v` (`fold_append`), so a cancelled channel stays cancelled (`concat_preserves_zero`).
- **Commuting chemistry changes none either.** Twists commute when they share an axis or one is a
  gauge twist (`twist_commute_of_compatible`). If every chemical twist commutes with every nuclear
  one, each of the `C(n+m, n)` interleavings (`length_shuffles`) folds as the concatenation
  (`commuting_shuffle_fold`), and the zero survives (`commuting_interleaving_preserves_zero`).
- **Interleaved anticommuting chemistry can.** `^>` and `>^` cancel (`order_channel_cancels`);
  summed over every interleaving with the completing word `v<`, they give `4·I`
  (`interleaving_lifts_order_zero`), and every one of those joint histories is a closure
  (`lifted_histories_close`).

So the selection rule is: **chemistry can change a nuclear cancellation only through joint histories
in which its twists overlap the nuclear ones in time and lie on different spatial axes.** That is
the CH2 condition (break the protecting symmetry) made concrete: anticommutation is what makes the
dressing differ from one ordering to another.

**The census** ([`chemical_closure_census.py`](chemical_closure_census.py), output in
[`data/chemical_closure_census.json`](data/chemical_closure_census.json), registered in §7 before it
ran; the single `^>`/`>^` example above was computed before the registration, the census after). At
`n ≤ 3`, `m ≤ 3`:

| Registered | Result |
|---|---|
| R1: commuting completions lift nothing | 0 violations, but **vacuous at this depth**: no completing word commutes with a cancelled channel. A cancelled order channel needs two spatial axes, and its completion must carry their opposite twists, which anticommute with the other axis |
| R2: concatenation lifts nothing | 0 violations over 216 (channel, `v`) pairs |
| R3: fraction lifted (no value registered) | **All** of them: 44 of 44 cancelled channels, and 216 of 216 completing pairs |

Two further facts, found after the registration and labelled as such:

- At `n ≤ 4`, `m ≤ 3`, every cancelled channel is still lifted by every completion (312 of 312 pairs).
- **Every cancelled order channel is open.** No order channel of a closed multiset cancels at
  length 2, 4 or 6 (4, 10 and 20 multisets checked). Closed words fold to `±I`, and over a multiset's
  orderings those signs do not cancel.

**What this means for the program.** The lifting is real algebra, but it is not a chemical effect.
The cancellations that exist are between *open* nuclear histories, which do not close on their own.
Any completer that interleaves with anticommuting twists lifts them, and the algebra is label-blind:
it does not distinguish a chemical completer from a nuclear one. A **closed** nuclear channel showed
no order cancellation to lift at the lengths checked. So, in this algebra, "chemistry lifts a nuclear
interference zero" has nothing to act on. What survives is the count-level statement: chemistry
**reweights** nuclear channels by the signed action it can exchange. A channel is reachable only if
the environment can supply the opposite action, and its weight is the number and phase of the ways
the environment can do so. That is where CH6 should look, and it needs CH3, an independent
representation of nuclear and chemical states, before any number means anything.

## 9. CH3: the coupling on the repository's own nucleons and electrons

CH3 asks for nuclear and chemical states represented independently of the coupling. The repository
already has such representations, derived for other reasons, so none is chosen here:

- the nucleons of `Carbon_Superconductivity.md` §30 (adopted 2026-10-03), as
  [`lean/QLF_QuarkSignature.lean`](lean/QLF_QuarkSignature.lean) `nucleon_charges` writes them:
  proton `> ^ / +`, neutron `> ^ + / +`;
- the charged electron of [`lean/QLF_ElectronClosure.lean`](lean/QLF_ElectronClosure.lean), the
  closed cycle `^ < v >` plus one `+`, with the positron as its reverse and the neutrino `^ v`.

[`lean/QLF_ChemicalRepresentation.lean`](lean/QLF_ChemicalRepresentation.lean) evaluates the CH4
coupling on them (no axioms).

**Proved.**

- **The electron exchanges only gauge action** (`electron_exchanges_only_gauge`). Its spatial cycle
  is closed, so in the CH4 sense the electron can supply a nucleus nothing but charge.
- **The weak reactions balance.** pep (`p + e⁻ + p → d + ν`), pp (`p + p → d + e⁺ + ν`) and electron
  capture (`p + e⁻ → n + ν`) conserve signed action in these representations
  (`pep_conserves_action`, `pp_conserves_action`, `capture_conserves_action`). This is consistent
  with the corrected [`Fusion.md`](Fusion.md) §3a: the pep branch is the same weak conversion with
  the electron supplying the gauge unit that β⁺ would carry away.
- **The interleaved dressing is an integer weight.** Any two twists commute or anticommute
  (`twist_swap`), so every interleaving folds to `±(fold u · fold v)` (`signed_shuffle_fold`), and the
  sum over interleavings is `w(u, v) · fold u · fold v` for an integer `w`: the signed count of
  interleavings (`interleaved_single_eq_weight`). That is the substrate's rule "frequency is
  multiplicity", with signs.
- **The weight depends on the nuclear word's order.** The electron weights `^ >` by `1` and `> ^` by
  `5` (`electron_weight_order_sensitive`). For the neutron ordering `+ ^ + > /` the weight is `0`: the
  electron does not couple to it at all (`neutron_ordering_decouples`). The §30 proton word gets `14`,
  and `^ > + /` gets `−6` (`proton_weights_differ`).
- **The proton cannot be the unordered sum of its orderings.** The six orderings of its spatial core
  `> ^ /` fold to `±i·I` and cancel (`proton_core_order_channel_cancels`).

**Computed** ([`chemical_closure_census.py`](chemical_closure_census.py) `--electron-weights`, output
in [`data/electron_nucleon_weights.json`](data/electron_nucleon_weights.json); exploratory, no
prediction registered). Over the 24 orderings of the proton word the electron's weight runs from `−6`
to `30`, and over the 60 distinct orderings of the neutron word from `−20` to `86`.

**The gap, named.** The §30 signature fixes which twists a nucleon has, not their order. The coupling
is strongly order-sensitive, and the order-free reading cancels. So the electron's coupling to a
nucleon is not yet a number: it is one number per ordering. CH3 needs a derived principle for the
order of a nucleon word (or for weighting its orderings), and choosing one to make a weight come out
would be the tuned coupling §4 excludes. Candidates to examine rather than adopt: the first-closure
ordering (`/solve`'s least-excursion rule, [`QucalcSearch.md`](QucalcSearch.md)), the colour-cycle
order of [`lean/QLF_ColourFlux.lean`](lean/QLF_ColourFlux.lean), and a weighting by each ordering's
own closure multiplicity.

**What already holds without the order.** Whatever the order, the electron can exchange only gauge
action, so it can open only channels whose nuclear side differs by charge. Its dressing of any one
ordering is a pure number times the sequential factor, so it changes how much each ordering counts,
never the matrix structure of a nuclear history. Both statements are about reweighting, which is
where §8 said CH6 should look.

## 10. Ordering candidates and the antimuon, registered before running (2026-11-29)

§9 left the electron's coupling to a nucleon as one number per ordering of the nucleon word. Three
candidate rules for fixing the order are tested here, each with a pass condition stated before the
computation. A rule **passes** only if it gives the electron one weight per nucleon and that weight
does not depend on a choice the rule leaves open.

- **O1, first-closure order.** Order the nucleon's twists by `/solve`'s cascade: least peak `ℓ¹`
  excursion of the walk, then the remaining tie-breaks. *Expected:* degenerate. When no two twists of a
  word are opposite (the proton), every ordering's walk moves away from the origin at every step, so
  all orderings tie on excursion; only the arbitrary lexicographic tie-break would select one.
- **O2, colour-cycle order.** Order the quarks along the colour cycle `x → y → z` of
  [`lean/QLF_BaryonWinding.lean`](lean/QLF_BaryonWinding.lean) `cycTwist`. The §30 proton word
  `> ^ / +` already has this order, with the down quark on `z`. Which axis carries the down quark is
  left open, so the rule gives the cycle orbit `> ^ / +`, `^ / > +`, `/ > ^ +`. Electromagnetism is
  colour-blind (an established fact), so the electron's weight must be the same on all three. *Pass
  condition:* equal weights on the orbit, for the proton and for the neutron. The proton word's own
  weight, `14`, is already known from §9; the other two are not computed yet.
- **O3, multiplicity weighting.** Weight each ordering by the number of ways it completes to a
  closure. *Expected:* fails. Completion counts depend only on signed action, which is the same for
  every ordering, so the rule is the uniform weighting, and the uniform sum of the proton core's
  orderings cancels.

**The antimuon, as a catalyst.** The repository has no muon twist word: a generation is a phase of a
closure (`QLF_Generations`), not a different word. So the test uses only what does not depend on the
generation: the antimuon carries the positron's charge. The registered question is whether any joint
closure can contain the antimuon and positively charged nuclei with nothing negative present.
*Expected:* none. In §30's charge `Q = (2/3)N − n_g`, `3Q` is a fixed linear function of the signed
action vector, so every joint closure has total charge zero. Positive participants can never close
among themselves. This would be a no-go for antimuon catalysis in this algebra, consistent with the
known fact that `μ⁺` is repelled by nuclei and binds to electrons, forming muonium.

## 11. Results of the §10 tests

Computed with [`chemical_closure_census.py`](chemical_closure_census.py) and, where stated, proved
in [`lean/QLF_ChemicalRepresentation.lean`](lean/QLF_ChemicalRepresentation.lean) (no axioms).

| Test | Result | Verdict |
|---|---|---|
| O1, first-closure order | All 24 proton orderings tie on peak excursion (4), and all 60 neutron orderings tie (5). Across the tied orderings the electron's weight still runs from `−6` to `30` (proton) and from `−20` to `86` (neutron) | **Fails** as registered: only the arbitrary tie-break would choose |
| O2, colour-cycle order | Electron weights on the proton orbit `> ^ / +`, `^ / > +`, `/ > ^ +` are `14, 16, 16` (`colour_cycle_weights_differ`); on the neutron orbit, `26, 12, 14` | **Fails**: the coupling is not colour-blind |
| O3, multiplicity weighting | Completion counts are the same for every ordering (`completions_order_blind`), so the rule is uniform weighting, and the uniform sum of the proton core cancels (`proton_core_order_channel_cancels`) | **Fails** as registered |
| Antimuon | `3Q = 2·(spatial action) − 3·(gauge action)` (`charge3W_eq_act`), so every closure is neutral (`closure_neutral`), and positive participants never close among themselves (`positive_never_close`). Two deuterons and any positive catalyst admit no joint closure (`no_dd_antimuon_closure`), and a closure containing them must take the opposite charge from something else (`positive_catalyst_needs_negative`) | **No-go**, as registered |

**What O2's failure says.** Electromagnetism is colour-blind, so a consistent pair of representations
must give the electron the same weight on every colour assignment of a nucleon. These do not. The
reason is visible in the words: the electron's cycle `^ < v >` uses only the `y` and `x` axes, so it
is not invariant under the colour cycle, and its anticommutation pattern with a quark depends on which
axis the quark sits on. So the failure lies in the *pair* of representations, possibly in the electron
word rather than in the nucleon ordering. Averaging the electron over its colour-cycle images would
make the weight colour-blind by construction. That is a repair chosen after seeing the failure, so it
is recorded here and not adopted.

**A second gap, found while setting up the antimuon test.** The §30 proton and the charged electron do
not form a closure in any order (`hydrogen_words_not_closed`): their signed actions are
`(1, 1, 1, 1)` and `(0, 0, 0, 1)`. So the hydrogen atom, and with it the muonic molecule that
muon catalysis needs, is not yet representable with these words. Until it is, no catalysis rate,
muon or antimuon, can be computed here.

**The antimuon, in plain terms.** In this algebra a positive catalyst can never be the partner that
closes positive nuclei; the closure has to draw its negative charge from somewhere else. That
matches established physics. A `μ⁺` is repelled by nuclei and binds an electron instead, forming
muonium, whose size is set by the electron (its reduced mass is close to the electron's). So it
brings the nuclei no closer than ordinary hydrogen does. The no-go is about charge only. It does not
explain why `μ⁻` catalysis works (the `ddμ` molecular ion is itself charged, so it is not a closure
on its own either); that needs the binding scale, which the twist algebra does not carry.

**Where this leaves CH3.** Three ordering rules fail, and the electron–nucleon pair fails the
colour-blindness check. The next real step is a pair of representations that (a) closes as hydrogen
and (b) gives a colour-blind electron coupling, derived rather than repaired.

## 12. Registered before running (2026-11-29): the closed-word representation

§11 found that the §30 proton `> ^ / +` and the electron `^ < v > +` do not close as hydrogen. The
repository has a second proton representation, the closed three-axis word `> ^ / < \ v` of
[`lean/QLF_DiversityEmergence.lean`](lean/QLF_DiversityEmergence.lean) `protonWord`, whose baryon
number is the junction winding (`protonWord_baryon`) rather than a twist count. Paired with the
electron's closed cycle `^ < v >` ([`lean/QLF_ElectronClosure.lean`](lean/QLF_ElectronClosure.lean)),
it is a candidate for CH3.

- **H1 (structural, not evidence).** The pair closes as hydrogen. This holds by construction, since
  both words are closures, so passing it shows nothing beyond consistency.
- **H2 (the real test).** The electron's interleaving weight is the same on the three colour-cycle
  images of `protonWord`, for the closed cycle `^ < v >` and for the charged electron `^ < v > +`.
  *Pass:* equal weights on each orbit. *Fail:* any difference.
- **N1 (a theorem to prove, registered as expected).** In §30's bookkeeping every closure has zero net
  spatial count `N`, so no word with `N = 0` (any lepton) closes with the §30 proton, in any order.
  If this holds, hydrogen can never be a closure of a §30 proton and a lepton, whatever the lepton's
  word, and §11's gap is a no-go rather than a missing word.

## 13. Results of the §12 tests

Proved in [`lean/QLF_ChemicalRepresentation.lean`](lean/QLF_ChemicalRepresentation.lean) (no axioms).

| Test | Result | Verdict |
|---|---|---|
| N1 | The §30 count `N` is the spatial part of the signed action (`nW_eq_act`), so every closure has `N = 0` (`closure_spatial_zero`), and no word with `N = 0` closes the §30 proton in any order (`no_lepton_closes_proton`) | **Holds**: hydrogen is never a closure of the §30 proton and a lepton, whatever the lepton's word. §11's gap is a no-go |
| H1 | `> ^ / < \ v` and `^ < v >` close together (`closed_hydrogen_closes`) | Passes, by construction (both are closures already) |
| H2 | The electron cycle's weights on the colour-cycle images of the closed proton are `4, 2, 4` (`closed_proton_colour_weights`); the charged electron's are `16, 8, 14` (computed) | **Fails**: not colour-blind |

**Found after the registration, labelled as such.** Among all closed words of length 2, 4 and 6 (8,
168 and 5120 of them), the only ones whose weight is colour-blind on every nuclear word of length up
to 3 are the purely gauge words (`+−`, `++−−`, …; 2, 6 and 20 of them). One direction is a theorem:
a gauge-only chemical word has weight `C(n+m, n)` on every nuclear word (`gauge_weight_eq_choose`),
so it is colour-blind (`gauge_coupling_colour_blind`). The converse is computed only, at these
lengths.

**What this means.** Electromagnetism is colour-blind, which is established. In this algebra the
interleaving couplings that respect that are, at the lengths checked, exactly the gauge-only ones. And
gauge twists commute with everything, so by §8 a gauge-only coupling lifts no cancellation among
histories of one length and dresses every ordering of a nuclear word by the same count. If the converse holds in general, the requirement
that the electron be colour-blind forces the electron–nucleus coupling into the commuting class. Then
chemistry can do in this algebra only what conventional screening does: reweight a nuclear channel
by a factor that ignores its internal structure. That would be a no-go for the stronger hypothesis
of [`Chemical_Fusion.md`](Chemical_Fusion.md) §1. It is a conjecture resting on a finite
computation, recorded with a kill condition: one closed word with a spatial twist that is
colour-blind on all nuclear words refutes it.

**Where CH3 stands.** Neither proton representation gives a consistent picture. The §30 proton
cannot close with any lepton, and the closed proton's electron coupling is not colour-blind. The
next step is to try to prove the converse (colour-blind ⟹ gauge-only) for all lengths. If it holds,
it settles the program's central question in the negative.

## 14. Registered before proving (2026-11-29): colour-blind if and only if gauge-only

**Claim C (to prove for every length).** For any chemical word `v`, the electron-style weight is
colour-blind on every nuclear word (`weight (cyc u) v = weight u v` for all `u`) if and only if
every twist of `v` is a gauge twist.

**Plan of proof.** For the nuclear words `+^r t` (`r` gauge twists, then one spatial twist `t`), the
weight is `Σ_k C(k+r, r)·s_t(k)`, where `s_t(k)` is the sign `t` picks up passing the first `k`
twists of `v`. Colour-blindness for every `r` gives a linear system with the Pascal matrix
`C(k+r, r)`, which is invertible, so `s_x = s_y = s_z` at every `k`. A spatial twist on axis `b`
flips the sign of exactly the two axes other than `b`, so the three signs can stay equal only if `v`
has no spatial twist.

**Kill condition.** If the proof fails because the claim is false, the counterexample is a word
with a spatial twist that is colour-blind on every nuclear word, and the conjecture of §13 is
refuted.

## 15. Result: claim C is a theorem

Claim C holds at every length. [`QLF_ColourBlindCoupling`](lean/QLF_ColourBlindCoupling.lean)
proves it with no axioms, by the route registered in §14.

* **`weight_closed`.** For the nuclear word `+^r t`, the weight on `v` is `Σ_k C(k+r, r)·s_t(k)`.
  The gauge twists commute with everything, so only the position of `t` among the letters of `v`
  carries a sign, and `C(k+r, r)` counts the ways the `r` gauge twists sit among the first `k`.
* **`pascal_system`.** If `Σ_{k≤m} C(k+r, r)·g(k) = 0` for every `r ≥ c`, then `g = 0` on `0..m`.
  Differencing in `r` (Pascal's rule) reduces `m` by one.
* **`colour_blind_iff_gauge`.** Colour-blindness on `+^r >` and `+^r ^` for every `r` gives
  `s_> = s_^ = s_/` at every prefix of `v`. The first letter then has the same sign against all
  three spatial axes, which only a gauge twist has; with that letter gauge, the condition passes to
  the rest of `v`. The converse is `gauge_coupling_colour_blind` (§13).
* **`colour_blind_preserves_zero`.** A gauge-only word commutes with every nuclear twist, so by
  `commuting_interleaving_preserves_zero` (§8) interleaving it leaves every cancelled order channel
  cancelled.

The kill condition of §14 was not met: no colour-blind word carries a spatial twist.

**Scope.** `colour_blind_preserves_zero` assumes every history of the channel has one length `n`.
Then each history is multiplied by the same count `C(n+m, n)`, so a cancellation survives. Across
lengths the counts differ, and a cancellation can be lifted (§17, `cross_length_channel_lifted`).

**Reading, conditional.** If the chemical coupling is colour-blind, as electromagnetism is in the
Standard Model and under the §27b amendment, then interleaving chemistry with a nucleus screens
every channel whose histories share one length: it lifts none of their interference zeros. This
rests on two inputs that are not derived here, the §30 representations and the interleaving weight
as the coupling (CH4). It closes the interleaving route for fixed-length channels, which include
every order channel. What it leaves open is the length reweighting of §17, and CH5–CH8.

## 16. Registered before proving or computing (2026-11-29): CH6 as a rogue wave

CH6 asks whether the nuclear response distinguishes chemical organizations. §8 and §15 leave one
route: chemistry **reweights** nuclear channels. Jim's framing is a rogue wave, and the dictionary
is exact enough to test. A rogue wave is many small components arriving in phase at one place, so
that the crest grows like the number of components rather than its square root. Here the
components are the interleavings of a nuclear word `u` (length `n`) with a chemical word `v`
(length `m`), there are `C(n+m, n)` of them, and each carries a sign. Their sum is the weight
`w(u, v)`, so the **focusing ratio** is `ρ = |w| / C(n+m, n)`: `ρ = 1` is complete focusing, and
independent random signs would give `|w|` of order `√C`.

**RW1 (theorem target): perfect focusing iff gauge-only.** `|w(u, v)| = C(n+m, n)` for every
nuclear word `u` if and only if every twist of `v` is a gauge twist. Kill: a word with a spatial
twist that focuses perfectly on every `u`.

**RW2 (theorem target): a closed block focuses.** If a chemical word `c` is count-balanced, inserting
it unbroken anywhere in `u` gives the same fold, `fold c · fold u` up to its Pauli scalar. So a
closed cycle that couples as a block, such as the electron's `^ < v >`, focuses perfectly and is
colour-blind, whatever its letters. Kill: an insertion position that changes the fold.

**RW3 (theorem target): no organization is seen.** Two gauge-only chemical words of equal length
have equal weights on every nuclear word. So colour-blind chemistry distinguishes organizations
only by how many gauge twists take part. Kill: two such words with different weights.

**RW4 (theorem target): the environment favours longer nuclear histories.** For gauge-only `v`,
`w(u′, v)·(n+1) = w(u, v)·(n+m+1)` when `u′` has length `n+1` and `u` length `n`. Reading, stated
now: each extra nuclear twist costs `1/8` in the cylinder measure and gains `(n+m+1)/(n+1)` ways,
so the environment makes the longer history outweigh the shorter one once `m > 7(n+1)`. This is a
frequency statement, not priority: what closes first is unchanged.

**RW5 (census, registered direction): is the tail heavier than random?** Over all pairs with
`n = m = L`, `u` and `v` each containing at least one spatial twist, measure the fraction `F_L`
with `|w| > 2√C(2L, L)`, the "rogue" threshold of twice the root-mean-square for independent signs.
Independent signs give about `4.55 %` (two-sided Gaussian). Hypothesis: `F_5 > 4.55 %`, a tail
heavier than random, as real seas have. Kill: `F_5 ≤ 4.55 %`. Reported alongside, with no
prediction: `F_L` for `L = 1..5`, the mean of `w²/C` (`1` for independent signs), and the median
`ρ` as `m` grows at fixed `n`. The sign depends only on each twist's axis, so the census runs over
words in the four axis classes, each class word standing for `2^length` twist words; the fraction
is unchanged by that.

## 17. Results of the §16 tests

RW1–RW4 are theorems in [`QLF_RogueFocusing`](lean/QLF_RogueFocusing.lean), no axioms. RW5 ran in
[`rogue_focusing_census.py`](rogue_focusing_census.py) (output in
[`data/rogue_focusing_census.json`](data/rogue_focusing_census.json)); the recursion is checked
against the brute-force signed count on 300 random pairs before the census runs.

| Registered | Result |
|---|---|
| RW1: perfect focusing iff gauge-only | **Proved** (`perfect_focus_iff_gauge`). Every way of every coupling arrives in phase exactly when the chemical word is gauge-only, so perfect focusing, colour-blindness (§15) and gauge-only are one condition |
| RW2: a closed block focuses | **Proved** (`closed_block_position_blind`, `closed_block_focuses`). A count-balanced word inserted unbroken at any of the `n+1` positions gives the same fold, so the `n+1` insertions sum to `(n+1)·fold c · fold u`. The electron's cycle `^ < v >` coupling as a block is colour-blind whatever its letters |
| RW3: no organization is seen | **Proved** (`gauge_organization_blind`) |
| RW4: longer histories gain | **Proved** (`gauge_length_reweighting`): `w(u′, v)·(n+1) = w(u, v)·(n+m+1)` |
| RW5: tail heavier than random | **Passes.** `F_5 = 34.6 %` against `4.55 %` |

The census in full (`u` and `v` each with at least one spatial twist):

| `n = m` | `F` (`\|w\| > 2√C`) | mean `w²/C` | median `ρ` | perfectly focused |
|---|---|---|---|---|
| 1 | 0 % | 0.67 | 0 | 33.3 % |
| 2 | 12.0 % | 1.45 | 0.33 | 12.0 % |
| 3 | 18.4 % | 2.90 | 0.20 | 3.7 % |
| 4 | 29.9 % | 5.56 | 0.14 | 1.0 % |
| 5 | 34.6 % | 10.4 | 0.07 | 0.28 % |

At fixed `n = 3`, as the chemical word grows from `m = 1` to `7`, `F` rises from `0` to `34 %` and
the median `ρ` falls from `0.5` to `0.1`. That is the shape of rogue-wave statistics: the typical
crest shrinks relative to the number of ways, while the tail of large crests thickens. The mean of
`w²/C` roughly doubles per step instead of staying at `1`, so the signs are strongly correlated:
same-axis and gauge letters commute, and neighbouring interleavings differ by one crossing.

**Post hoc, labelled as such (`n = m = 5`).** The large crests concentrate in chemical words close
to gauge-only. By the number of distinct spatial axes in `v`: one axis `F = 63 %`, two `36 %`, three
`26 %`. By the number of gauge twists in `v`: none `17 %`, rising to `81 %` with four. The coherent
limit is the gauge-only word itself, where every crest is the full count (RW1).

**What this means for CH6.** The nuclear response does distinguish chemical organizations, through
the axis content of the chemical word, but only for words that are not colour-blind. For
colour-blind chemistry it sees one number, how many gauge twists take part (RW3), and with that
number it reweights nuclear histories by length (RW4).

**Channels of mixed length** (found in review by Aria, now proved). The colour-blind dressing of a
channel is its sum with each history `u` weighted by its own count `C(|u|+m, |u|)`
(`gauge_interleaved_eq`). So the two cases separate:

- **One length:** every history gets the same factor, and no cancellation is lifted
  (`colour_blind_preserves_zero`). Order channels are of this kind.
- **Mixed lengths:** the factors differ, and a cancellation can be lifted. The empty history and
  `[+, −]` are both count-balanced and fold to `I` and `−I`, so they cancel bare. Dressed by the
  gauge-only word `[+, −]`, they carry `C(2,0) = 1` and `C(4,2) = 6` ways, and the sum is `−I + 6I =
  5I` (`cross_length_channel_lifted`). This is RW4's length reweighting acting inside one channel.

**Reading, in wave language, conditional.** The perfectly coherent environment focuses every
nuclear word of one length alike, so on a fixed-length channel it grows every history in
proportion and opens no closed channel (CH1). Across lengths it grows the longer histories faster,
and that can open a cancellation between histories of different lengths. Whether a physical
nuclear channel holds a cancellation between histories of different lengths, and whether a real
chemical environment supplies the gauge count `m` that lifts it, are not decided here, so the
screening reading stays conditional on fixed-length channels. RW4's threshold reading (the longer
history outweighs the shorter once `m > 7(n+1)`) concerns how often histories occur, not which
closes first.

## 18. CH5: what the derived coupling conserves (proved, 2026-12-09)

In [`lean/QLF_RogueFocusing.lean`](lean/QLF_RogueFocusing.lean), no axioms (issue
[#396](https://github.com/rhovision-org/quantum-logical-framework/issues/396)):

- **The ledger** (`shuffle_conserves_action`): every interleaving of a nuclear history `u` with a
  chemical word `v` carries exactly `act u + act v`. The CH4 coupling conserves signed action
  history by history, not only on average.
- **Colour** (`colour_equivariant_iff_gauge`, `colour_equivariant_shuffles`): the chemical words
  fixed by the colour relabeling `cycTwist` are exactly the gauge-only words, and dressing by one
  commutes with relabeling the nuclear histories.
- **Protected zeros** (`gauge_dressing_keeps_protected_zero`): a gauge-only word keeps every zero
  protected by a length-preserving involution of the channel. `cross_length_channel_lifted` is the
  boundary: its protecting swap (`[] ↔ [+, −]`) changes length.

**Verdict on the T4 kill condition** ([`Free_Action_Research_Plan.md`](Free_Action_Research_Plan.md)):
for colour-equivariant chemistry on fixed-length channels, every ledger-conserving coupling is
uniform, so CH1 applies and no zero is lifted. That class is closed as a no-go. Two routes stay
open, both named by CH2: channels of mixed length (CH6b, §19), and chemistry that breaks colour
(the electron word is not colour-blind, §11).

**Census question (a) of the Grok/Gemini plan is answered by theorem, not census.** No word with
`N = 0` (leptons, gauge-only chemistry, any strand without quark number) closes the §30 proton
(`no_lepton_closes_proton`), the particle words are open on their own (`particle_words_open`,
[`lean/QLF_PerspectiveAction.lean`](lean/QLF_PerspectiveAction.lean)), and a perspective can only
resolve strands that close (`splits_close_only_balanced`).

## 19. Registered before computing (2026-12-09): the cross-length census (CH6b)

**Model space.** Twist histories on the eight-letter alphabet with `fold` from `Twist.toMatrix`.
Words fixed in advance from the repository: proton `P = >^/+` and neutron `N = >^+/+`
([`lean/QLF_ChemicalRepresentation.lean`](lean/QLF_ChemicalRepresentation.lean) `protonW`,
`neutronW`). Deuteron boundary `b_D = act P + act N`; triton boundary `b_T = act P + 2·act N`
(composition by concatenation of signed action, a representation choice: CH3 is open). Entrance
boundaries: `D–D` is `2·b_D`, `D–T` is `b_D + b_T`.

**Quantity.** For a boundary `b` and a length `n`, the stratum sum `S_n(b) = Σ fold h` over every
history `h` of length `n` with `act h = b` (all orderings, so no ordering rule is needed). By
`gauge_interleaved_eq`, a gauge-only chemical word of length `m` weights stratum `n` by
`C(n+m, n)`, which strictly increases with `n` for `m ≥ 1`.

**Lengths.** `n = |b|₁, |b|₁ + 2, …, |b|₁ + 8` (five strata per boundary; parity is fixed by `b`).

**Questions, with nulls.**
- **Q1 (primary).** Is there a pair `n < n'` with `S_n(b) = −S_{n'}(b) ≠ 0`? Such a pair is a
  two-stratum channel that cancels bare and that every gauge-only word lifts. **Null: none, for
  both boundaries.**
- **Q2 (secondary).** Is there any set of two or more strata whose sums add to zero with not all of
  them zero? **Null: none.**
- **Q3 (bookkeeping).** Is any single `S_n(b)` zero? A zero stratum is a fixed-length cancellation,
  which gauge chemistry cannot lift (`colour_blind_preserves_zero`).

**Method.** Exact integer dynamic programming over (position in `ℤ⁴`, Pauli group element), in
`cross_length_census.py`, checked against brute-force enumeration on a small boundary before the
registered boundaries are run. Results go to `data/cross_length_census.json`.

**Scope, fixed in advance.** Passive representations only. A beam-driven channel (an incident
particle of MeV energy) has no representation here, because the twist model carries no energy
scale, so it is not counted and not compared. A positive Q1 or Q2 would show that the substrate's
channel space contains cancellations across lengths that colour-blind chemistry can lift; it would
not show that a physical environment supplies the gauge count `m`, and it would not be a fusion
rate. A null closes CH6b for these words at these lengths.

## 20. Results of the §19 census

Run with [`cross_length_census.py`](cross_length_census.py) (exact integers, about one second;
checked against brute force on three small boundaries first); output in
[`data/cross_length_census.json`](data/cross_length_census.json). With `act P = (1, 1, 1, 1)` and
`act N = (1, 1, 1, 2)` on the axes (y, x, z, gauge): `b_D = (2, 2, 2, 3)`, `b_T = (3, 3, 3, 5)`.

| Entrance | Boundary | Strata `n` | `S_n` | Q1 | Q2 | Q3 |
|---|---|---|---|---|---|---|
| D–D | `(4, 4, 4, 6)` | 18 … 26 | `1670760·I`, `−237211200·I`, `19433701980·I`, `−1207003089600·I`, `63168297192000·I` | null | null | null |
| D–T | `(5, 5, 5, 8)` | 23 … 31 | `0` in every stratum | null | null | **every stratum is zero** |

**Q1 and Q2: the nulls hold.** In D–D the strata alternate in sign and grow by about two orders of
magnitude per step, so no pair and no subset cancels. There is no cross-length cancellation for a
gauge-only completer to lift. CH6b is closed for these words at these lengths.

**Q3 was not anticipated in the registration, and an existing theorem explains it.** `D–T` is odd
on all three spatial axes, so its boundary is *mixed* in the sense of
[`lean/QLF_ChannelZeros.lean`](lean/QLF_ChannelZeros.lean), and `mixed_channel_zero` already proves
that a mixed channel vanishes at every length: reversal maps the channel to itself and flips every
fold. The census reproduces that theorem. Reversal preserves length, so by §18 no colour-equivariant
chemistry lifts this zero.

**Reading, labelled.** In this model the D–T entrance channel cancels at every length while D–D
does not. Physically D–T is the easier reaction. So the stratum sum on concatenated §30 words is
not a proxy for a fusion rate, and the disagreement counts against using these words or this
amplitude for nuclear rates. It is not a prediction. It sharpens what CH3 has to supply:
representations whose channel amplitudes rank reactions the way experiment does.

## 21. Two coupling classes, and the merger (sum-frequency analogue)

Proposed in review (Grok and Gemini, relayed 2026-12-09): time-reversed down-conversion is
sum-frequency generation, where a crystal merges two photons into one. The claims it rests on check
out: [`Photon_Energy_Bits.md`](Photon_Energy_Bits.md) §1 reads a photon as a gauge-free joint
emitter–absorber closure, and [`Annihilation.md`](Annihilation.md) §4.1 writes the photon half as
`^>`. Two coupling classes have to be kept apart:

| Class | What the environment does | Governed by |
|---|---|---|
| Non-injecting dressing | Reweights or rephases histories; adds no signed action (a grating, a lattice phase, gauge-only chemistry) | `QLF_QuantumGrating` ([PR #395](https://github.com/rhovision-org/quantum-logical-framework/pull/395); the QG2.5 bound is conditional on smoothness), CH1, CH5 |
| Action-exchanging mediator | Joins the history as a strand and supplies signed action (the crystal in sum-frequency generation; a muon; a photon absorbed in the entrance channel) | `merger_closes_iff` below |

**Proved** in [`lean/QLF_RogueFocusing.lean`](lean/QLF_RogueFocusing.lean), no QLF axioms. A merger
of inputs `u₁`, `u₂` into output `u₃` with mediator `m` is the history `u₁ ++ u₂ ++ m ++ conj (reverse u₃)`.

- `merger_closes_iff`: it closes iff `act m = act u₃ − act u₁ − act u₂`. The mediator supplies
  exactly the mismatch (quasi-phase matching in the photonic case).
- `photon_merger_phase_matched`, `photon_merger_needs_mediator`: two photon halves `^>` merge with
  no mediator into an output carrying their summed action, and into a single `^>` only with the
  gauge-free mediator `<v`.
- `dt_fusion_ledger_closes`: with nuclei as concatenated §30 words, `D + T → ⁴He + n` closes with
  no mediator. **The ledger is not the obstacle to the nuclear merger.**
- `dt_entrance_channel_zero`: the obstacle in this model is the amplitude. The `D + T` boundary is
  mixed, so its channel vanishes at every length (the §20 finding, from `mixed_channel_zero`).
- `gauge_mediator_keeps_mixed`: a gauge-only mediator never unmixes a boundary, so it never lifts
  that zero. With CH5, no colour-equivariant chemistry does.
- `spatial_pair_unmixes_dt`: a mediator carrying one twist on each of two spatial axes (the photon
  half `^>`) unmixes the `D + T` boundary. **Post hoc, computed** (not registered): the unmixed
  channel `(6, 6, 5, 8)` is nonzero, `605682000·σz` at length 25.

**Verdict.** The merger exists for nucleon words in the ledger, as it does for photons. What
separates them in this model is the reversal-protected zero of the mixed `D + T` entrance, and only
an action-exchanging mediator with odd action on at least two spatial axes lifts it (the boundary is odd on all three, so the mediator must leave at most one odd; with `N = 0`, exactly two, since three odd components cannot sum to zero). That is the QLF form of
the parity-breaking mediator the review asked for: the gauge-only class cannot do it, a photon-like
strand can. The `p + p` keystone (`pp_join_requires_distinguishability`) does not bear on `D + T`,
whose inputs differ.

**What is not decided.** The twist model carries no energy scale, so it cannot say whether the
mediating strand is an optical photon or a gamma ray. The scale mismatch Gemini raises (a 1 μm
photon against a 2 fm nucleus) is a physical question this model does not answer, and the witness
above is no evidence that a laser lifts anything. The `D + T` zero itself counts against the §30
words as a model of nuclear rates (§20). The physical reading of a photon-absorbing entrance is
radiative capture run backwards, which conventional physics already has at MeV energies.

## 22. Results of the registered completer census

Registration: [`data/merger_census_registration.md`](data/merger_census_registration.md), committed
in 12f71cd before any code. Run with [`merger_census.py`](merger_census.py) (4,680 completer words
of length 1–4 plus the electron, 321 action classes, exact, about six seconds); output in
[`data/merger_census.json`](data/merger_census.json).

| Question | Null | Outcome |
|---|---|---|
| Q1: an `N = 0` word closes the proton residue | none | **Null holds.** 24 words close it, every one with `N ≠ 0`, as `no_lepton_closes_proton` requires |
| Q2: an `N = 0` catalytic completer lifts the `D + T` entrance zero | none | **Null fails, as predicted.** 36 of the 321 classes have `N = 0` and lift it; the shortest is `v>` |
| Q3: an unmixed boundary with a zero channel | none | **Null holds.** Over all 321 classes, the channel is nonzero exactly when the boundary is unmixed |
| Q4: the electron lifts the zero | no | **Null holds.** Its spatial action is zero, so the boundary stays mixed |

In all, 132 classes (2,136 words) lift the zero. Lean:
`n0_completer_unmixes_dt` ([`lean/QLF_RogueFocusing.lean`](lean/QLF_RogueFocusing.lean)) proves
that `v>` has `N = 0` and unmixes the entrance; the nonzero amplitude is the exact computation.

**What this establishes.** In the signed-action ledger, nothing without quark number closes a
nucleon (Q1, a theorem). In the amplitude, a strand without quark number that enters and leaves
with the reaction (a catalyst in the ledger sense) does lift the `D + T` zero, and Q3 shows the
mixed-boundary parity is the whole obstruction at these lengths. So the accessible route is
catalytic, not closing. The catalyst must carry odd action on at least two spatial axes; with `N = 0` that means exactly two, and the census also lifts the zero with `N ≠ 0` mediators odd on all three. The electron
does not. This is accessibility of an amplitude, kept apart from `cross_closure_exists` (which is
about the ledger) and from #376 FE5 (joules).

**What it does not establish.** The model has no energy scale, so the census cannot tell an optical
catalyst from a nuclear-scale one, and the `D + T` zero it lifts is itself a feature of the
concatenated §30 words that disagrees with experiment (§20). No rate, no fusion claim. Muon
catalysis remains the one physical case where a catalyst is known to work.

## 23. Results of the registered non-product joint-closure census

Registration: [`data/entanglement_census_registration.md`](data/entanglement_census_registration.md),
committed in a22df99 before any code. Run with [`entanglement_census.py`](entanglement_census.py)
(every mediator word `m` with `|u| + |m| ≤ 8` closing a nucleon word `u`, every interleaving,
exact Pauli arithmetic); output in [`data/entanglement_census.json`](data/entanglement_census.json).
The interleaving phase `ε(h)` is defined by `fold h = ε(h) · fold u · fold m`.

| Question | Null | Outcome |
|---|---|---|
| Q1: a closing pair with a non-product interleaving (`ε = −1` for some `h`) | none | **Null fails, as predicted, for every pair.** The proton has 24 closing mediators, all of length 4; each has 70 interleavings, of which 22 to 36 carry `ε = −1` |
| Q2: a closing pair for the neutron within the bound | none | **Null holds.** `\|act N\|₁ = 5` needs `\|m\| ≥ 5`, so `\|h\| ≥ 10` |
| Q3: the interleaving sum `Σ_h ε(h)` | recorded | Never zero. Values `−2, 2, 6, 10, 14, 18, 22, 26`, all `≡ 2 (mod 4)`; one mediator (`<v-\`) sums to `−2`, the rest are positive |
| Q4: a closing mediator with quark number `N = 0` | never | **Null holds.** Every one has `N = −3` (antiquark content), as `no_lepton_closes_proton` requires |

Lean: `proton_joint_non_product` ([`lean/QLF_RogueFocusing.lean`](lean/QLF_RogueFocusing.lean), no
QLF axiom) proves one witness. The proton word `> ^ / +` closes with `- \ v <`
(`proton_closer_closes`, `proton_closer_quark_number`); concatenated the fold is `I`, and the
interleaving `> ^ - \ v / + <` (`protonJoint_mem_shuffles`) folds to `−I`. The sign is the
controlled-Z sign of `joint_closure_is_cz` (`QLF_QuantumComputer`), now on a nucleon word.

**What this establishes.** Within the bound, the CZ-like phase is generic for nucleon closures, not
rare: every closing pair carries it. A nucleon closes, and so carries this phase, only with a
partner holding quark number, so in this model an entangling closure of a nucleon is with antiquark
content. Chemistry and light (`N = 0`) never close a nucleon. §22 is the complementary result: `N = 0`
strands reach a nucleon channel catalytically, entering and leaving, without closing it. So "engineer
entanglement as a non-product joint closure" has two different meanings here. Closing a nucleon
with an `N = 0` partner is ruled out by theorem. Reweighting a channel through interleaving
phases with a passing `N = 0` strand is the §22 route.

**What it does not establish.** `ε` compares folds of classical histories. A gate acting on
superposed presence states is the open step that `joint_closure_is_cz` also leaves open. The model
has no energy scale, and nothing here touches #376 FE5 (joules).

## 24. Frequency doubling from the vacuum grating (registered D1–D5)

Jim's intuition: frequency doubling from the vacuum crystal grating is the path both to fusion and
to free energy. Registration: [`data/doubling_registration.md`](data/doubling_registration.md),
committed in a5da193 before any proof or code. Frequency is the reciprocal of closure depth
(`internalFrequency`, [`QLF_FrequencyBridge`](lean/QLF_FrequencyBridge.lean)), so doubling means
merging strands into a closure of half the depth.

**What a vacuum crystal grating is in QLF terms.** The vacuum is closure synthesis
([`VacuumEnergy.md`](VacuumEnergy.md) §1), and a vacuum closure is a closed strand. A vacuum crystal
is then a periodic arrangement of closed strands. A closed block folds to a scalar wherever it sits
(`closed_block_fold`, `closed_block_position_blind`), so as a dressing it belongs to the
non-injecting class of §21. What it can change is depth, through how its strands interleave (D2),
and the interleaving sign (§23). It cannot change signed action.

| Gate | Registered | Outcome |
|---|---|---|
| D1: same-phase strands cannot double | proof | **Proved** (`same_phase_no_doubling`, `self_merger_no_doubling`, [`QLF_PerspectiveAction`](lean/QLF_PerspectiveAction.lean)): when neither strand's level goes negative, every merger is at least as deep as the deeper strand. Census: 0 exceptions among the 4,096 same-phase pairs |
| D2: phase-matched strands double | proof | **Proved** (`phase_matched_doubling`): `nested (2k)` and its mirror `negs 2k ++ poss 2k`, both of depth `2k`, interleave into four copies of `nested k`, which has depth `k`. Census: 59% of pairs of equal even depth reach half depth (19,452 of 32,800) |
| D3: least merger depth equals `max(1, P_u − N_v, P_v − N_u, N_u − P_v, N_v − P_u)` | census, null "always attained" | **Null fails.** The bound holds for all 122,500 pairs of closures of length ≤ 10 and is attained for 116,536. In the other 5,964 (4.9%) the merger is deeper, for example `+-` with `--+++---++`. Matching a peak is not enough: the partner must follow every swing, and a one-swing strand cannot cancel a two-swing one ([`doubling_census.py`](doubling_census.py), [`data/doubling_census.json`](data/doubling_census.json)) |
| D4: a vacuum cascade stays non-injecting | proof | **Proved** (`closed_strand_keeps_disp`, `vacuum_cascade_closes_no_nucleon`, `vacuum_cascade_keeps_dt_zero`, [`QLF_RogueFocusing`](lean/QLF_RogueFocusing.lean)): a closed strand of any depth, merged with a word in any interleaving, leaves the word's displacement unchanged. It closes no nucleon word, and the `D + T` entrance stays mixed, so its channel stays zero at every length |
| D5: photostripping a stuck muon | arithmetic, kill condition stated first | **Kill condition met** ([`muon_photostrip.py`](muon_photostrip.py), [`data/muon_photostrip.json`](data/muon_photostrip.json)); see below |

**Doubling is real in the algebra, and the grating's job is phase matching.** D1 and D2 together
make the textbook point in closure terms. A merger raises frequency only when the strands are
supplied in opposite phase; in phase, it can only lower it. A grating that supplies the mirror
strand at each rung could climb the depth hierarchy. From the vacuum scale `ρ_Λ^{1/4} ≈ 2.24 meV`
([`Vacuum_Correlation.md`](Vacuum_Correlation.md) §1) that takes about 22 doublings to the 10.9 keV
binding of `(αμ)⁺` and about 33 to 17.6 MeV. The model has no energy scale, so these counts use
measured energies, not derived ones.

**A climb carries frequency, not action (D4).** This answers whether doubling could carry action from
vacuum closures up to the nuclear scale. Each rung merges closed strands, so the result is closed and
its signed action is zero at every rung. It reaches the nuclear scale as a closed, non-injecting
dressing. That is the class that lifts no protected zero (CH1–CH2, §18) and closes no nucleon
(`no_lepton_closes_proton`). So the cascade escapes PR #395's smoothness premise, which concerns
spatial scale, but is still caught by the action ledger, as the depth grating was (VG1,
`splits_close_only_balanced`). The routes that reach a nucleon channel all carry action: the §22
catalyst, odd on at least two spatial axes, and the §23 closing partner, with quark number −3. A
closed vacuum strand is neither.

**Measured data agree: the pump pays.** Each measured up- or down-conversion process takes its energy
from a pump, and the vacuum supplies only the seed, which is the ledger statement in experimental form.
- **Second-harmonic generation.** Conversion rises linearly with pump power at low power. The
  best nanophotonic PPLN waveguides reach a normalized efficiency of about 2600 %/W·cm²
  ([Wang et al., *Optica* 5, 1438 (2018)](https://arxiv.org/abs/1810.09235)). With no pump there is
  no second harmonic.
- **Cascaded harmonics to keV.** High-harmonic generation from mid-infrared femtosecond lasers
  reaches beyond 1.6 keV ([Popmintchev et al., *Science* 336, 1287 (2012)](https://ui.adsabs.harvard.edu/abs/2012Sci...336.1287P/abstract)).
  So frequency climbing to the muonic-binding decade is established physics, driven entirely by
  the laser.
- **Spontaneous parametric down-conversion.** Pairs are seeded by the vacuum but appear only in
  proportion to the pump power, and each pair's energy is taken from a pump photon.
- **Dynamical Casimir effect.** Photons appear at half the drive frequency only while a SQUID
  modulates the boundary of a superconducting line
  ([Wilson et al., *Nature* 479, 376 (2011)](https://doi.org/10.1038/nature10561)). The vacuum seeds
  the pairs, and the drive pays for them.

No measured process up-converts vacuum fluctuations without a pump. A passive vacuum crystal,
which has no pump, is the case D4 covers.

**D5: could a doubled field strip the stuck muon?** [`Muon_Economy.md`](https://github.com/rhovision-org/quantum-logical-framework/pull/399)
(PR #399) leaves stripping the stuck muon from `(αμ)⁺` as the one lever. In ledger terms, the exit
half needs an action-carrying partner. A photon at or above the binding energy is such a partner,
whatever made it, but a closed vacuum cascade is not (D4). For photons the cost follows from measured
inputs. Hydrogenic scaling of hydrogen's threshold cross-section `6.30 × 10⁻¹⁸ cm²` by `Z²` and the
reduced mass (`201.07 mₑ`) gives a binding of 10.94 keV, matching the measured 10.9 keV, and
`σ = 3.9 × 10⁻²³ cm²`. A 63% chance of stripping needs a fluence of `1/σ = 2.6 × 10²² photons/cm²`,
which is `4.5 × 10⁷ J/cm²`. Even if a diffraction-limited spot, `(λ/2)² = 3.2 × 10⁻¹⁷ cm²`, sat
exactly on the ion, that is **9.0 GeV of photons per strip**. A reactivated muon returns at most
`200 × 17.59 MeV = 3.5 GeV` (the sticking ceiling) and costs 4.70 GeV to make. So photostripping
loses by a factor of 2.6 before any conversion efficiency. It also assumes the ion's position is
known to within an ångström, and it uses the threshold cross-section, which is the largest. With a
10 nm spot the factor is 8 × 10⁴. The kill condition holds whether the photons come from doubling or
anything else.

The kill covers direct photoionization only. The resonant route, `2p ← 1s` at 8.2 keV followed by
collisional stripping of the excited ion, is not computed here. That near-resonance form is the
query [`Muon_Economy.md`](https://github.com/rhovision-org/quantum-logical-framework/pull/399) leaves
open.

**Verdict on the intuition.** The intuition is correct that phase-matched doubling is how frequency
climbs. Measured physics climbs to keV this way, and the closure algebra has it (D2). But a climb of
vacuum closures carries no action at any rung (D4). It cannot close a nucleon, cannot lift the
`D + T` zero, and gains nothing in the ledger. Climbing with a pump is ordinary harmonic generation,
paid for by the pump, and at the muonic scale the photons cost more than the reactivated muon
returns (D5). Free energy from the cascade stays a #376 FE5 question; nothing here supplies joules.
What remains open: whether some non-closed vacuum structure (an open strand the vacuum supplies
without a pump) exists. In this model none does, since vacuum closures are closed by definition. A
second open question is the resonant stripping route.

## 25. The lepton catalyst: what a muon has to be (registered census, 2026-12-09)

Registration: [`data/muon_catalyst_registration.md`](data/muon_catalyst_registration.md), committed
before any code. Run with [`muon_catalyst_census.py`](muon_catalyst_census.py) (exact, under two
seconds); output in [`data/muon_catalyst_census.json`](data/muon_catalyst_census.json). Lean:
[`lean/QLF_LeptonCatalyst.lean`](lean/QLF_LeptonCatalyst.lean), no QLF axioms.

**The question.** §22 left one physical case where a catalyst is known to work, muon catalysis, and
found that the electron word cannot lift the `D + T` zero. The muon carries the electron's charge,
so a closed muon loop fails in the same way. The test asks whether the muon can be built from the
frozen lepton rungs `e = ^<v>`, `μ = ^^<vv>`, `τ = ^^</>vv\`
([`lean/QLF_LeptonStageB.lean`](lean/QLF_LeptonStageB.lean)) so that it does what §22 requires.

**The construction (a representation choice, labelled).** A lepton bound in the entrance molecule is
read as a closed loop that straddles the reaction: a segment `a` of its cycle runs with the entrance
and the rest leaves with the products. For a neutral rung the two pieces have opposite boundaries
(`cut_balances`), so the ledger balances with no further input. A charged rung carries boundary
`(0, 0, 0, 1)` (`charged_rung_disp`), so its pieces sum to that charge (`cut_sum`): the ledger
balances with the lepton's charge counted once, not with zero. (The registration's sentence
"`act a = −act c`" holds for the neutral rungs only.) In both cases only the entrance boundary
changes, to `b + act a`. Every cyclic rotation and every split point is enumerated; none is chosen.

| Question | Null | Outcome |
|---|---|---|
| M1: a whole rung, neutral or charged, lifts the zero | none | **Null holds** (`whole_rung_keeps_dt_zero`, `charged_rung_keeps_dt_zero`, every length) |
| M2: some leptonic cut (`N(a) = 0`) lifts it, per generation | none | **Null fails, as predicted, for all three generations** |
| M3: the leptonic lifting classes are the same for every generation | same | **`e` and `μ` identical**: `±(1, −1, 0)`, the two-twist segment `^<`. `τ` adds six classes that use its `z` axis |
| M4: a cut of the neutrino `^v` lifts it | none | **Null holds** (`neutrino_cuts_keep_dt_zero`) |
| M5: fraction of cuts that are leptonic and lift (exploratory) | — | neutral: `e` 2/12, `μ` 4/30, `τ` 12/56; charged: `e` 4/20, `μ` 6/42, `τ` 12/72 |

In every row of the census the channel is nonzero exactly when the boundary is unmixed, as in §22.
That is an exact computation at the first allowed length for these boundaries, not a theorem:
unmixing alone does not prove a nonzero amplitude.

**Two theorems behind the table.**

- `unmixes_iff_two_odd`: an addition unmixes an entrance that is odd on all three spatial axes iff
  it is odd on at least two. With `leptonic_not_three_odd` (a strand with `N = 0` is never odd on
  all three), a leptonic catalyst is odd on exactly two. This turns the verbal argument of §21–§22
  into a proof.
- `catalytic_segment_generation_blind`: every generation's rung contains the two-twist segment `^<`
  (half of the electron cycle, a shorter piece of the muon and tau rungs) as the first two twists of
  a rotation, the segment has `N = 0`, and it unmixes the entrance. The channel
  amplitude is a function of the boundary alone, so the three generations give the same amplitude,
  `102965940·σz` at the first allowed length (`274575840·σz` when the charge twist rides in the
  segment; both computed, not proved).

**What it means.**

1. **The muon is synthesized as a cut loop, not a closed one.** In this model a catalyst works only
   while its cycle is open across the reaction: a two-twist piece of a two-axis loop runs with the
   entrance and the rest leaves with the products. A whole loop (any generation, either charge state) and a
   one-axis loop (the neutrino) cannot do it. That fits the known cases: neutral particles do not
   catalyze, and positive ones cannot be the partner (`no_dd_antimuon_closure`, §11).
2. **Within this representation, the closure role does not distinguish the muon from the electron**
   (non-identifiability in the model, not a physical statement that they are equivalent). The catalytic segment, its
   amplitude and its quark number are the same for `e` and `μ`. If anything the electron has the
   larger fraction of catalytic cuts (1/6 against 2/15). So the reason the muon works and the
   electron does not lies outside this model: the muon's reduced mass makes the molecule about 200
   times smaller, and the twist model carries no mass or length scale. This counts against the
   reading in [`Fusion.md`](Fusion.md) §3b that generation *depth*, as closure structure, is what
   makes the muon a catalyst. The depth that matters is the mass, an input.
3. **The model cannot identify a cheaper, longer-lived or non-sticking catalyst.** The closure
   specification is: negative charge, no quark number, a segment odd on exactly two spatial axes.
   The electron already meets it, so the specification does not separate candidates. That is a
   limit of the model, not an exclusion of physical alternatives: every axis along which a better
   catalyst would differ
   (mass, hence molecule size; lifetime; the sticking probability; production cost) is an energy or
   rate quantity the model lacks. In particular sticking is not representable: no strand with
   `N = 0` closes a nucleus (`no_lepton_closes_proton`; ⁴He has `N = 12`, so the same count applies), and
   the stuck exit `(μHe) + n` and the free exit `He + n + μ` have the same boundary, so a
   boundary-only amplitude cannot tell them apart.

**Principle and exception (for [`Principle_Ladder.md`](Principle_Ladder.md)'s taxonomy).**
*Principle (proved, this representation):* a reversal-protected entrance zero is lifted only by a
strand that is odd on two spatial axes, which for a lepton means a cut of a two-axis loop.
*Known exception, physical:* the electron meets the closure specification and does not catalyze
fusion. The exception restricts the principle's domain to what it says, accessibility of an
amplitude, and marks the missing piece: a mass scale. *Status:* the §30 words' `D + T` zero itself
disagrees with experiment (§20), so the whole construction is about these representations, not a
rate. No fusion, rate or net-energy claim.
