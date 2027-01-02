# Active inference in neuroscience, read on closures

> Part of the [Quantum Logical Framework (QLF)](README.md). **ZFA** (Zero Free Action) is equal and
> opposite quantum logical action with zero free energy, the principle of QLF.

Computational neuroscience has a working model of active inference: a small set of equations that is
fitted to what people do, trial by trial. This page writes those equations on twist histories and states
what becomes a theorem. Three results carry the page:

1. **The free energy of an open history is the surprise of its closing**, and less free energy means more
   ways to close.
2. **The next step needs no chooser.** Least free energy weights each next twist by the number of closures
   it leads to. In the language of fitted models that is policy precision one.
3. **The ledger is the Markov blanket** between the parts of a closure, and parts that close together have
   at least as many ways as parts that close apart.

The proofs are in [`QLF_ActiveInference`](lean/QLF_ActiveInference.lean), with no axioms. The registry
entries are P58–P63 (proved) and C52 (conjecture) in [`Principles.md`](Principles.md). An exact small model,
[`active_inference_closure.py`](active_inference_closure.py), checks them by enumeration.

**Scope, stated once.** The theorems are about finite models and twist histories, counted without phases, with the prior as
an input. They say something about a brain only when its states are encoded as closures by an encoding that
could fail ([`Framing.md`](Framing.md) §2a). That brains work this way is C52, a conjecture.

## 1. The map

| In the neuroscience model | On closures | What is proved |
|---|---|---|
| **Perception**: beliefs that minimize variational free energy | Condition the prior on the datum "this history closes" | The minimum is the surprise of closing, reached only there (§2) |
| **Policies** weighted by a softmax of free energy, with precision `γ` | The share of closures through each next twist | The unique minimizer; the count is `γ = 1` (§3) |
| **Expected free energy**: information gain plus preference | P41's value of a question, plus preference | The exact odds at which asking stops (§4) |
| **Markov blanket** between agent and world | The ledger between one part of a closure and the rest | The coarsest statistic that separates them (§5) |
| **Collective** active inference | Two open histories that close jointly | Joint surprise is at most the sum, and when it is strictly less (§6) |
| **Precision** on prediction errors | A weight on each axis of the ledger | Positive weights agree at closure; a zero weight hides an open axis (§7) |

The equations are those of Friston et al. (2017) and Da Costa et al. (2020). The mathematics of §2 and §4 is
standard, and §3 is the finite Doob transform, known in control theory as KL control (Todorov 2009; Kappen,
Gómez & Opper 2012). What QLF supplies is the datum, closure, and the count that replaces a fitted value.

## 2. Free energy is the surprise of closing (P58)

For a generative model with hidden states `s` and a datum, write `J(s)` for the joint probability. Then
`F(q) = Σ q log(q/J)` is at least `−log(evidence)`, with equality exactly at the Bayesian posterior
(`freeEnergy_min`). Take "the history closes" as the datum and `C` as the candidates that close:

> `F(q) ≥ −log p(C)`, with equality iff `q` is the prior conditioned on closure (`closure_freeEnergy_min`).

With all continuations equally likely, an open history `h` with `n` twists left has least free energy
`n log 8 − log W(h, n)`, where `W` counts its completions (`closureSurprise_eq`, `uniform_freeEnergy_min`).
At a fixed horizon, less surprise and more ways to close are the same order (`surprise_le_iff`).

**Where `log 2` sits.** The surprise of closing is `log 2` iff half the prior closes
(`half_closes_log_two`). So `log 2` is the *value* of the least free energy in the one-bit case. This extends
gate CC5 ([`Cooperative_Intelligence.md`](Cooperative_Intelligence.md) §5b) from one bit to any finite model,
and agrees with its sign: resolving a uniform bit is a gain of `log 2`, not a fall in free energy. The
conditioning step was already proved as the minimum-relative-entropy revision
([`QLF_ClosureInference`](lean/QLF_ClosureInference.lean)). Here it is the exact minimum of the neuroscience
functional, once closure is the datum.

## 3. The next step needs no chooser (P59, P60)

Give each of the eight next twists equal prior weight, and let the datum be that the history closes `n` steps
later. Free energy over the next twist has one minimizer (`step_posterior_unique`):

