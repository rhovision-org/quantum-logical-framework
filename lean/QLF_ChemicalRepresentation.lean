import QLF_CrossCoupling
import QLF_ElectronClosure
import QLF_QuarkSignature
import QLF_DiversityEmergence

/-!
# QLF_ChemicalRepresentation — nucleons and electrons as strands (gate CH3, partial)

[`QLF_CrossCoupling`](QLF_CrossCoupling.lean) derived the coupling between two strands of twist
words (CH4). CH3 asks for nuclear and chemical states represented independently, so that the
coupling can be evaluated on them. This module takes the representations the repository already
derived for other reasons and evaluates the coupling on them. No representation is chosen here.

* **Provenance.** The nucleon words are [`QLF_QuarkSignature`](QLF_QuarkSignature.lean)
  `nucleon_charges` (`Carbon_Superconductivity.md` §30, adopted 2026-10-03): the proton is
  `> ^ / +` and the neutron `> ^ + / +`. The charged electron is
  [`QLF_ElectronClosure`](QLF_ElectronClosure.lean) `electronCharged`, the closed cycle `^ < v >`
  plus one `+`; the positron is `positronCycle ++ [−]`; the neutrino is `^ v` (`lepton_charges`).

**Results.**

* **`electron_exchanges_only_gauge`.** The electron's signed action is one gauge unit: its spatial
  cycle is closed. So, by CH4, an electron can supply a nucleus only gauge action.
* **`pep_conserves_action`, `pp_conserves_action`, `capture_conserves_action`.** The pep reaction
  `p + e⁻ + p → d + ν`, the pp reaction `p + p → d + e⁺ + ν` and electron capture `p + e⁻ → n + ν`
  conserve signed action in these representations, so each is a joint closure in the CH4 sense
  once the products are reversed.
* **`twist_swap`, `signed_shuffle_fold`, `interleaved_single_eq_weight`.** Any two twists commute or
  anticommute. So every interleaving of `u` with `v` folds to `±(fold u · fold v)`, and the summed
  dressing is an **integer weight** times the sequential one: `Σ_h fold h = w(u, v) · fold u · fold v`.
  The weight is the signed count of interleavings, `+1` for an even number of anticommuting
  crossings and `−1` for odd.
* **`electron_weight_order_sensitive`.** The weight depends on the order of the nuclear word, not
  only on its letters: the electron weights `^ >` by `1` and `> ^` by `5`.
* **`neutron_ordering_decouples`.** For the neutron ordering `+ ^ + > /` the electron's weight is
  `0`: summed over its interleavings, the electron does not couple to that ordering at all.
* **`proton_core_order_channel_cancels`.** The six orderings of the proton's spatial core `> ^ /`
  fold to `±i·I` with signs that cancel, so the proton cannot be represented as the unordered sum of
  its orderings.

**What this leaves open, precisely.** The §30 signature fixes a nucleon's letters, not their order,
and the electron's coupling depends strongly on the order (the proton's orderings get weights from
`−6` to `30`). The unordered reading is excluded because it cancels. So CH3 needs a principle that
fixes the order of a nucleon word, or a reading of a nucleon as a weighted set of orderings, derived
rather than chosen. Until then no weight is a nucleon's weight. Part of the
[Quantum Logical Framework (QLF)](../README.md).
-/

set_option linter.unusedSectionVars false

namespace QLF.ChemicalRepresentation

open QLF Matrix QLF.CrossCoupling

/-! ## The representations (imported, not chosen) -/

/-- The proton `uud`: `QLF_QuarkSignature.nucleon_charges`. -/
def protonW : List Twist := [Twist.right, Twist.up, Twist.slash, Twist.plus]
/-- The neutron `udd`: `QLF_QuarkSignature.nucleon_charges`. -/
def neutronW : List Twist := [Twist.right, Twist.up, Twist.plus, Twist.slash, Twist.plus]
/-- The charged electron: `QLF.electronCharged`. -/
def electronW : List Twist := QLF.electronCharged
/-- The positron: `QLF.positronCharged`. -/
def positronW : List Twist := QLF.positronCharged
/-- The neutrino: `QLF_QuarkSignature.lepton_charges`. -/
def neutrinoW : List Twist := [Twist.up, Twist.down]

/-- The unit of gauge action. -/
def gaugeUnit : Fin 4 → ℤ := fun a => if a = 3 then 1 else 0

/-- **The electron exchanges only gauge action.** -/
theorem electron_exchanges_only_gauge : act electronW = gaugeUnit := by
  funext a; fin_cases a <;> rfl

