import QLF_ClosureRenewal
import QLF_Morphogenesis
import QLF_ElectronClosure

/-!
# QLF_PerpetualClock — a closed cycle ticks forever and is not a source

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Companion:
[`Free_Action_Research_Plan.md`](../Free_Action_Research_Plan.md) track T2; tracking issue #376.

A **clock** is a closed cycle `c` (count-balanced) run `k` times: `ticks c k = c ++ c ++ … ++ c`.
This module answers two questions about it with counts alone.

* **PC1 · It ticks forever.** `ticks_balanced`: every completed tick is again a closure, for every
  `k`. Nothing in the substrate wears the cycle out: by `closure_renewal`, after a closure the
  closing futures are the vacuum's. This is the substrate form of "atoms clock perpetually": a
  closed mode is renewed by its own completion, at zero net signed action per tick.
* **PC2 · Its phase returns every two ticks.** `ticks_fold`: the ordered Pauli fold of `k` ticks is
  `σ(c)^k · I`, with `σ(c) = ±1` the closure sign. So `ticks_fold_even`: after an even number of
  ticks the fold is `I` for every clock. The electron's internal cycle `^<v>` has `σ = −1`
  (`electronCycle_folds_negI`), so it needs two turns to return (`electron_clock_two_turns`): the
  spinor `4π`, now as a clock period.
* **PC3 · It is not a source.** `clock_residue_bounded`: at every moment, after any number of ticks,
  the signed action a clock holds unbalanced — the most it could hand to a partner without receiving
  any back — is at most one cycle's length, `l1 (disp p) ≤ |c|` for every prefix `p` of `ticks c k`.
  The bound does not grow with `k`. A perpetual clock buffers at most one cycle's action; it never
  accumulates a supply.
* **PC4 · A source is an open strand, and it is spent one for one.** `open_ticks_disp`: repeating an
  open strand `u` multiplies its boundary state, `disp (ticks u k) = k • disp u`, so the residue does
  grow with `k` (`open_ticks_l1`). But that residue is an imbalance, and the ledger is conserved by
  every local event (`QLF_Morphogenesis.events_conserve_ledger`, `hop_flux`): whatever a load
  receives, the source loses.

So perpetual clocking and perpetual supply are different things, and the difference is decided by
counts: closed cycles tick without bound and hold a bounded residue; only open strands carry an
unbounded one, and they pay for it. This is bookkeeping in the method's sense: it is about the signed
action ledger, not joules. It does not say what energy a cycle has (`QLF_ActionLocalization`: one
action quantum per closure at every depth), nor rule out a transfer of a conserved resource from one
perspective to another, which `QLF_CrossCoupling.cross_closure_exists` shows is possible. No axioms.
-/

namespace QLF.PerpetualClock

open QLF QLF.ClosureChannels QLF.EdgeSign QLF.ClosureRenewal QLF.Morphogenesis

/-- `k` ticks of the cycle `c`. -/
def ticks (c : List Twist) (k : ℕ) : List Twist := (List.replicate k c).flatten

@[simp] theorem ticks_zero (c : List Twist) : ticks c 0 = [] := rfl

theorem ticks_succ (c : List Twist) (k : ℕ) : ticks c (k + 1) = c ++ ticks c k := by
  simp [ticks, List.replicate_succ]

@[simp] theorem ticks_length (c : List Twist) (k : ℕ) : (ticks c k).length = k * c.length := by
  induction k with
  | zero => simp
  | succ k ih => rw [ticks_succ, List.length_append, ih]; ring

/-! ## PC1  A closed cycle ticks forever -/

/-- **PC1.** Every completed tick of a closed cycle is a closure. -/
theorem ticks_balanced {c : List Twist} (hc : countBalanced c) (k : ℕ) :
    countBalanced (ticks c k) := by
  induction k with
  | zero =>
    rw [ticks_zero, balanced_iff_disp]
    simp [disp]
  | succ k ih =>
    rw [ticks_succ]
    exact (countBalanced_append_iff hc _).2 ih

/-- After `k` ticks the closing futures are the vacuum's: the clock leaves no obligation. -/
theorem ticks_renew {c : List Twist} (hc : countBalanced c) (k : ℕ) (f : List Twist) :
    countBalanced (ticks c k ++ f) ↔ countBalanced f :=
  countBalanced_append_iff (ticks_balanced hc k) f

/-! ## PC2  The phase returns every two ticks -/

