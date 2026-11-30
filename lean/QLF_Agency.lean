import QLF_Abstraction

/-!
# QLF_Agency — organization changes closure multiplicity; abstraction keeps or loses agency

Registry: [`Principles.md`](../Principles.md) C17 (*agency is the capacity to change the multiplicity
of accessible closures*) and P26 (abstraction); ladder rung 9
([`Principle_Ladder.md`](../Principle_Ladder.md)). Proposal: Jim's 2026-11-30 post (a ChatGPT
analysis), with its twist witnesses checked against `twist_core.py` before they were used here.

No axiom. Sections 2–4 are elementary finite mathematics (maxima of finite sums, choice of a
maximizer per class); their QLF content is what `W` counts, and they say so.

* **§1 The witness (C17, scoped).** `^+^` and `^^+` hold the same twists in a different order: same
  signed action, same length. Under the runtime successor rule of `twist_core.py`
  (`get_successor_twists`: no twist followed directly by its conjugate) the first has one length-3
  completion and the second two (`organization_changes_closure_multiplicity`). **Exception:**
  without that rule both have three (`unrestricted_no_advantage`); the effect lives in the
  non-reversing policy, whose physical derivation is open. The two contexts `^` and `+` reverse the
  better operation (`context_reverses_advantage`).
* **§2 Adaptive advantage.** For any finite table `W x a`, choosing the operation per context does at
  least as well as any fixed operation (`adaptive_closure_advantage`), and strictly better on the
  witness, `4 > 3` (`fixed_operation_suboptimal`).
* **§3 Abstraction and agency.** A policy that sees only an abstraction `D` of the context can be
  optimal everywhere iff every abstraction class has a common maximizer
  (`abstract_optimal_iff_common_optimizer`). If the response signature descends to `D`, it can
  (`agency_preserved_by_abstraction`): perfect memory is not needed. **Exception:** forgetting the
  distinction between `^` and `+` leaves no optimal abstract policy
  (`forgetting_context_loses_agency`).
* **§4 Repertoire.** More operations never lower the best multiplicity
  (`operation_repertoire_monotone`).

**Scope.** `W` is a count of ways under a stated successor rule, not a probability and not a
physical rate. The policy in §2–§3 is supplied from outside; deriving it from a conservative closure
network (an endogenous controller) is open, and so is any phase-sensitive version.
-/

namespace QLF.Agency

open QLF

-- ============================================================================
-- §1  The witness
-- ============================================================================

private instance decCB : DecidablePred countBalanced := fun ts => by
  unfold countBalanced; infer_instance

/-- The eight twists. -/
def alphabet : List Twist :=
  [Twist.up, Twist.down, Twist.left, Twist.right,
   Twist.slash, Twist.backslash, Twist.plus, Twist.minus]

/-- Every twist word of length `n`. -/
def words : ℕ → List (List Twist)
  | 0 => [[]]
  | n + 1 => alphabet.flatMap (fun t => (words n).map (t :: ·))

/-- The runtime successor rule of `twist_core.get_successor_twists`: no twist is followed directly
    by its conjugate. -/
def noReversal : List Twist → Bool
  | a :: b :: t => (b != a.conj) && noReversal (b :: t)
  | _ => true

/-- Length-`n` completions of `h` under the successor rule. -/
def completions (h : List Twist) (n : ℕ) : List (List Twist) :=
  (words n).filter (fun k => decide (countBalanced (h ++ k)) && noReversal (h ++ k))

/-- Length-`n` completions of `h` with no successor rule. -/
def freeCompletions (h : List Twist) (n : ℕ) : List (List Twist) :=
  (words n).filter (fun k => decide (countBalanced (h ++ k)))

/-- **Organization changes closure multiplicity.** `^+^` and `^^+` carry the same twists, so the
    same signed action, and both need three more twists (no shorter completion exists for either).
    Under the non-reversing successor rule `^^+` has two completions (`vv-`, `v-v`) and `^+^` one
    (`-vv`). -/
theorem organization_changes_closure_multiplicity :
    let a := [Twist.up, Twist.plus, Twist.up]
    let b := [Twist.up, Twist.up, Twist.plus]
    a.Perm b ∧
    (∀ n < 3, completions a n = [] ∧ completions b n = []) ∧
    completions a 3 = [[Twist.minus, Twist.down, Twist.down]] ∧
    completions b 3 = [[Twist.down, Twist.down, Twist.minus],
                       [Twist.down, Twist.minus, Twist.down]] := by
  refine ⟨by decide, ?_, by decide, by decide⟩
  intro n hn
  interval_cases n <;> exact ⟨by decide, by decide⟩

set_option maxRecDepth 20000 in
/-- **Exception: without the successor rule the advantage vanishes.** Both orders then have three
    length-3 completions. Rearrangement is neutral for closure itself
    (`QLF.Manifestation.rearrangement_neutral`); the difference above is the policy's. -/
theorem unrestricted_no_advantage :
    (freeCompletions [Twist.up, Twist.plus, Twist.up] 3).length = 3 ∧
    (freeCompletions [Twist.up, Twist.up, Twist.plus] 3).length = 3 := by
  constructor <;> decide

/-- **The better operation depends on the context.** Appending `+^` or `^+` to the context `^` or
    `+`: in `^` the operation `^+` doubles the completions, in `+` the operation `+^` does. -/
