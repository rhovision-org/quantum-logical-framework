import QLF_ReachableEvent
import QLF_ChannelGroupoid

/-!
# Access-relative abstraction (issue #296)

A fixed family of Boolean observations determines a partition of histories.
This module makes the coarsest sufficient partition, canonical image maps,
phase refinement, one-step recovery and joint equivariance explicit.
No physical access relation or continuum bridge is assumed. The bounded
census in PR #354 is evidence for a particular query family, not a premise
of these statements.
-/

namespace QLF.AccessQuotient

variable {E Q R P : Type*}

/-- Restrict the observation record to the chosen query family. -/
def signature (obs : E → Q → Bool) (A : Set Q) (e : E) : A → Bool :=
  fun q => obs e q.1

/-- Equality of Boolean signatures is exactly pointwise agreement. -/
theorem access_quotient_iff (obs : E → Q → Bool) (A : Set Q) (x y : E) :
    signature obs A x = signature obs A y ↔ ∀ q : A, obs x q.1 = obs y q.1 := by
  constructor
  · intro h q
    exact congrFun h q
  · intro h
    exact funext h

/-- A record is sufficient precisely if every query is constant on its fibers. -/
def Sufficient (obs : E → Q → Bool) (A : Set Q) (r : E → R) : Prop :=
  ∀ x y, r x = r y → ∀ q : A, obs x q.1 = obs y q.1

