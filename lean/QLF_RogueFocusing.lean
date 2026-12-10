import QLF_ColourBlindCoupling
import QLF_ChannelZeros

/-!
# QLF_RogueFocusing — CH6 as a rogue wave: when the ways of a coupling arrive in phase

A rogue wave is many small components arriving in phase at one place, so that the crest grows like
the number of components rather than its square root. In the chemical coupling of
[`QLF_ChemicalRepresentation`](QLF_ChemicalRepresentation.lean) the components are the
`C(n+m, n)` interleavings of a nuclear word `u` with a chemical word `v`, each with a sign, and
their sum is the weight `w(u, v)`. The tests were registered in
[`Chemical_Fusion.md`](../Chemical_Fusion.md) §16 before this module was written.

* **RW1 `perfect_focus_iff_gauge`.** `|w(u, v)| = C(n+m, n)` for every nuclear word `u` (every way
  arrives in phase) if and only if `v` is gauge-only. So perfect focusing, colour-blindness
  (`colour_blind_iff_gauge`) and gauge-only are one condition.
* **RW2 `closed_block_position_blind`, `closed_block_focuses`.** A count-balanced chemical word
  folds to a Pauli scalar, so inserted unbroken at any of the `n+1` positions of `u` it gives the
  same fold: a closed cycle that couples as a block focuses perfectly, whatever its letters.
* **RW3 `gauge_organization_blind`.** Gauge-only words of equal length have equal weights on every
  nuclear word: colour-blind chemistry sees how many gauge twists take part, not how they are
  organized.
* **RW4 `gauge_length_reweighting`.** For gauge-only `v`, `w(u′, v)·(n+1) = w(u, v)·(n+m+1)` when
  `|u′| = n+1` and `|u| = n`: a larger coherent environment multiplies the ways of a longer nuclear
  history faster than those of a shorter one.
* **`gauge_interleaved_eq`, `cross_length_channel_lifted`.** The colour-blind dressing of a channel
  is its sum with each history weighted by `C(|u|+m, |u|)`. So a cancellation between histories of
  one length survives (`colour_blind_preserves_zero`), and one between histories of different
  lengths can be lifted: `[]` and `[+, −]` cancel bare and give `5·I` dressed by `[+, −]`.

No axioms.
-/

set_option linter.unusedSectionVars false

namespace QLF.RogueFocusing

open QLF QLF.CrossCoupling QLF.ChemicalRepresentation QLF.ColourBlindCoupling

/-! ## RW1: perfect focusing iff gauge-only -/

