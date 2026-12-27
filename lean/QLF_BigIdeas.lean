import QLF_ClosureMultiplicity
import QLF_ClosureDepthTime
import QLF_Discoveries2026
import QLF_QuantumComputer
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Data.Nat.Choose.Central

/-!
# QLF_BigIdeas: why big ideas are slow

Companion: [`Big_Ideas.md`](../Big_Ideas.md). Registry: P42, P43 (proved here) and C48 (the reading
for minds and societies, a conjecture) in [`Principles.md`](../Principles.md).

An idea is modelled as a closed history. Its **length** is how many distinctions it uses. Its
**depth**, `maxExcursion`, is how many it must hold open at once, and by
`QLF_ClosureDepthLaw.closedAtHorizon_iff_maxExcursion_le` this is also the number of pruning passes
it takes to close and the capacity a listener needs to receive it.

1. **Almost every way of closing a long idea is too deep for any fixed listener.**
   `bounded_share_tendsto_zero`: for every capacity `R`, the share of the `C(2n,n)` balanced histories
   of length `2n` that close within `R` tends to zero. The bound is explicit
   (`bounded_ways_le`): each run of `2R+1` steps loses at least one way out of `2^(2R+1)`.
2. **Holding open adds; closing as you go does not.** `held_open_adds`: `k` distinctions held open
   around a depth-`d` closure give depth `k + d`. `closed_parts_max`, `closed_parts_within`: an idea
   made of parts that each close is only as deep as its deepest part, however many parts it has.
   So length alone does not make an idea slow (`long_and_quick`).
3. **The dialectical handshake.** `dialectic`: an open thesis closes only with a partner that is
   itself open, carries exactly the opposite ledger and has at least as many twists as the thesis has
   unbalanced. The order of the two does not matter to closure. `antithesis_exists`: such a partner
   always exists, and the least one has exactly that size.

**Scope.** The share in (1) counts every balanced history once. It is a statement about the census of
ways and not a probability that nature or a mind picks one. Passes and capacity are not seconds. That
minds and societies close ideas this way is C48, not a theorem.

No QLF axioms.
-/

namespace QLF.BigIdeas

open QLF QLF.HorizonClosure QLF.ClosureDepth QLF.ClosureDepthLaw QLF.ClosureDepthTime
  QLF.ClosureMultiplicity QLF.ZFAFirstPassageClock Filter

/-! ### 1. Almost every way is too deep for a fixed listener -/

/-- A run of `i` steps multiplies the walk count by at most `2^i`, and by strictly less when a
    straight climb of `i` steps would leave the window. -/
theorem dp_run_le (R j B : ℕ) (e : ℤ) (hB : ∀ c, dp j R c e ≤ B) (i : ℕ) :
    ∀ c : ℤ, dp (i + j) R c e ≤ 2 ^ i * B ∧
      ((R : ℤ) < c + i → dp (i + j) R c e + B ≤ 2 ^ i * B) := by
  induction i with
  | zero =>
    intro c
    refine ⟨by simpa using hB c, fun h => ?_⟩
    rw [Nat.zero_add, dp_out e (by push_cast at h; omega)]
    simp
  | succ i ih =>
    intro c
    have h1 := ih (c + 1)
    have h2 := ih (c - 1)
    have hs : dp (i + 1 + j) R c e ≤ dp (i + j) R (c + 1) e + dp (i + j) R (c - 1) e := by
      rw [show i + 1 + j = (i + j) + 1 by omega, dp_succ]
      split_ifs <;> omega
    have hp : 2 ^ (i + 1) * B = 2 ^ i * B + 2 ^ i * B := by ring
    refine ⟨by have := h1.1; have := h2.1; omega, fun h => ?_⟩
    have := h1.2 (by push_cast at h; omega)
    have := h2.1
    omega

/-- **Each run of `2R+1` steps loses a way.** From anywhere in the window, a straight climb of
    `2R+1` steps leaves it. -/