theorem positron_exchanges_only_gauge : act positronW = -gaugeUnit := by
  funext a; fin_cases a <;> rfl

/-- **pep conserves signed action**: `p + e⁻ + p → (p n) + ν`. -/
theorem pep_conserves_action :
    act protonW + act electronW + act protonW = act protonW + act neutronW + act neutrinoW := by
  funext a; fin_cases a <;> rfl

/-- **pp conserves signed action**: `p + p → (p n) + e⁺ + ν`. -/
theorem pp_conserves_action :
    act protonW + act protonW = act protonW + act neutronW + act positronW + act neutrinoW := by
  funext a; fin_cases a <;> rfl

/-- **Electron capture conserves signed action**: `p + e⁻ → n + ν`. -/
theorem capture_conserves_action :
    act protonW + act electronW = act neutronW + act neutrinoW := by
  funext a; fin_cases a <;> rfl

/-! ## Interleaving signs -/

/-- `true` when two twists anticommute: both spatial, on different axes. -/
def anti (s t : Twist) : Bool := axisOf s != 3 && axisOf t != 3 && axisOf s != axisOf t

/-- The swap sign of two twists. -/
def eps (s t : Twist) : ℤ := if anti s t then -1 else 1

/-- **Any two twists commute or anticommute.** -/
theorem twist_swap (s t : Twist) :
    t.toMatrix * s.toMatrix = (eps s t : ℂ) • (s.toMatrix * t.toMatrix) := by
  cases s <;> cases t <;>
    simp [eps, anti, axisOf, Twist.toMatrix, σx, σy, σz]

/-- The sign of moving `b` in front of a word. -/
def crossW (b : Twist) : List Twist → ℤ
  | [] => 1
  | s :: w => eps s b * crossW b w

private lemma move_front (b : Twist) (w : List Twist) :
    b.toMatrix * fold w = (crossW b w : ℂ) • (fold w * b.toMatrix) := by
  induction w with
  | nil => simp [fold_nil, crossW]
  | cons s w ih =>
    rw [fold_cons, ← Matrix.mul_assoc, twist_swap s b, Matrix.smul_mul, Matrix.mul_assoc, ih,
      Matrix.mul_smul, smul_smul, crossW, Matrix.mul_assoc]
    push_cast
    ring_nf

/-- Interleavings with their signs. -/
def sshuf : List Twist → List Twist → List (List Twist × ℤ)
  | [], v => [(v, 1)]
  | u, [] => [(u, 1)]
  | a :: u, b :: v =>
      (sshuf u (b :: v)).map (fun p => (a :: p.1, p.2)) ++
        (sshuf (a :: u) v).map (fun p => (b :: p.1, crossW b (a :: u) * p.2))

theorem sshuf_nil_right (u : List Twist) : sshuf u [] = [(u, 1)] := by
  cases u <;> simp [sshuf]

theorem sshuf_fst (u v : List Twist) : (sshuf u v).map Prod.fst = shuffles u v := by
  induction u generalizing v with
  | nil => simp [sshuf, shuffles]
  | cons a u ihu =>
    induction v with
    | nil => simp [sshuf_nil_right, shuffles_nil_right]
    | cons b v ihv =>
      simp only [sshuf, shuffles, List.map_append, List.map_map]
      rw [← ihu (b :: v), ← ihv]
      simp [Function.comp_def]

/-- **Every interleaving folds to a sign times the sequential fold.** -/
theorem signed_shuffle_fold (u v : List Twist) :
    ∀ p ∈ sshuf u v, fold p.1 = (p.2 : ℂ) • (fold u * fold v) := by
  induction u generalizing v with
  | nil => intro p hp; simp [sshuf] at hp; subst hp; simp [fold_nil]
  | cons a u ihu =>
    induction v with
    | nil => intro p hp; simp [sshuf_nil_right] at hp; subst hp; simp [fold_nil]
    | cons b v ihv =>
      intro p hp
      simp only [sshuf, List.mem_append, List.mem_map] at hp
      rcases hp with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
      · simp only
        rw [fold_cons a q.1, ihu (b :: v) q hq, fold_cons a u, Matrix.mul_smul, Matrix.mul_assoc]
      · simp only
        rw [fold_cons b q.1, ihv q hq, Matrix.mul_smul, ← Matrix.mul_assoc, move_front b (a :: u),
          Matrix.smul_mul, smul_smul, Matrix.mul_assoc, ← fold_cons b v]
        push_cast
        ring_nf

