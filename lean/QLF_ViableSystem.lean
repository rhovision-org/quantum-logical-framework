import QLF_SocialPrinciples

/-!
# QLF_ViableSystem — Beer's Viable System Model as closure of ledgers

Registry: [`Principles.md`](../Principles.md) P46–P50, C50; ladder rung 8a
([`Principle_Ladder.md`](../Principle_Ladder.md)); write-up
[`Viable_System_QLF.md`](../Viable_System_QLF.md). No axiom.

Stafford Beer's Viable System Model (*Brain of the Firm* 1972, *The Heart of Enterprise* 1979,
*Diagnosing the System for Organizations* 1985) describes an organization by five systems and builds
on Ashby's law. The model and its variety arguments are Beer's. This module encodes one part of it:
a disturbance is a twist history, a response is a history, and regulation is closure, equal and
opposite action (`regulation_iff_closure`, P27). What each system does then becomes a statement about
ledgers `A(w) ∈ ℤ⁴`:

* **§1 System 1, autonomy.** A centre that answers every unit's disturbance needs at least the
  *product* of the units' ledger varieties (`central_regulation_cost`); units that answer their own
  need only their own, a *sum* (`local_regulation_cost`, `autonomy_gap`). This counts distinct joint
  responses against summed repertoire sizes; it does not bound a centre's storage or computation, since
  a factorized centre can hold the same local repertoires.
* **§2 System 2, coordination.** If `k` units each correct the whole of one shared imbalance, round
  after round, the ledger is multiplied by `1 − k` each round (`netAction_correct_iterate`): it
  closes iff `k = 1` or it was closed already (`single_corrector_iff`). Two correctors oscillate for
  ever at constant size, three or more diverge (`l1_correct_iterate`).
* **§3 System 3, the whole.** The whole closes iff the units' ledgers and the metasystem's cancel
  (`metasystem_absorbs_residual`); two layers of regulation multiply their varieties
  (`layered_requisite_variety`); the whole can close with every unit open
  (`whole_closed_every_unit_open`).
* **§4 System 3\*, audit.** When the reported ledgers sum to zero, checking the reports of a set `S` of
  units certifies the whole iff `S` is every unit (`audit_certifies_iff`).
* **§5 The algedonic channel.** A threshold on the size of the signal misses no open unit iff the
  threshold is zero (`threshold_sound_iff_zero`), and units below any positive threshold add up to an
  imbalance of any size (`silent_units_loud_whole`).
* **§6 System 4, anticipation.** For a given disturbance `d`, its ledger known or correctly forecast,
  some response with `P` steps prepared and `T` steps after arrival closes it iff `‖A(d)‖₁ ≤ P + T`
  (`anticipation_iff`). This is not one preparation for an unknown `d`; a prepared response
  closes iff the forecast had the right ledger, not the right history (`forecast_closes_iff`).
* **§7 System 5, policy.** One response closes two demands only if their ledgers agree
  (`one_response_two_demands`), so when present and future differ, something must choose or compose
  (`policy_needed`).
* **§8 Recursion.** Every level of a nested system closes iff every level balances its own part
  (`every_whole_closes_iff_every_level`); a part can be exchanged without the whole noticing iff its
  ledger is unchanged (`exchange_part_iff`).
* **§9 Shared budgets.** Allowances with conditional extras stay within a limit in every case iff the
  allowances *and* the extras fit in it (`allowances_safe_iff`); a non-negative reserve that leaves
  the extras out is not enough (`reserve_not_enough`).

**Scope.** Count balance only (P24 for phase). In §2 every corrector sees the same ledger and answers
all of it at once; units that split the correction close whenever the shares add up
(`metasystem_absorbs_residual`), so a single writer is one way to coordinate, not the only one. §1
compares a centre that must close *each* unit; closing only the total can cost less. The theorems are
about the model. That real organizations are viable because of these five systems is Beer's claim and
is a conjecture here (C50).
-/

namespace QLF.ViableSystem

open QLF QLF.ClosureInference QLF.RequisiteVariety

/-- A net signed action on the four axes. -/
abbrev Ledger := ℤ × ℤ × ℤ × ℤ

theorem netAction_append (u v : List Twist) :
    netAction (u ++ v) = netAction u + netAction v := by
  unfold netAction
  simp only [List.count_append, Prod.mk_add_mk, Prod.mk.injEq]
  push_cast
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