/-- Actual image, not the entire (possibly unattained) record codomain. -/
def Image (r : E → R) := {v : R // ∃ e, r e = v}

/-- The image point of a history. -/
def point (r : E → R) (e : E) : Image r := ⟨r e, ⟨e, rfl⟩⟩

/-- Sufficiency is exactly unique factorization onto the signature image.
The factor is onto; no arbitrary value for an unattained record is needed. -/
theorem access_signature_coarsest (obs : E → Q → Bool) (A : Set Q) (r : E → R) :
    Sufficient obs A r ↔
      ∃ f : Image r → Image (signature obs A),
        Function.Surjective f ∧
        (∀ e, f (point r e) = point (signature obs A) e) ∧
        ∀ g : Image r → Image (signature obs A),
          (∀ e, g (point r e) = point (signature obs A) e) → g = f := by
  classical
  constructor
  · intro h
    let f : Image r → Image (signature obs A) :=
      fun v => point (signature obs A) (Classical.choose v.property)
    have hf : ∀ e, f (point r e) = point (signature obs A) e := by
      intro e
      apply Subtype.ext
      exact (access_quotient_iff obs A _ _).2
        (h _ _ (Classical.choose_spec (point r e).property))
    refine ⟨f, ?_, hf, ?_⟩
    · intro v
      obtain ⟨e, he⟩ := v.property
      exact ⟨point r e, (hf e).trans (Subtype.ext he)⟩
    · intro g hg
      funext v
      obtain ⟨e, he⟩ := v.property
      have hp : point r e = v := Subtype.ext he
      rw [← hp, hg e, hf e]
  · rintro ⟨f, _, hf, _⟩ x y h q
    have hp : point r x = point r y := Subtype.ext h
    have hs : point (signature obs A) x = point (signature obs A) y :=
      (hf x).symm.trans ((congrArg f hp).trans (hf y))
    exact congrFun (congrArg Subtype.val hs) q

/-- More queries can only refine, never coarsen, the observation partition. -/
theorem query_refinement (obs : E → Q → Bool) {A B : Set Q} (h : A ⊆ B)
    {x y : E} (he : signature obs B x = signature obs B y) :
    signature obs A x = signature obs A y := by
  funext q
  exact congrFun he (⟨q.1, h q.2⟩ : B)

/-- Canonical restriction between attained signature images. -/
def forget (obs : E → Q → Bool) {A B : Set Q} (h : A ⊆ B)
    (s : Image (signature obs B)) : Image (signature obs A) :=
  ⟨fun q => s.1 ⟨q.1, h q.2⟩, by
    obtain ⟨e, he⟩ := s.property
    exact ⟨e, funext fun q => congrFun he (⟨q.1, h q.2⟩ : B)⟩⟩

theorem forget_point (obs : E → Q → Bool) {A B : Set Q} (h : A ⊆ B) (e : E) :
    forget obs h (point (signature obs B) e) = point (signature obs A) e := rfl

theorem forget_surjective (obs : E → Q → Bool) {A B : Set Q} (h : A ⊆ B) :
    Function.Surjective (forget obs h) := by
  intro s
  obtain ⟨e, he⟩ := s.property
  exact ⟨point (signature obs B) e, (forget_point obs h e).trans (Subtype.ext he)⟩

/-- Forgetting through an intermediate family equals direct forgetting. -/
theorem forget_comp (obs : E → Q → Bool) {A B C : Set Q}
    (hAB : A ⊆ B) (hBC : B ⊆ C) (s : Image (signature obs C)) :
    forget obs hAB (forget obs hBC s) = forget obs (fun _ h => hBC (hAB h)) s := rfl

/-- Adjoining phase refines access; it does not assert that phase suffices
for multiplicity, amplitudes or other observables. -/
theorem phase_access_refinement (obs : E → Q → Bool) (A : Set Q) (phase : E → P)
    (x y : E) :
    (signature obs A x, phase x) = (signature obs A y, phase y) ↔
      signature obs A x = signature obs A y ∧ phase x = phase y := by
  constructor
  · intro h
    exact ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩
  · rintro ⟨ha, hp⟩
    rw [ha, hp]

/-- Under joint bijective transport of histories and queries, access
equivalence is invariant. Fixed-query invariance is not assumed. -/
theorem perspective_equivariance {E' Q' : Type*}
    (obs : E → Q → Bool) (obs' : E' → Q' → Bool) (A : Set Q) (B : Set Q')
    (f : E ≃ E') (g : A ≃ B)
    (transport : ∀ e (q : A), obs' (f e) (g q).1 = obs e q.1)
    (x y : E) :
    signature obs A x = signature obs A y ↔
      signature obs' B (f x) = signature obs' B (f y) := by
  simp only [access_quotient_iff]
  constructor
  · intro h q
    obtain ⟨p, rfl⟩ := g.surjective q
    rw [transport x p, transport y p, h p]
  · intro h q
    rw [← transport x q, ← transport y q, h (g q)]

/-! ## Full-mask, one-step query: specialize to the existing signed ledger. -/

open QLF QLF.ChannelGroupoid

/-- Each elementary twist has a distinct signed action. -/
theorem singleton_action_injective : Function.Injective (fun t : Twist => act [t]) := by
  intro t u h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  have h3 := congrFun h 3
  -- Close the four concrete coordinate implications by computation.
  clear h
  revert h0 h1 h2 h3
  cases t <;> cases u <;> decide

/-- There is at most one elementary completion of a fixed prefix. -/
theorem completing_twist_unique (p : List Twist) (t u : Twist)
    (ht : countBalanced (p ++ [t])) (hu : countBalanced (p ++ [u])) : t = u := by
  have ht' := (act_eq_zero_iff _).2 ht
  have hu' := (act_eq_zero_iff _).2 hu
  rw [act_append] at ht' hu'
  exact singleton_action_injective (add_left_cancel (ht'.trans hu'.symm))

/-- Nonempty count-balanced words, with an explicit penultimate prefix witness.
First-return closures are a subset; no assumption of first return is needed
for the at-most-one-completion argument. -/
abbrev Terminal := {w : List Twist // countBalanced w ∧ ∃ p t, w = p ++ [t]}

/-- Full-mask one-step access is precisely one elementary extension. -/
def OneStepAccess (p : List Twist) (e : Terminal) : Prop :=
  ∃ t : Twist, e.1 = p ++ [t]

theorem one_step_reachable (p : List Twist) (e : Terminal) (h : OneStepAccess p e) :
    QLF.ReachableEvent.reachable p e.1 := by
  obtain ⟨t, ht⟩ := h
  rw [ht]
  exact ⟨[t], rfl⟩

/-- If a query family includes the full-mask one-step query for each
terminal's penultimate prefix, its Boolean signature recovers word identity.
The cover premise is about query availability, not physical accessibility. -/
theorem complete_prefix_access_injective (obs : Terminal → Q → Bool) (A : Set Q)
    (cover : ∀ p (t : Twist), countBalanced (p ++ [t]) →
      ∃ q : A, ∀ e : Terminal, obs e q.1 = true ↔ OneStepAccess p e) :
    Function.Injective (signature obs A) := by
  intro x y h
  obtain ⟨p, t, ht⟩ := x.property.2
  have hb : countBalanced (p ++ [t]) := by
    rw [← ht]
    exact x.property.1
  obtain ⟨q, hq⟩ := cover p t hb
  have hx : obs x q.1 = true := (hq x).2 ⟨t, ht⟩
  have hy : obs y q.1 = true := (congrFun h q).symm.trans hx
  obtain ⟨u, hu⟩ := (hq y).1 hy
  have hb' : countBalanced (p ++ [u]) := by
    rw [← hu]
    exact y.property.1
  have htu := completing_twist_unique p t u hb hb'
  apply Subtype.ext
  rw [ht, hu, htu]

end QLF.AccessQuotient

-- Kernel footprints are printed in this module's first hosted build before
-- registration in the exact-footprint manifest. No observed result is assumed.
#print axioms QLF.AccessQuotient.access_quotient_iff
#print axioms QLF.AccessQuotient.access_signature_coarsest
#print axioms QLF.AccessQuotient.query_refinement
#print axioms QLF.AccessQuotient.forget_point
#print axioms QLF.AccessQuotient.forget_surjective
#print axioms QLF.AccessQuotient.forget_comp
#print axioms QLF.AccessQuotient.phase_access_refinement
#print axioms QLF.AccessQuotient.perspective_equivariance
#print axioms QLF.AccessQuotient.singleton_action_injective
#print axioms QLF.AccessQuotient.completing_twist_unique
#print axioms QLF.AccessQuotient.one_step_reachable
#print axioms QLF.AccessQuotient.complete_prefix_access_injective