> `q(t) = W(h·t, n) / W(h, n+1)`: the share of all completions that begin with `t`.

Follow it to the end and every completion is equally likely (`pathProb_closed`), and nothing that fails to
close ever occurs (`pathProb_open`). [`Closure_Walk.md`](Closure_Walk.md) uses this as its exact sampler; here
it is the policy posterior. Nothing in it evaluates options and picks. The distribution *is* the count. That
active inference is the count, with no one choosing, is Jim's reading (2026-11-30: *"There is never a choice.
Active inference is foundational"*), and this is the theorem it rests on.

For `^` with three twists left there are 21 ways to close. The next twist is `v` in 8 of them, `^` in 1, and
each of the other six in 2.

**A forced closure informs no one.** Seeing the next step is worth nothing exactly when at most one twist can
still close (`step_information_zero_iff`). After `^` with one twist left, `v` is forced (`last_step_forced`).
This is the exact form of Jim's *"a forced closure is not active inference"*.

**Precision.** Fitted models raise the weights to a power `γ`, written `1/β` with `β` called *decision
uncertainty*. The odds between two live twists are then `(W₁/W₂)^γ` (`oddsAt_eq_exp`). Where the counts
differ, only `γ = 1` gives the odds of the count (`count_is_precision_one`). Higher `γ` is more decided than
the possibilities are, and lower `γ` is less.

## 4. When asking stops (P61)

Expected free energy is minus information gain minus expected log preference (`efe_decomposition`). For a
noiseless question the gain is exactly P41's value of inquiry (`efe_deterministic`), so inquiry, the third
piece proposed in [`JEPA_QLF.md`](JEPA_QLF.md) §4, is a term the neuroscience model already contains. With no
preference, the least expected free energy belongs to the most informative question
(`flat_preference_asks`).

Preference can silence the question. Take an observation that is even beforehand, against staying with a
preferred sight. Looking costs more than staying iff

> odds of the preference > `exp(2 · information gain)` (`inquiry_threshold`).

For a fair bit read without noise the threshold is **4 to 1** (`inquiry_silenced_iff`). A less reliable
source is abandoned much sooner:

| Reliability of the source | Information gain (nats) | Asking stops at odds |
|---|---|---|
| 100 % | 0.693 | 4.00 |
| 90 % | 0.368 | 2.09 |
| 75 % | 0.131 | 1.30 |
| 60 % | 0.020 | 1.04 |

The threshold is for one look with no later use of the answer. When the answer improves later steps, asking is
worth more.

## 5. The ledger is the blanket (P62)

Cut a closure into an inside part and an outside part. Let any statistic `D` of the inside be proposed as the
boundary. Given `D`, inside and outside are independent **iff `D` refines the ledger**
(`blanket_iff_refines_ledger`). So the ledger is a Markov blanket, and it is the coarsest one: whatever
separates the parts must carry at least the net action on the four axes.

Over the 168 closures of length four, cut in the middle, the halves share 2.75 nats. Given the ledger they
share 0. Given one axis only, they still share 1.88.