theorem netAction_nil : netAction [] = 0 := by
  simp [netAction]

/-- A history closes iff its ledger is zero. -/
theorem closes_iff (w : List Twist) : countBalanced w ↔ netAction w = 0 := by
  have h := regulation_iff_closure w []
  rwa [List.append_nil, netAction_nil, add_zero] at h

theorem netAction_flatten (L : List (List Twist)) :
    netAction L.flatten = (L.map netAction).sum := by
  induction L with
  | nil => simp [netAction_nil]
  | cons w L ih => simp [netAction_append, ih]

theorem l1_eq_zero_iff (v : Ledger) : l1 v = 0 ↔ v = 0 := by
  obtain ⟨a, b, c, e⟩ := v
  simp only [l1, Prod.mk_eq_zero]
  omega

-- ============================================================================
-- §1  System 1: autonomy
-- ============================================================================

section Autonomy

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **A centre needs a product of joint responses.** If one regulator sees every unit's disturbance and issues a joint
    response that closes each unit, for every combination of disturbances, it needs at least the
    product of the units' ledger varieties. -/
theorem central_regulation_cost (D : ι → Finset (List Twist))
    (ρ : (ι → List Twist) → (ι → List Twist))
    (h : ∀ d ∈ Fintype.piFinset D, ∀ i, countBalanced (d i ++ ρ d i)) :
    ∏ i, ((D i).image netAction).card ≤ ((Fintype.piFinset D).image ρ).card := by
  rw [← Fintype.card_piFinset]
  refine le_trans (Finset.card_le_card ?_)
    (Finset.card_image_le (f := fun (r : ι → List Twist) (i : ι) => -netAction (r i)))
  intro v hv
  rw [Fintype.mem_piFinset] at hv
  choose d hd hdv using fun i => Finset.mem_image.1 (hv i)
  have hmem : d ∈ Fintype.piFinset D := Fintype.mem_piFinset.2 hd
  refine Finset.mem_image.2 ⟨ρ d, Finset.mem_image_of_mem _ hmem, ?_⟩
  funext i
  rw [← hdv i, neg_eq_iff_add_eq_zero, add_comm]
  exact (regulation_iff_closure _ _).1 (h d hmem i)

omit [Fintype ι] [DecidableEq ι] in
/-- **Units pay only for themselves.** Each unit can close all its own disturbances with exactly as
    many responses as it has ledgers. -/
theorem local_regulation_cost (D : ι → Finset (List Twist)) :
    ∃ ρ : ι → List Twist → List Twist, ∀ i, (∀ d ∈ D i, countBalanced (d ++ ρ i d)) ∧
      ((D i).image (ρ i)).card = ((D i).image netAction).card := by
  choose ρ hρ using fun i => requisite_variety_tight (D i)
  exact ⟨ρ, hρ⟩

/-- **The autonomy gap.** With `n` units facing `k` ledgers each, any centre needs at least `kⁿ` joint
    responses, and autonomous units need `n·k` in total. -/
theorem autonomy_gap (D : ι → Finset (List Twist)) (k : ℕ)
    (hk : ∀ i, ((D i).image netAction).card = k) :
    (∀ ρ : (ι → List Twist) → (ι → List Twist),
      (∀ d ∈ Fintype.piFinset D, ∀ i, countBalanced (d i ++ ρ d i)) →
        k ^ Fintype.card ι ≤ ((Fintype.piFinset D).image ρ).card) ∧
    ∃ ρ : ι → List Twist → List Twist, (∀ i, ∀ d ∈ D i, countBalanced (d ++ ρ i d)) ∧
      ∑ i, ((D i).image (ρ i)).card = Fintype.card ι * k := by
  refine ⟨fun ρ h => ?_, ?_⟩
  · have := central_regulation_cost D ρ h
    simpa [hk] using this
  · obtain ⟨ρ, hρ⟩ := local_regulation_cost D
    exact ⟨ρ, fun i => (hρ i).1, by simp [fun i => (hρ i).2, hk]⟩

end Autonomy

-- ============================================================================
-- §2  System 2: coordination
-- ============================================================================

