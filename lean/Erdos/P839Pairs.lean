module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Finite second moment and the two changes of variables in the return argument. -/
@[expose] public section
namespace Erdos.P839.Pairs
open Finset

theorem centered {ι α : Type*} [DecidableEq ι] (S : Finset ι) (X : Finset α)
    (failure : Finset α) (w : α → ℝ) (z : ι → α → ℝ) {e m t : ℝ}
    (hw : ∀ x ∈ X, 0 ≤ w x) (hsub : failure ⊆ X)
    (hf : ∀ x ∈ failure, m*t^2 ≤ -(∑ i ∈ S, z i x))
    (ht : 0 ≤ m) (he : 0 ≤ e)
    (hd : ∑ i ∈ S, ∑ x ∈ X, w x * z i x ^ 2 ≤ m)
    (hc : ∀ i ∈ S, ∀ j ∈ S, i ≠ j →
      ∑ x ∈ X, w x * z i x * z j x ≤ e) :
    (∑ x ∈ failure, w x) * (m*t^2)^2 ≤ m + S.card^2*e := by
  calc
    _ ≤ ∑ x ∈ failure, w x * (∑ i ∈ S, z i x)^2 := by
      rw [sum_mul]
      apply sum_le_sum
      intro x hx
      apply mul_le_mul_of_nonneg_left _ (hw x (hsub hx))
      have h := pow_le_pow_left₀ (mul_nonneg ht (sq_nonneg t)) (hf x hx) 2
      simpa using h
    _ ≤ ∑ x ∈ X, w x * (∑ i ∈ S, z i x)^2 :=
      sum_le_sum_of_subset_of_nonneg hsub fun x hx _ => mul_nonneg (hw x hx) (sq_nonneg _)
    _ = ∑ i ∈ S, ∑ j ∈ S, ∑ x ∈ X, w x * z i x * z j x := by
      simp only [sq, ← mul_assoc, mul_sum, sum_mul]
      rw [sum_comm]
      conv_rhs => rw [sum_comm]
      exact sum_congr rfl fun _ _ => sum_comm
    _ ≤ ∑ i ∈ S, ∑ j ∈ S, ((if i = j then ∑ x ∈ X, w x * z i x ^ 2 else 0) + e) := by
      refine sum_le_sum fun i hi => sum_le_sum fun j hj => ?_
      by_cases h : i = j
      · subst j
        simp [sq, ← mul_assoc, he]
      · simpa [h] using hc i hi j hj h
    _ ≤ _ := by
      simp [sum_add_distrib, sum_ite_eq]
      nlinarith

theorem first_move (P R n a : ℤ) :
    a*R*n - P*(P*R*n) = (a-P^2)*R*n := by ring

theorem second_move (P R n a u : ℤ) :
    (a-P^2)*R*(n+u) + P*(2*P*R*n) =
    P^2*R*(n-u) + a*R*(n+u) := by ring

theorem diagonals {n m u : ℤ} (hu : 0 < u) (hne : n ≠ m)
    (hp : n ≠ m+u) (hn : m ≠ n+u) :
    n-u ≠ n ∧ m-u ≠ m ∧ n-u ≠ m-u ∧ n-u ≠ m ∧ n ≠ m-u := by omega

end Erdos.P839.Pairs
