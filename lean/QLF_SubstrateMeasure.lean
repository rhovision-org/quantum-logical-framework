import QLF_PerspectiveLocality

/-!
# QLF_SubstrateMeasure — a closure-census measure with local quantum statistics

Issue #318. Part of the [Quantum Logical Framework (QLF)](../README.md); the write-up and the
pre-registration (committed before this module) are in
[`Substrate_Measure.md`](../Substrate_Measure.md).

## The measure `M1`

Everything in §1 is defined on twist lists. No matrix, state vector, trace or projector appears.

* A **setting** is a finite multiset of ways (a list of twists). An **outcome** is a record: outcome
  `+` keeps the ways, outcome `−` keeps their conjugates (`rec`).
* `pairSign t u` is the signed joint-closure value of two ways: `+1` if `t = u`, `−1` if `u = t†`
  (the two-twist ZFA closures), `0` otherwise.
* `census r s` sums `pairSign` over every pair of ways, closing or not.
* The pair is read relatively: Bob's record enters through its conjugate, as a shared pair's halves
  are a word and its conjugate (`QLF_LocalityDefinitions.pair_shared_closure`).
  `corr r s = census r s† / √(N r · N s)`, with self-census `N r = census r r`.
* `mu A B α β = (1 + corr (rec α A) (rec β B)) / 4`.

## Results

* **`census_eq_dot`**: the joint census is the Euclidean inner product of the two records'
  signed action vectors on `ℤ⁴` (the count-balance vector). **`selfCensus_eq_zero_iff`**: a
  setting has zero self-census exactly when its action vector vanishes.
* **`corr_rec`**, **`mu_nonneg`**, **`mu_sum`**: outcome flips flip the sign of the correlation;
  the weights are nonnegative (Cauchy–Schwarz, `census_sq_le`) and sum to `1`.
* **`no_signalling_substrate`** (R1): Alice's marginal is `1/2` for every remote setting. It is
  structural, from the moment form. **`p6_repaired`**: on the configuration of
  `census_postselection_signals`, the measure does not signal, because it weighs every pair of
  ways by its sign instead of filtering on joint closure.
* **`alphabet_chsh_le_two`** (R2, a no-go): with every setting a single twist, `|CHSH| ≤ 2` in all
  `8⁴` configurations. The alphabet alone is classical.
* **`two_way_chsh`** (R3): with Bob's settings `{/, >}` and `{/, <}`, `CHSH = −2√2`. The `√2` is
  the square root of the self-census `2`.
* **`corr_scale`** (R5): `corr` depends on a setting only through its action vector, and is
  unchanged when every multiplicity is multiplied by `k > 0` (`act_replicate`).
