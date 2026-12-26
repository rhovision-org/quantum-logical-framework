import QLF_Manifestation

set_option linter.unusedVariables false

/-!
# QLF_MirrorDepth — **a closed word and its mirror reach equally deep**

Companion to [`Discoveries_2026.md`](../Discoveries_2026.md) §2, part of the
[Quantum Logical Framework (QLF)](../README.md). ZFA is equal and opposite quantum logical action
with zero free energy, the principle of QLF.

The mirror of a history conjugates every twist and reverses the order
([`QLF_Majorana`](QLF_Majorana.lean) `antiparticle`). The **depth** of a history is the farthest its
walk on `ℤ⁴` gets from where it started, in the `ℓ¹` distance of
[`QLF_Manifestation`](QLF_Manifestation.lean): the capacity a perspective needs to hold it.

* **`depth_antiparticle`** — the mirror's depth is the original's depth measured from its *end*
  instead of its start.
* **`mirror_depth_eq`** — a count-balanced history ends where it started, so it and its mirror have
  the same depth.
* **`mirror_depth_gap_le`** — for an open history the two depths differ by at most its distance from
  closure.
* **`mirror_depth_gap_sharp`** — the bound is attained at every size: `+²ⁿ−ⁿ` stands `n` from
  closure, reaches `2n`, and its mirror reaches only `n`. At `n = 1` this is `++-` against `+--`.

So matter and antimatter need the same capacity wherever a word closes, and any difference in depth
is a property of open words, bounded by how open they are. No axioms.
-/

namespace QLF.MirrorDepth

open QLF QLF.Discoveries2026 QLF.Majorana QLF.Manifestation

/-- **Depth**: the largest distance from the start reached by any prefix. -/
def depth (w : List Twist) : ℕ := (Finset.range (w.length + 1)).sup fun k => distance (w.take k)

/-- The mirror stands as far from closure as the original. -/
theorem distance_antiparticle (w : List Twist) : distance (antiparticle w) = distance w := by
  simp only [distance, net, count_antiparticle, Twist.conj]
  omega

/-- Prefixes of the mirror are the mirrors of suffixes. -/
theorem take_antiparticle (w : List Twist) (k : ℕ) :
    (antiparticle w).take k = antiparticle (w.drop (w.length - k)) := by
  simp [antiparticle, List.take_reverse, List.map_drop]

theorem net_split (w : List Twist) (k : ℕ) (a b : Twist) :
    net w a b = net (w.take k) a b + net (w.drop k) a b := by
  have h : ∀ t, w.count t = (w.take k).count t + (w.drop k).count t := by
    intro t; rw [← List.count_append, List.take_append_drop]
  simp only [net, h]; push_cast; ring

theorem take_le (w : List Twist) (k : ℕ) :
    distance (w.take k) ≤ distance w + distance (w.drop k) := by
  have h : ∀ a b, (net (w.take k) a b).natAbs ≤ (net w a b).natAbs + (net (w.drop k) a b).natAbs := by
    intro a b
    rw [net_split w k a b]
    generalize net (w.take k) a b = p
    generalize net (w.drop k) a b = q
    omega
  have h1 := h .up .down
  have h2 := h .left .right
  have h3 := h .slash .backslash
  have h4 := h .plus .minus
  unfold distance
  linarith

theorem drop_le (w : List Twist) (k : ℕ) :
    distance (w.drop k) ≤ distance w + distance (w.take k) := by
  have h : ∀ a b, (net (w.drop k) a b).natAbs ≤ (net w a b).natAbs + (net (w.take k) a b).natAbs := by
    intro a b
    rw [net_split w k a b]
    generalize net (w.take k) a b = p
    generalize net (w.drop k) a b = q
    omega
  have h1 := h .up .down
  have h2 := h .left .right
  have h3 := h .slash .backslash
  have h4 := h .plus .minus
  unfold distance
  linarith

/-- **The mirror's depth is the original's depth seen from its end**: the largest distance
    between the endpoint and any point passed on the way. -/
