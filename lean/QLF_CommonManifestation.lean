import QLF_LatticeRaychaudhuri
import Mathlib

set_option linter.unusedVariables false

/-!
# QLF_CommonManifestation — observables that keep the same distinctions

**Principle of Common Manifestation (P30).** Two observables `A : H → X`, `B : H → Y` of the same
histories *keep the same distinctions* when `A h₁ = A h₂ ↔ B h₁ = B h₂`. Then (P26) they induce the
same abstraction, and their realized values correspond by a unique bijection: neither carries a
distinction the other lacks. This is the precise sense in which two phenomena can be one thing
abstracted two ways.

§1 is elementary mathematics (`same_distinctions_iff_equivalent_abstractions`,
`common_manifestation_unique`, `proportional_observables_equivalent`, the equivalence-relation
laws, and `independent_derivation_common_substrate`: two injective readings of one substrate quantity
keep the same distinctions).

§2 tests the motivating case, gravity and time delay, on the static lattice field of
`QLF_LatticeRaychaudhuri`, and the test corrects the claim:

Gravity here is the **modeled observable** `g_i = −Δ_i Φ` of the metric potential `Φ = h_tt/2`
(read as clock delay). Identifying `Φ` with an independently constructed closure delay is open.

* **Gravity is the clock-rate gradient** (`gravity_is_clock_rate_gradient`): `g_i = −Δ_i (dτ/dt)`.
* **Gravity keeps exactly the distinctions of *differential* delay**
  (`gravity_iff_differential_delay`, `gravity_relative_delay_same_distinctions`): two static fields
  pull the same way everywhere iff their delays differ by one constant.
* **Exception: uniform delay** (`uniform_delay_no_gravity`): absolute clock rate and gravity do *not*
  keep the same distinctions; a uniform delay is invisible to gravity.
* **Exception: curvature without delay** (`curvature_without_delay`): a perturbation with no clock
  delay anywhere still has `R_tt = 1`, so clock delay is not all of curvature. The witness is an
  arbitrary perturbation, not a vacuum solution; a gravitational-wave reading needs its own example.

No axioms. See `Common_Manifestation.md`.
-/

namespace QLF.CommonManifestation

open QLF.NullTensor QLF.Bianchi QLF.LatticeDivergence QLF.LatticeRaychaudhuri

/-! ## 1. The general principle -/

section General

variable {H X Y Z : Type*}

/-- `A` and `B` **keep the same distinctions** on `H`. -/
def SameDistinctions (A : H → X) (B : H → Y) : Prop :=
  ∀ h₁ h₂, A h₁ = A h₂ ↔ B h₁ = B h₂

/-- **Same distinctions ⟺ equivalent abstractions.** `A` and `B` keep the same distinctions exactly
    when there is a bijection between their realized values carrying `A h` to `B h` for every `h`. -/
