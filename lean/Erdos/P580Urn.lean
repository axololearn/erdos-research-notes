module
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith

/-! Finite deterministic steps in notes/580/dos-urnas.md. The probability
space and the exponential and hypergeometric bounds remain external. -/
@[expose] public section
namespace Erdos.P580
open Finset

/-- For each high row x, Z contains precisely those high labels not
adjacent to x. Rows in B have fewer than t neighbours in Z. -/
theorem bad_rows {α : Type} [DecidableEq α] (Z B : Finset α)
    (N : α → Finset α) {D t : ℕ}
    (bad : ∀ y ∈ B, #(Z ∩ N y) < t)
    (lost : ∀ v ∈ Z, #(B.filter (fun y => v ∉ N y)) ≤ D) :
    #B * (#Z + 1 - t) ≤ #Z * D := by
  have lo (y) (hy : y ∈ B) : #Z + 1 - t ≤ #(Z.filter fun v => v ∉ N y) := by
    have eq : #(Z.filter fun v => v ∈ N y) = #(Z ∩ N y) := by
      congr 1
    have h := card_filter_add_card_filter_not (s := Z) (fun v => v ∈ N y)
    have := bad y hy
    omega
  have sw : (∑ y ∈ B, #(Z.filter fun v => v ∉ N y)) =
      ∑ v ∈ Z, #(B.filter fun y => v ∉ N y) := by
    simp only [card_filter]
    rw [sum_comm]
  have b := (sum_le_sum lo).trans (sw.le.trans (sum_le_sum lost))
  simpa using b

/-- Lower bound on the probability of drawing a mark, with the ratios
cross-multiplied. The real options are M marked and U unmarked. -/
theorem mark_chance {M U t h j i : ℕ}
    (marked : t ≤ M + j) (unmarked : U + i ≤ h + j)
    (steps : j ≤ i) :
    (t-j)*(M+U) ≤ M*((t-j)+(h-(i-j))) := by
  have hm : t-j ≤ M := by omega
  have hu : U ≤ h-(i-j) := by omega
  have := Nat.mul_le_mul hm hu
  nlinarith

/-- At a first failed batch of l images, Ω counts occupied positions,
j those outside the failing row, and i the previous useful draws. If
at least R useful parents were secured, the completed urn count J is
strictly below the total demand m less the row degree h. -/
theorem failed_batch {Ω j i l R m h J : ℕ}
    (free : Ω + l + (R-i) ≤ m) (outside : j ≤ Ω)
    (fail : h < (Ω-j) + l)
    (dom : J ≤ j + (R-i)) : J+h < m := by omega

/-- Worst-case integral threshold after applying forest packing. -/
theorem tail_index {s ell k h m D J : ℕ}
    (d : k ≤ h + D) (ord : m+ell=k) (charges : s ≤ ell)
    (pack : k+6 ≤ 3*D+s)
    (miss : J+h < m) :
    k+7+J ≤ 4*D := by omega

end Erdos.P580