* **§6, the bridge** (R4): `pairSign_trace` (the atom: `2 · pairSign t u = tr(t u)`),
  `census_trace` (bilinear extension), `corr_bridge` (for spatial settings `corr` is the singlet's
  normalized operator correlation `singletCorr` of the normalized setting matrices) and
  `probT_bridge` (for dichotomic observables equal to those matrices, `probT` on the singlet is
  `2 · mu`, the `2` being the singlet's norm).

## Scope

* The definition is census-native; the bridge is a separate theorem. The inputs that are not
  counting are named: the square-root normalization by the self-census, the uniform `1/4` moment
  form, the pair-relative conjugation (the shared-pair posit), and measurement independence
  (settings are free variables).
* Free pairs only: no evolution after birth beyond the empty history, spatial settings, two bodies.
* Which multiplicities the substrate assigns to a setting's ways is not derived here; `corr_scale`
  only shows that proportional deepening changes nothing.

No axioms.
-/

namespace QLF.SubstrateMeasure

open QLF Matrix

/-! ## §1 The measure, on twist lists only -/

/-- The signed joint-closure value of two ways. -/
def pairSign (t u : Twist) : ℤ := if t = u then 1 else if u = t.conj then -1 else 0

/-- The joint census: every pair of ways, weighted by its signed joint-closure value. -/
def census (r s : List Twist) : ℤ := (r.map fun t => (s.map (pairSign t)).sum).sum

/-- The self-census of a record. -/
def selfCensus (r : List Twist) : ℤ := census r r

/-- The conjugate record. -/
def conjRec (r : List Twist) : List Twist := r.map Twist.conj

/-- The record left by outcome `b`: the ways (`true`) or their conjugates (`false`). -/
def rec : Bool → List Twist → List Twist
  | true, r => r
  | false, r => conjRec r

/-- The outcome sign. -/
def sgnR : Bool → ℝ
  | true => 1
  | false => -1

/-- The pair-relative normalized correlation of two records. -/
noncomputable def corr (r s : List Twist) : ℝ :=
  (census r (conjRec s) : ℝ) / Real.sqrt ((selfCensus r : ℝ) * selfCensus s)

/-- **The measure `M1`.** -/
noncomputable def mu (A B : List Twist) (α β : Bool) : ℝ :=
  (1 + corr (rec α A) (rec β B)) / 4

/-! ## §2 The census is an inner product of action vectors -/

/-- A signed action vector on `ℤ⁴`: `(x, y, z, gauge)`. -/
abbrev Act := ℤ × ℤ × ℤ × ℤ

/-- The signed action of one twist. -/
def act1 : Twist → Act
  | .right => (1, 0, 0, 0)
  | .left => (-1, 0, 0, 0)
  | .up => (0, 1, 0, 0)
  | .down => (0, -1, 0, 0)
  | .slash => (0, 0, 1, 0)
  | .backslash => (0, 0, -1, 0)
  | .plus => (0, 0, 0, 1)
  | .minus => (0, 0, 0, -1)

/-- The signed action vector of a record. -/
def act (r : List Twist) : Act := (r.map act1).sum

/-- The Euclidean inner product on `ℤ⁴`. -/
def dot (v w : Act) : ℤ := v.1 * w.1 + v.2.1 * w.2.1 + v.2.2.1 * w.2.2.1 + v.2.2.2 * w.2.2.2

theorem pairSign_eq_dot (t u : Twist) : pairSign t u = dot (act1 t) (act1 u) := by
  cases t <;> cases u <;> decide

lemma dot_add_left (v v' w : Act) : dot (v + v') w = dot v w + dot v' w := by
  simp only [dot, Prod.fst_add, Prod.snd_add]; ring

lemma dot_add_right (v w w' : Act) : dot v (w + w') = dot v w + dot v w' := by
  simp only [dot, Prod.fst_add, Prod.snd_add]; ring

lemma dot_neg_left (v w : Act) : dot (-v) w = - dot v w := by
  simp only [dot, Prod.fst_neg, Prod.snd_neg]; ring

lemma dot_neg_right (v w : Act) : dot v (-w) = - dot v w := by
  simp only [dot, Prod.fst_neg, Prod.snd_neg]; ring

lemma dot_comm (v w : Act) : dot v w = dot w v := by
  simp only [dot]; ring

lemma inner_eq (t : Twist) (s : List Twist) :
    (s.map (pairSign t)).sum = dot (act1 t) (act s) := by
  induction s with
  | nil => simp [act, dot]
  | cons u s ih =>
    rw [List.map_cons, List.sum_cons, ih, pairSign_eq_dot]
    simp only [act, List.map_cons, List.sum_cons, dot_add_right]

/-- **The joint census is the inner product of the signed action vectors.** -/
theorem census_eq_dot (r s : List Twist) : census r s = dot (act r) (act s) := by
  induction r with
  | nil => simp [census, act, dot]
  | cons t r ih =>
    simp only [census, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, inner_eq]
    simp only [act, List.map_cons, List.sum_cons, dot_add_left]

theorem census_comm (r s : List Twist) : census r s = census s r := by
  rw [census_eq_dot, census_eq_dot, dot_comm]

lemma act1_conj (t : Twist) : act1 t.conj = - act1 t := by
  cases t <;> decide

lemma act_conj (r : List Twist) : act (conjRec r) = - act r := by
  induction r with
  | nil => simp [conjRec, act]
  | cons t r ih =>
    have h : conjRec (t :: r) = t.conj :: conjRec r := rfl
    rw [h]
    simp only [act, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, act1_conj, neg_add]

lemma selfCensus_conj (r : List Twist) : selfCensus (conjRec r) = selfCensus r := by
  simp only [selfCensus, census_eq_dot, act_conj, dot_neg_left, dot_neg_right, neg_neg]

lemma selfCensus_rec (b : Bool) (r : List Twist) : selfCensus (rec b r) = selfCensus r := by
  cases b
  · exact selfCensus_conj r
  · rfl

lemma dot_self_nonneg (v : Act) : 0 ≤ dot v v := by
  obtain ⟨a, b, c, d⟩ := v
  simp only [dot]; nlinarith [mul_self_nonneg a, mul_self_nonneg b, mul_self_nonneg c,
    mul_self_nonneg d]

theorem selfCensus_nonneg (r : List Twist) : 0 ≤ selfCensus r := by
  rw [selfCensus, census_eq_dot]; exact dot_self_nonneg _

lemma dot_self_eq_zero_iff (v : Act) : dot v v = 0 ↔ v = 0 := by
  obtain ⟨a, b, c, d⟩ := v
  simp only [dot]
  constructor
  · intro h
    have ha : a = 0 := by nlinarith [mul_self_nonneg a, mul_self_nonneg b, mul_self_nonneg c, mul_self_nonneg d]
    have hb : b = 0 := by nlinarith [mul_self_nonneg a, mul_self_nonneg b, mul_self_nonneg c, mul_self_nonneg d]
    have hc : c = 0 := by nlinarith [mul_self_nonneg a, mul_self_nonneg b, mul_self_nonneg c, mul_self_nonneg d]
    have hd : d = 0 := by nlinarith [mul_self_nonneg a, mul_self_nonneg b, mul_self_nonneg c, mul_self_nonneg d]
    rw [ha, hb, hc, hd]; rfl
  · intro h
    simp only [Prod.ext_iff, Prod.fst_zero, Prod.snd_zero] at h
    obtain ⟨rfl, rfl, rfl, rfl⟩ := h
    ring

/-- **A setting has zero self-census exactly when its action vector vanishes**, that is, when its
    ways are already count-balanced among themselves. -/
theorem selfCensus_eq_zero_iff (r : List Twist) : selfCensus r = 0 ↔ act r = 0 := by
  rw [selfCensus, census_eq_dot]; exact dot_self_eq_zero_iff _

/-- **Cauchy–Schwarz on `ℤ⁴`**, by Lagrange's identity. -/
lemma dot_sq_le (v w : Act) : (dot v w) ^ 2 ≤ dot v v * dot w w := by
  obtain ⟨a, b, c, d⟩ := v
  obtain ⟨e, f, g, h⟩ := w
  simp only [dot]
  nlinarith [sq_nonneg (a * f - b * e), sq_nonneg (a * g - c * e), sq_nonneg (a * h - d * e),
    sq_nonneg (b * g - c * f), sq_nonneg (b * h - d * f), sq_nonneg (c * h - d * g)]

theorem census_sq_le (r s : List Twist) : (census r s) ^ 2 ≤ selfCensus r * selfCensus s := by
  simp only [selfCensus, census_eq_dot]; exact dot_sq_le _ _

/-! ## §3 Probabilities and no-signalling -/

/-- **Outcome flips flip the correlation.** -/
theorem corr_rec (α β : Bool) (A B : List Twist) :
    corr (rec α A) (rec β B) = sgnR α * sgnR β * corr A B := by
  unfold corr
  rw [selfCensus_rec, selfCensus_rec]
  cases α <;> cases β <;>
  simp only [rec, sgnR, census_eq_dot, act_conj, dot_neg_left, dot_neg_right, neg_neg] <;>
  push_cast <;> ring

/-- `|corr| ≤ 1`. -/
theorem corr_abs_le (r s : List Twist) : |corr r s| ≤ 1 := by
  unfold corr
  have hN : ((census r (conjRec s) : ℤ) : ℝ) ^ 2 ≤ (selfCensus r : ℝ) * selfCensus s := by
    have := census_sq_le r (conjRec s)
    rw [selfCensus_conj] at this
    exact_mod_cast this
  have habs := Real.abs_le_sqrt hN
  rcases (Real.sqrt_nonneg ((selfCensus r : ℝ) * selfCensus s)).eq_or_lt with h0 | hpos
  · rw [← h0, div_zero, abs_zero]; norm_num
  · rw [abs_div, abs_of_pos hpos, div_le_iff₀ hpos, one_mul]; exact habs

theorem mu_nonneg (A B : List Twist) (α β : Bool) : 0 ≤ mu A B α β := by
  unfold mu
  have := abs_le.mp (corr_abs_le (rec α A) (rec β B))
  linarith [this.1]

theorem mu_sum (A B : List Twist) :
    mu A B true true + mu A B true false + mu A B false true + mu A B false false = 1 := by
  simp only [mu, corr_rec, sgnR]; ring

/-- **R1: no-signalling.** Alice's marginal is `1/2` whatever Bob's setting. -/
theorem no_signalling_substrate (A B : List Twist) (α : Bool) :
    mu A B α true + mu A B α false = 1 / 2 := by
  cases α <;> simp only [mu, corr_rec, sgnR] <;> ring

theorem marginal_setting_independent (A B B' : List Twist) (α : Bool) :
    mu A B α true + mu A B α false = mu A B' α true + mu A B' α false := by
  rw [no_signalling_substrate, no_signalling_substrate]

/-- The correlation is the expectation of the product of outcome signs. -/
theorem corr_is_expectation (A B : List Twist) :
    mu A B true true - mu A B true false - mu A B false true + mu A B false false = corr A B := by
  simp only [mu, corr_rec, sgnR]
  have : corr (rec true A) (rec true B) = corr A B := rfl
  ring

/-- **P6 repaired.** On the configuration of `census_postselection_signals` (Alice `{/}`, Bob
    `{/, \}` or `{<, >}`), the four weights are `(0, 1/2, 1/2, 0)` under `z` and all `1/4` under
    `x`, so Alice's marginal is `1/2` under both. -/
theorem p6_repaired :
    (mu [.slash] [.slash] true true = 0 ∧ mu [.slash] [.slash] true false = 1 / 2) ∧
      (mu [.slash] [.right] true true = 1 / 4 ∧ mu [.slash] [.right] true false = 1 / 4) := by
  have c1 : census [Twist.slash] [Twist.backslash] = -1 := by decide
  have c2 : census [Twist.slash] [Twist.slash] = 1 := by decide
  have c3 : census [Twist.slash] [Twist.left] = 0 := by decide
  have c4 : census [Twist.slash] [Twist.right] = 0 := by decide
  have hb' : conjRec [Twist.backslash] = [Twist.slash] := rfl
  have hl' : conjRec [Twist.left] = [Twist.right] := rfl
  have n1 : selfCensus [Twist.slash] = 1 := by decide
  have n2 : selfCensus [Twist.backslash] = 1 := by decide
  have n3 : selfCensus [Twist.right] = 1 := by decide
  have n4 : selfCensus [Twist.left] = 1 := by decide
  have hb : conjRec [Twist.slash] = [Twist.backslash] := rfl
  have hl : conjRec [Twist.right] = [Twist.left] := rfl
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;>
  simp only [mu, rec, corr, hb, hl, hb', hl', c1, c2, c3, c4, n1, n2, n3, n4] <;> norm_num

/-! ## §4 Alphabet settings are classical; two-way settings reach Tsirelson -/

/-- The CHSH combination of the measure's correlations. -/
noncomputable def chsh (A0 A1 B0 B1 : List Twist) : ℝ :=
  corr A0 B0 + corr A0 B1 + corr A1 B0 - corr A1 B1

lemma corr_single (a b : Twist) : corr [a] [b] = (pairSign a b.conj : ℝ) := by
  have h1 : selfCensus [a] = 1 := by cases a <;> decide
  have h2 : selfCensus [b] = 1 := by cases b <;> decide
  have h3 : census [a] (conjRec [b]) = pairSign a b.conj := by
    simp [census, conjRec]
  unfold corr
  rw [h1, h2, h3]; norm_num

/-- The integer core of R2: on single-twist settings the CHSH combination is at most `2`. -/
theorem alphabet_chsh_int (a0 a1 c0 c1 : Twist) :
    |pairSign a0 c0 + pairSign a0 c1 + pairSign a1 c0 - pairSign a1 c1| ≤ 2 := by
  cases a0 <;> cases a1 <;> cases c0 <;> cases c1 <;> decide

/-- **R2, a no-go: the alphabet alone is classical.** If every setting is a single twist, the
    measure's CHSH value is at most `2` in absolute value. -/
theorem alphabet_chsh_le_two (a0 a1 b0 b1 : Twist) :
    |chsh [a0] [a1] [b0] [b1]| ≤ 2 := by
  unfold chsh
  rw [corr_single, corr_single, corr_single, corr_single]
  have := alphabet_chsh_int a0 a1 b0.conj b1.conj
  exact_mod_cast this

/-- **R3: two-way settings reach Tsirelson's bound.** Alice `{/}`, `{>}`; Bob `{/, >}`,
    `{/, <}`. -/
theorem two_way_chsh :
    chsh [.slash] [.right] [.slash, .right] [.slash, .left] = -(2 * Real.sqrt 2) := by
  have c00 : census [Twist.slash] (conjRec [Twist.slash, Twist.right]) = -1 := by decide
  have c01 : census [Twist.slash] (conjRec [Twist.slash, Twist.left]) = -1 := by decide
  have c10 : census [Twist.right] (conjRec [Twist.slash, Twist.right]) = -1 := by decide
  have c11 : census [Twist.right] (conjRec [Twist.slash, Twist.left]) = 1 := by decide
  have nA0 : selfCensus [Twist.slash] = 1 := by decide
  have nA1 : selfCensus [Twist.right] = 1 := by decide
  have nB0 : selfCensus [Twist.slash, Twist.right] = 2 := by decide
  have nB1 : selfCensus [Twist.slash, Twist.left] = 2 := by decide
  unfold chsh corr
  rw [c00, c01, c10, c11, nA0, nA1, nB0, nB1]
  have hs : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
  have hpos : 0 < Real.sqrt 2 := by positivity
  push_cast
  rw [one_mul]
  field_simp
  nlinarith [hs]

/-- **Tsirelson is attained, classical is exceeded**: `|CHSH| = 2√2 > 2`. -/
theorem two_way_exceeds_classical :
    2 < |chsh [.slash] [.right] [.slash, .right] [.slash, .left]| := by
  rw [two_way_chsh, abs_neg, abs_of_pos (by positivity)]
  have : (1 : ℝ) < Real.sqrt 2 := by
    rw [show (1 : ℝ) = Real.sqrt 1 by simp]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  linarith

/-! ## §5 Depth aggregation: only the action vector matters -/

/-- `corr` depends on the settings only through their action vectors. -/
theorem corr_of_act {A A' B B' : List Twist} (hA : act A = act A') (hB : act B = act B') :
    corr A B = corr A' B' := by
  unfold corr
  simp only [selfCensus, census_eq_dot, act_conj, hA, hB]

lemma act_append (r s : List Twist) : act (r ++ s) = act r + act s := by
  simp [act, List.map_append, List.sum_append]

/-- `k` copies of every way: the action vector scales by `k`. -/
theorem act_replicate (k : ℕ) (A : List Twist) :
    act (List.replicate k A).flatten = (k : ℤ) • act A := by
  induction k with
  | zero => simp [act]
  | succ k ih =>
    rw [List.replicate_succ, List.flatten_cons, act_append, ih]
    push_cast; rw [add_smul, one_smul, add_comm]

lemma dot_smul_left (k : ℤ) (v w : Act) : dot (k • v) w = k * dot v w := by
  simp only [dot, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

lemma dot_smul_right (k : ℤ) (v w : Act) : dot v (k • w) = k * dot v w := by
  simp only [dot, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- **R5: proportional deepening changes nothing.** Multiplying every multiplicity of Alice's
    setting by `k > 0` leaves every correlation, hence the measure, unchanged. -/
theorem corr_scale (k : ℕ) (hk : 0 < k) (A B : List Twist) :
    corr (List.replicate k A).flatten B = corr A B := by
  unfold corr
  simp only [selfCensus, census_eq_dot, act_replicate, dot_smul_left, dot_smul_right]
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  push_cast
  have hd : (0 : ℝ) ≤ (dot (act A) (act A) : ℝ) := by exact_mod_cast dot_self_nonneg _
  have hd' : (0 : ℝ) ≤ (dot (act B) (act B) : ℝ) := by exact_mod_cast dot_self_nonneg _
  rw [show (k : ℝ) * (k * (dot (act A) (act A) : ℝ)) * (dot (act B) (act B) : ℝ) =
      (k : ℝ) ^ 2 * ((dot (act A) (act A) : ℝ) * (dot (act B) (act B) : ℝ)) by ring,
    Real.sqrt_mul (by positivity), Real.sqrt_sq hk'.le]
  rcases (Real.sqrt_nonneg ((dot (act A) (act A) : ℝ) * (dot (act B) (act B) : ℝ))).eq_or_lt
    with h0 | hpos
  · rw [← h0]; simp
  · field_simp

theorem mu_scale (k : ℕ) (hk : 0 < k) (A B : List Twist) (α β : Bool) :
    mu (List.replicate k A).flatten B α β = mu A B α β := by
  simp only [mu, corr_rec, corr_scale k hk]

/-! ## §6 The bridge to the operator layer -/

open QLF.Tsirelson QLF.JointClosure QLF.PerspectiveLocality

/-- **The atom of the bridge**: the signed joint-closure value is half the trace of the two-twist
    fold. -/
theorem pairSign_trace (t u : Twist) :
    (2 * pairSign t u : ℂ) = trace (t.toMatrix * u.toMatrix) := by
  cases t <;> cases u <;>
  simp [pairSign, Twist.conj, Twist.toMatrix, σx, σy, σz, trace, Fin.sum_univ_two] <;> ring_nf

/-- The setting matrix: the sum of the ways' Pauli matrices. -/
noncomputable def settingMatrix (r : List Twist) : M := (r.map Twist.toMatrix).sum

lemma settingMatrix_cons (t : Twist) (r : List Twist) :
    settingMatrix (t :: r) = t.toMatrix + settingMatrix r := by
  simp [settingMatrix]

/-- **The census is the trace pairing of the setting matrices.** -/
theorem census_trace (r s : List Twist) :
    (2 * census r s : ℂ) = trace (settingMatrix r * settingMatrix s) := by
  induction r with
  | nil => simp [census, settingMatrix]
  | cons t r ih =>
    have hinner : ∀ s : List Twist,
        (2 * (s.map (pairSign t)).sum : ℂ) = trace (t.toMatrix * settingMatrix s) := by
      intro s
      induction s with
      | nil => simp [settingMatrix]
      | cons u s ihs =>
        rw [List.map_cons, List.sum_cons, settingMatrix_cons, Matrix.mul_add, trace_add,
          ← ihs, ← pairSign_trace]
        push_cast; ring
    simp only [census, List.map_cons, List.sum_cons] at ih ⊢
    rw [settingMatrix_cons, Matrix.add_mul, trace_add, ← ih, ← hinner]
    push_cast; ring

/-- A setting is **spatial** if it uses no gauge way. -/
def Spatial (r : List Twist) : Prop := ∀ t ∈ r, t ≠ .plus ∧ t ≠ .minus

lemma trace_toMatrix_spatial (t : Twist) (h : t ≠ .plus ∧ t ≠ .minus) :
    trace t.toMatrix = 0 := by
  cases t <;> simp_all [Twist.toMatrix, σx, σy, σz, trace, Fin.sum_univ_two]

theorem trace_settingMatrix (r : List Twist) (h : Spatial r) : trace (settingMatrix r) = 0 := by
  induction r with
  | nil => simp [settingMatrix]
  | cons t r ih =>
    rw [settingMatrix_cons, trace_add,
      trace_toMatrix_spatial t (h t (List.mem_cons_self ..)),
      ih (fun u hu => h u (List.mem_cons_of_mem _ hu)), add_zero]

/-- The normalized setting matrix. -/
noncomputable def normSetting (r : List Twist) : M :=
  ((Real.sqrt (selfCensus r) : ℝ) : ℂ)⁻¹ • settingMatrix r

lemma census_conj_right (r s : List Twist) : census r (conjRec s) = - census r s := by
  rw [census_eq_dot, census_eq_dot, act_conj, dot_neg_right]

/-- **The correlation bridge.** For spatial settings, the census correlation is the singlet's
    normalized operator correlation of the normalized setting matrices. -/
theorem corr_bridge (A B : List Twist) (hA : Spatial A) (hB : Spatial B) :
    corr A B = singletCorr (normSetting A) (normSetting B) := by
  unfold singletCorr expect normSetting
  rw [singlet_corr, trace_smul, trace_smul, trace_settingMatrix A hA, trace_settingMatrix B hB,
    Matrix.smul_mul, Matrix.mul_smul, trace_smul, trace_smul, ← census_trace]
  unfold corr
  rw [census_conj_right]
  have hNA : (0 : ℝ) ≤ selfCensus A := by exact_mod_cast selfCensus_nonneg A
  rw [Real.sqrt_mul hNA]
  set a := Real.sqrt (selfCensus A)
  set b := Real.sqrt (selfCensus B)
  set x : ℝ := (census A B : ℝ)
  have key : ((a : ℂ)⁻¹ • (0 : ℂ)) * ((b : ℂ)⁻¹ • (0 : ℂ)) -
      (a : ℂ)⁻¹ • (b : ℂ)⁻¹ • (2 * (census A B : ℂ)) = ((-(a⁻¹ * b⁻¹ * (2 * x)) : ℝ) : ℂ) := by
    simp only [smul_eq_mul, x]; push_cast; ring
  rw [key, Complex.ofReal_re]
  field_simp
  push_cast
  ring

lemma trace_normSetting (A : List Twist) (hA : Spatial A) : trace (normSetting A) = 0 := by
  rw [normSetting, trace_smul, trace_settingMatrix A hA, smul_zero]

lemma trace_normSetting_mul (A B : List Twist) :
    trace (normSetting A * normSetting B) = ((-2 * corr A B : ℝ) : ℂ) := by
  unfold normSetting
  rw [Matrix.smul_mul, Matrix.mul_smul, trace_smul, trace_smul, ← census_trace]
  unfold corr
  rw [census_conj_right]
  have hNA : (0 : ℝ) ≤ selfCensus A := by exact_mod_cast selfCensus_nonneg A
  rw [Real.sqrt_mul hNA]
  simp only [smul_eq_mul]
  push_cast
  ring

/-- **The probability bridge.** For dichotomic observables equal to the normalized setting
    matrices, the operator layer's `probT` on the singlet (with no further history) is `2 · mu`.
    The factor `2` is the singlet's squared norm (`singlet_norm`). -/
theorem probT_bridge (A B : List Twist) (hA : Spatial A) (hB : Spatial B) (DA DB : Dichotomic)
    (hXA : DA.X = normSetting A) (hXB : DB.X = normSetting B) (α β : Bool) :
    probT [] s DA DB α β = ((2 * mu A B α β : ℝ) : ℂ) := by
  have h1 : jointFold [] = 1 := by simp [jointFold]
  unfold probT expect event
  rw [h1, Matrix.one_mulVec, singlet_corr]
  unfold P proj
  rw [hXA, hXB]
  simp only [smul_mul_assoc, mul_smul_comm, add_mul, mul_add, one_mul, mul_one, trace_smul,
    trace_add, trace_one, trace_normSetting A hA, trace_normSetting B hB,
    trace_normSetting_mul, smul_add, smul_zero, smul_eq_mul]
  simp only [mu, corr_rec]
  cases α <;> cases β <;> simp [sgn, sgnR] <;> ring

/-! ### The bridge is not vacuous: every non-balanced spatial setting is a dichotomic observable -/

lemma act_gauge_spatial (A : List Twist) (hA : Spatial A) : (act A).2.2.2 = 0 := by
  induction A with
  | nil => rfl
  | cons t r ih =>
    have ht := hA t (List.mem_cons_self ..)
    have hr := ih (fun u hu => hA u (List.mem_cons_of_mem _ hu))
    simp only [act, List.map_cons, List.sum_cons, Prod.snd_add] at hr ⊢
    rw [hr]
    cases t <;> simp_all [act1]

/-- The setting matrix in Pauli coordinates: `x σx + y σy + z σz` with `(x, y, z)` the action. -/
theorem settingMatrix_explicit (A : List Twist) (hA : Spatial A) :
    settingMatrix A = !![((act A).2.2.1 : ℂ), (act A).1 - Complex.I * (act A).2.1;
      (act A).1 + Complex.I * (act A).2.1, -((act A).2.2.1 : ℂ)] := by
  induction A with
  | nil =>
    ext i j; fin_cases i <;> fin_cases j <;> simp [settingMatrix, act]
  | cons t r ih =>
    have ht := hA t (List.mem_cons_self ..)
    rw [settingMatrix_cons, ih (fun u hu => hA u (List.mem_cons_of_mem _ hu))]
    have hact : act (t :: r) = act1 t + act r := by simp [act]
    rw [hact]
    cases t <;> simp at ht <;>
    · ext i j
      fin_cases i <;> fin_cases j <;>
      simp [Twist.toMatrix, σx, σy, σz, act1] <;> ring

theorem settingMatrix_sq (A : List Twist) (hA : Spatial A) :
    settingMatrix A * settingMatrix A = (selfCensus A : ℂ) • (1 : M) := by
  rw [settingMatrix_explicit A hA, selfCensus, census_eq_dot]
  have hg := act_gauge_spatial A hA
  generalize act A = v at hg ⊢
  obtain ⟨x, y, z, g⟩ := v
  simp only at hg
  subst hg
  ext i j
  fin_cases i <;> fin_cases j <;>
  simp [Matrix.mul_apply, Fin.sum_univ_two, dot] <;> ring_nf <;> simp [Complex.I_sq]

theorem settingMatrix_herm (A : List Twist) (hA : Spatial A) :
    (settingMatrix A)ᴴ = settingMatrix A := by
  rw [settingMatrix_explicit A hA]
  ext i j
  fin_cases i <;> fin_cases j <;>
  simp [Matrix.conjTranspose_apply] <;> ring

/-- **Every spatial setting that is not already count-balanced is a dichotomic observable.** -/
noncomputable def settingDichotomic (A : List Twist) (hA : Spatial A) (hN : selfCensus A ≠ 0) :
    Dichotomic where
  X := normSetting A
  herm := by
    rw [normSetting, conjTranspose_smul, settingMatrix_herm A hA]
    congr 1
    simp [Complex.conj_ofReal]
  sq := by
    rw [normSetting, smul_mul_smul_comm, settingMatrix_sq A hA, smul_smul]
    have hpos : (0 : ℝ) < selfCensus A := by
      exact_mod_cast lt_of_le_of_ne (selfCensus_nonneg A) (Ne.symm hN)
    have hs : (Real.sqrt (selfCensus A) : ℂ) * (Real.sqrt (selfCensus A) : ℂ) =
        (selfCensus A : ℂ) := by
      rw [← Complex.ofReal_mul, Real.mul_self_sqrt hpos.le]; push_cast; rfl
    have hne : (Real.sqrt (selfCensus A) : ℂ) ≠ 0 := by
      exact_mod_cast (Real.sqrt_pos.mpr hpos).ne'
    rw [show (Real.sqrt (selfCensus A) : ℂ)⁻¹ * (Real.sqrt (selfCensus A) : ℂ)⁻¹ *
        (selfCensus A : ℂ) = 1 by rw [← hs]; field_simp, one_smul]

/-- **R4, the bridge, unconditional form.** For spatial settings that are not count-balanced, the
    operator layer's singlet probability is twice the census measure. -/
theorem probT_eq_mu (A B : List Twist) (hA : Spatial A) (hB : Spatial B)
    (hNA : selfCensus A ≠ 0) (hNB : selfCensus B ≠ 0) (α β : Bool) :
    probT [] s (settingDichotomic A hA hNA) (settingDichotomic B hB hNB) α β =
      ((2 * mu A B α β : ℝ) : ℂ) :=
  probT_bridge A B hA hB _ _ rfl rfl α β

end QLF.SubstrateMeasure