This settles one case of the claim in [`Hierarchical_Control.md`](Hierarchical_Control.md) §3.1 that a
topological boundary is a statistical one. It is the blanket of probability theory (Pearl's), for two parts of
one closure. It is not a proof that hadrons, cells or people have the dynamical blankets of the free energy
principle. That step is disputed on its own ground: Bruineberg et al. (2022) argue that the two kinds of
blanket are confused, and Aguilera et al. (2022) find that in linear systems the required condition holds only
for narrow choices of the parameters.

## 6. Collective intelligence (P63)

Two open histories can each close alone, or close together. Joint completions include every pair of separate
ones, so `W(h h′, n+m) ≥ W(h, n) · W(h′, m)` (`ways_joint_ge`). In surprise:

> The joint surprise is at most the sum of the separate ones (`joint_surprise_le`). It is strictly less iff
> some joint completion leaves a part open (`joint_surprise_lt_iff`).

| Parts | Twists left | Ways apart | Ways together | Surprise saved (nats) |
|---|---|---|---|---|
| `^` and `v` | 1 and 1 | 1 | 8 | 2.08 |
| `^` and `^` | 1 and 1 | 1 | 1 | 0 |
| `^>` and `v<` | 2 and 2 | 4 | 168 | 3.74 |
| `^` and `>` | 3 and 3 | 441 | 2820 | 1.86 |

With nothing left to add, `^` and `v` are each stuck, and together they are already closed
(`closable_only_together`). A copy of oneself can save nothing. An opposite saves the most in the table.

Three results then fit together as an account of a group:

- **What to share.** By §5 the ledger is enough. Each side's beliefs about the other depend on nothing else
  that the other could report. The route can stay private.
- **Why to share.** Joint closure never has more surprise, and differences are where it has less.
- **What to ask.** Another's answer never lowers the value of a question, and a copy of one's own adds nothing
  (P41).

The gain is in possibility. It is not a promise that the members will find the joint closure, and a shared
ledger has to be honest to be a blanket. Kaufmann, Gupta & Taylor (2021) simulate collective intelligence
emerging when agents can model one another and align goals. Waade et al. (2025) show that a group of active
inference agents can be fitted as one agent when it has a blanket of its own, and that conflicting preferences
lower the group's precision. Both are simulations.

## 7. What precision can hide

Weight the squared ledger error on each axis by a precision. If all four precisions are positive, the error
vanishes exactly at closure, whatever their sizes (`precise_error_zero_iff`). If one is zero, an open history
can show no error at all (`ignored_axis_hides_error`). Attention changes how errors are weighed. It cannot
change what closes, but it can hide that something has not. This is the same gap that
[`Blind_Spots.md`](Blind_Spots.md) reaches by another route.

## 8. Ryan Smith's work

Jim pointed to Ryan Smith (Laureate Institute for Brain Research), who spoke at the Center for Cognitive
Neuroscience Berlin (CCNB) on 9 May 2022: *Active inference as a computational framework for modeling
empirical data*. His group fits these equations to people, in depression, anxiety and substance use. Each of
the parameters they fit has a counterpart above.

| Smith and colleagues | Finding | On closures |
|---|---|---|
| Tutorial with Friston & Whyte (2022): a task with an optional hint | If winning is valued highly enough, the simulated agent stops asking for the hint | `inquiry_threshold` gives the odds for a single look |
| Approach–avoidance conflict (2020; `N = 478`) | Healthy participants had lower decision uncertainty `β` than both patient groups; `β` tracked self-reported difficulty deciding (`r = 0.45`) | `1/β` is the precision `γ` of §3 |
| Its preregistered replication (2023; `N = 480`) | Higher `β` in substance use replicated; higher `β` in depression and anxiety did not | The group result to rely on is the one in substance use |
| Heartbeat perception (2020; replication 2024) | Under a breath-hold, healthy participants raised the precision given to the heart's signal; patients did not | §7: a low weight on an axis mutes its error, without closing it |

The model gives these parameters a zero point. In a fitted model `γ` and the scale of the preferences multiply
each other, so the size of `γ` means little by itself. On closures the count sets the scale, and `γ = 1` says
that behaviour follows the possibilities exactly. That is not a reading of the fitted values above. Their
scale comes from fitted preferences, and the closure count was not part of those tasks.

## 9. The evidence in brains

- **For the equations.** Isomura et al. (2023) built the free energy of cultured rat neurons from early
  sessions and predicted the later change in their connections with an error below 4 %. Schwartenbeck et al.
  (2015) found midbrain activity that followed expected precision, in 24 people, by fMRI and not by measuring
  dopamine. Predictive coding in the cortex goes back to Rao & Ballard (1999).
- **For information gain in behaviour.** In a two-armed bandit with a paid cue, active inference fitted 25
  people better than the reinforcement learning models it was compared with (Zhang et al. 2025). Many of its brain correlates
  did not survive correction.
- **Against reading too much into it.** Isomura et al. note that the principle can be made to describe almost any data, so
  prediction on unseen data is the real test. Expected free energy is also not simply the free energy of the
  future: Millidge, Tschantz & Buckley (2021) examine where its information-seeking term comes from, and
  Lageman, Fahrenfort & Slagter (2026) review which predictions have support and ask for experiments that
  separate active inference from its rivals. Smith's group has addressed that question in a review (Hodson,
  Mehta & Smith 2024) and in a comparison with reinforcement learning (Chou et al. 2026). Only the citations of
  those two could be checked, so their findings are not reported here.