theorem dp_block_le (R j B : ℕ) (e : ℤ) (hB : ∀ c, dp j R c e ≤ B) (c : ℤ) :
    dp (2 * R + 1 + j) R c e ≤ (2 ^ (2 * R + 1) - 1) * B := by
  have hpos : 1 ≤ 2 ^ (2 * R + 1) := Nat.one_le_two_pow
  by_cases hc : R < c.natAbs
  · rw [dp_out e hc]; exact Nat.zero_le _
  · have h := (dp_run_le R j B e hB (2 * R + 1) c).2 (by push_cast; omega)
    rw [Nat.sub_mul, one_mul]
    omega

theorem dp_blocks_le (R k : ℕ) (e : ℤ) :
    ∀ c : ℤ, dp ((2 * R + 1) * k) R c e ≤ (2 ^ (2 * R + 1) - 1) ^ k := by
  induction k with
  | zero => intro c; simp only [Nat.mul_zero, dp]; split_ifs <;> simp
  | succ k ih =>
    intro c
    have h := dp_block_le R _ _ e ih c
    rw [show (2 * R + 1) * (k + 1) = 2 * R + 1 + (2 * R + 1) * k by ring, pow_succ, mul_comm (_ ^ k)]
    exact h

/-- **The ways a capacity-`R` listener can receive.** With `2n = r + (2R+1)k`, at most
    `2^r (2^(2R+1) − 1)^k` balanced histories of length `2n` close within `R`. -/
theorem bounded_ways_le (R n r k : ℕ) (h : 2 * n = r + (2 * R + 1) * k) :
    N n R ≤ 2 ^ r * (2 ^ (2 * R + 1) - 1) ^ k := by
  rw [N_eq_dp, h]
  exact (dp_run_le R _ _ 0 (dp_blocks_le R k 0) r 0).1

/-- Words of length `m` with `k` letters `+`. -/
theorem card_level (m : ℕ) : ∀ k : ℕ,
    ((ClosureMultiplicity.words m).filter (fun w => level (hist w) = 2 * (k : ℤ) - m)).card = m.choose k := by
  induction m with
  | zero => intro k; cases k <;> simp [ClosureMultiplicity.words, Finset.filter_singleton]; omega
  | succ m ih =>
    intro k
    have hd : Disjoint
        (((ClosureMultiplicity.words m).image (List.cons true)).filter
          (fun w => level (hist w) = 2 * (k : ℤ) - (m + 1 : ℕ)))
        (((ClosureMultiplicity.words m).image (List.cons false)).filter
          (fun w => level (hist w) = 2 * (k : ℤ) - (m + 1 : ℕ))) := by
      apply Finset.disjoint_filter_filter
      rw [Finset.disjoint_left]
      intro w h1 h2
      obtain ⟨u, _, rfl⟩ := Finset.mem_image.mp h1
      obtain ⟨v, _, hv⟩ := Finset.mem_image.mp h2
      simp at hv
    have key : ∀ b : Bool, (((ClosureMultiplicity.words m).image (List.cons b)).filter
        (fun w => level (hist w) = 2 * (k : ℤ) - (m + 1 : ℕ))).card =
        ((ClosureMultiplicity.words m).filter (fun w => stepOf b + level (hist w) = 2 * (k : ℤ) - (m + 1 : ℕ))).card := by
      intro b
      rw [Finset.filter_image, Finset.card_image_of_injective _ (List.cons_injective)]
      simp only [hist_cons, level_el_cons]
    rw [ClosureMultiplicity.words, Finset.filter_union, Finset.card_union_of_disjoint hd, key, key]
    have hf : ((ClosureMultiplicity.words m).filter
        (fun w => stepOf false + level (hist w) = 2 * (k : ℤ) - (m + 1 : ℕ))).card = m.choose k := by
      rw [← ih k]
      congr 1
      apply Finset.filter_congr
      intro w _
      simp only [stepOf]; push_cast; omega
    rw [hf]
    cases k with
    | zero =>
      rw [Finset.card_eq_zero.mpr]
      · simp
      · apply Finset.filter_false_of_mem
        intro w hw
        have hl := natAbs_level_le w
        rw [(ClosureMultiplicity.mem_words m w).mp hw] at hl
        simp only [stepOf]; push_cast; omega
    | succ k =>
      rw [Nat.choose_succ_succ, ← ih k]
      congr 2
      apply Finset.filter_congr
      intro w _
      simp only [stepOf]; push_cast; omega