theorem depth_antiparticle (w : List Twist) :
    depth (antiparticle w) = (Finset.range (w.length + 1)).sup fun k => distance (w.drop k) := by
  unfold depth
  rw [antiparticle_length]
  apply le_antisymm <;> refine Finset.sup_le (fun k hk => ?_)
  · rw [take_antiparticle, distance_antiparticle]
    exact Finset.le_sup (f := fun k => distance (w.drop k)) (Finset.mem_range.2 (by omega))
  · have hk' := Finset.mem_range.1 hk
    have e : distance (w.drop k) = distance ((antiparticle w).take (w.length - k)) := by
      rw [take_antiparticle, distance_antiparticle, show w.length - (w.length - k) = k by omega]
    simp only [e]
    exact Finset.le_sup (f := fun k => distance ((antiparticle w).take k))
      (Finset.mem_range.2 (by omega))

/-- **The two depths differ by at most the distance from closure.** -/
theorem mirror_depth_gap_le (w : List Twist) :
    depth (antiparticle w) ≤ depth w + distance w ∧ depth w ≤ depth (antiparticle w) + distance w := by
  rw [depth_antiparticle]
  constructor <;> refine Finset.sup_le (fun k hk => ?_)
  · have h := Finset.le_sup (f := fun k => distance (w.take k)) hk
    have := drop_le w k
    unfold depth; omega
  · have h := Finset.le_sup (f := fun k => distance (w.drop k)) hk
    have := take_le w k
    omega

theorem distance_eq_zero_iff (w : List Twist) : distance w = 0 ↔ countBalanced w := by
  simp only [distance, net, countBalanced]; omega

/-- **A closed history and its mirror reach equally deep.** -/
theorem mirror_depth_eq {w : List Twist} (h : countBalanced w) :
    depth (antiparticle w) = depth w := by
  have := mirror_depth_gap_le w
  rw [(distance_eq_zero_iff w).2 h] at this
  omega

/-- The witness: `2n` gauge twists one way, then `n` back. -/
def overshoot (n : ℕ) : List Twist :=
  List.replicate (2 * n) Twist.plus ++ List.replicate n Twist.minus

/-- **The bound is attained at every size.** -/
theorem mirror_depth_gap_sharp (n : ℕ) :
    distance (overshoot n) = n ∧ depth (overshoot n) = 2 * n ∧
      depth (antiparticle (overshoot n)) = n := by
  have hlen : (overshoot n).length = 3 * n := by simp [overshoot]; omega
  have ht : ∀ k, distance ((overshoot n).take k)
      = ((min k (2 * n) : ℤ) - min (k - 2 * n : ℕ) n).natAbs := by
    intro k
    simp only [overshoot, List.take_append, List.take_replicate, List.length_replicate, distance,
      net, List.count_append, count_rep]
    simp
  have hd : ∀ k, distance ((overshoot n).drop k)
      = (((2 * n - k : ℕ) : ℤ) - (n - (k - 2 * n) : ℕ)).natAbs := by
    intro k
    simp only [overshoot, List.drop_append, List.drop_replicate, List.length_replicate, distance,
      net, List.count_append, count_rep]
    simp
  have h0 : distance (overshoot n) = n := by
    have := hd 0; rw [List.drop_zero] at this; rw [this]; omega
  refine ⟨h0, le_antisymm (Finset.sup_le fun k _ => ?_) ?_, ?_⟩
  · rw [ht]; omega
  · have h := Finset.le_sup (f := fun k => distance ((overshoot n).take k))
      (Finset.mem_range.2 (show 2 * n < (overshoot n).length + 1 by omega))
    simp only [ht] at h
    unfold depth; simp only [ht]; omega
  · rw [depth_antiparticle]
    refine le_antisymm (Finset.sup_le fun k _ => ?_) ?_
    · rw [hd]; omega
    · have h := Finset.le_sup (f := fun k => distance ((overshoot n).drop k))
        (Finset.mem_range.2 (show 0 < (overshoot n).length + 1 by omega))
      simp only [List.drop_zero, h0] at h
      exact h

/-- The smallest case, `++-` and `+--`. -/
theorem plus_plus_minus :
    depth [Twist.plus, Twist.plus, Twist.minus] = 2 ∧
      depth (antiparticle [Twist.plus, Twist.plus, Twist.minus]) = 1 := by decide

end QLF.MirrorDepth
