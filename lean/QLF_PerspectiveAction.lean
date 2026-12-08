import QLF_PerpetualClock
import QLF_ClosureDepthLaw

/-!
# QLF_PerspectiveAction — free action is a residue a perspective cannot resolve

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF. Companion:
[`Free_Action_Research_Plan.md`](../Free_Action_Research_Plan.md) track T1 (gates H0 and H2);
tracking issue #376, Phase 0.

**H0 · Perspective partition.** Split the occurrences of a history `h` between a perspective `B` and
its complement `C`, in any order (`h ~ B ++ C`, a permutation).

* `perspective_action_additive` — `disp h = disp B + disp C`: signed action is additive over any
  partition of occurrences, not only over a prefix cut.
* `closed_complement_opposite` — if `h` closes, `disp B = −disp C`: the two sides carry equal and
  opposite action.
* `local_nonzero_global_zero` — the witness `[^, v]` split into `[^]` and `[v]`: the whole closes and
  each side carries a non-zero residue.
* `free_action_not_implies_accessibility` — a non-zero residue is not by itself a reachable
  completion: a perspective holding `[^]` whose only available partners are copies of `[^]` never
  closes, however many it takes.

**H2 · The residue at capacity `R`.** On the one-axis walk of
[`QLF_ClosureDepthLaw`](QLF_ClosureDepthLaw.lean), the residue at a moment is the level of the prefix
up to that moment.

* `prefix_residue_le_excursion` — every moment's residue is at most the closure's depth
  (`maxExcursion`).
* `excursion_attained` — some moment's residue equals the depth.
* `horizon_residue_iff` — **H2.** For a balanced, gauge-free history and any capacity `R`, the
  capacity-`R` horizon fails to close it **iff some moment carries a residue larger than `R`**. With
  `closedAtHorizon_iff_maxExcursion_le` this reads: what a perspective sees as unresolved free
  action is exactly the part of a closure deeper than its capacity. A deeper closure is a
  lower-frequency one (`QLF_FrequencyBridge.internalFrequency`), so a perspective sees as free action
  the low-frequency closures it cannot resolve, and raising capacity turns that free action into
  closed action. The frequency sentence is a reading of the depth statement, which is the theorem.

