import QLF_CooperativeBridge
import QLF_RecordForgetting

/-!
# Does Santa Claus exist? A worked example of the five verdicts

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF.

The question is worked from the one conjecture (A01) with the existing cooperative-closure encoding
(`QLF_CooperativeBridge`, CC4: a need is an axis twist, an offer its conjugate) and the record
theorems of `QLF_RecordForgetting`. Write-up: [`Cooperative_Intelligence.md`](../Cooperative_Intelligence.md) §3a.

A Christmas is a wish (a need) answered by a gift (an offer). Its encoded history is count balanced,
hence a full ZFA closure (`count_balanced_pauli_closed`). The theorems then sort the question:

* **Possible** (`santa_way_closes`): the history "Santa answers `n` wishes" is a ZFA closure, so it
  exists as a way (A02 needs nothing more).
* **Realized as a cooperative closure** (`christmas_closes`, `christmases_closes`): the wish→gift
  exchange closes, for any number of households.
* **Equivalent to the parents relative to every closure observable**
  (`santa_parents_equivalent`, `no_closure_observable_decides`): the closure record is a function of
  the acts alone, so it identifies "Santa delivered" with "parents delivered", and no observable on
  it separates them.
* **Repeated reports add nothing** (`reports_add_nothing`): any number of reports that are functions
  of the gift record (every child saw the gift) recover nothing.
* **Only another way decides** (`independent_record_decides`): a record that is not a function of
  the gift record, for example one that registers the deliverer directly, separates the two.

So relative to closures the literal deliverer is **undetermined**, not impossible: failing to find a
separating closure is not a closure against. The content is that ZFA closure is a function of the act
history (the deliverer is not a twist), which is why no count of closures confirms or refutes who
delivered. That is a statement about evidence, not about the deliverer.

No axioms beyond Lean's and Mathlib's.
-/

namespace QLF.SantaClosure

open QLF QLF.CooperativeBridge QLF.RecordForgetting

/-- One household's Christmas: a wish (need of kind 0) answered by a gift (offer of kind 0). -/
def christmas : List Act := [Act.need 0, Act.offer 0]

/-- `n` households. -/
def christmases : ℕ → List Act
  | 0 => []
  | n + 1 => christmas ++ christmases n

theorem met_append {h h' : List Act} (hm : Met h) (hm' : Met h') : Met (h ++ h') := by
  intro k
  rw [List.count_append, List.count_append, hm k, hm' k]

theorem christmas_met : Met christmas := by decide

theorem christmases_met (n : ℕ) : Met (christmases n) := by
  induction n with
  | zero => intro k; simp [christmases]
  | succ n ih => exact met_append christmas_met ih

/-- **A Christmas is a ZFA closure**: count balanced and Pauli closed. -/
theorem christmas_closes :
    countBalanced (encode christmas) ∧
      ∃ p : PauliScalar, twistMatrixFold (encode christmas) = pauliScalarToMatrix p :=
  ⟨(encode_closes_iff_met _).mpr christmas_met, met_pauli_closed christmas_met⟩

/-- **Any number of Christmases close.** -/
theorem christmases_closes (n : ℕ) :
    countBalanced (encode (christmases n)) ∧
      ∃ p : PauliScalar, twistMatrixFold (encode (christmases n)) = pauliScalarToMatrix p :=
  ⟨(encode_closes_iff_met _).mpr (christmases_met n), met_pauli_closed (christmases_met n)⟩

/-- Who delivers the gifts. -/
inductive Deliverer
  | parents
  | santa
  deriving DecidableEq, Repr

/-- A history of `n` Christmases together with its deliverer. -/
abbrev History := Deliverer × ℕ

instance : Nonempty History := ⟨(Deliverer.parents, 0)⟩

/-- The closure record: the encoded acts. The deliverer is not a twist. -/
def closureRecord (h : History) : List Twist := encode (christmases h.2)

/-- **Possible.** The history in which Santa answers `n` wishes is a ZFA closure. -/
theorem santa_way_closes (n : ℕ) : countBalanced (closureRecord (Deliverer.santa, n)) :=
  (christmases_closes n).1

/-- **Equivalent relative to closures.** The closure record forgets who delivered. -/
theorem santa_parents_equivalent (n : ℕ) :
    Forgets closureRecord (Deliverer.santa, n) (Deliverer.parents, n) :=
  ⟨by simp, rfl⟩

/-- **No closure observable decides.** Every observable that reads only the closure record gives
the same answer for Santa and for the parents. -/
theorem no_closure_observable_decides (n : ℕ) (O : List Twist → Bool) :
    O (closureRecord (Deliverer.santa, n)) = O (closureRecord (Deliverer.parents, n)) :=
  ((irrecoverable_iff_no_future_distinguishes (γ := Bool) closureRecord _ _).mpr rfl) O

/-- **Repeated reports add nothing.** Reports that are functions of the gift record, however many,
identify exactly what the record identifies. -/
theorem reports_add_nothing {ρ : Type*} (report : List Twist → ρ) (n : ℕ) :
    (closureRecord (Deliverer.santa, n), report (closureRecord (Deliverer.santa, n))) =
      (closureRecord (Deliverer.parents, n), report (closureRecord (Deliverer.parents, n))) :=
  (redundant_record_adds_nothing closureRecord report _ _).mpr rfl

/-- **Only another way decides.** A record that registers the deliverer is not a function of the
closure record, and it separates the two histories. -/
theorem independent_record_decides :
    (¬ ∃ f : List Twist → Deliverer, ∀ h, h.1 = f (closureRecord h)) ∧
      ∃ x y, Forgets closureRecord x y ∧ x.1 ≠ y.1 := by
  have hsep : ∃ x y, Forgets closureRecord x y ∧ x.1 ≠ y.1 :=
    ⟨(Deliverer.santa, 0), (Deliverer.parents, 0), santa_parents_equivalent 0, by decide⟩
  exact ⟨(recovers_iff_independent closureRecord Prod.fst).mp hsep, hsep⟩

end QLF.SantaClosure