/-- One round in which `k` units each see the open ledger of `w` and each append a full correction. -/
def correct (k : ℕ) (w : List Twist) : List Twist :=
  w ++ (List.replicate k (wordOf (-netAction w))).flatten

theorem netAction_correct (k : ℕ) (w : List Twist) :
    netAction (correct k w) = (1 - (k : ℤ)) • netAction w := by
  unfold correct
  rw [netAction_append, netAction_flatten, List.map_replicate, List.sum_replicate, netAction_wordOf,
    sub_smul, one_smul, smul_neg, natCast_zsmul, sub_eq_add_neg]

/-- After `n` rounds of `k` full correctors the ledger is `(1 − k)ⁿ` times what it was. -/
theorem netAction_correct_iterate (k n : ℕ) (w : List Twist) :
    netAction ((correct k)^[n] w) = (1 - (k : ℤ)) ^ n • netAction w := by
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', netAction_correct, ih, smul_smul, pow_succ']

/-- **Exactly one corrector.** After one or more rounds the whole is closed iff exactly one unit
    corrects, or there was nothing to correct. -/
theorem single_corrector_iff (k n : ℕ) (w : List Twist) :
    countBalanced ((correct k)^[n + 1] w) ↔ k = 1 ∨ countBalanced w := by
  rw [closes_iff, closes_iff, netAction_correct_iterate, smul_eq_zero]
  refine or_congr ?_ Iff.rfl
  rw [pow_eq_zero_iff (Nat.succ_ne_zero n)]
  omega

theorem l1_smul (c : ℤ) (v : Ledger) : l1 (c • v) = c.natAbs * l1 v := by
  obtain ⟨a, b, d, e⟩ := v
  simp only [l1, Prod.smul_mk, smul_eq_mul, Int.natAbs_mul]
  ring

/-- **Oscillation.** The size of the imbalance is multiplied by `|1 − k|` each round: constant for
    two correctors, growing for three or more. -/
theorem l1_correct_iterate (k n : ℕ) (w : List Twist) :
    l1 (netAction ((correct k)^[n] w)) = (1 - (k : ℤ)).natAbs ^ n * l1 (netAction w) := by
  rw [netAction_correct_iterate, l1_smul, Int.natAbs_pow]

/-- Two correctors flip the sign of the ledger every round and never reduce it. -/
theorem two_correctors_oscillate (n : ℕ) (w : List Twist) :
    netAction ((correct 2)^[n] w) = (-1 : ℤ) ^ n • netAction w ∧
      l1 (netAction ((correct 2)^[n] w)) = l1 (netAction w) := by
  refine ⟨by rw [netAction_correct_iterate]; norm_num, ?_⟩
  rw [l1_correct_iterate]
  norm_num

-- ============================================================================
-- §3  System 3: the whole
-- ============================================================================

/-- **The metasystem absorbs exactly the residual.** Units `L` and a metasystem response `m` close
    together iff `m` carries the opposite of the units' summed ledger; then `m` is at least as long as
    the residual is large. The same statement covers any split of a correction into shares. -/
theorem metasystem_absorbs_residual (L : List (List Twist)) (m : List Twist) :
    (countBalanced (L.flatten ++ m) ↔ netAction m = -(L.map netAction).sum) ∧
      (countBalanced (L.flatten ++ m) → l1 (L.map netAction).sum ≤ m.length) := by
  refine ⟨?_, fun h => ?_⟩
  · rw [regulation_iff_closure, netAction_flatten, eq_neg_iff_add_eq_zero, add_comm]
  · have := response_length_ge h
    rwa [netAction_flatten] at this

/-- If every unit closes, the whole closes and the metasystem has nothing to absorb. -/
theorem units_closed_whole_closed (L : List (List Twist)) (h : ∀ w ∈ L, countBalanced w) :
    countBalanced L.flatten := by
  rw [closes_iff, netAction_flatten]
  refine List.sum_eq_zero fun v hv => ?_
  obtain ⟨w, hw, rfl⟩ := List.mem_map.1 hv
  exact (closes_iff w).1 (h w hw)

/-- **The whole can close with every unit open.** What one unit lacks another has: only the level that
    sees both can tell, and a report of the total hides that both units are open. -/
theorem whole_closed_every_unit_open :
    ∃ L : List (List Twist), L ≠ [] ∧ countBalanced L.flatten ∧ ∀ w ∈ L, ¬ countBalanced w :=
  ⟨[[Twist.up], [Twist.down]], by decide, by decide, by decide⟩