/-- The electron-style **interleaving weight**: the signed count of interleavings. -/
def weight (u v : List Twist) : ℤ := ((sshuf u v).map Prod.snd).sum

/-- **The summed dressing is an integer weight times the sequential one.** -/
theorem interleaved_single_eq_weight (u v : List Twist) :
    ((shuffles u v).map fold).sum = (weight u v : ℂ) • (fold u * fold v) := by
  rw [← sshuf_fst, List.map_map]
  have : ∀ L : List (List Twist × ℤ), (∀ p ∈ L, fold p.1 = (p.2 : ℂ) • (fold u * fold v)) →
      (L.map (fold ∘ Prod.fst)).sum = ((L.map Prod.snd).sum : ℂ) • (fold u * fold v) := by
    intro L hL
    induction L with
    | nil => simp
    | cons x L ih =>
      simp only [List.map_cons, List.sum_cons, Function.comp_apply, Int.cast_add, add_smul]
      rw [hL x (by simp), ih (fun p hp => hL p (by simp [hp]))]
  rw [this _ (signed_shuffle_fold u v), weight]

/-! ## Evaluated on the imported representations -/

/-- **The electron's weight depends on the order of the nuclear word.** -/
theorem electron_weight_order_sensitive :
    weight [Twist.up, Twist.right] electronW = 1 ∧ weight [Twist.right, Twist.up] electronW = 5 := by
  simp [weight, sshuf, crossW, eps, anti, axisOf, electronW, QLF.electronCharged, QLF.electronCycle]

set_option maxRecDepth 20000 in
/-- **An ordering of the neutron the electron does not couple to.** -/
theorem neutron_ordering_decouples :
    weight [Twist.plus, Twist.up, Twist.plus, Twist.right, Twist.slash] electronW = 0 := by
  simp [weight, sshuf, crossW, eps, anti, axisOf, electronW, QLF.electronCharged, QLF.electronCycle]

/-- The electron's weights on the proton word and on the reversed-core ordering `^ > + /` differ. -/
theorem proton_weights_differ :
    weight protonW electronW = 14 ∧
      weight [Twist.up, Twist.right, Twist.plus, Twist.slash] electronW = -6 := by
  simp [weight, sshuf, crossW, eps, anti, axisOf, electronW, protonW, QLF.electronCharged, QLF.electronCycle]

/-- **The proton's spatial core cancels as an order channel.** The six orderings of `> ^ /` fold
    to `±i·I` with signs that sum to zero. -/
theorem proton_core_order_channel_cancels :
    ([[Twist.right, Twist.up, Twist.slash], [Twist.right, Twist.slash, Twist.up],
      [Twist.up, Twist.right, Twist.slash], [Twist.up, Twist.slash, Twist.right],
      [Twist.slash, Twist.right, Twist.up], [Twist.slash, Twist.up, Twist.right]].map fold).sum
      = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [fold, twistMatrixFold, Twist.toMatrix, σx, σy, σz]

/-! ## Charge from signed action, and the antimuon -/

open QLF.QuarkSignature in
/-- **`3Q` is a linear function of the signed action vector.** In §30's charge
    `Q = (2/3)N − n_g`, `3Q = 2·(spatial action) − 3·(gauge action)`. -/
theorem charge3W_eq_act (ts : List Twist) :
    QLF.QuarkSignature.charge3W ts = 2 * (act ts 0 + act ts 1 + act ts 2) - 3 * act ts 3 := by
  induction ts with
  | nil => simp [QLF.QuarkSignature.charge3W, act_nil]
  | cons t rest ih =>
    simp only [QLF.QuarkSignature.charge3W, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, act_cons]
    cases t <;> simp [QLF.QuarkSignature.charge3, axisVal] <;> ring

/-- **Every closure is neutral** in §30's charge. -/
theorem closure_neutral {ts : List Twist} (h : countBalanced ts) :
    QLF.QuarkSignature.charge3W ts = 0 := by
  rw [charge3W_eq_act, (countBalanced_iff_act_zero ts).mp h]
  simp

private lemma charge3W_append (u v : List Twist) :
    QLF.QuarkSignature.charge3W (u ++ v) =
      QLF.QuarkSignature.charge3W u + QLF.QuarkSignature.charge3W v := by
  simp [QLF.QuarkSignature.charge3W]

private lemma charge3W_perm {u v : List Twist} (h : u.Perm v) :
    QLF.QuarkSignature.charge3W u = QLF.QuarkSignature.charge3W v := by
  unfold QLF.QuarkSignature.charge3W
  exact (h.map _).sum_eq