theorem context_reverses_advantage :
    (completions [Twist.up, Twist.plus, Twist.up] 3).length = 1 ∧
    (completions [Twist.up, Twist.up, Twist.plus] 3).length = 2 ∧
    (completions [Twist.plus, Twist.plus, Twist.up] 3).length = 2 ∧
    (completions [Twist.plus, Twist.up, Twist.plus] 3).length = 1 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel⟩

-- ============================================================================
-- §2  Adaptive advantage
-- ============================================================================

section Adaptive

variable {X A : Type*} [Fintype X] [Fintype A]

/-- The best multiplicity in context `x`. -/
def best (W : X → A → ℕ) (x : X) : ℕ := Finset.univ.sup (W x)

/-- **Choosing per context never does worse than any fixed operation.** Elementary: a sum of maxima
    dominates the sum at any one choice. -/
theorem adaptive_closure_advantage (W : X → A → ℕ) (a : A) :
    ∑ x, W x a ≤ ∑ x, best W x :=
  Finset.sum_le_sum fun x _ => Finset.le_sup (f := W x) (Finset.mem_univ a)

/-- The witness as a table: contexts `^` (`false`) and `+` (`true`), operations `+^` (`false`) and
    `^+` (`true`), entries the completion counts of `context_reverses_advantage`. -/
def witnessW : Bool → Bool → ℕ
  | false, false => 1
  | false, true => 2
  | true, false => 2
  | true, true => 1

set_option maxRecDepth 20000 in
theorem witnessW_eq (x a : Bool) :
    witnessW x a =
      (completions ((if x then Twist.plus else Twist.up) ::
        (if a then [Twist.up, Twist.plus] else [Twist.plus, Twist.up])) 3).length := by
  cases x <;> cases a <;> decide +kernel

/-- **On the witness the advantage is strict.** Either fixed operation reaches three completions
    over the two contexts; choosing per context reaches four. -/
theorem fixed_operation_suboptimal :
    (∀ a, ∑ x, witnessW x a = 3) ∧ ∑ x, best witnessW x = 4 := by
  refine ⟨fun a => by cases a <;> decide, by decide⟩

end Adaptive

-- ============================================================================
-- §3  Abstraction and agency
-- ============================================================================

section Abstract

variable {X A R : Type*} [Fintype A] [Nonempty A]

/-- `a` is optimal in context `x`. -/
def IsOptimal (W : X → A → ℕ) (x : X) (a : A) : Prop := ∀ b, W x b ≤ W x a

theorem exists_optimal (W : X → A → ℕ) (x : X) : ∃ a, IsOptimal W x a := by
  obtain ⟨a, -, ha⟩ := Finset.exists_max_image Finset.univ (W x) Finset.univ_nonempty
  exact ⟨a, fun b => ha b (Finset.mem_univ b)⟩

omit [Fintype A] [Nonempty A] in
/-- **A policy on the abstraction can be optimal everywhere iff each class has a common
    maximizer.** The policy sees only `D x`. -/
theorem abstract_optimal_iff_common_optimizer (W : X → A → ℕ) (D : X → R) :
    (∃ π : R → A, ∀ x, IsOptimal W x (π (D x))) ↔
      ∀ r, ∃ a, ∀ x, D x = r → IsOptimal W x a := by
  constructor
  · rintro ⟨π, hπ⟩ r
    exact ⟨π r, fun x hx => hx ▸ hπ x⟩
  · intro h
    choose π hπ using h
    exact ⟨π, fun x => hπ (D x) x rfl⟩

/-- **Agency survives abstraction when the response does.** If contexts the abstraction identifies
    respond alike to every operation, a policy on the abstraction is optimal in every context. Perfect
    memory is not needed for optimal agency. -/
theorem agency_preserved_by_abstraction (W : X → A → ℕ) (D : X → R)
    (hdesc : ∀ x y, D x = D y → W x = W y) :
    ∃ π : R → A, ∀ x, IsOptimal W x (π (D x)) := by
  refine (abstract_optimal_iff_common_optimizer W D).2 fun r => ?_
  by_cases hr : ∃ x, D x = r
  · obtain ⟨x₀, hx₀⟩ := hr
    obtain ⟨a, ha⟩ := exists_optimal W x₀
    refine ⟨a, fun x hx b => ?_⟩
    rw [hdesc x x₀ (hx.trans hx₀.symm)]
    exact ha b
  · exact ⟨Classical.arbitrary A, fun x hx => (hr ⟨x, hx⟩).elim⟩

/-- **Exception: forgetting an action-relevant distinction loses agency.** An abstraction that
    cannot tell the context `^` from `+` admits no policy optimal in both. -/
theorem forgetting_context_loses_agency :
    ¬ ∃ π : Unit → Bool, ∀ x, IsOptimal witnessW x (π ((fun _ => ()) x)) := by
  rintro ⟨π, hπ⟩
  have h0 := hπ false
  have h1 := hπ true
  cases hp : π () <;> simp only [hp] at h0 h1
  · exact absurd (h0 true) (by decide)
  · exact absurd (h1 false) (by decide)

end Abstract

-- ============================================================================
-- §4  Repertoire
-- ============================================================================

/-- **A larger repertoire never lowers the best multiplicity.** Elementary; strict when a new
    operation beats the old optimum. -/
theorem operation_repertoire_monotone {A : Type*} (w : A → ℕ) {A₁ A₂ : Finset A}
    (h : A₁ ⊆ A₂) : A₁.sup w ≤ A₂.sup w :=
  Finset.sup_mono h

end QLF.Agency