/-- **Two layers multiply their varieties.** If local responses `ρ` and metasystem responses `μ`
    together close every disturbance, the disturbance ledgers number at most the product of the two
    repertoires used. -/
theorem layered_requisite_variety (D : Finset (List Twist)) (ρ μ : List Twist → List Twist)
    (h : ∀ d ∈ D, countBalanced (d ++ ρ d ++ μ d)) :
    (D.image netAction).card ≤ (D.image μ).card * (D.image ρ).card := by
  refine variety_bound D netAction μ ρ (fun m r => -netAction m - netAction r) fun d hd => ?_
  have h0 := (regulation_iff_closure _ _).1 (h d hd)
  rw [netAction_append] at h0
  rw [← sub_eq_zero, ← neg_eq_zero, ← h0]
  abel

-- ============================================================================
-- §4  System 3*: audit
-- ============================================================================

/-- **An audit certifies the whole iff it reaches every unit.** The units report ledgers `R` that sum
    to zero. Knowing that the reports of the units in `S` are true guarantees that the whole closes
    iff `S` is every unit. -/
theorem audit_certifies_iff {ι : Type*} [Fintype ι] [DecidableEq ι] (R : ι → Ledger)
    (hR : ∑ i, R i = 0) (S : Finset ι) :
    (∀ u : ι → List Twist, (∀ i ∈ S, netAction (u i) = R i) → ∑ i, netAction (u i) = 0) ↔
      S = Finset.univ := by
  constructor
  · intro h
    by_contra hS
    obtain ⟨j, hj⟩ : ∃ j, j ∉ S := by
      by_contra hall
      push Not at hall
      exact hS (Finset.eq_univ_iff_forall.2 hall)
    have key := h (fun i => wordOf (R i + if i = j then (1, 0, 0, 0) else 0)) (fun i hi => by
      have hij : i ≠ j := fun e => hj (e ▸ hi)
      simp [netAction_wordOf, hij])
    simp only [netAction_wordOf, Finset.sum_add_distrib, hR, zero_add, Finset.sum_ite_eq',
      Finset.mem_univ, ite_true] at key
    exact absurd (congrArg Prod.fst key) (by decide)
  · rintro rfl u hu
    rw [← hR]
    exact Finset.sum_congr rfl fun i hi => hu i hi

-- ============================================================================
-- §5  The algedonic channel
-- ============================================================================

/-- **No threshold on pain.** A channel that passes only imbalances larger than `θ` passes every open
    history iff `θ = 0`. -/
theorem threshold_sound_iff_zero (θ : ℕ) :
    (∀ w : List Twist, ¬ countBalanced w → θ < l1 (netAction w)) ↔ θ = 0 := by
  constructor
  · intro h
    have h1 := h [Twist.up] (by decide)
    have h2 : l1 (netAction [Twist.up]) = 1 := by decide
    omega
  · rintro rfl w hw
    rw [closes_iff, ← l1_eq_zero_iff] at hw
    omega

/-- **Silent units, loud whole.** For every size `N` there are units, each off by one step and so below
    any positive threshold, whose whole is off by `N`. -/
theorem silent_units_loud_whole (N : ℕ) :
    ∃ L : List (List Twist), (∀ w ∈ L, l1 (netAction w) = 1) ∧ l1 (netAction L.flatten) = N := by
  refine ⟨List.replicate N [Twist.up], fun w hw => ?_, ?_⟩
  · rw [List.eq_of_mem_replicate hw]; decide
  · have h1 : netAction [Twist.up] = (1, 0, 0, 0) := by decide
    rw [netAction_flatten, List.map_replicate, List.sum_replicate, h1]
    simp [l1]

-- ============================================================================
-- §6  System 4: anticipation
-- ============================================================================

theorem length_wordOf (v : Ledger) : (wordOf v).length = l1 v := by
  obtain ⟨a, b, c, e⟩ := v
  simp only [wordOf, rep, l1, List.length_append]
  split_ifs <;> simp <;> omega

