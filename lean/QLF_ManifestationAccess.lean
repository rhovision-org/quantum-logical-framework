import QLF_Manifestation

/-!
# QLF_ManifestationAccess — a synthesis manifests when its closure delay fits a perspective

Part of the [Quantum Logical Framework (QLF)](../README.md). **ZFA** (Zero Free Action) is equal and
opposite quantum logical action with zero free energy, the principle of QLF.

**The finite target.** [`Entropy.md`](../Entropy.md) §0a distinguishes *possible*, *accessible*,
*manifest* and *persistent*. This module gives the first three a precise finite model at the simplest
perspective: a finite closure-capacity budget `R`.

* `ManifestsWithin R h` — there is a continuation `c` of length at most `R` with `h ++ c` closed.
* `manifestsWithin_iff_distance_le` — this holds exactly when the shortest closure delay
  `distance h` fits the capacity. The equivalence is the manifestation theorem: accessibility is
  the capacity to reach a closure, and manifestation is the closure that fits.
* `manifestation_from_accessibility` — the capstone: `h` manifests at capacity `distance h`, and no
  smaller capacity suffices.
* `manifestation_somewhere` — every history has a finite manifestation capacity; the capacity is
  `distance h`. This is the finite shadow of A02: an admissible way does not need an extra
  permission to become manifest, only enough closure capacity.
* `same_distance_same_manifestation_threshold` — the threshold is a function of the distance, not of
  the route. This is C06's route-erasure at the manifestation boundary.
* `manifestation_monotone` — a wider perspective does not lose a manifestation it already had.

**Scope.** A perspective here is a *capacity budget*, not yet a Markov blanket or a record map. The
record-indexed version, the listener quotient, and the physical realization of `R` are open. The
module proves only the finite closure-delay core, and says so. No axioms beyond Lean's and Mathlib's.
-/

namespace QLF.ManifestationAccess

open QLF QLF.Manifestation

/-- A synthesis `h` **manifests within capacity `R`** when some continuation of length at most `R`
    closes the whole history. -/
def ManifestsWithin (R : ℕ) (h : List Twist) : Prop :=
  ∃ c : List Twist, c.length ≤ R ∧ countBalanced (h ++ c)

/-- **The manifestation threshold is the closure delay.** A synthesis manifests within capacity `R`
    exactly when its shortest completion (`distance h`) fits. One direction is
    `delay_ge_distance`; the other uses `distance_eq_delay`'s explicit shortest completion. -/
theorem manifestsWithin_iff_distance_le (R : ℕ) (h : List Twist) :
    ManifestsWithin R h ↔ distance h ≤ R := by
  constructor
  · rintro ⟨c, hlen, hc⟩
    exact le_trans (delay_ge_distance hc) hlen
  · intro hR
    obtain ⟨hclosed, hlen, _⟩ := distance_eq_delay h
    exact ⟨shortestCompletion h, hlen.trans_le hR, hclosed⟩

/-- **The exact manifestation capacity.** `distance h` is a valid capacity for `h`, and every valid
    capacity is at least as large. This is the requested `manifestation_from_accessibility`
    statement: possibility becomes manifest when the perspective can reach a closure. -/
theorem manifestation_from_accessibility (h : List Twist) :
    ManifestsWithin (distance h) h ∧
      ∀ R : ℕ, ManifestsWithin R h ↔ distance h ≤ R := by
  refine ⟨?_, fun R => manifestsWithin_iff_distance_le R h⟩
  exact (manifestsWithin_iff_distance_le (distance h) h).2 (le_refl _)

/-- **Every synthesis has a finite manifestation capacity.** No additional selector is needed: the
    closure delay supplies the capacity. -/
theorem manifestation_somewhere (h : List Twist) : ∃ R : ℕ, ManifestsWithin R h :=
  ⟨distance h, (manifestation_from_accessibility h).1⟩

/-- **Manifestation is monotone in capacity.** A wider perspective keeps every manifestation its
    narrower predecessor had. -/
theorem manifestation_monotone {R R' : ℕ} (hR : R ≤ R') {h : List Twist}
    (hm : ManifestsWithin R h) : ManifestsWithin R' h := by
  obtain ⟨c, hlen, hc⟩ := hm
  exact ⟨c, le_trans hlen hR, hc⟩

/-- **The threshold depends only on distance.** Two syntheses at the same closure delay have the
    same manifestation threshold; the route does not enter. -/
theorem same_distance_same_manifestation_threshold {h k : List Twist}
    (hd : distance h = distance k) (R : ℕ) :
    ManifestsWithin R h ↔ ManifestsWithin R k := by
  rw [manifestsWithin_iff_distance_le, manifestsWithin_iff_distance_le, hd]

/-- **A synthesis manifests somewhere iff it has a closing continuation.** This is the finite
    existence/manifestation bridge: the left side is a capacity-relative event; the right side is
    the bare possibility of closure. -/
theorem manifests_somewhere_iff (h : List Twist) :
    (∃ R : ℕ, ManifestsWithin R h) ↔ ∃ c : List Twist, countBalanced (h ++ c) := by
  constructor
  · rintro ⟨R, c, hlen, hc⟩
    exact ⟨c, hc⟩
  · rintro ⟨c, hc⟩
    exact ⟨c.length, c, le_rfl, hc⟩

end QLF.ManifestationAccess