/-- **PC2.** The fold of `k` ticks is the closure sign to the `k`. -/
theorem ticks_fold {c : List Twist} (hc : countBalanced c) (k : ℕ) :
    twistMatrixFold (ticks c k) = (((connectionPhase c : ℤ) : ℂ) ^ k) • (1 : M) := by
  induction k with
  | zero => simp [ticks, twistMatrixFold]
  | succ k ih =>
    rw [ticks_succ, fold_append, fold_eq_connectionPhase hc, ih, smul_mul_smul_comm, one_mul,
      pow_succ']

/-- After an even number of ticks every clock is back at `I`. -/
theorem ticks_fold_even {c : List Twist} (hc : countBalanced c) (k : ℕ) :
    twistMatrixFold (ticks c (2 * k)) = 1 := by
  rw [ticks_fold hc, pow_mul]
  have hs : (((connectionPhase c : ℤ) : ℂ)) ^ 2 = 1 := by
    rcases connectionPhase_sign c with h | h <;> rw [h] <;> norm_num
  rw [hs, one_pow, one_smul]

/-- **The electron clock takes two turns.** One turn of `^<v>` folds to `−I`, two to `I`. -/
theorem electron_clock_two_turns :
    twistMatrixFold (ticks electronCycle 1) = -1 ∧
      twistMatrixFold (ticks electronCycle 2) = 1 := by
  have h1 : twistMatrixFold electronCycle = -1 := electronCycle_folds_negI
  refine ⟨?_, ?_⟩
  · rw [ticks_succ, ticks_zero, List.append_nil, h1]
  · rw [ticks_succ, ticks_succ, ticks_zero, List.append_nil, fold_append, h1]
    simp

/-! ## PC3  A closed clock holds a bounded residue -/

/-- **PC3.** Any prefix of any number of ticks holds at most one cycle's unbalanced action. -/
theorem clock_residue_bounded {c : List Twist} (hc : countBalanced c) (k n : ℕ) :
    l1 (disp ((ticks c k).take n)) ≤ c.length := by
  induction k generalizing n with
  | zero =>
    simp only [ticks_zero, List.take_nil]
    have := l1_disp_le_length ([] : List Twist)
    simp only [List.length_nil, Nat.cast_zero] at this
    omega
  | succ k ih =>
    rw [ticks_succ, List.take_append]
    by_cases hn : n ≤ c.length
    · have h0 : n - c.length = 0 := Nat.sub_eq_zero_of_le hn
      rw [h0, List.take_zero, List.append_nil]
      have := l1_disp_le_length (c.take n)
      have hl : (c.take n).length ≤ c.length := by rw [List.length_take]; exact min_le_right _ _
      omega
    · rw [List.take_of_length_le (by omega), disp_of_balanced_append hc]
      exact ih _

/-- The same bound for every prefix, stated with `<+:`. -/
theorem clock_prefix_residue_bounded {c p : List Twist} (hc : countBalanced c) (k : ℕ)
    (hp : p <+: ticks c k) : l1 (disp p) ≤ c.length := by
  obtain ⟨t, ht⟩ := hp
  have h := clock_residue_bounded hc k p.length
  rwa [← ht, List.take_left] at h

/-! ## PC4  An open strand carries an unbounded residue -/

/-- **PC4.** Repeating a strand multiplies its boundary state. -/
theorem open_ticks_disp (u : List Twist) (k : ℕ) : disp (ticks u k) = k • disp u := by
  induction k with
  | zero => simp [disp]
  | succ k ih => rw [ticks_succ, disp_append, ih, succ_nsmul']

/-- The residue of `k` repetitions is `k` times the strand's. -/
theorem open_ticks_l1 (u : List Twist) (k : ℕ) : l1 (disp (ticks u k)) = k * l1 (disp u) := by
  rw [open_ticks_disp]
  obtain ⟨a, b, c, d⟩ := disp u
  simp only [l1, Prod.smul_mk, nsmul_eq_mul, abs_mul, Nat.abs_cast]
  ring

/-- A non-zero boundary state has positive `ℓ¹` size. -/
theorem l1_pos_of_ne_zero (v : Ledger) (hv : v ≠ 0) : 0 < l1 v := by
  obtain ⟨a, b, c, d⟩ := v
  simp only [l1]
  by_contra hle
  have ha := abs_nonneg a; have hb := abs_nonneg b
  have hc := abs_nonneg c; have hd := abs_nonneg d
  have ea : a = 0 := abs_eq_zero.1 (by linarith)
  have eb : b = 0 := abs_eq_zero.1 (by linarith)
  have ec : c = 0 := abs_eq_zero.1 (by linarith)
  have ed : d = 0 := abs_eq_zero.1 (by linarith)
  subst ea eb ec ed
  exact hv rfl

/-- So an open strand's residue exceeds any bound after enough repetitions, unlike a clock's. -/
theorem open_residue_unbounded {u : List Twist} (hu : ¬ countBalanced u) (B : ℤ) :
    ∃ k : ℕ, B < l1 (disp (ticks u k)) := by
  rw [balanced_iff_disp] at hu
  have hpos := l1_pos_of_ne_zero _ hu
  refine ⟨B.toNat + 1, ?_⟩
  rw [open_ticks_l1]
  push_cast
  have : (B.toNat : ℤ) ≥ B := Int.self_le_toNat B
  nlinarith

end QLF.PerpetualClock
