module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-! Completion codes and loss accounting in the three-class construction. -/
@[expose] public section
namespace Erdos.P719.Cycle

variable {A : Type*} [AddCommGroup A]

/-- Given a shared helper, the other input is uniquely determined. -/
theorem help {x y z z' t u : A} (h : x+y+z+t = u)
    (h' : x+y+z'+t = u) : z = z' :=
  add_left_cancel (add_right_cancel (h.trans h'.symm))

/-- Recovery on the left side of the two-by-two construction. -/
theorem left {a a' b x y s : A} (h : a+b = x+y+s)
    (h' : a'+b = x+y+s) : a = a' :=
  add_right_cancel (h.trans h'.symm)

/-- Recovery on its right side. -/
theorem right {a b x x' y s : A} (h : a+b = x+y+s)
    (h' : a+b = x'+y+s) : x = x' :=
  add_right_cancel (add_right_cancel (h.symm.trans h'))

/-- All counts are scaled by q. The basic lists pay L losses, the additional
    lists cost at most H and can be chosen separately. -/
theorem charge {Z W N P M H L : ℝ}
    (base : Z - L ≤ 3*N)
    (pairs : Z - L + P - H ≤ 3*N)
    (same : Z - L + M - H ≤ 3*N)
    (cap : L ≤ W + max 0 (max (P-H) (M-H))) :
    Z - W ≤ 3*N := by
  rcases le_max_iff.mp (show L-W ≤ max 0 (max (P-H) (M-H)) by linarith) with h|h
  · linarith
  rcases le_max_iff.mp h with hp|hm <;> linarith

end Erdos.P719.Cycle

namespace Erdos.P719.Cycle
open Finset

/-- Simultaneous shifts, one preferred completion per addition. -/
theorem lost {A I : Type*} [AddCommGroup A] [DecidableEq A] [Fintype A]
    (S : Finset I) (v : I → A) (bad : I → Finset A) :
    ∑ t : A, (S.filter fun i => v i + t ∈ bad i).card =
      ∑ i ∈ S, (bad i).card := by
  simp_rw [card_filter]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  rw [← card_filter]
  apply card_bij (fun t _ => v i + t)
  · intro t ht; exact (mem_filter.mp ht).2
  · intro x _ y _ eq; exact add_left_cancel eq
  · intro y hy
    exact ⟨y-v i, mem_filter.mpr ⟨mem_univ _, by simpa using hy⟩, by simp⟩

end Erdos.P719.Cycle