None of these studies tested closure. They support the equations that §§2–7 write on closures, not the claim
that a brain's states are closures.

## 10. The conjecture and its test (C52)

> **C52. A mind's next step is weighted by the ways it can close.** Where routes to a goal differ only in
> number, people take each next step in proportion to the number of routes it leaves open: policy precision one.

**Gate (proposed, not registered or run).** A task in which every completed route is worth the same, the number
of completions through each next step is known, and the participant can see or has learned the routes. Fit the
power `γ` on the counts.

- **Prediction:** `γ = 1`.
- **Kill condition:** a 95 % interval for the group that excludes 1.
- **Rivals:** `γ = 0` (steps taken evenly, blind to what follows), large `γ` (always the step with the most
  routes), and a habit of repeating the last step.
- **Size:** in the exact model, 60 trials recover `γ` with a standard error of 0.15 per person, and 240 trials
  with 0.08, when the participant follows the count. Real lapses widen both.

A failure would leave P58–P63 standing and would say that people do not count ways in such a task.

## 11. Open

1. An encoding of a real task as closures that could fail. C52's gate is the first candidate.
2. A preference that arises from the network's own closures. Here it is supplied, except in §3, where closing
   is the only preference.
3. Amplitudes. Everything here counts ways without their phases.
4. Learning: how the prior itself changes. The neuroscience models do it by counting.
5. The dynamical Markov blanket of the free energy principle, for any physical QLF object.

## References