All of this is about the signed-action ledger. None of it is a statement about joules: a residue is
not work until an energy rendering is derived (#376 FE5). No axioms.
-/

namespace QLF.PerspectiveAction

open QLF QLF.ClosureChannels QLF.PerpetualClock QLF.Morphogenesis
open QLF.HorizonClosure QLF.ClosureDepth QLF.ClosureDepthLaw

/-! ## H0  Partition of a history between perspectives -/

/-- Signed action does not depend on the order of occurrences. -/
theorem disp_perm {h h' : List Twist} (hp : h.Perm h') : disp h = disp h' := by
  simp only [disp, hp.count_eq]

/-- **H0a.** Signed action is additive over any partition of the occurrences. -/
theorem perspective_action_additive {h B C : List Twist} (hp : h.Perm (B ++ C)) :
    disp h = disp B + disp C := by
  rw [disp_perm hp, disp_append]

/-- **H0b.** Within a closure, a perspective and its complement carry equal and opposite action. -/
theorem closed_complement_opposite {h B C : List Twist} (hb : countBalanced h)
    (hp : h.Perm (B ++ C)) : disp B = -disp C := by
  have h0 : disp h = 0 := (balanced_iff_disp h).1 hb
  rw [perspective_action_additive hp] at h0
  exact eq_neg_of_add_eq_zero_left h0

/-- **H0c.** The whole closes while each side carries a non-zero residue. -/
theorem local_nonzero_global_zero :
    countBalanced [Twist.up, Twist.down] ∧
      disp [Twist.up] ≠ 0 ∧ disp [Twist.down] ≠ 0 := by
  refine ⟨by unfold countBalanced; decide, ?_, ?_⟩ <;> simp [disp]

/-- **H0d.** A residue is not a completion: a perspective holding `[^]` with only copies of `[^]`
    available never closes. -/
theorem free_action_not_implies_accessibility (k : ℕ) :
    ¬ countBalanced ([Twist.up] ++ ticks [Twist.up] k) := by
  rw [balanced_iff_disp, disp_append, open_ticks_disp]
  simp only [disp, Prod.smul_mk, nsmul_eq_mul, Prod.mk_add_mk, Prod.mk_eq_zero]
  simp
  omega

/-! ## H2  The residue a capacity-`R` horizon cannot resolve -/

/-- The residue after the first `n` steps, walking from `c`, is within the running maximum. -/
theorem exc_ge_prefix : ∀ (c : Int) (s : TopoString) (n : ℕ),
    (c + level (s.take n)).natAbs ≤ exc c s
  | c, [], n => by simp [exc]
  | c, x :: t, 0 => by simp [exc]
  | c, x :: t, n + 1 => by
      have ih := exc_ge_prefix (c + imb x) t n
      have e : c + level ((x :: t).take (n + 1)) = c + imb x + level (t.take n) := by
        simp only [List.take_succ_cons, level_cons]; ring
      simp only [exc]
      rw [e]
      exact le_max_of_le_right ih

theorem exc_attained : ∀ (c : Int) (s : TopoString),
    ∃ n : ℕ, (c + level (s.take n)).natAbs = exc c s
  | c, [] => ⟨0, by simp [exc]⟩
  | c, x :: t => by
      obtain ⟨n, hn⟩ := exc_attained (c + imb x) t
      simp only [exc]
      rcases le_total c.natAbs (exc (c + imb x) t) with h | h
      · refine ⟨n + 1, ?_⟩
        have e : c + level ((x :: t).take (n + 1)) = c + imb x + level (t.take n) := by
          simp only [List.take_succ_cons, level_cons]; ring
        rw [e, hn, max_eq_right h]
      · exact ⟨0, by simp [max_eq_left h]⟩

/-- Every moment's residue is at most the closure's depth. -/
theorem prefix_residue_le_excursion (s : TopoString) (n : ℕ) :
    (level (s.take n)).natAbs ≤ maxExcursion s := by
  have := exc_ge_prefix 0 s n
  simpa [maxExcursion] using this

/-- Some moment's residue equals the closure's depth. -/
theorem excursion_attained (s : TopoString) :
    ∃ n : ℕ, (level (s.take n)).natAbs = maxExcursion s := by
  obtain ⟨n, hn⟩ := exc_attained 0 s
  exact ⟨n, by simpa [maxExcursion] using hn⟩

/-- **H2.** A capacity-`R` horizon fails to close a balanced, gauge-free history iff some moment of
    it carries a residue larger than `R`. -/
theorem horizon_residue_iff {s : TopoString} (hng : NoGauge s) (hbal : level s = 0) (R : ℕ) :
    ¬ closedAtHorizon R s ↔ ∃ n : ℕ, R < (level (s.take n)).natAbs := by
  rw [closedAtHorizon_iff_maxExcursion_le hng hbal, not_le]
  constructor
  · intro h
    obtain ⟨n, hn⟩ := excursion_attained s
    exact ⟨n, hn ▸ h⟩
  · rintro ⟨n, hn⟩
    exact lt_of_lt_of_le hn (prefix_residue_le_excursion s n)

/-- **H2, the other side.** At capacity at least the depth, every moment's residue is resolved. -/
theorem horizon_resolves_iff {s : TopoString} (hng : NoGauge s) (hbal : level s = 0) (R : ℕ) :
    closedAtHorizon R s ↔ ∀ n : ℕ, (level (s.take n)).natAbs ≤ R := by
  have h := horizon_residue_iff hng hbal R
  constructor
  · intro hc n
    by_contra hlt
    exact h.2 ⟨n, by omega⟩ hc
  · intro hall
    by_contra hc
    obtain ⟨n, hn⟩ := h.1 hc
    have := hall n
    omega

end QLF.PerspectiveAction