theorem sg_pm (t : Twist) (v : List Twist) (k : ℕ) : sg t v k = 1 ∨ sg t v k = -1 := by
  induction v generalizing k with
  | nil => left; simp [sg]
  | cons b v ih =>
    cases k with
    | zero => left; simp
    | succ k =>
      rw [sg_succ]
      have he : eps t b = 1 ∨ eps t b = -1 := by unfold eps; split <;> simp
      rcases he with h | h <;> rcases ih k with h' | h' <;> simp [h, h']

theorem weight_single (t : Twist) (v : List Twist) :
    weight [t] v = ∑ k ∈ Finset.range (v.length + 1), sg t v k := by
  have := weight_closed t v 0
  simpa using this

private lemma signs_all_one (t : Twist) (v : List Twist)
    (h : |weight [t] v| = (v.length + 1 : ℤ)) : ∀ k ≤ v.length, sg t v k = 1 := by
  rw [weight_single] at h
  set m := v.length
  have hlow : (1 : ℤ) - m ≤ ∑ k ∈ Finset.range (m + 1), sg t v k := by
    rw [Finset.sum_range_succ', sg_zero]
    have : ∑ k ∈ Finset.range m, (-1 : ℤ) ≤ ∑ k ∈ Finset.range m, sg t v (k + 1) :=
      Finset.sum_le_sum (fun k _ => by rcases sg_pm t v (k + 1) with h | h <;> rw [h] <;> norm_num)
    simp at this
    linarith
  have hS : ∑ k ∈ Finset.range (m + 1), sg t v k = m + 1 := by
    rcases abs_eq (by positivity : (0 : ℤ) ≤ m + 1) |>.mp h with h | h
    · exact h
    · linarith
  have hz : ∑ k ∈ Finset.range (m + 1), (1 - sg t v k) = 0 := by
    rw [Finset.sum_sub_distrib, hS]
    simp
  have hnn : ∀ k ∈ Finset.range (m + 1), 0 ≤ 1 - sg t v k := fun k _ => by
    rcases sg_pm t v k with h | h <;> rw [h] <;> norm_num
  intro k hk
  have := (Finset.sum_eq_zero_iff_of_nonneg hnn).mp hz k (by simp; omega)
  linarith

/-- **RW1: every way arrives in phase iff the chemical word is gauge-only.** -/
theorem perfect_focus_iff_gauge (v : List Twist) :
    (∀ u : List Twist, |weight u v| = (Nat.choose (u.length + v.length) u.length : ℤ)) ↔
      ∀ t ∈ v, axisOf t = 3 := by
  constructor
  · intro h
    have key : ∀ t, ∀ k ≤ v.length, sg t v k = 1 := by
      intro t
      apply signs_all_one
      have := h [t]
      simp only [List.length_singleton] at this
      rw [this, add_comm 1 v.length, Nat.choose_one_right]
      push_cast
      ring
    apply gauge_of_signs
    intro k hk
    exact ⟨by rw [key Twist.up k hk, key Twist.right k hk],
      by rw [key Twist.slash k hk, key Twist.up k hk]⟩
  · intro hv u
    rw [gauge_weight_eq_choose u v hv]
    simp

/-! ## RW2: a closed block focuses -/

private lemma scalar_comm (p : PauliScalar) (A : M) :
    A * pauliScalarToMatrix p = pauliScalarToMatrix p * A := by
  cases p <;> simp [pauliScalarToMatrix]

/-- **A closed block folds to its scalar times the rest, wherever it is inserted.** -/
theorem closed_block_fold (c : List Twist) (hc : countBalanced c) :
    ∃ p : PauliScalar, ∀ u₁ u₂ : List Twist,
      fold (u₁ ++ c ++ u₂) = pauliScalarToMatrix p * fold (u₁ ++ u₂) := by
  obtain ⟨p, hp⟩ := count_balanced_pauli_closed hc
  refine ⟨p, fun u₁ u₂ => ?_⟩
  have hp' : fold c = pauliScalarToMatrix p := hp
  rw [fold_append, fold_append, fold_append, hp', scalar_comm, Matrix.mul_assoc]

/-- **RW2: a closed block is position-blind.** -/
theorem closed_block_position_blind (c : List Twist) (hc : countBalanced c)
    (u₁ u₂ u₁' u₂' : List Twist) (h : u₁ ++ u₂ = u₁' ++ u₂') :
    fold (u₁ ++ c ++ u₂) = fold (u₁' ++ c ++ u₂') := by
  obtain ⟨p, hp⟩ := closed_block_fold c hc
  rw [hp, hp, h]

/-- **RW2: all `n+1` insertions of a closed block arrive in phase.** -/
theorem closed_block_focuses (c u : List Twist) (hc : countBalanced c) :
    ((List.range (u.length + 1)).map (fun i => fold (u.take i ++ c ++ u.drop i))).sum =
      ((u.length + 1 : ℕ) : ℂ) • (fold c * fold u) := by
  obtain ⟨p, hp⟩ := closed_block_fold c hc
  have hc' : fold c * fold u = pauliScalarToMatrix p * fold u := by
    have := hp [] u
    simpa [fold_append] using this
  have : (fun i => fold (u.take i ++ c ++ u.drop i)) = fun _ => pauliScalarToMatrix p * fold u := by
    funext i
    rw [hp, List.take_append_drop]
  rw [this, List.map_const', List.sum_replicate, List.length_range, hc', Nat.cast_smul_eq_nsmul]

/-! ## RW3 and RW4: what a coherent environment sees -/

/-- **RW3: colour-blind chemistry does not see its own organization.** -/
theorem gauge_organization_blind (u v v' : List Twist) (hv : ∀ t ∈ v, axisOf t = 3)
    (hv' : ∀ t ∈ v', axisOf t = 3) (hlen : v.length = v'.length) :
    weight u v = weight u v' := by
  rw [gauge_weight_eq_choose u v hv, gauge_weight_eq_choose u v' hv', hlen]

/-- **RW4: a coherent environment reweights nuclear histories by length.** -/
theorem gauge_length_reweighting (u u' v : List Twist) (n : ℕ) (hv : ∀ t ∈ v, axisOf t = 3)
    (hu : u.length = n) (hu' : u'.length = n + 1) :
    weight u' v * (n + 1) = weight u v * (n + v.length + 1) := by
  rw [gauge_weight_eq_choose u' v hv, gauge_weight_eq_choose u v hv, hu, hu']
  have key := Nat.add_one_mul_choose_eq (n + v.length) n
  rw [show n + 1 + v.length = n + v.length + 1 by omega]
  have key' : ((n + v.length + 1).choose (n + 1) : ℤ) * (n + 1) =
      ((n + v.length).choose n : ℤ) * (n + v.length + 1) := by
    have := congrArg (fun x : ℕ => (x : ℤ)) key
    push_cast at this
    linarith
  exact key'

/-! ## Channels of mixed length -/

/-- **A colour-blind dressing weights each history by its own count.** For gauge-only `v`, the
    interleaved dressing of a channel is its length-weighted sum times `fold v`. -/
theorem gauge_interleaved_eq (U : List (List Twist)) (v : List Twist)
    (hv : ∀ t ∈ v, axisOf t = 3) :
    interleaved U v =
      (U.map (fun u => (Nat.choose (u.length + v.length) u.length : ℂ) • fold u)).sum * fold v := by
  unfold interleaved
  induction U with
  | nil => simp
  | cons u U ih =>
    rw [List.map_cons, List.sum_cons, ih, List.map_cons, List.sum_cons, add_mul,
      interleaved_single_eq_weight, gauge_weight_eq_choose u v hv, Matrix.smul_mul]
    push_cast
    rfl

/-- **Colour-blind chemistry can lift a zero across lengths** (the boundary of
    `colour_blind_preserves_zero`, found in review). The empty history and `[+, −]` fold to `I` and
    `−I` and cancel; interleaved with the gauge-only word `[+, −]` they carry `C(2,0) = 1` and
    `C(4,2) = 6` ways, and the dressed sum is `5·I`. -/
theorem cross_length_channel_lifted :
    ([[], [Twist.plus, Twist.minus]].map fold).sum = 0 ∧
      interleaved [[], [Twist.plus, Twist.minus]] [Twist.plus, Twist.minus] = (5 : ℂ) • 1 := by
  have hv : ∀ t ∈ [Twist.plus, Twist.minus], axisOf t = 3 := by decide
  have hf : fold [Twist.plus, Twist.minus] = -1 := by
    simp [fold_cons, fold_nil, Twist.toMatrix]
  have h42 : Nat.choose 4 2 = 6 := by decide
  refine ⟨?_, ?_⟩
  · simp [fold_nil, hf]
  · rw [gauge_interleaved_eq _ _ hv]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, List.length_nil,
      List.length_cons, fold_nil, hf, h42]
    norm_num
    module

/-! ## CH5: what the derived coupling conserves

The CH4 coupling interleaves a chemical word `v` into each nuclear history `u`. CH5 asks what that
conserves. Three results:

* `shuffle_conserves_action` — every interleaving carries exactly `act u + act v`: the action
  ledger is conserved history by history.
* `colour_equivariant_iff_gauge`, `colour_equivariant_shuffles` — the chemical words fixed by the
  colour relabeling `cycTwist` are exactly the gauge-only words, and dressing by such a word
  commutes with relabeling the nuclear histories.
* `gauge_dressing_keeps_protected_zero` — a gauge-only word keeps every zero protected by a
  length-preserving involution of the channel. With `cross_length_channel_lifted` (whose protecting
  swap changes length) this is CH2 made concrete: colour-equivariant chemistry lifts a protected zero
  only when the protecting symmetry changes length. On fixed-length channels (every order channel)
  it lifts nothing, which is the kill condition of `Free_Action_Research_Plan.md` T4 met for that
  class. -/

theorem mem_shuffles_perm (u v : List Twist) : ∀ h ∈ shuffles u v, h.Perm (u ++ v) := by
  induction u generalizing v with
  | nil => intro h hh; simp [shuffles] at hh; subst hh; simp
  | cons a u ihu =>
    induction v with
    | nil => intro h hh; rw [shuffles_nil_right] at hh; simp at hh; subst hh; simp
    | cons b v ihv =>
      intro h hh
      simp only [shuffles, List.mem_append, List.mem_map] at hh
      rcases hh with ⟨h', hm, rfl⟩ | ⟨h', hm, rfl⟩
      · exact (ihu (b :: v) h' hm).cons a
      · exact ((ihv h' hm).cons b).trans List.perm_middle.symm

/-- **CH5, the ledger.** Every interleaving of `u` with `v` carries `act u + act v`. -/
theorem shuffle_conserves_action (u v h : List Twist) (hh : h ∈ shuffles u v) :
    act h = act u + act v := by
  rw [act_perm (mem_shuffles_perm u v h hh), act_append]

theorem cyc_fixed_iff_gauge (t : Twist) : QLF.BaryonWinding.cycTwist t = t ↔ axisOf t = 3 := by
  cases t <;> decide

/-- **CH5, colour.** The chemical words the colour relabeling fixes are exactly the gauge-only ones. -/
theorem colour_equivariant_iff_gauge (v : List Twist) :
    v.map QLF.BaryonWinding.cycTwist = v ↔ ∀ t ∈ v, axisOf t = 3 := by
  induction v with
  | nil => simp
  | cons t v ih =>
    rw [List.map_cons, List.cons.injEq, ih, cyc_fixed_iff_gauge, List.forall_mem_cons]

theorem shuffles_map (f : Twist → Twist) (u v : List Twist) :
    shuffles (u.map f) (v.map f) = (shuffles u v).map (List.map f) := by
  induction u generalizing v with
  | nil => simp [shuffles]
  | cons a u ihu =>
    induction v with
    | nil => simp [shuffles_nil_right]
    | cons b v ihv =>
      have h1 := ihu (b :: v)
      simp only [List.map_cons] at h1 ihv
      simp only [List.map_cons, shuffles, List.map_append, List.map_map, h1, ihv]
      rfl

/-- **CH5, colour.** Dressing by a colour-fixed word commutes with relabeling the nuclear history. -/
theorem colour_equivariant_shuffles (u v : List Twist)
    (hv : v.map QLF.BaryonWinding.cycTwist = v) :
    shuffles (u.map QLF.BaryonWinding.cycTwist) v =
      (shuffles u v).map (List.map QLF.BaryonWinding.cycTwist) := by
  conv_lhs => rw [← hv]
  exact shuffles_map _ u v

/-- **CH5, protected zeros.** If an involution `σ` of a channel preserves length and flips each
    history's fold, every gauge-only chemical word leaves the channel's dressed amplitude zero. -/
theorem gauge_dressing_keeps_protected_zero (U : Finset (List Twist)) (v : List Twist)
    (hv : ∀ t ∈ v, axisOf t = 3) (σ : List Twist → List Twist)
    (hmem : ∀ u ∈ U, σ u ∈ U) (hinv : ∀ u ∈ U, σ (σ u) = u)
    (hlen : ∀ u ∈ U, (σ u).length = u.length) (hodd : ∀ u ∈ U, fold (σ u) = -fold u) :
    ∑ u ∈ U, ((shuffles u v).map fold).sum = 0 := by
  have step : ∀ u, ((shuffles u v).map fold).sum =
      (Nat.choose (u.length + v.length) u.length : ℂ) • (fold u * fold v) := by
    intro u
    rw [interleaved_single_eq_weight, gauge_weight_eq_choose u v hv]
    norm_cast
  simp only [step]
  refine Finset.sum_involution (fun u _ => σ u) ?_ ?_ (fun u hu => hmem u hu)
    (fun u hu => hinv u hu)
  · intro u hu
    rw [hlen u hu, hodd u hu, neg_mul, smul_neg, add_neg_cancel]
  · intro u hu hne heq
    apply hne
    have h2 := hodd u hu
    rw [heq] at h2
    have h0 : fold u = 0 := by
      have h3 : (2 : ℂ) • fold u = 0 := by
        rw [two_smul]
        nth_rewrite 1 [h2]
        exact neg_add_cancel _
      exact (smul_eq_zero.mp h3).resolve_left two_ne_zero
    rw [h0, zero_mul, smul_zero]

/-! ## Merging closures: the sum-frequency analogue (issue #396)

Two coupling classes are kept apart. A **non-injecting dressing** (a grating, a lattice phase) adds
no signed action and is bounded by `QLF_QuantumGrating` (PR #395). An **action-exchanging
mediator** is a strand `m` that joins the history and supplies signed action. Sum-frequency
generation is the photonic case: two photons merge into one, and the crystal supplies what the
output does not carry (quasi-phase matching).

A merger of inputs `u₁`, `u₂` into an output `u₃` with mediator `m` is the history
`u₁ ++ u₂ ++ m ++ conj (reverse u₃)`, the output read backward as its conjugate.

* `merger_closes_iff` — it closes iff the mediator supplies exactly `act u₃ − act u₁ − act u₂`.
* `photon_merger_phase_matched`, `photon_merger_needs_mediator` — two photon halves `^>` merge with
  no mediator into an output carrying their summed action; into a single `^>` they merge only with
  the gauge-free mediator `<v`.
* `dt_fusion_ledger_closes` — with nuclei as concatenated §30 words, `D + T → ⁴He + n` closes in the
  ledger with no mediator. The ledger is not the obstacle.
* `dt_entrance_mixed` — the obstacle in this model is the amplitude: the `D + T` boundary is mixed,
  so its channel vanishes at every length (`mixed_channel_zero`).
* `gauge_mediator_keeps_mixed` — a gauge-only mediator never unmixes a boundary, so it never lifts
  that zero (with CH5: neither does any colour-equivariant chemistry).
* `spatial_pair_unmixes_dt` — a mediator carrying one twist on each of two spatial axes (`^>`, a
  photon half) unmixes the `D + T` boundary. -/

theorem act_conj_reverse (u : List Twist) : act (u.reverse.map Twist.conj) = -act u := by
  induction u with
  | nil => simp [act_nil]
  | cons t u ih =>
    rw [List.reverse_cons, List.map_append, act_append, ih, act_cons]
    have : act [t.conj] = -axisVal t := by
      funext a
      cases t <;> fin_cases a <;> rfl
    rw [show List.map Twist.conj [t] = [t.conj] from rfl, this]
    abel

/-- The merger of `u₁` and `u₂` into `u₃`, with mediator `m`. -/
def mergerHistory (u₁ u₂ m u₃ : List Twist) : List Twist :=
  u₁ ++ u₂ ++ m ++ u₃.reverse.map Twist.conj

theorem merger_closes_iff (u₁ u₂ m u₃ : List Twist) :
    countBalanced (mergerHistory u₁ u₂ m u₃) ↔ act m = act u₃ - act u₁ - act u₂ := by
  rw [countBalanced_iff_act_zero, mergerHistory, act_append, act_append, act_append,
    act_conj_reverse]
  constructor
  · intro h; rw [← sub_eq_zero]; rw [← h]; abel
  · intro h; rw [h]; abel

/-- The photon half `^>` ([`Annihilation.md`](../Annihilation.md) §4.1). -/
def photonHalf : List Twist := [Twist.up, Twist.right]

theorem photon_merger_phase_matched :
    countBalanced (mergerHistory photonHalf photonHalf [] (photonHalf ++ photonHalf)) := by
  unfold countBalanced mergerHistory photonHalf; decide

theorem photon_merger_needs_mediator :
    ¬ countBalanced (mergerHistory photonHalf photonHalf [] photonHalf) ∧
      countBalanced (mergerHistory photonHalf photonHalf [Twist.left, Twist.down] photonHalf) := by
  unfold countBalanced mergerHistory photonHalf; decide

def deuteronW : List Twist := protonW ++ neutronW
def tritonW : List Twist := protonW ++ neutronW ++ neutronW
def heliumW : List Twist := protonW ++ protonW ++ neutronW ++ neutronW

theorem dt_fusion_ledger_closes :
    countBalanced (mergerHistory deuteronW tritonW [] (heliumW ++ neutronW)) := by
  unfold countBalanced mergerHistory deuteronW tritonW heliumW protonW neutronW; decide

theorem dt_entrance_disp :
    QLF.ClosureChannels.disp (deuteronW ++ tritonW) = (5, -5, 5, 8) := by
  unfold deuteronW tritonW protonW neutronW; decide

theorem dt_entrance_mixed : QLF.ClosureChannels.Mixed (QLF.ClosureChannels.disp (deuteronW ++ tritonW)) := by
  rw [dt_entrance_disp, QLF.ClosureChannels.Mixed, Int.odd_iff]; norm_num

/-- **The `D + T` entrance channel vanishes at every length** in this representation. -/
theorem dt_entrance_channel_zero (L : ℕ) :
    QLF.ClosureChannels.chanAmp (QLF.ClosureChannels.disp (deuteronW ++ tritonW)) L = 0 :=
  QLF.ClosureChannels.mixed_channel_zero dt_entrance_mixed L

theorem count_spatial_of_gauge : ∀ (m : List Twist), (∀ s ∈ m, axisOf s = 3) →
    ∀ t, axisOf t ≠ 3 → m.count t = 0
  | [], _, _, _ => rfl
  | s :: m, hm, t, ht => by
      have hs := hm s (by simp)
      have hb : (s == t) = false := by revert hs ht; cases s <;> cases t <;> decide
      rw [List.count_cons, count_spatial_of_gauge m (fun x hx => hm x (by simp [hx])) t ht, hb]
      simp

theorem gauge_disp_spatial_zero (m : List Twist) (hm : ∀ t ∈ m, axisOf t = 3) :
    (QLF.ClosureChannels.disp m).1 = 0 ∧ (QLF.ClosureChannels.disp m).2.1 = 0 ∧
      (QLF.ClosureChannels.disp m).2.2.1 = 0 := by
  have h : ∀ t, axisOf t ≠ 3 → m.count t = 0 := count_spatial_of_gauge m hm
  simp only [QLF.ClosureChannels.disp, h Twist.up (by decide), h Twist.down (by decide),
    h Twist.left (by decide), h Twist.right (by decide), h Twist.slash (by decide),
    h Twist.backslash (by decide)]
  simp

/-- **A gauge-only mediator never unmixes a boundary.** -/
theorem gauge_mediator_keeps_mixed (v : ℤ × ℤ × ℤ × ℤ) (m : List Twist)
    (hm : ∀ t ∈ m, axisOf t = 3) :
    QLF.ClosureChannels.Mixed (v + QLF.ClosureChannels.disp m) ↔ QLF.ClosureChannels.Mixed v := by
  obtain ⟨h1, h2, h3⟩ := gauge_disp_spatial_zero m hm
  simp only [QLF.ClosureChannels.Mixed, Prod.fst_add, Prod.snd_add, h1, h2, h3, add_zero]

/-- **A photon half unmixes the `D + T` boundary.** -/
theorem spatial_pair_unmixes_dt :
    ¬ QLF.ClosureChannels.Mixed (QLF.ClosureChannels.disp (deuteronW ++ tritonW ++ photonHalf)) := by
  have : QLF.ClosureChannels.disp (deuteronW ++ tritonW ++ photonHalf) = (6, -6, 5, 8) := by
    unfold deuteronW tritonW protonW neutronW photonHalf; decide
  rw [this, QLF.ClosureChannels.Mixed, Int.odd_iff]; norm_num

/-- **A completer with no quark number unmixes the `D + T` entrance** (the registered census of
    [`data/merger_census_registration.md`](../data/merger_census_registration.md), Q2). The word
    `v>` has `N = 0`, so it cannot close a nucleon residue (`no_lepton_closes_proton`), yet as a
    catalytic strand it unmixes the entrance boundary. That the unmixed channel is nonzero is an
    exact computation (`merger_census.py`), not a Lean theorem. -/
theorem n0_completer_unmixes_dt :
    QLF.QuarkSignature.nW [Twist.down, Twist.right] = 0 ∧
      ¬ QLF.ClosureChannels.Mixed
        (QLF.ClosureChannels.disp (deuteronW ++ tritonW ++ [Twist.down, Twist.right])) := by
  have : QLF.ClosureChannels.disp (deuteronW ++ tritonW ++ [Twist.down, Twist.right]) =
      (4, -6, 5, 8) := by
    unfold deuteronW tritonW protonW neutronW; decide
  refine ⟨by decide, ?_⟩
  rw [this, QLF.ClosureChannels.Mixed, Int.odd_iff]; norm_num

/-! ### A nucleon's joint closure carries a non-product phase (registered census, §23)

The proton word `protonW = > ^ / +` closes with the mediator `- \\ v <`. Concatenated, the fold is
`I`; interleaved as `> ^ - \\ v / + <` (each word's order kept), it is `−I`. So the interleaving
phase of a nucleon closure is not fixed by the separated folds: the controlled-Z sign of
`joint_closure_is_cz`, here on a nucleon word. A census fact on classical histories; a gate on
superposed presence states is not shown. -/

/-- The closing mediator of the witness. -/
def protonCloser : List Twist := [Twist.minus, Twist.backslash, Twist.down, Twist.left]

/-- The interleaving of the witness. -/
def protonJoint : List Twist :=
  [Twist.right, Twist.up, Twist.minus, Twist.backslash, Twist.down, Twist.slash, Twist.plus,
    Twist.left]

theorem protonJoint_mem_shuffles : protonJoint ∈ shuffles protonW protonCloser := by
  unfold protonJoint protonW protonCloser; simp [shuffles]

theorem proton_closer_closes : countBalanced (protonW ++ protonCloser) := by
  unfold protonW protonCloser; refine ⟨?_, ?_, ?_, ?_⟩ <;> rfl

theorem proton_closer_quark_number : QLF.QuarkSignature.nW protonCloser = -3 := by decide

theorem proton_product_fold : twistMatrixFold (protonW ++ protonCloser) = 1 := by
  simp [protonW, protonCloser, twistMatrixFold, Twist.toMatrix]
  ext i j; fin_cases i <;> fin_cases j <;> simp [σx, σy, σz, Matrix.mul_apply, Fin.sum_univ_two]

theorem proton_joint_fold : twistMatrixFold protonJoint = -1 := by
  simp [protonJoint, twistMatrixFold, Twist.toMatrix]
  ext i j; fin_cases i <;> fin_cases j <;> simp [σx, σy, σz, Matrix.mul_apply, Fin.sum_univ_two]

/-- **Non-product joint closure of a nucleon**: an interleaving of the proton word with a closing
    mediator folds to minus the separated fold. -/
theorem proton_joint_non_product :
    twistMatrixFold protonJoint = -twistMatrixFold (protonW ++ protonCloser) := by
  rw [proton_joint_fold, proton_product_fold]

/-! ### D4: a vacuum cascade stays non-injecting (registered: `data/doubling_registration.md`)

A closed strand, whatever its depth and so whatever its frequency, merged with a word in any
interleaving, leaves the word's displacement unchanged. So a doubling cascade of vacuum closures
closes no nucleon and keeps the `D + T` entrance mixed, at every rung. -/

theorem closed_strand_keeps_disp {w c h : List Twist} (hc : countBalanced c)
    (hh : h ∈ shuffles w c) : QLF.ClosureChannels.disp h = QLF.ClosureChannels.disp w := by
  have hp := mem_shuffles_perm w c h hh
  have e : QLF.ClosureChannels.disp h = QLF.ClosureChannels.disp (w ++ c) := by
    simp only [QLF.ClosureChannels.disp, hp.count_eq]
  rw [e, QLF.ClosureChannels.disp_append, (QLF.ClosureChannels.balanced_iff_disp c).mp hc, add_zero]

/-- A merger with a closed strand closes exactly when the word already did. -/
theorem closed_strand_closes_iff {w c h : List Twist} (hc : countBalanced c)
    (hh : h ∈ shuffles w c) : countBalanced h ↔ countBalanced w := by
  rw [QLF.ClosureChannels.balanced_iff_disp, QLF.ClosureChannels.balanced_iff_disp,
    closed_strand_keeps_disp hc hh]

/-- **D4, nucleons.** No closed strand closes a nucleon word. -/
theorem vacuum_cascade_closes_no_nucleon {c h : List Twist} (hc : countBalanced c) :
    (h ∈ shuffles protonW c → ¬ countBalanced h) ∧ (h ∈ shuffles neutronW c → ¬ countBalanced h) := by
  refine ⟨fun hh => ?_, fun hh => ?_⟩
  · rw [closed_strand_closes_iff hc hh, QLF.ClosureChannels.balanced_iff_disp]
    unfold protonW; decide
  · rw [closed_strand_closes_iff hc hh, QLF.ClosureChannels.balanced_iff_disp]
    unfold neutronW; decide

/-- **D4, the `D + T` entrance.** Every merger of the entrance with a closed strand stays mixed, so
    its channel vanishes at every length. -/
theorem vacuum_cascade_keeps_dt_zero {c h : List Twist} (hc : countBalanced c)
    (hh : h ∈ shuffles (deuteronW ++ tritonW) c) (L : ℕ) :
    QLF.ClosureChannels.Mixed (QLF.ClosureChannels.disp h) ∧
      QLF.ClosureChannels.chanAmp (QLF.ClosureChannels.disp h) L = 0 := by
  rw [closed_strand_keeps_disp hc hh]
  exact ⟨dt_entrance_mixed, dt_entrance_channel_zero L⟩

end QLF.RogueFocusing