/-- **All the ways**: the balanced histories of length `2n` number `C(2n,n)`, and capacity `n` receives
    every one of them. -/
theorem all_ways (n : ℕ) : N n n = n.centralBinom := by
  rw [Nat.centralBinom, ← card_level]
  unfold N boundedWays
  congr 1
  apply Finset.filter_congr
  intro w hw
  have hb := two_exc_le w 0
  rw [(ClosureMultiplicity.mem_words _ w).mp hw] at hb
  unfold maxExcursion
  push_cast
  constructor
  · rintro ⟨h, _⟩; omega
  · intro h; exact ⟨by omega, by omega⟩

/-- **Why big ideas are slow.** For every fixed capacity `R`, the share of the ways of closing a
    length-`2n` history that need at most `R` passes tends to zero as `n` grows. -/
theorem bounded_share_tendsto_zero (R : ℕ) :
    Tendsto (fun n : ℕ => (N n R : ℝ) / (N n n : ℝ)) atTop (nhds 0) := by
  set m := 2 * R + 1 with hm
  have hmpos : 0 < m := by omega
  set ρ : ℝ := 1 - 1 / 2 ^ m with hρ
  have h2m : (1 : ℝ) < 2 ^ m := one_lt_pow₀ (by norm_num) (by omega)
  have hinv : (1 : ℝ) / 2 ^ m < 1 := by rw [div_lt_one (by linarith)]; exact h2m
  have hinv0 : (0 : ℝ) < 1 / 2 ^ m := by positivity
  have hρ0 : 0 ≤ ρ := by rw [hρ]; linarith
  have hρ1 : ρ < 1 := by rw [hρ]; linarith
  -- the comparison sequence, in the number of complete runs
  have hg : Tendsto (fun k : ℕ => (m : ℝ) * ((k : ℝ) * ρ ^ k + ρ ^ k)) atTop (nhds 0) := by
    have h1 := tendsto_self_mul_const_pow_of_lt_one hρ0 hρ1
    have h2 := tendsto_pow_atTop_nhds_zero_of_lt_one hρ0 hρ1
    simpa using (h1.add h2).const_mul (m : ℝ)
  have hk : Tendsto (fun n : ℕ => 2 * n / m) atTop atTop :=
    (Nat.tendsto_div_const_atTop hmpos.ne').comp
      (tendsto_id.const_mul_atTop' (by norm_num : 0 < 2))
  refine squeeze_zero' (Eventually.of_forall fun n => by positivity) ?_ (hg.comp hk)
  filter_upwards [eventually_ge_atTop 1] with n hn
  set k := 2 * n / m with hkdef
  set r := 2 * n % m with hrdef
  have hsplit : 2 * n = r + m * k := (Nat.mod_add_div (2 * n) m).symm
  have hr : r < m := Nat.mod_lt _ hmpos
  have hN : (N n R : ℝ) ≤ 2 ^ (2 * n) * ρ ^ k := by
    have h := bounded_ways_le R n r k hsplit
    have h' : (N n R : ℝ) ≤ 2 ^ r * ((2 : ℝ) ^ m - 1) ^ k := by
      have := (Nat.cast_le (α := ℝ)).mpr h
      rw [Nat.cast_mul, Nat.cast_pow, Nat.cast_pow, Nat.cast_sub Nat.one_le_two_pow] at this
      simpa using this
    have he : (2 : ℝ) ^ m - 1 = 2 ^ m * ρ := by
      rw [hρ]; field_simp
    rw [he, mul_pow, ← pow_mul, ← mul_assoc, ← pow_add, ← hsplit] at h'
    exact h'
  have hC : (2 : ℝ) ^ (2 * n) ≤ 2 * n * (N n n : ℝ) := by
    have h := Nat.four_pow_le_two_mul_self_mul_centralBinom n hn
    rw [all_ways, pow_mul]
    norm_num
    exact_mod_cast h
  have hNn : (0 : ℝ) < N n n := by
    rw [all_ways]; exact_mod_cast Nat.centralBinom_pos n
  have hlen : (2 * n : ℝ) ≤ m * (k + 1) := by
    have : 2 * n ≤ m * (k + 1) := by rw [Nat.mul_add]; omega
    exact_mod_cast this
  simp only [Function.comp_apply]
  rw [div_le_iff₀ hNn]
  calc (N n R : ℝ) ≤ 2 ^ (2 * n) * ρ ^ k := hN
    _ ≤ (2 * n * (N n n : ℝ)) * ρ ^ k := by gcongr
    _ ≤ (m * (k + 1) * (N n n : ℝ)) * ρ ^ k := by gcongr
    _ = _ := by ring

/-! ### 2. Holding open adds, closing as you go does not -/

/-- **Held open, depths add.** `k` distinctions kept open around a depth-`d` closure make one closure
    of depth `k + d`. -/
theorem held_open_adds (k d : ℕ) : firstPassageTicks (poss k ++ nested d ++ negs k) = k + d := by
  have h : poss k ++ nested d ++ negs k = nested (k + d) := by
    simp only [nested, poss, negs, List.append_assoc]
    rw [← List.replicate_add, ← List.append_assoc, ← List.replicate_add, Nat.add_comm d k]
  unfold firstPassageTicks
  rw [h, maxExcursion_nested]

/-- **Closed as you go, depths do not add.** An idea made of closed parts is as deep as its deepest
    part. -/
theorem closed_parts_max (ps : List TopoString) (h : ∀ p ∈ ps, level p = 0) :
    firstPassageTicks ps.flatten = (ps.map firstPassageTicks).foldr max 0 := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have hp := h p (by simp)
    have hr := ih fun q hq => h q (List.mem_cons_of_mem _ hq)
    unfold firstPassageTicks at hr ⊢
    rw [List.flatten_cons, maxExcursion_append_balanced hp, hr]
    rfl

/-- **A listener that can follow each part can follow the whole**, however many parts there are. -/
theorem closed_parts_within (R : ℕ) (ps : List TopoString) (h : ∀ p ∈ ps, level p = 0)
    (hR : ∀ p ∈ ps, firstPassageTicks p ≤ R) : firstPassageTicks ps.flatten ≤ R := by
  rw [closed_parts_max ps h]
  clear h
  induction ps with
  | nil => simp
  | cons p ps ih =>
    simp only [List.map_cons, List.foldr_cons]
    exact max_le (hR p (by simp)) (ih fun q hq => hR q (List.mem_cons_of_mem _ hq))

/-- **Size alone does not make an idea slow.** The same `2d` distinctions can be arranged to close in
    one pass or to need all `d`. -/
theorem long_and_quick (d : ℕ) (hd : 1 ≤ d) :
    (∃ s : TopoString, s.Perm (nested d) ∧ firstPassageTicks s = 1) ∧
      ∃ s : TopoString, s.Perm (nested d) ∧ firstPassageTicks s = d :=
  ⟨latency_spectrum d 1 le_rfl hd, latency_spectrum d d hd le_rfl⟩

/-! ### 3. The dialectical handshake -/

open QLF.QuantumComputer QLF.Discoveries2026

/-- **Thesis, antithesis, synthesis.** If an open thesis `T` closes with `A`, then `A` is open too, it
    has at least as many twists as `T` has unbalanced, the pair closes in either order, and the
    synthesis folds to a Pauli scalar. -/
theorem dialectic {T A : List Twist} (h : countBalanced (T ++ A)) (hT : ¬ countBalanced T) :
    ¬ countBalanced A ∧ imbalance T ≤ A.length ∧ countBalanced (A ++ T) ∧
      ∃ p : PauliScalar, twistMatrixFold (T ++ A) = pauliScalarToMatrix p := by
  refine ⟨forced_sharing h hT, closing_cost_lower T A h, ?_, count_balanced_pauli_closed h⟩
  simp only [countBalanced, List.count_append] at h ⊢
  omega

/-- **Every thesis has an antithesis**, and the least one is exactly as long as the thesis is
    unbalanced. -/
theorem antithesis_exists (T : List Twist) :
    ∃ A : List Twist, countBalanced (T ++ A) ∧ A.length = imbalance T ∧
      ∀ A' : List Twist, countBalanced (T ++ A') → A.length ≤ A'.length :=
  ⟨completion T, completion_closes T, completion_length T, fun A' h' => by
    rw [completion_length]; exact closing_cost_lower T A' h'⟩

end QLF.BigIdeas