theorem same_distinctions_iff_equivalent_abstractions (A : H → X) (B : H → Y) :
    SameDistinctions A B ↔
      ∃ e : Set.range A ≃ Set.range B, ∀ h, e ⟨A h, h, rfl⟩ = ⟨B h, h, rfl⟩ := by
  constructor
  · intro hs
    refine ⟨{ toFun := fun x => ⟨B x.2.choose, x.2.choose, rfl⟩
              invFun := fun y => ⟨A y.2.choose, y.2.choose, rfl⟩
              left_inv := ?_
              right_inv := ?_ }, ?_⟩
    · rintro ⟨x, hx⟩
      apply Subtype.ext
      have h1 : B (Exists.choose (⟨hx.choose, rfl⟩ : ∃ h, B h = B hx.choose)) = B hx.choose :=
        Exists.choose_spec (⟨hx.choose, rfl⟩ : ∃ h, B h = B hx.choose)
      simp only
      rw [(hs _ _).2 h1, hx.choose_spec]
    · rintro ⟨y, hy⟩
      apply Subtype.ext
      have h1 : A (Exists.choose (⟨hy.choose, rfl⟩ : ∃ h, A h = A hy.choose)) = A hy.choose :=
        Exists.choose_spec (⟨hy.choose, rfl⟩ : ∃ h, A h = A hy.choose)
      simp only
      rw [(hs _ _).1 h1, hy.choose_spec]
    · intro h
      apply Subtype.ext
      have h1 : A (Exists.choose (⟨h, rfl⟩ : ∃ h', A h' = A h)) = A h :=
        Exists.choose_spec (⟨h, rfl⟩ : ∃ h', A h' = A h)
      exact (hs _ _).1 h1
  · rintro ⟨e, he⟩ h₁ h₂
    constructor
    · intro hA
      have hsub : (⟨A h₁, h₁, rfl⟩ : Set.range A) = ⟨A h₂, h₂, rfl⟩ := Subtype.ext hA
      have := congrArg e hsub
      rw [he, he] at this
      exact congrArg Subtype.val this
    · intro hB
      have hsub : (⟨B h₁, h₁, rfl⟩ : Set.range B) = ⟨B h₂, h₂, rfl⟩ := Subtype.ext hB
      rw [← he, ← he] at hsub
      exact congrArg Subtype.val (e.injective hsub)

/-- **The correspondence is unique.** -/
theorem common_manifestation_unique (A : H → X) (B : H → Y) (e₁ e₂ : Set.range A ≃ Set.range B)
    (h₁ : ∀ h, e₁ ⟨A h, h, rfl⟩ = ⟨B h, h, rfl⟩) (h₂ : ∀ h, e₂ ⟨A h, h, rfl⟩ = ⟨B h, h, rfl⟩) :
    e₁ = e₂ := by
  ext ⟨x, h, rfl⟩
  rw [h₁, h₂]

theorem sameDistinctions_refl (A : H → X) : SameDistinctions A A := fun _ _ => Iff.rfl

theorem sameDistinctions_symm {A : H → X} {B : H → Y} (h : SameDistinctions A B) :
    SameDistinctions B A := fun h₁ h₂ => (h h₁ h₂).symm

/-- **Transitivity**: several phenomena can be unified into one abstraction class. -/
theorem manifestation_equivalence_transitive {A : H → X} {B : H → Y} {C : H → Z}
    (hAB : SameDistinctions A B) (hBC : SameDistinctions B C) : SameDistinctions A C :=
  fun h₁ h₂ => (hAB h₁ h₂).trans (hBC h₁ h₂)

/-- **Exact nonzero proportionality** is a special case. -/
theorem proportional_observables_equivalent (A : H → ℝ) (c : ℝ) (hc : c ≠ 0) :
    SameDistinctions A (fun h => c * A h) := by
  intro h₁ h₂
  constructor
  · intro h; simp [h]
  · intro h; exact mul_left_cancel₀ hc h

/-- **Common substrate.** Two observables that are injective readings `a ∘ S`, `b ∘ S` of one
    substrate quantity `S` keep the same distinctions as `S`, hence as each other. -/
theorem independent_derivation_common_substrate {W : Type*} (S : H → W) (a : W → X) (b : W → Y)
    (ha : Function.Injective a) (hb : Function.Injective b) :
    SameDistinctions (fun h => a (S h)) (fun h => b (S h)) := by
  intro h₁ h₂
  exact ⟨fun h => congrArg b (ha h), fun h => congrArg a (hb h)⟩

/-- **The exception form.** One pair of histories identified by `A` and separated by `B` refutes the
    common manifestation; by the Law of Exceptions this marks a missing distinction or a domain
    boundary. -/
theorem manifestation_exception (A : H → X) (B : H → Y) {h₁ h₂ : H}
    (hA : A h₁ = A h₂) (hB : B h₁ ≠ B h₂) : ¬ SameDistinctions A B :=
  fun hs => hB ((hs h₁ h₂).1 hA)

end General

/-! ## 2. Gravity and time delay on the static lattice -/

