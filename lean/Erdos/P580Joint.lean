module
public import Erdos.P580Cycle

/-! Joint assignment and counting in notes/580/varios-libres.md.
The exceptional sets and graph-theoretic incidence bounds are supplied
by the paper. -/
@[expose] public section
namespace Erdos.P580
open Finset
variable {α : Type} [DecidableEq α]

/-- There is a single second slot with at most one exception. A vertex
incident to the parent may be given an empty exceptional set. -/
theorem joint_slot (B P : Finset α) (A E : α → Finset α)
    {D s k : ℕ} (deg : 3*D ≤ k) (first : k ≤ #B + D)
    (free : s+4 ≤ 2 * #P)
    (links : (∑ y ∈ B, #(A y)) + 4 ≤ 2*D + s)
    (exc : ∀ y ∈ B, #(P ∩ E y) < #(A y)) :
    ∃ x ∈ P, #(B.filter (fun y => x ∈ E y)) ≤ 1 := by
  by_contra h
  have lower : ∀ x ∈ P, 2 ≤ #(B.filter (fun y => x ∈ E y)) := by
    intro x hx
    exact Nat.lt_of_not_ge (fun e => h ⟨x,hx,e⟩)
  have l := sum_le_sum lower
  have sw : (∑ x ∈ P, #(B.filter fun y => x ∈ E y)) =
      ∑ y ∈ B, #(P ∩ E y) := by
    have eq (y : α) : #(P ∩ E y) = #(P.filter fun x => x ∈ E y) := by
      congr 1
    simp only [eq,card_filter]
    rw [sum_comm]
  rw [sw, sum_const, nsmul_eq_mul] at l
  have u := sum_le_sum (s := B) (fun y hy =>
    show #(P ∩ E y)+1 ≤ #(A y) from exc y hy)
  rw [sum_add_distrib, sum_const, nsmul_eq_mul, mul_one] at u
  simp only [Nat.cast_id] at l u
  omega

/-- Arithmetic from the two incidence counts. -/
theorem joint_bound {k D b L s inc : ℕ}
    (start : k ≤ b+D) (over : L+b+4 ≤ 2*D+s)
    (lo : b ≤ inc+s+1) (hi : inc+1 ≤ D+L)
    (three : k+s+1 ≤ 4*D) :
    2*k+4 ≤ 5*D+2*s ∧ 4*k+6 ≤ 13*D := by omega
end Erdos.P580