/-- **Positive participants never close among themselves.** If the nuclei and the catalyst both
    carry positive charge, no joint history of them (in any order) is a closure. This holds for
    any word with positive charge, so it does not depend on how a generation is represented. -/
theorem positive_never_close (nuclei catalyst h : List Twist)
    (hn : 0 < QLF.QuarkSignature.charge3W nuclei) (hc : 0 < QLF.QuarkSignature.charge3W catalyst)
    (hp : h.Perm (nuclei ++ catalyst)) : ¬ countBalanced h := by
  intro hb
  have := closure_neutral hb
  rw [charge3W_perm hp, charge3W_append] at this
  omega

/-- **An antimuon closure needs negative charge from somewhere else.** If a closure contains the
    nuclei, a positive catalyst and the rest, the rest carries the opposite of their total charge. -/
theorem positive_catalyst_needs_negative (nuclei catalyst rest h : List Twist)
    (hp : h.Perm (nuclei ++ catalyst ++ rest)) (hb : countBalanced h) :
    QLF.QuarkSignature.charge3W rest =
      -(QLF.QuarkSignature.charge3W nuclei + QLF.QuarkSignature.charge3W catalyst) := by
  have := closure_neutral hb
  rw [charge3W_perm hp, charge3W_append, charge3W_append] at this
  omega

/-- The antimuon carries the positron's charge (generation-blind): `3Q = +3`. -/
theorem positron_charge : QLF.QuarkSignature.charge3W positronW = 3 := by
  simp [positronW, QLF.positronCharged, QLF.positronCycle, QLF.QuarkSignature.charge3W,
    QLF.QuarkSignature.charge3]

/-- **No D–D–μ⁺ closure.** Two deuterons (`p n p n`) and a positive catalyst admit no joint
    closure. -/
theorem no_dd_antimuon_closure (catalyst h : List Twist)
    (hc : 0 < QLF.QuarkSignature.charge3W catalyst)
    (hp : h.Perm ((protonW ++ neutronW ++ protonW ++ neutronW) ++ catalyst)) :
    ¬ countBalanced h :=
  positive_never_close _ catalyst h (by decide) hc hp

/-- **The hydrogen words do not close.** The §30 proton and the charged electron, in any order,
    are not a closure: their signed actions do not cancel. So the catalysis molecule itself is not
    yet representable with these words. -/
theorem hydrogen_words_not_closed (h : List Twist) (hp : h.Perm (protonW ++ electronW)) :
    ¬ countBalanced h := by
  rw [joint_closure_iff_exchange protonW electronW h hp]
  intro e
  have := congrFun e 0
  revert this
  decide

/-! ## The ordering candidates -/

/-- **O3 is order-blind.** Completion counts are the same for every ordering of a word. -/
theorem completions_order_blind (S : Finset (List Twist)) {u u' : List Twist} (h : u.Perm u') :
    completions S u = completions S u' :=
  coupling_count_depends_only_on_charge S u u' (act_perm h)

/-- **O2 is not colour-blind.** The electron's weights on the proton word's colour-cycle orbit
    `> ^ / +`, `^ / > +`, `/ > ^ +` are `14, 16, 16`. -/
theorem colour_cycle_weights_differ :
    weight protonW electronW = 14 ∧
      weight [Twist.up, Twist.slash, Twist.right, Twist.plus] electronW = 16 ∧
      weight [Twist.slash, Twist.right, Twist.up, Twist.plus] electronW = 16 := by
  simp [weight, sshuf, crossW, eps, anti, axisOf, electronW, protonW, QLF.electronCharged,
    QLF.electronCycle]

/-! ## No lepton closes the §30 proton; the closed-word candidate -/

/-- The net spatial count `N` of §30 is the spatial part of the signed action. -/
theorem nW_eq_act (ts : List Twist) :
    QLF.QuarkSignature.nW ts = act ts 0 + act ts 1 + act ts 2 := by
  induction ts with
  | nil => simp [QLF.QuarkSignature.nW, act_nil]
  | cons t rest ih =>
    simp only [QLF.QuarkSignature.nW, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, act_cons]
    cases t <;> simp [QLF.QuarkSignature.nSign, axisVal] <;> ring

/-- **Every closure has `N = 0`.** -/
theorem closure_spatial_zero {ts : List Twist} (h : countBalanced ts) :
    QLF.QuarkSignature.nW ts = 0 := by
  rw [nW_eq_act, (countBalanced_iff_act_zero ts).mp h]
  simp

