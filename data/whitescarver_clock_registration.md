# Registration: the Whitescarver Clock as the vacuum ratchet, FE1–FE2 (2026-12-10)

Part of the [Quantum Logical Framework (QLF)](../README.md). Issue
[#376](https://github.com/rhovision-org/quantum-logical-framework/issues/376) (FE1, FE2), child
[#396](https://github.com/rhovision-org/quantum-logical-framework/issues/396). Written and committed
before the proofs.

## The proposal

Jim, 2026-12-10: *"The vacuum ratchet is an or gate that ticks when it gets an up or down. There must
be a way to build that."* Then: *"Whitescarver clock."* The clock of #376 §3 has two complementary
listeners `A` and `B`, a cooperative closure `A ⊕ B = 1` that makes the relationship certain without
resolving which side occurred, a tick, and a renewal that restores the listening boundary. The vacuum
ratchet is that clock with `A` listening for an up and `B` for a down.

## Questions and predictions

- **W1 (FE1, the tick).** On every up-or-down event exactly one listener fires, so the tick is the
  OR of the listeners and their XOR is 1. Prediction: provable.
- **W2 (FE2).** The tick record is the same for up and down, so no reading of the record recovers
  the side (`xor_record_does_not_select_side`). A side record does recover it
  (`side_record_resolves_binary`). Prediction: provable.
- **W3 (ticks are not action).** The tick count is the unsigned count `#up + #down`, while the
  signed action is `#up − #down`. Neither determines the other. On a closed (vacuum) environment the
  clock ticks without bound while the signed action stays zero. Prediction: provable. This is the
  ratchet as a clock, not a source (`ticks_balanced`, [`QLF_PerpetualClock`](../lean/QLF_PerpetualClock.lean)).
- **W4 (the cost of renewal).** A renewal that drops the side maps two events to one tick, so it
  forgets one bit per tick. A renewal that keeps the sides needs `2ⁿ` distinguishable records after
  `n` ticks. So no clock with a finite memory renews injectively for ever: after enough ticks two
  different histories must share a record. Prediction: provable (pigeonhole). This places FE6's
  question exactly. The clock pays either in memory or in forgetting, and whether forgetting costs
  physical energy is FE5, which this does not touch.

## What would count against the reading

W3 or W4 failing. In particular, a bounded-memory renewal that stays injective would make the ratchet
a candidate source in the ledger.

## Scope

Ledger and information results only. No energy scale, no work claim. FE3 (work transfer), FE5
(energy rendering) and FE6–FE7 stay open.

## Addendum, 2026-12-10: FE3 as a transistor (registered before proving)

Jim: *"Quantum action takes no energy, like a transistor."* Then *"Do it."* Model: a **supply**
strand `s` (open, carrying signed action), a **gate** `g` (the clock's closed tick history), and a
**load** `r`. The circuit is the joint history of all three in any order.

- **X1 (the gate is free).** A closed gate, interleaved in any order, adds no signed action to the
  circuit. Prediction: provable.
- **X2 (the load is fed only by the supply).** If the circuit closes, the load receives exactly the
  supply's action, `disp r = −disp s`, whatever the gate did. Prediction: provable.
- **X3 (no supply, no load).** With a closed supply (the vacuum), a closing circuit gives the load
  zero action. Prediction: provable.
- **X4 (the switch).** With supply `[^]` and load `[v]`, a gate that connects the load closes the
  circuit, and one that does not leaves it open. The gate costs zero action in both states, so a
  free gate decides whether a resource that neither part reaches alone is reached. Prediction:
  provable, from `cross_closure_exists`.
- **X5 (repetition).** `k` supply quanta gated through any number of ticks deliver `k` times one
  quantum's action, independent of the tick count. Prediction: provable.

What would count against the reading: X2 or X5 failing, which would mean the gate supplies action.

## Scope after review (2026-12-11, Aria on PR #402)

The registered predictions held as theorems. Their scope is narrower than some earlier wording:

- **FE3 is a closure ledger.** `gate_free` is zero net signed displacement, not zero switching energy.
  `load_fed_by_supply` holds if the whole circuit history closes; it does not prove delivery or causal
  transfer. `clock_switch` compares two histories. Switch semantics are now explicit: `circuit on` is
  a Boolean-selected connection (`circuit_closes_iff`), and `tick_controlled_circuit` lets the clock's
  tick select it. Signed action is not physical work; FE5 is open.
- **W2.** The record does not recover the side. That the side is retained by the environment is a
  premise, and so are the renewal dynamics.
- **W4.** `2ⁿ` counts arbitrary binary input histories, not the subset a fixed vacuum history allows.
  Non-injectivity of a finite record does not by itself imply physical erasure or an energy cost.
