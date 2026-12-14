import QLF_ZFAHedron

/-!
# Insight synergy: the joint closure verdict is held by neither branch

Part of the Quantum Logical Framework (QLF), see README.md. Companion to
Algorithmic_Idealism_QLF.md §6–§7 and `insight_synergy.py`.

Two branches `A` and `B` are joined as `A ++ B`. Whether the join closes (zero net displacement,
`countBalanced_iff_disp_zero`) is a fact about the pair. The census (§7a) measures how much of that
fact is synergistic in the Williams–Beer sense. This module proves the pointwise statement behind
it, with no QLF-specific axioms:

* `verdict_needs_partner`: for every nonempty branch `A` there is a partner of the same length that
  closes with it (its reversed conjugate) and one that does not. So no record of `A` alone, however
  detailed, decides the joint verdict; neither does any record of `B` alone
  (`verdict_needs_first`).
* `integration_narrows`: the partners of a nonempty `A` that close with it are a nonempty, proper
  subset of the partners of that length. Joining selects; it narrows what can follow.
-/

namespace QLF.InsightSynergy

open QLF QLF.RelativityScale QLF.DiscreteTwistor QLF.ZFAHedron

theorem disp_replicate (n : ℕ) (t : Twist) (i : Fin 4) :
    disp (List.replicate n t) i = n * step t i := by
  induction n with
  | zero => simp
  | succ k ih => rw [List.replicate_succ, disp_cons, ih]; push_cast; ring

/-- The reversed conjugate closes with `A`. -/
theorem closes_with_rc (A : List Twist) : disp (A ++ rc A) = 0 := by
  rw [disp_append, disp_rc]; simp

/-- Of the two all-gauge partners of length `n > 0`, at least one does not close with `A`. -/
theorem gauge_partner_fails (A : List Twist) {n : ℕ} (hn : 0 < n) :
    disp (A ++ List.replicate n Twist.plus) ≠ 0 ∨
      disp (A ++ List.replicate n Twist.minus) ≠ 0 := by
  by_contra h
  push Not at h
  obtain ⟨h1, h2⟩ := h
  have e1 := congrFun h1 0
  have e2 := congrFun h2 0
  rw [disp_append] at e1 e2
  simp only [Pi.add_apply, Pi.zero_apply, disp_replicate] at e1 e2
  have s1 : step Twist.plus 0 = 1 := rfl
  have s2 : step Twist.minus 0 = -1 := rfl
  rw [s1] at e1; rw [s2] at e2
  have : (n : ℤ) = 0 := by linarith
  omega

/-- **Neither branch decides the joint verdict.** For every nonempty `A` there are partners of the
same length that close with it and that do not. -/
theorem verdict_needs_partner (A : List Twist) (hA : A ≠ []) :
    (∃ B, B.length = A.length ∧ disp (A ++ B) = 0) ∧
      (∃ B, B.length = A.length ∧ disp (A ++ B) ≠ 0) := by
  have hn : 0 < A.length := List.length_pos_of_ne_nil hA
  refine ⟨⟨rc A, length_rc A, closes_with_rc A⟩, ?_⟩
  rcases gauge_partner_fails A hn with h | h
  · exact ⟨_, List.length_replicate .., h⟩
  · exact ⟨_, List.length_replicate .., h⟩

/-- The same from the other side: no record of the second branch decides the verdict. -/
theorem verdict_needs_first (B : List Twist) (hB : B ≠ []) :
    (∃ A, A.length = B.length ∧ disp (A ++ B) = 0) ∧
      (∃ A, A.length = B.length ∧ disp (A ++ B) ≠ 0) := by
  obtain ⟨⟨A, hl, h0⟩, ⟨A', hl', h1⟩⟩ := verdict_needs_partner B hB
  refine ⟨⟨A, hl, ?_⟩, ⟨A', hl', ?_⟩⟩
  · rw [disp_append, add_comm, ← disp_append, h0]
  · rw [disp_append, add_comm, ← disp_append]; exact h1

/-- **Integration narrows.** Among the partners of a nonempty `A` of its length, those that close
with it form a nonempty proper subset. -/
theorem integration_narrows (A : List Twist) (hA : A ≠ []) :
    let P := {B : List Twist | B.length = A.length}
    let C := {B : List Twist | B.length = A.length ∧ disp (A ++ B) = 0}
    C.Nonempty ∧ C ⊂ P := by
  obtain ⟨⟨B, hl, h0⟩, ⟨B', hl', h1⟩⟩ := verdict_needs_partner A hA
  refine ⟨⟨B, hl, h0⟩, ⟨fun x hx => hx.1, fun hsub => h1 (hsub hl').2⟩⟩

end QLF.InsightSynergy