- Aguilera, M., Millidge, B., Tschantz, A., Buckley, C. L. (2022). How particular is the physics of the free
  energy principle? *Physics of Life Reviews* 40, 24–50. [arXiv:2105.11203](https://arxiv.org/abs/2105.11203)
- Bruineberg, J., Dołęga, K., Dewhurst, J., Baltieri, M. (2022). The Emperor's New Markov Blankets.
  *Behavioral and Brain Sciences* 45, e183.
  [doi:10.1017/S0140525X21002351](https://doi.org/10.1017/S0140525X21002351)
- Chou, K. P., Hakimi, N., Hsu, T., Smith, R. (2026). A systematic empirical comparison of active inference
  and reinforcement learning models in accounting for decision-making under uncertainty. *Journal of
  Mathematical Psychology* 130, 103011. [doi:10.1016/j.jmp.2026.103011](https://doi.org/10.1016/j.jmp.2026.103011)
- Da Costa, L., Parr, T., Sajid, N., Veselic, S., Neacsu, V., Friston, K. (2020). Active inference on discrete
  state-spaces: A synthesis. *Journal of Mathematical Psychology* 99, 102447.
  [PMC7732703](https://pmc.ncbi.nlm.nih.gov/articles/PMC7732703)
- Friston, K., FitzGerald, T., Rigoli, F., Schwartenbeck, P., Pezzulo, G. (2017). Active Inference: A Process
  Theory. *Neural Computation* 29(1), 1–49. [doi:10.1162/NECO_a_00912](https://doi.org/10.1162/NECO_a_00912)
- Hodson, R., Mehta, M., Smith, R. (2024). The empirical status of predictive coding and active inference.
  *Neuroscience & Biobehavioral Reviews* 157, 105473.
- Isomura, T., Kotani, K., Jimbo, Y., Friston, K. J. (2023). Experimental validation of the free-energy
  principle with in vitro neural networks. *Nature Communications* 14, 4547.
  [PMC10406890](https://pmc.ncbi.nlm.nih.gov/articles/PMC10406890)
- Kappen, H. J., Gómez, V., Opper, M. (2012). Optimal control as a graphical model inference problem. *Machine
  Learning* 87, 159–182. [arXiv:0901.0633](https://arxiv.org/abs/0901.0633)
- Kaufmann, R., Gupta, P., Taylor, J. (2021). An Active Inference Model of Collective Intelligence. *Entropy*
  23(7), 830. [arXiv:2104.01066](https://arxiv.org/abs/2104.01066)
- Lageman, J., Fahrenfort, J. J., Slagter, H. A. (2026). Prediction in action: toward an empirical science of
  active inference. Preprint. [doi:10.31234/osf.io/jg372_v1](https://doi.org/10.31234/osf.io/jg372_v1)
- Lavalley, C. A., Hakimi, N., Taylor, S., et al. (2024). Transdiagnostic failure to adapt interoceptive
  precision estimates across affective, substance use, and eating disorders: A replication study. *Biological
  Psychology* 191, 108825. [medRxiv](https://www.medrxiv.org/content/10.1101/2023.10.11.23296870v1)
- Millidge, B., Tschantz, A., Buckley, C. L. (2021). Whence the Expected Free Energy? *Neural Computation* 33(2), 447–482.
  [arXiv:2004.08128](https://arxiv.org/abs/2004.08128)
- Rao, R. P. N., Ballard, D. H. (1999). Predictive coding in the visual cortex. *Nature Neuroscience* 2, 79–87.
  [doi:10.1038/4580](https://doi.org/10.1038/4580)
- Schwartenbeck, P., FitzGerald, T. H. B., Mathys, C., Dolan, R., Friston, K. (2015). The Dopaminergic Midbrain
  Encodes the Expected Certainty about Desired Outcomes. *Cerebral Cortex* 25(10), 3434–3445.
  [PMC4585497](https://pmc.ncbi.nlm.nih.gov/articles/PMC4585497)
- Smith, R. (2022). Active inference as a computational framework for modeling empirical data. CCNB Seminar,
  Freie Universität Berlin, 9 May 2022.
  [abstract](https://www.ewi-psy.fu-berlin.de/en/psychologie/einrichtungen/ccnb/seminar/2022_05_09_Ryan-Smith.html)
- Smith, R., Friston, K. J., Whyte, C. J. (2022). A step-by-step tutorial on active inference and its
  application to empirical data. *Journal of Mathematical Psychology* 107, 102632.
  [PMC8956124](https://pmc.ncbi.nlm.nih.gov/articles/PMC8956124)
- Smith, R., Kirlic, N., Stewart, J. L., et al. (2020). Greater decision uncertainty characterizes a
  transdiagnostic patient sample during approach-avoidance conflict: a computational modelling approach.
  *Journal of Psychiatry and Neuroscience* 46(1), E74–E87.
  [PMC7955838](https://pmc.ncbi.nlm.nih.gov/articles/PMC7955838)
- Smith, R., Lavalley, C. A., Taylor, S., et al. (2023). Elevated decision uncertainty and reduced avoidance
  drives in depression, anxiety and substance use disorders during approach–avoidance conflict: a replication
  study. *Journal of Psychiatry and Neuroscience* 48(3), E217–E231.
  [doi:10.1503/jpn.220226](https://doi.org/10.1503/jpn.220226)
- Smith, R., Kuplicki, R., Feinstein, J., et al. (2020). A Bayesian computational model reveals a failure to
  adapt interoceptive precision estimates across depression, anxiety, eating, and substance use disorders.
  *PLoS Computational Biology* 16(12), e1008484. [PMC7769623](https://pmc.ncbi.nlm.nih.gov/articles/PMC7769623/)
- Todorov, E. (2009). Efficient computation of optimal actions. *PNAS* 106(28), 11478–11483.
  [doi:10.1073/pnas.0710743106](https://doi.org/10.1073/pnas.0710743106)
- Waade, P. T., Olesen, C. L., Laursen, J. E., et al. (2025). As One and Many: Relating Individual and Emergent
  Group-Level Generative Models in Active Inference. *Entropy* 27(2), 143.
  [PMC11853804](https://pmc.ncbi.nlm.nih.gov/articles/PMC11853804/)
- Zhang, S., Tian, Y., Liu, Q., Wu, H. (2025). The neural correlates of novelty and variability in human
  decision-making under an active inference framework. *eLife* 13, RP92892.
  [PMC11928029](https://pmc.ncbi.nlm.nih.gov/articles/PMC11928029/)

Related: [`active_inference.md`](active_inference.md) · [`Hierarchical_Control.md`](Hierarchical_Control.md) ·
[`Cooperative_Intelligence.md`](Cooperative_Intelligence.md) · [`JEPA_QLF.md`](JEPA_QLF.md) ·
[`Requisite_Variety.md`](Requisite_Variety.md) · [`Blind_Spots.md`](Blind_Spots.md) ·
[`TheQuantumBrain.md`](TheQuantumBrain.md) · [`Closure_Walk.md`](Closure_Walk.md)