/-- **How much must be prepared, for a given disturbance.** `d` is fixed first and the prepared part `p`
    is chosen for it, so the statement is conditional on knowing or correctly forecasting `A(d)`. With
    `P = 1`, `T = 0`, both `^` and `v` meet the bound, yet no single `p` closes both
    (`one_response_two_demands`). Such a `d` can be closed with at most `P` steps prepared
    before it arrives and at most `T` steps after iff its ledger is no larger than `P + T`. With too
    little time left, only preparation closes it. -/
theorem anticipation_iff (d : List Twist) (P T : ℕ) :
    (∃ p m : List Twist, p.length ≤ P ∧ m.length ≤ T ∧ countBalanced (d ++ (p ++ m))) ↔
      l1 (netAction d) ≤ P + T := by
  constructor
  · rintro ⟨p, m, hp, hm, h⟩
    have := response_length_ge h
    rw [List.length_append] at this
    omega
  · intro h
    have hlen : (wordOf (-netAction d)).length = l1 (netAction d) := by
      rw [length_wordOf]; simp [l1]
    refine ⟨(wordOf (-netAction d)).take P, (wordOf (-netAction d)).drop P, ?_, ?_, ?_⟩
    · rw [List.length_take]; omega
    · rw [List.length_drop]; omega
    · rw [List.take_append_drop]; exact ledger_regulator_closes d

/-- **A forecast needs the ledger, not the history.** The response prepared for a forecast `f` closes
    the actual `d` iff the two have one ledger; otherwise it leaves exactly the difference. -/
theorem forecast_closes_iff (f d : List Twist) :
    (countBalanced (d ++ wordOf (-netAction f)) ↔ netAction d = netAction f) ∧
      netAction (d ++ wordOf (-netAction f)) = netAction d - netAction f := by
  have h : netAction (d ++ wordOf (-netAction f)) = netAction d - netAction f := by
    rw [netAction_append, netAction_wordOf, sub_eq_add_neg]
  exact ⟨by rw [closes_iff, h, sub_eq_zero], h⟩

-- ============================================================================
-- §7  System 5: policy
-- ============================================================================

/-- One response closes two demands iff it closes one and their ledgers agree. -/
theorem one_response_two_demands (now next r : List Twist) :
    (countBalanced (now ++ r) ∧ countBalanced (next ++ r)) ↔
      countBalanced (now ++ r) ∧ netAction now = netAction next := by
  refine and_congr_right fun h => ?_
  have h1 := (regulation_iff_closure _ _).1 h
  rw [regulation_iff_closure, ← h1, add_left_inj, eq_comm]

/-- **Policy is needed when present and future differ.** If the two demands have different ledgers, no
    single response satisfies both, whichever system proposes it; a composition closes the pair. -/
theorem policy_needed {now next : List Twist} (h : netAction now ≠ netAction next) :
    (¬ ∃ r, countBalanced (now ++ r) ∧ countBalanced (next ++ r)) ∧
      ∃ r, countBalanced (now ++ next ++ r) :=
  ⟨fun ⟨r, hr⟩ => h ((one_response_two_demands now next r).1 hr).2, _, ledger_regulator_closes _⟩

-- ============================================================================
-- §8  Recursion
-- ============================================================================

