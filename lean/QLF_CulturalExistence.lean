import QLF_SantaClosure

/-!
# Cooperative cultural existence: what has effect is a closure

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF.

Jim (2026-11-28): *"what has effect is a closure."* This module takes that principle and the Santa
Claus example ([`QLF_SantaClosure`](QLF_SantaClosure.lean)) and proves the cultural-existence gates
CE0–CE6 that can be proved with the encoding fixed before the verdict: CC4's per-act encoding, where a
wish is a need (an axis twist) and a gift is an offer (its conjugate). Write-up:
[`Cooperative_Intelligence.md`](../Cooperative_Intelligence.md) §3b.

| Gate | Statement | Theorem |
|---|---|---|
| Effect | An effect read off the closure record cannot tell apart histories that close the same way | `effect_through_closure` |
| CE0 | A thought's closure does not settle its content | `thought_exists_content_open` |
| CE1 | A Christmas is irreducible: neither the wish nor the gift closes alone | `christmas_irreducible` |
| CE3 | Gifts computed from the letters (each wish read and answered) close | `answering_closes` |
| CE4/CE6 | Every year closes whoever takes part, through complete turnover | `tradition_survives_turnover` |
| CE2 | Once every record loses the tradition, no later record computed from it revives it | `lost_tradition_stays_lost` |
| CE5 | Belief is not delivery: wishes with no gift never close | `no_gift_no_closure` |

Two things this does **not** prove, both stated in the write-up. CC4 is order-blind
(`order_blind`): a gift before the wish closes too, so order-sensitive constructive fulfilment is
open. And CE7, that an actual program instantiates the construction, is an empirical bridge: the
encoding is CC4's, and whether a given program's letters and gifts are a faithful instance is a
matter of record, not of proof.

No axioms beyond Lean's and Mathlib's.
-/

namespace QLF.CulturalExistence

open QLF QLF.CooperativeBridge QLF.RecordForgetting QLF.SantaClosure

/-! ## What has effect is a closure -/

/-- **Effect through closure.** Any effect that is computed from the closure record gives the same
result on histories with the same closure record. So nothing outside the closure record has an
effect through it. (The premise that physical effects are read off closures is the reading; this is
its consequence.) -/
theorem effect_through_closure {ε : Type*} (effect : List Twist → ε) {h h' : History}
    (hc : closureRecord h = closureRecord h') : effect (closureRecord h) = effect (closureRecord h') :=
  forgotten_stays_forgotten closureRecord effect hc

/-! ## CE0: a thought's existence does not settle its content -/

/-- **CE0.** The thought "Santa brings the gifts" is held, and the year closes, in the world where
Santa delivers and in the world where the parents do. Its closure is the same in both, so the closure
does not settle which content is true. -/
theorem thought_exists_content_open (n : ℕ) :
    countBalanced (closureRecord (Deliverer.santa, n)) ∧
      countBalanced (closureRecord (Deliverer.parents, n)) ∧
      Forgets closureRecord (Deliverer.santa, n) (Deliverer.parents, n) :=
  ⟨santa_way_closes n, (christmases_closes n).1, santa_parents_equivalent n⟩

/-! ## CE1: irreducibility -/

/-- **CE1.** A wish alone does not close, a gift alone does not close, and the two together do. -/
theorem christmas_irreducible :
    ¬ Met [Act.need 0] ∧ ¬ Met [Act.offer 0] ∧ Met christmas := by
  refine ⟨by decide, by decide, christmas_met⟩

/-! ## CE3: the pattern constrains the response -/

/-- Answer every wish with a gift of the same kind; leave gifts alone. -/
def answer : Act → List Act
  | Act.need k => [Act.need k, Act.offer k]
  | Act.offer _ => []

/-- The letters a community writes: wishes only. -/
def IsLetters (h : List Act) : Prop := ∀ a ∈ h, ∃ k, a = Act.need k

/-- **CE3.** If each gift is computed from a letter (each wish read and answered with its kind), the
year closes, whatever the letters say. The pattern (wish → matching gift) is what constrains the
response, and the closure is its consequence. -/
theorem answering_closes {h : List Act} (hl : IsLetters h) : Met (h.flatMap answer) := by
  induction h with
  | nil => intro k; simp
  | cons a t ih =>
    obtain ⟨j, rfl⟩ := hl a (by simp)
    have ht : Met (t.flatMap answer) := ih (fun b hb => hl b (by simp [hb]))
    rw [List.flatMap_cons]
    have hj : Met (answer (Act.need j)) := by
      intro k
      simp only [answer, List.count_cons, List.count_nil]
      by_cases hk : j = k
      · subst hk; simp
      · simp [hk]
    exact met_append hj ht

/-! ## CE4 / CE6: persistence through turnover -/

/-- A tradition across years: year `y` has some deliverer (whoever takes part) and some number of
households. -/
structure Tradition where
  who : ℕ → Deliverer
  households : ℕ → ℕ

/-- **CE4 / CE6.** Every year of the tradition closes, and its closure record depends only on how
many households take part, not on who they are. So the tradition persists through any substitution
of participants, including the turnover of every original participant. -/
theorem tradition_survives_turnover (T T' : Tradition) (hsame : ∀ y, T.households y = T'.households y)
    (y : ℕ) :
    countBalanced (closureRecord (T.who y, T.households y)) ∧
      closureRecord (T.who y, T.households y) = closureRecord (T'.who y, T'.households y) := by
  refine ⟨(christmases_closes _).1, ?_⟩
  simp [closureRecord, hsame y]

/-! ## CE2: forgetting and the end of a tradition -/

/-- A tradition manifests in a year when at least one gift is given. -/
def Manifests (n : ℕ) : Prop := 0 < (christmases n).count (Act.offer 0)

theorem count_offer_christmases (n : ℕ) : (christmases n).count (Act.offer 0) = n := by
  induction n with
  | zero => simp [christmases]
  | succ n ih =>
    simp only [christmases, christmas, List.cons_append, List.nil_append, List.count_cons, ih]
    simp

theorem manifests_iff (n : ℕ) : Manifests n ↔ 0 < n := by
  unfold Manifests; rw [count_offer_christmases]

/-- **CE2, the exception.** Suppose a later year's households are computed from an earlier year's
record (the culture remembers through its records). If at some year the record identifies the
world where the tradition lives with a world where it never existed, every later record computed
from it does too, so the tradition manifests later in the first world only if it does in the
second. A tradition lost from every record is not revived by records computed from it; reviving it
needs a record reached another way (`recovers_iff_independent`). -/
theorem lost_tradition_stays_lost {ρ : Type*} (record : ℕ → ρ) (next : ρ → ℕ) {n m : ℕ}
    (hlost : record n = record m) :
    Manifests (next (record n)) ↔ Manifests (next (record m)) := by
  rw [hlost]

/-! ## CE5: belief is not delivery -/

/-- **CE5.** Any number of wishes, letters or agreements that Santa will come, with no gift, never
close a wish. Constructive closure needs the offer; consensus about it does not supply one. -/
theorem no_gift_no_closure {h : List Act} (hwish : Act.need 0 ∈ h)
    (hnogift : h.count (Act.offer 0) = 0) : ¬ Met h := by
  intro hm
  have := hm 0
  rw [hnogift] at this
  exact (List.count_pos_iff.mpr hwish).ne' this

end QLF.CulturalExistence
