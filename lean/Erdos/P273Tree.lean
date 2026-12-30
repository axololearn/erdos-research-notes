module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-! Integer branch budgets after a convex comparison in the shifted prime cover problem. -/
@[expose] public section
namespace Erdos.P273Tree
open Finset

theorem trim (m h x : ℕ) :
    m-h ≤ min (m-h) (m-x) + (x-h) := by omega

theorem survive {α β : Type*} (Y : Finset α) (R : Finset β)
    (x : α → ℕ) (y : β → ℕ) (m h : ℕ)
    (cmp : ∑ i ∈ Y, (x i-h) ≤ ∑ i ∈ R, (y i-h)) :
    Y.card * (m-h) - ∑ i ∈ R, (y i-h) ≤
      ∑ i ∈ Y, min (m-h) (m-x i) := by
  have t := sum_le_sum (s := Y) (fun i _ => trim m h (x i))
  rw [sum_add_distrib, sum_const, smul_eq_mul] at t
  omega

theorem excess {α : Type*} (S : Finset α) (f : α → ℕ) (h : ℕ)
    (high : ∀ i ∈ S, h ≤ f i) :
    (∑ i ∈ S, (f i-h)) + S.card*h = ∑ i ∈ S, f i := by
  have eq := sum_congr (s₁ := S) (s₂ := S) rfl
    (fun i hi => Nat.sub_add_cancel (high i hi))
  rw [sum_add_distrib, sum_const, smul_eq_mul] at eq
  exact eq

theorem cost {S m h A C : ℕ} (hh : h ≤ m) (ha : A ≤ S) (hc : A*h ≤ C) :
    S*(m-h)-(C-A*h) = S*(m-h)+h*A-C ∧ S*(m-h)+h*A ≤ S*m := by
  have aux := Nat.mul_le_mul_right h ha
  have e : S*(m-h)+S*h = S*m := by
    rw [← Nat.mul_add, Nat.sub_add_cancel hh]
  rw [Nat.mul_comm h]
  omega

theorem tail {S k p M : ℕ} (many : k < p) (supply : S*(p-k) > k*M)
    (spent : S*p ≤ k*(M+S)) : False := by
  have eq : S*(p-k)+S*k = S*p := by
    rw [← Nat.mul_add, Nat.sub_add_cancel (Nat.le_of_lt many)]
  rw [Nat.mul_add, Nat.mul_comm k S] at spent
  omega

end Erdos.P273Tree