/-- A nested system: what happens at its own level (its environment and its metasystem's answers) and
    its parts, each a system of the same kind. -/
inductive Holon where
  | mk (own : List Twist) (parts : List Holon)

namespace Holon

mutual
/-- The whole history of a holon: its own level and everything in its parts. -/
def word : Holon → List Twist
  | mk own parts => own ++ words parts
/-- The histories of a list of holons, joined. -/
def words : List Holon → List Twist
  | [] => []
  | h :: hs => word h ++ words hs
end

mutual
/-- Every whole closes: this holon and, recursively, each part. -/
def EveryWhole : Holon → Prop
  | mk own parts => countBalanced (own ++ words parts) ∧ EveryWholes parts
def EveryWholes : List Holon → Prop
  | [] => True
  | h :: hs => EveryWhole h ∧ EveryWholes hs
end

mutual
/-- Every level balances its own part. -/
def EveryLevel : Holon → Prop
  | mk own parts => countBalanced own ∧ EveryLevels parts
def EveryLevels : List Holon → Prop
  | [] => True
  | h :: hs => EveryLevel h ∧ EveryLevels hs
end

theorem everyWhole_closes : ∀ h : Holon, EveryWhole h → netAction (word h) = 0
  | mk own parts, h => by
    unfold EveryWhole at h
    unfold word
    exact (closes_iff _).1 h.1

theorem everyWholes_close : ∀ hs : List Holon, EveryWholes hs → netAction (words hs) = 0
  | [], _ => by unfold words; exact netAction_nil
  | h :: hs, hh => by
    unfold EveryWholes at hh
    unfold words
    rw [netAction_append, everyWhole_closes h hh.1, everyWholes_close hs hh.2, add_zero]

mutual
/-- **Viable at every recursion level iff every level balances its own part.** A metasystem owes
    nothing to parts that are themselves closed, and cannot be closed by them. -/
theorem every_whole_closes_iff_every_level : ∀ h : Holon, EveryWhole h ↔ EveryLevel h
  | mk own parts => by
    unfold EveryWhole EveryLevel
    rw [← every_wholes_iff parts]
    refine and_congr_left fun hp => ?_
    rw [closes_iff, closes_iff, netAction_append, everyWholes_close parts hp, add_zero]
theorem every_wholes_iff : ∀ hs : List Holon, EveryWholes hs ↔ EveryLevels hs
  | [] => by unfold EveryWholes EveryLevels; exact Iff.rfl
  | h :: hs => by
    unfold EveryWholes EveryLevels
    rw [every_whole_closes_iff_every_level h, every_wholes_iff hs]
end

/-- The outermost whole can close while a part of it does not. -/
theorem outer_closed_part_open :
    ∃ h : Holon, countBalanced (word h) ∧ ¬ EveryWhole h := by
  refine ⟨mk [Twist.up] [mk [Twist.down] []], ?_, fun h => ?_⟩
  · simp only [word, words]; decide
  · simp only [EveryWhole, EveryWholes, words] at h
    exact absurd h.2.1.1 (by decide)

theorem words_append (xs ys : List Holon) : words (xs ++ ys) = words xs ++ words ys := by
  induction xs with
  | nil => simp [words]
  | cons x xs ih => simp [words, ih]

/-- **Identity through exchange of parts.** In a closed whole, one part can be replaced by another and
    the whole stays closed iff the two parts have one ledger, whatever is inside them. -/
theorem exchange_part_iff (own : List Twist) (xs ys : List Holon) (h h' : Holon)
    (hc : countBalanced (word (mk own (xs ++ h :: ys)))) :
    countBalanced (word (mk own (xs ++ h' :: ys))) ↔ netAction (word h') = netAction (word h) := by
  rw [closes_iff] at hc ⊢
  simp only [word, words_append, words, netAction_append] at hc ⊢
  constructor
  · intro h1
    have := h1.trans hc.symm
    simpa using this
  · intro h1
    rw [h1]; exact hc

end Holon

-- ============================================================================
-- §9  Shared budgets with conditional extras
-- ============================================================================

section Budget

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **When conditional extras are safe.** Unit `i` may use `a i`, and `e i` more while it is in
    trouble. The total stays within `L` for every set of units in trouble and every permitted use iff
    the allowances and all the extras together fit in `L`. -/
theorem allowances_safe_iff (a e : ι → ℕ) (L : ℕ) :
    (∀ (T : Finset ι) (u : ι → ℕ), (∀ i, u i ≤ a i + if i ∈ T then e i else 0) → ∑ i, u i ≤ L) ↔
      ∑ i, a i + ∑ i, e i ≤ L := by
  constructor
  · intro h
    have := h Finset.univ (fun i => a i + e i) (fun i => by simp)
    rwa [Finset.sum_add_distrib] at this
  · intro h T u hu
    refine le_trans (Finset.sum_le_sum fun i _ => hu i) ?_
    rw [Finset.sum_add_distrib]
    refine le_trans (Nat.add_le_add_left (Finset.sum_le_sum fun i _ => ?_) _) h
    split_ifs <;> simp

/-- **A non-negative reserve is not enough.** Limit 10, two units with 4 each and 3 extra each: the
    limit less the allowances is 2, yet both in trouble may use 14. -/
theorem reserve_not_enough :
    ∑ _i : Fin 2, 4 ≤ 10 ∧ ¬ (∑ _i : Fin 2, 4 + ∑ _i : Fin 2, 3 ≤ 10) := by
  decide

end Budget

end QLF.ViableSystem