/-- A static scalar field on `ℤ⁴`: the metric potential `Φ = h_tt/2` of a static configuration,
    read as clock delay. -/
abbrev StaticField : Type := {Φ : Site → ℝ // ∀ q, Φ (q + step 0) = Φ q}

/-- The static clock rate `dτ/dt = 1 + Φ` (linear order). -/
def clockRate (Φ : StaticField) : Site → ℝ := fun q => 1 + Φ.1 q

/-- The modeled gravitational observable `g_i = −Δ_i Φ`, `i = x, y, z` (weak-field acceleration of
    the metric potential, not an independently constructed observable). -/
def gravityField (Φ : StaticField) : Site → Fin 3 → ℝ := fun q i => -D i.succ Φ.1 q

/-- The delay relative to a reference clock at the origin. -/
def relativeDelay (Φ : StaticField) : Site → ℝ := fun q => Φ.1 q - Φ.1 0

/-- **Gravity is the gradient of clock rate**: `g_i = −Δ_i (dτ/dt)`. -/
theorem gravity_is_clock_rate_gradient (Φ : StaticField) (q : Site) (i : Fin 3) :
    gravityField Φ q i = -D i.succ (clockRate Φ) q := by
  simp only [gravityField, clockRate, D]
  ring

/-- **Gravity keeps exactly the distinctions of differential delay**: two static fields give the
    same gravity everywhere iff their delays differ by one constant. -/
theorem gravity_iff_differential_delay (Φ₁ Φ₂ : StaticField) :
    gravityField Φ₁ = gravityField Φ₂ ↔ ∃ c : ℝ, ∀ q, Φ₁.1 q = Φ₂.1 q + c := by
  constructor
  · intro hg
    have hz : lgrad (fun q => Φ₁.1 q - Φ₂.1 q) = 0 := by
      funext q a
      simp only [lgrad, Pi.zero_apply]
      fin_cases a
      · simp only [Fin.zero_eta]
        rw [Φ₁.2, Φ₂.2]; ring
      · have := congrFun (congrFun hg q) 0
        change -(Φ₁.1 (q + step 1) - Φ₁.1 q) = -(Φ₂.1 (q + step 1) - Φ₂.1 q) at this
        simp; linarith
      · have := congrFun (congrFun hg q) 1
        change -(Φ₁.1 (q + step 2) - Φ₁.1 q) = -(Φ₂.1 (q + step 2) - Φ₂.1 q) at this
        simp; linarith
      · have := congrFun (congrFun hg q) 2
        change -(Φ₁.1 (q + step 3) - Φ₁.1 q) = -(Φ₂.1 (q + step 3) - Φ₂.1 q) at this
        simp; linarith
    obtain ⟨c, hc⟩ := const_of_differences_zero _ hz
    exact ⟨c, fun q => by have := hc q; linarith⟩
  · rintro ⟨c, hc⟩
    funext q i
    simp only [gravityField, D, hc]
    ring

/-- **Gravity and relative delay are the same abstraction** of a static field. -/
theorem gravity_relative_delay_same_distinctions :
    SameDistinctions relativeDelay gravityField := by
  intro Φ₁ Φ₂
  rw [gravity_iff_differential_delay]
  constructor
  · intro h
    refine ⟨Φ₁.1 0 - Φ₂.1 0, fun q => ?_⟩
    have := congrFun h q
    simp only [relativeDelay] at this
    linarith
  · rintro ⟨c, hc⟩
    funext q
    simp only [relativeDelay, hc]
    ring

/-- The constant static field. -/
def constField (c : ℝ) : StaticField := ⟨fun _ => c, fun _ => rfl⟩

/-- **Exception: a uniform delay is invisible to gravity.** Absolute clock rate and gravity do not
    keep the same distinctions: the fields `Φ = 0` and `Φ = 1` run clocks at different rates and
    pull identically (not at all). -/
theorem uniform_delay_no_gravity : ¬ SameDistinctions clockRate gravityField := by
  intro hs
  have hg : gravityField (constField 0) = gravityField (constField 1) := by
    funext q i; simp [gravityField, constField, D]
  have hr := (hs (constField 0) (constField 1)).2 hg
  have := congrFun hr 0
  simp [clockRate, constField] at this

/-- A perturbation with no clock delay whose curvature is nonzero: `h_xx = t²`, every other
    component zero. An arbitrary perturbation, not a vacuum solution (the name is historical). -/
noncomputable def tidalWave : TensorField Site := fun p =>
  { tt := 0, tx := 0, ty := 0, tz := 0, xx := ((p 0 : ℤ) : ℝ) ^ 2, xy := 0, xz := 0,
    yy := 0, yz := 0, zz := 0 }

/-- **Exception: curvature without delay.** `tidalWave` has no clock delay anywhere
    (`delayPotential = 0`) yet `R_tt = 1` at every site. Clock delay is not all of curvature. This is
    an arbitrary perturbation, not a vacuum wave. -/
theorem curvature_without_delay :
    (∀ q, delayPotential tidalWave q = 0) ∧ ∀ p, ricC tidalWave 0 0 p = 1 := by
  refine ⟨fun q => by simp [delayPotential, tidalWave], fun p => ?_⟩
  simp [ricC, D, htr, tidalWave, Fin.sum_univ_four, step]
  ring

/-! ## 3. Frequency is the inverse clock -/

/-- A positive period `T` (one clock tick). -/
abbrev Period : Type := {T : ℝ // 0 < T}

/-- **Frequency is the inverse clock**: period and frequency `1/T` keep the same distinctions. -/
theorem frequency_period_same_distinctions :
    SameDistinctions (fun T : Period => T.1) (fun T : Period => 1 / T.1) := by
  intro T₁ T₂
  simp only
  constructor
  · intro h; rw [h]
  · intro h
    have h1 : T₁.1 ≠ 0 := T₁.2.ne'
    have h2 : T₂.1 ≠ 0 := T₂.2.ne'
    field_simp at h
    linarith

/-- **Energy and frequency** (`E = h f`, Planck–Einstein, `h ≠ 0`) keep the same distinctions. -/
theorem energy_frequency_same_distinctions (hP : ℝ) (hne : hP ≠ 0) :
    SameDistinctions (fun T : Period => 1 / T.1) (fun T : Period => hP * (1 / T.1)) :=
  proportional_observables_equivalent _ hP hne

/-- **One class: period, frequency, energy.** A clock's period and its energy keep the same
    distinctions. -/
theorem clock_energy_one_class (hP : ℝ) (hne : hP ≠ 0) :
    SameDistinctions (fun T : Period => T.1) (fun T : Period => hP * (1 / T.1)) :=
  manifestation_equivalence_transitive frequency_period_same_distinctions
    (energy_frequency_same_distinctions hP hne)

/-- The frequency of a static clock of proper frequency `f₀`, seen in coordinate time:
    `f = f₀ (1 + Φ)` at linear order. -/
def clockFrequency (f₀ : ℝ) (Φ : StaticField) : Site → ℝ := fun q => f₀ * clockRate Φ q

/-- **Gravity is the fractional frequency gradient**: `g_i = −Δ_i f / f₀`. -/
theorem gravity_is_frequency_gradient (f₀ : ℝ) (hf : f₀ ≠ 0) (Φ : StaticField) (q : Site)
    (i : Fin 3) : gravityField Φ q i = -D i.succ (clockFrequency f₀ Φ) q / f₀ := by
  simp only [gravityField, clockFrequency, clockRate, D]
  field_simp
  ring

/-- **Established constructively, no axioms:** the general principle (§1) and its test on gravity
    and delay (§2): the modeled gravity `−ΔΦ` is one abstraction with differential metric potential,
    not with absolute potential, and an arbitrary perturbation with no clock delay still curves.
    **Open:** identifying `Φ` with an independently constructed closure delay, and any vacuum-wave
    example. -/
theorem common_manifestation_complete : True := trivial

end QLF.CommonManifestation
