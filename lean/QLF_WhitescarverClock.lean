import QLF_PerpetualClock

/-!
# QLF_WhitescarverClock — the vacuum ratchet as a clock (#376 FE1–FE3, ledger form)

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Registration:
[`data/whitescarver_clock_registration.md`](../data/whitescarver_clock_registration.md); plan:
[`Free_Action_Research_Plan.md`](../Free_Action_Research_Plan.md) T3.

Jim, 2026-12-10: *"The vacuum ratchet is an or gate that ticks when it gets an up or down."* The
Whitescarver Clock of #376 §3: two complementary listeners, `A` for an up and `B` for a down; their
cooperative closure `A ⊕ B = 1` makes the relationship certain without resolving which side came; a
tick; and a renewal that restores the listening boundary.

* **W1** `listeners_complementary`, `tick_is_or`: on every single event that is an up or a down,
  exactly one listener fires, so the tick is their OR and their XOR is 1.
* **W2** `xor_record_does_not_select_side`, `side_record_resolves_binary`: the tick record is the same
  for up and down, so nothing read from it recovers the side; a side record does. That the side is
  *retained by the environment* is a premise, not proved here.
* **W3** `ticks_eq`, `signed_eq`, `ticks_do_not_fix_action`, `action_does_not_fix_ticks`,
  `vacuum_ratchet_ticks`: the tick count is the unsigned count, the signed action the signed one,
  neither determines the other, and on a closed environment the clock ticks without bound at zero
  signed action. In the signed ledger the ratchet is a clock, not a source.
