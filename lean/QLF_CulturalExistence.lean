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
| Effect | *Given* an effect that factors through the closure record (the premise), it cannot tell apart histories that close the same way | `effect_through_closure` |
| CE0 | A thought's closure does not settle its content | `thought_exists_content_open` |
| CE1 | A Christmas is irreducible: neither the wish nor the gift closes alone | `christmas_irreducible` |
| CE3 | Gifts computed from the letters (each wish read and answered) close | `answering_closes` |
| CE4/CE6 | With equal household counts and fulfilment supplied by the encoding, every year closes whoever takes part | `tradition_survives_turnover` |
| CE2 | A later verdict computed from a record that identifies two worlds is the same in both (non-recovery, not impossibility of a new realization) | `lost_tradition_stays_lost` |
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

/-- **CE4 / CE6.** For two traditions with equal household counts, and with fulfilment supplied by the
encoding (each household's wish answered by a gift), every year closes, and its closure record depends
only on how many households take part, not on who they are. At zero households the record is
balanced but nothing manifests (`manifests_iff`). So the tradition persists through any substitution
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

/-- **CE2, non-recovery.** Suppose a later year's households are computed from an earlier year's
record. If that record identifies two worlds, the later manifestation verdicts are equal in both:
the lost distinction is not recovered by records computed from it (recovering the route needs a record
reached another way, `recovers_iff_independent`). This is *not* impossibility of manifestation: with
`record := fun _ => ()` and `next := fun _ => 1`, both worlds manifest later, so a new realization can
arise without recovering the old route. -/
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

/-! ## All intelligence is cooperative -/

/-- The derived `==` on `Twist` agrees with `=` (same instance as `QLF_AssemblyIndex`, kept local). -/
private instance lawfulBEqTwist : LawfulBEq Twist where
  eq_of_beq {a b} h := by revert h; cases a <;> cases b <;> decide
  rfl {a} := by cases a <;> decide

/-- **Every closure has both sides.** In a count-balanced history every twist's conjugate is present.
A closure is equal and opposite action, so it always holds a contribution and its complement. -/
theorem closure_has_complement {h : List Twist} (hb : countBalanced h) {t : Twist} (ht : t ∈ h) :
    t.conj ∈ h := by
  obtain ⟨a, b, c, d⟩ := hb
  have hp : 0 < h.count t := List.count_pos_iff.mpr ht
  cases t <;> simp only [Twist.conj] <;> apply List.count_pos_iff.mp <;> omega

theorem conj_ne (t : Twist) : t.conj ≠ t := by cases t <;> decide

/-- **A lone side cannot close.** A nonempty history that never contains the complement of what it
contains is not a closure. -/
theorem solo_cannot_close {h : List Twist} (hne : h ≠ []) (hsolo : ∀ t ∈ h, t.conj ∉ h) :
    ¬ countBalanced h := by
  intro hb
  obtain ⟨t, ht⟩ := List.exists_mem_of_ne_nil h hne
  exact hsolo t ht (closure_has_complement hb ht)

/-- **Every new closure is cooperative.** A nonempty closure contains two distinct, complementary
contributions. With C16 (intelligence is the capacity to synthesize new closures), every act of
intelligence is the joining of a contribution with its complement: cooperation in the sense of equal
and opposite action, whether the two sides sit in one mind or in many. -/
theorem closure_is_cooperative {h : List Twist} (hne : h ≠ []) (hb : countBalanced h) :
    ∃ t ∈ h, t.conj ∈ h ∧ t.conj ≠ t := by
  obtain ⟨t, ht⟩ := List.exists_mem_of_ne_nil h hne
  exact ⟨t, ht, closure_has_complement hb ht, conj_ne t⟩

/-- **Attribution is not a closure.** Label a closed history with any account of its author (the
participants, the collective, God). The closure record ignores the label, so every observable that
reads only the closure record gives the same answer under every attribution. The Santa equivalence
(`santa_parents_equivalent`) is the instance with two labels. This is exactly as strong as it
looks: it says closures cannot decide attribution, and nothing more. -/
theorem attribution_indistinguishable {Λ ε : Type*} (O : List Twist → ε) (h : List Twist)
    (a b : Λ) :
    O ((fun p : Λ × List Twist => p.2) (a, h)) = O ((fun p : Λ × List Twist => p.2) (b, h)) := rfl

/-! ## Santa happens every way -/

/-- **Every way closes.** Let each of `n` households' gifts be given by any helper from any set `Λ`
(parents, volunteers, a postal program, a charity, Santa). Whatever the assignment, the year closes:
the closure record is `christmases n`, independent of who helped. -/
theorem santa_every_way {Λ : Type*} (n : ℕ) (_helpers : Fin n → Λ) :
    countBalanced (encode (christmases n)) :=
  (christmases_closes n).1

/-- **The count of ways.** With `|Λ|` kinds of helper, the number of distinct ways the year's `n`
gifts can be given is `|Λ|ⁿ`, and every one of them closes (`santa_every_way`). So Santa is not one
route but a census of routes; a one-route account is a lower bound on that multiplicity. -/
theorem santa_ways_card {Λ : Type*} [Fintype Λ] [DecidableEq Λ] (n : ℕ) :
    Fintype.card (Fin n → Λ) = Fintype.card Λ ^ n := by
  simp

/-- With at least two kinds of helper, there are at least `2ⁿ` ways, so for `n ≥ 1` more than one. -/
theorem santa_more_than_one_way {Λ : Type*} [Fintype Λ] [DecidableEq Λ] (n : ℕ)
    (h2 : 2 ≤ Fintype.card Λ) : 2 ^ n ≤ Fintype.card (Fin n → Λ) := by
  rw [santa_ways_card]
  exact Nat.pow_le_pow_left h2 n

end QLF.CulturalExistence