/-- **N1: no lepton closes the §30 proton.** Any word with `N = 0`, joined to the proton word in
    any order, is not a closure. So hydrogen is never a closure of the §30 proton and a lepton. -/
theorem no_lepton_closes_proton (l h : List Twist) (hl : QLF.QuarkSignature.nW l = 0)
    (hp : h.Perm (protonW ++ l)) : ¬ countBalanced h := by
  intro hb
  have h0 := closure_spatial_zero hb
  have hperm : QLF.QuarkSignature.nW h = QLF.QuarkSignature.nW (protonW ++ l) := by
    unfold QLF.QuarkSignature.nW
    exact (hp.map _).sum_eq
  rw [hperm] at h0
  simp [QLF.QuarkSignature.nW, protonW, QLF.QuarkSignature.nSign] at h0
  simp [QLF.QuarkSignature.nW] at hl
  omega

/-- **H1 (structural).** The closed proton word and the electron's closed cycle close together. -/
theorem closed_hydrogen_closes :
    countBalanced (QLF.DiversityEmergence.protonWord ++ QLF.electronCycle) := by
  unfold countBalanced QLF.DiversityEmergence.protonWord QLF.electronCycle
  decide

set_option maxRecDepth 20000 in
/-- **H2 fails.** The electron cycle's weights on the colour-cycle images of the closed proton word
    are `4, 2, 4`: not colour-blind. -/
theorem closed_proton_colour_weights :
    weight [Twist.right, Twist.up, Twist.slash, Twist.left, Twist.backslash, Twist.down]
        QLF.electronCycle = 4 ∧
      weight [Twist.up, Twist.slash, Twist.right, Twist.down, Twist.left, Twist.backslash]
        QLF.electronCycle = 2 ∧
      weight [Twist.slash, Twist.right, Twist.up, Twist.backslash, Twist.down, Twist.left]
        QLF.electronCycle = 4 := by
  simp [weight, sshuf, crossW, eps, anti, axisOf, QLF.electronCycle]

/-! ## Gauge-only coupling is colour-blind -/

private lemma crossW_gauge (b : Twist) (hb : axisOf b = 3) (w : List Twist) : crossW b w = 1 := by
  induction w with
  | nil => rfl
  | cons s w ih => simp [crossW, ih, eps, anti, hb]

private lemma sshuf_signs_gauge (u v : List Twist) (hv : ∀ t ∈ v, axisOf t = 3) :
    ∀ p ∈ sshuf u v, p.2 = 1 := by
  induction u generalizing v with
  | nil => intro p hp; simp [sshuf] at hp; subst hp; rfl
  | cons a u ihu =>
    induction v with
    | nil => intro p hp; simp [sshuf_nil_right] at hp; subst hp; rfl
    | cons b v ihv =>
      intro p hp
      simp only [sshuf, List.mem_append, List.mem_map] at hp
      rcases hp with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
      · exact ihu (b :: v) hv q hq
      · simp only
        rw [crossW_gauge b (hv b (by simp)), ihv (fun t ht => hv t (by simp [ht])) q hq]
        rfl

/-- **A gauge-only chemical word has weight `C(n+m, n)` on every nuclear word.** -/
theorem gauge_weight_eq_choose (u v : List Twist) (hv : ∀ t ∈ v, axisOf t = 3) :
    weight u v = Nat.choose (u.length + v.length) u.length := by
  have hs := sshuf_signs_gauge u v hv
  have hlen : (sshuf u v).length = Nat.choose (u.length + v.length) u.length := by
    rw [← length_shuffles, ← sshuf_fst, List.length_map]
  have key : ∀ L : List (List Twist × ℤ), (∀ p ∈ L, p.2 = 1) →
      (L.map Prod.snd).sum = (L.length : ℤ) := by
    intro L hL
    induction L with
    | nil => rfl
    | cons x L ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      rw [hL x (by simp), ih (fun p hp => hL p (by simp [hp]))]
      push_cast
      ring
  unfold weight
  rw [key _ hs, hlen]

/-- **Gauge-only coupling is colour-blind.** Relabelling the nuclear word's axes by the colour cycle
    does not change a gauge-only word's weight. -/
theorem gauge_coupling_colour_blind (u v : List Twist) (hv : ∀ t ∈ v, axisOf t = 3) :
    weight (u.map QLF.BaryonWinding.cycTwist) v = weight u v := by
  rw [gauge_weight_eq_choose _ v hv, gauge_weight_eq_choose u v hv, List.length_map]

end QLF.ChemicalRepresentation
