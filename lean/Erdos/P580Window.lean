module
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith

/-! Double counting complete marked blocks of a cyclic traversal.
The construction of the traversal and its connectedness remain external. -/
@[expose] public section
namespace Erdos.P580
open Finset
variable {α β : Type} [DecidableEq β]

/-- W indexes windows. C indexes marks. Every mark occurs completely
in at least w minus its degree d windows. -/
theorem many_blocks {k w q : ℕ} (W : Finset α) (C : Finset β)
    (d : β → ℕ) (V : α → Finset β)
    (inside : ∀ x ∈ W, V x ⊆ C)
    (starts : ∀ y ∈ C, w ≤ #(W.filter fun x => y ∈ V x) + d y)
    (deg : (∑ y ∈ C, d y) ≤ k) (cycle : #W ≤ 3*k)
    (kp : 0 < k) (qp : 0 < q)
    (band : (59*k ≤ 360 * #C ∧ 119*q ≤ w) ∨
      (63*q ≤ #C ∧ 3*k ≤ 10*w)) :
    ∃ x ∈ W, 6*q-1 ≤ #(V x) := by
  by_contra! short
  have swap : (∑ y ∈ C, #(W.filter fun x => y ∈ V x)) =
      ∑ x ∈ W, #(V x) := by
    simp only [card_filter]
    rw [sum_comm]
    apply sum_congr rfl
    intro x hx
    rw [← card_filter]
    congr 1
    ext y
    simp only [mem_filter]
    exact ⟨fun h => h.2, fun h => ⟨inside x hx h,h⟩⟩
  have lo := sum_le_sum (s := C) starts
  rw [sum_add_distrib, swap] at lo
  simp at lo
  have hi : (∑ x ∈ W, #(V x)) ≤ #W * (6*q-2) := by
    have h (x) (hx : x ∈ W) : #(V x) ≤ 6*q-2 := by
      have := short x hx
      omega
    simpa using sum_le_sum h
  have mul := Nat.mul_le_mul_right (6*q-2) cycle
  have aux : 6*q-2+2 = 6*q := by omega
  have adj := congrArg (fun t : ℕ => k*t) aux
  rcases band with ⟨a,b⟩|⟨a,b⟩
  · have mc := Nat.mul_le_mul a b
    nlinarith
  · have mc := Nat.mul_le_mul a b
    nlinarith

end Erdos.P580
