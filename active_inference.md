# Active Inference in the Quantum Logical Framework

The universe functions as an **information ecology**. In such a system, anything that *creates* information has a natural evolutionary advantage, while anything that merely *consumes* it without creating more tends to disappear.

This is why active inference — by actively creating new information through the reduction of uncertainty — has a fundamental evolutionary edge. It explains why we observe order emerging in the universe rather than disorder.

## What the Python Demo Demonstrates

Our [`active_inference.py`](active_inference.py) shows a simple agent using Zero Free Action minimization to select among possible actions. The output demonstrates possibilistic agency: instead of following a fixed deterministic path, the agent evaluates possible futures and chooses the one that minimizes surprise.

This mirrors how agency works in the larger framework — selecting among timeless logical possibilities rather than determining them. The deterministic motor runs *after* the selection is made.

The demo assigns its free energies by hand and at random. The exact model is [`active_inference_closure.py`](active_inference_closure.py), and the theorems are in [`QLF_ActiveInference`](lean/QLF_ActiveInference.lean): least free energy weights each next step by the number of closures it leads to, so the distribution is the count and no chooser is needed. The equations of computational neuroscience, and the studies that fit them to people, are in [`Active_Inference_Neuroscience.md`](Active_Inference_Neuroscience.md).

This work directly builds on Karl Friston's "The Physics of Sentience."

See also: [AI.md](AI.md) — neuro-symbolic coprocessor architecture; [Hadrons_Markov_Blankets.md](Hadrons_Markov_Blankets.md) — Markov blankets as ZFA-enforcement boundaries at the particle scale; [BayesianMechanics.md](BayesianMechanics.md) — multiplicity principle as the root of probability and Bayesian update; [Hierarchical_Control.md](Hierarchical_Control.md) — derives Friston's free energy principle from ZFA: each ZFA closure minimizes free energy by log 2 nats, and active inference is the algebra's selection rule rather than an added postulate; [Active_Inference_Mathematics.md](Active_Inference_Mathematics.md) — reads ZFA-driven free-energy minimization as the selection principle of a new mathematical system.
