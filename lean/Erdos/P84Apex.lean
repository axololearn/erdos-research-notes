module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Range

/-! The projection cost on one path and the final scalar combination. -/
@[expose] public section
namespace Erdos.P84.Apex
open Finset

theorem endpoint (S F : Finset ℕ) (T H b : ℕ)
    (hi : ∀ x ∈ S, x ≤ T)
    (bad : (S.filter fun x => 2*H < T-x ∧ T-x ∉ F).card ≤ b) :
    S.card ≤ F.card + 2*H + 1 + b := by
  let Y := S.filter fun x => ¬(2*H < T-x ∧ T-x ∉ F)
  have bound : Y.card ≤ (F ∪ range (2*H+1)).card := by
    apply card_le_card_of_injOn (fun x => T-x)
    · intro x hx
      have hh := (mem_filter.mp hx).2
      apply mem_union.mpr
      by_cases h : T-x ∈ F
      · exact Or.inl h
      exact Or.inr (mem_range.mpr (Nat.lt_succ_of_le (Nat.le_of_not_gt (fun hg => hh ⟨hg,h⟩))))
    · intro x hx y hy e
      have xx := hi x (mem_filter.mp hx).1
      have yy := hi y (mem_filter.mp hy).1
      change T-x=T-y at e
      omega
  have both : (S.filter fun x => 2*H < T-x ∧ T-x ∉ F).card + Y.card = S.card :=
    card_filter_add_card_filter_not _
  have hu := card_union_le F (range (2*H+1))
  rw [card_range] at hu
  omega

/-- Cost is in thousandths of a bit and ignores the sublinear overhead. -/
theorem combine (n d r q j cost : ℕ) (size : n=d+r+q)
    (h1 : cost + 1000*j ≤ 1000*d)
    (h2 : cost ≤ 1000*r+2000*j)
    (h3 : cost ≤ 1000*r + 1241*j + 3000*q) :
    cost ≤ 615*n := by
  by_cases h : 775*n ≤ 10000*q <;> omega

end Erdos.P84.Apex