* **Synthesis** `tick_synthesizes_bit`, `relation_certain_sides_open` (Jim: *"Bits are synthesized
  by logical operations."*): the XOR of two indeterminate listeners is a certain bit, and the tick
  record separates events from non-events.
* **W4** `renewal_two_to_one`, `side_records_count`, `bounded_memory_forgets`: the tick does not
  depend on the side. A memory keeping the sides of `n` arbitrary binary inputs needs `2ⁿ` records,
  so a finite memory eventually maps two input histories to one record. The count is over arbitrary
  binary inputs, not the subset a fixed vacuum history allows, and non-injectivity is a statement
  about records: it does not by itself imply a physical erasure or an energy cost. Renewal dynamics
  are a premise.
* **FE3, ledger form** `gate_free`, `load_fed_by_supply`, `vacuum_supply_feeds_nothing`,
  `load_scales_with_supply`, `clock_switch`, `circuit`, `circuit_closes_iff`,
  `tick_controlled_circuit`: signed-displacement accounting for a supply, a closed gate history and a
  load. `gate_free` is zero net signed displacement, not zero switching energy. `load_fed_by_supply`
  holds *if* the whole circuit history closes; it is not a proof of delivery or of causal transfer.
  `circuit on` is an externally selected connection; `tick_controlled_circuit` lets the clock's tick
  select it.

Signed action is not physical work: no energy scale, no work claim (FE5–FE7 open). No axioms.
-/

namespace QLF.WhitescarverClock

open QLF

/-- Listener `A` hears an up. -/
def listenA (t : Twist) : Bool := decide (t = Twist.up)

/-- Listener `B` hears a down. -/
def listenB (t : Twist) : Bool := decide (t = Twist.down)

/-- The ratchet ticks on an up or a down. -/
def tick (t : Twist) : Bool := listenA t || listenB t

/-- The events the clock is built for. -/
def Event (t : Twist) : Prop := t = Twist.up ∨ t = Twist.down

/-- **W1.** On every event exactly one listener fires: `A ⊕ B = 1`. -/
theorem listeners_complementary {t : Twist} (ht : Event t) : xor (listenA t) (listenB t) = true := by
  rcases ht with rfl | rfl <;> decide

/-- **W1.** The tick is the OR of the listeners, and it fires on every event. -/
theorem tick_is_or {t : Twist} (ht : Event t) : tick t = true := by
  rcases ht with rfl | rfl <;> decide

/-- **Synthesis.** The tick record is a bit: it fires on an event and not on a non-event. -/
theorem tick_synthesizes_bit : tick Twist.up = true ∧ tick Twist.plus = false := by decide

/-- **Synthesis.** The relation `A ⊕ B = 1` is certain on every event, while each side alone takes
    both values: the logical operation makes a certain bit out of two indeterminate ones. -/
theorem relation_certain_sides_open :
    (∀ t, Event t → xor (listenA t) (listenB t) = true) ∧
      (∃ t, Event t ∧ listenA t = true) ∧ (∃ t, Event t ∧ listenA t = false) :=
  ⟨fun _ ht => listeners_complementary ht, ⟨Twist.up, Or.inl rfl, by decide⟩,
    ⟨Twist.down, Or.inr rfl, by decide⟩⟩

/-- **W2.** The tick record is the same for up and down. -/
theorem record_side_blind : tick Twist.up = tick Twist.down := by decide

/-- **W2, `xor_record_does_not_select_side`.** No reading of the tick record recovers the side. -/
theorem xor_record_does_not_select_side :
    ¬ ∃ f : Bool → Twist, f (tick Twist.up) = Twist.up ∧ f (tick Twist.down) = Twist.down := by
  rintro ⟨f, hu, hd⟩
  rw [record_side_blind, hd] at hu
  exact absurd hu (by decide)

/-- **W2, `side_record_resolves_binary`.** Listener `A`'s own record recovers the side. -/
theorem side_record_resolves_binary :
    ∃ f : Bool → Twist, ∀ t, Event t → f (listenA t) = t := by
  refine ⟨fun b => if b then Twist.up else Twist.down, ?_⟩
  rintro t (rfl | rfl) <;> decide

/-- Ticks over an environment history. -/
def ticks (h : List Twist) : ℕ := h.countP tick

/-- Signed action on the clock's axis. -/
def signed (h : List Twist) : ℤ := (h.count Twist.up : ℤ) - h.count Twist.down

/-- **W3.** The tick count is the unsigned count. -/
theorem ticks_eq : ∀ h : List Twist, ticks h = h.count Twist.up + h.count Twist.down
  | [] => rfl
  | t :: h => by
      have ih := ticks_eq h
      unfold ticks at ih ⊢
      cases t <;> simp [List.countP_cons, List.count_cons, tick, listenA, listenB, ih] <;> omega

theorem signed_eq (h : List Twist) : signed h = (h.count Twist.up : ℤ) - h.count Twist.down := rfl

/-- **W3.** Equal ticks, different action. -/
theorem ticks_do_not_fix_action :
    ticks [Twist.up, Twist.down] = ticks [Twist.up, Twist.up] ∧
      signed [Twist.up, Twist.down] ≠ signed [Twist.up, Twist.up] := by decide

/-- **W3.** Equal action, different ticks. -/
theorem action_does_not_fix_ticks :
    signed [] = signed [Twist.up, Twist.down] ∧ ticks [] ≠ ticks [Twist.up, Twist.down] := by decide

/-- The vacuum environment: `k` closed up-down pairs. -/
def vacuum (k : ℕ) : List Twist := (List.replicate k [Twist.up, Twist.down]).flatten

theorem vacuum_closed (k : ℕ) : countBalanced (vacuum k) := by
  induction k with
  | zero => exact ⟨rfl, rfl, rfl, rfl⟩
  | succ k ih =>
      have e : vacuum (k + 1) = [Twist.up, Twist.down] ++ vacuum k := by
        simp [vacuum, List.replicate_succ]
      obtain ⟨h1, h2, h3, h4⟩ := ih
      rw [e]
      refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [List.count_append] <;> omega

theorem vacuum_counts (k : ℕ) : (vacuum k).count Twist.up = k ∧ (vacuum k).count Twist.down = k := by
  induction k with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
      have e : vacuum (k + 1) = [Twist.up, Twist.down] ++ vacuum k := by
        simp [vacuum, List.replicate_succ]
      rw [e]
      simp [List.count_append, ih.1, ih.2]

/-- **W3, the ratchet is a clock.** On a closed environment the clock ticks `2k` times while the
    signed action stays zero, for every `k`. -/
theorem vacuum_ratchet_ticks (k : ℕ) :
    countBalanced (vacuum k) ∧ ticks (vacuum k) = 2 * k ∧ signed (vacuum k) = 0 := by
  obtain ⟨hu, hd⟩ := vacuum_counts k
  refine ⟨vacuum_closed k, ?_, ?_⟩
  · rw [ticks_eq, hu, hd]; ring
  · rw [signed_eq, hu, hd]; ring

/-- **W4.** The tick does not depend on the side: up and down give one record, so the side stays with
    the environment. -/
theorem renewal_two_to_one :
    Twist.up ≠ Twist.down ∧ tick Twist.up = tick Twist.down := ⟨by decide, record_side_blind⟩

/-- **W4.** A clock that kept the sides of `n` ticks itself would need `2ⁿ` distinguishable records. -/
theorem side_records_count (n : ℕ) : Fintype.card (Fin n → Bool) = 2 ^ n := by simp

/-- **W4, `bounded_memory_forgets`.** A memory of `M < 2ⁿ` states cannot keep the sides of `n` ticks:
    two different side histories get the same record. -/
theorem bounded_memory_forgets {n M : ℕ} (hM : M < 2 ^ n) (rec : (Fin n → Bool) → Fin M) :
    ∃ s₁ s₂, s₁ ≠ s₂ ∧ rec s₁ = rec s₂ := by
  apply Fintype.exists_ne_map_eq_of_card_lt
  simpa using hM

/-! ## FE3 in the signed ledger: the clock as a transistor-like gate

Jim: *"Quantum action takes no energy, like a transistor."* A **supply** strand `s`, a **gate** `g`
(the clock's closed tick history) and a **load** `r`; the circuit is any ordering of the three.
These are statements about signed displacement only. The gate adds zero net signed displacement (X1);
*if* the circuit closes, the load's signed displacement is the negative of the supply's (X2, X3, X5);
and a Boolean connection, which the clock's tick can select, decides whether a circuit that neither
part closes alone closes (X4). Zero signed displacement is not zero switching energy, and a closing
history is not a proof of delivery or causal transfer. -/

open QLF.ClosureChannels

theorem disp_of_perm {h h' : List Twist} (hp : h.Perm h') : disp h = disp h' := by
  simp only [disp, hp.count_eq]

/-- **X1.** A closed gate, in any order, adds no signed action. -/
theorem gate_free {w g h : List Twist} (hg : countBalanced g) (hp : h.Perm (w ++ g)) :
    disp h = disp w := by
  rw [disp_of_perm hp, disp_append, (balanced_iff_disp g).mp hg, add_zero]

/-- **X2.** If the circuit closes, the load receives exactly the supply's action. -/
theorem load_fed_by_supply {s g r h : List Twist} (hg : countBalanced g)
    (hp : h.Perm (s ++ g ++ r)) (hc : countBalanced h) : disp r = - disp s := by
  have h0 := (balanced_iff_disp h).mp hc
  rw [disp_of_perm hp, disp_append, disp_append, (balanced_iff_disp g).mp hg, add_zero] at h0
  exact (neg_eq_of_add_eq_zero_right h0).symm

/-- **X3.** No supply, no load: with a closed supply a closing circuit gives the load nothing. -/
theorem vacuum_supply_feeds_nothing {s g r h : List Twist} (hs : countBalanced s)
    (hg : countBalanced g) (hp : h.Perm (s ++ g ++ r)) (hc : countBalanced h) : disp r = 0 := by
  rw [load_fed_by_supply hg hp hc, (balanced_iff_disp s).mp hs, neg_zero]

/-- **X4, the switch.** Supply `[^]`, any number of gate ticks, load `[v]`: connected, the circuit
    closes; unconnected, it stays open. The gate's action is zero in both states. -/
theorem clock_switch (k : ℕ) :
    disp (vacuum k) = 0 ∧ countBalanced ([Twist.up] ++ vacuum k ++ [Twist.down]) ∧
      ¬ countBalanced ([Twist.up] ++ vacuum k) ∧ ¬ countBalanced [Twist.up] ∧
        ¬ countBalanced [Twist.down] := by
  have hv := (balanced_iff_disp _).mp (vacuum_closed k)
  refine ⟨hv, ?_, ?_, ?_, ?_⟩
  · rw [balanced_iff_disp, disp_append, disp_append, hv, add_zero]; decide
  · rw [balanced_iff_disp, disp_append, hv, add_zero]; decide
  · rw [balanced_iff_disp]; decide
  · rw [balanced_iff_disp]; decide

/-- **X5.** `k` supply quanta through any gate deliver `k` quanta's action to the load, whatever the
    number of ticks. -/
theorem load_scales_with_supply {u g r h : List Twist} (k : ℕ) (hg : countBalanced g)
    (hp : h.Perm (QLF.PerpetualClock.ticks u k ++ g ++ r)) (hc : countBalanced h) :
    disp r = - (k • disp u) := by
  rw [load_fed_by_supply hg hp hc, QLF.PerpetualClock.open_ticks_disp]

/-- A Boolean-controlled connection: the load is in the circuit exactly when `on`. -/
def circuit (on : Bool) (s g r : List Twist) : List Twist := s ++ g ++ (if on then r else [])

/-- **X4, with switch semantics.** Supply `[^]`, gate `vacuum k`, load `[v]`: the circuit closes
    exactly when the connection is on. -/
theorem circuit_closes_iff (k : ℕ) (on : Bool) :
    countBalanced (circuit on [Twist.up] (vacuum k) [Twist.down]) ↔ on = true := by
  obtain ⟨_, h1, h2, _, _⟩ := clock_switch k
  cases on
  · simp only [circuit, if_neg (by decide : ¬ (false = true)), List.append_nil]
    exact ⟨fun h => absurd h h2, fun h => absurd h (by decide)⟩
  · simp only [circuit, if_true]
    exact ⟨fun _ => trivial, fun _ => h1⟩

theorem tick_iff_event (t : Twist) : tick t = true ↔ Event t := by
  cases t <;> simp [tick, listenA, listenB, Event]

/-- **X4, gate-controlled.** Let the clock's tick on an environment event `e` select the connection:
    the circuit closes exactly when `e` is an up or a down. -/
theorem tick_controlled_circuit (k : ℕ) (e : Twist) :
    countBalanced (circuit (tick e) [Twist.up] (vacuum k) [Twist.down]) ↔ Event e := by
  rw [circuit_closes_iff, tick_iff_event]

end QLF.WhitescarverClock
