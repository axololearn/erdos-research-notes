module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-! Integer branch budgets after a convex comparison in the shifted prime cover problem. -/
@[expose] public section
namespace Erdos.P273Stair
open Finset

theorem convex_step (x y z t h : ℤ) (a : x ≤ y) (b : x ≤ z)
    (inc : y + z ≤ x + t) :
    0 ≤ max (t-h) 0 - max (y-h) 0 - max (z-h) 0 + max (x-h) 0 := by
  omega

/-- The signed weights need only be nonnegative on initial segments of W. -/
theorem layers {I : Type*} (s : Finset I) (W : I → ℕ) (v : I → ℤ) (h : ℕ)
    (lower : ∀ k < h, 0 ≤ ∑ i ∈ s, if W i ≤ k then v i else 0) :
    0 ≤ ∑ i ∈ s, v i * max ((h : ℤ) - (W i : ℤ)) 0 := by
  induction h with
  | zero =>
    simp
  | succ h ih =>
    have hx (i : I) : v i * max (((h+1 : ℕ) : ℤ) - (W i : ℤ)) 0 =
        v i * max ((h : ℤ) - (W i : ℤ)) 0 + (if W i ≤ h then v i else 0) := by
      have ee : max (((h+1 : ℕ) : ℤ) - (W i : ℤ)) 0 =
          max ((h : ℤ) - (W i : ℤ)) 0 + (if W i ≤ h then 1 else 0) := by split_ifs <;> omega
      rw [ee, mul_add]
      split <;> simp
    simp_rw [hx]
    rw [sum_add_distrib]
    exact add_nonneg (ih (fun k hk => lower k (by omega))) (lower h (by omega))

/-- Compare signed coefficients v,V using the summation by parts identity against B. -/
theorem signed_excess {I : Type*} (s : Finset I) (W : I → ℕ)
    (v V c C B : I → ℤ) (h : ℕ)
    (lower : ∀ k < h, 0 ≤ ∑ i ∈ s, if W i ≤ k then v i else 0)
    (caps : ∀ i ∈ s, c i ≤ C i) (increments : ∀ i ∈ s, 0 ≤ B i)
    (parts : (∑ i ∈ s, (V i - v i) * max ((W i : ℤ) - (h : ℤ)) 0)
      = ∑ i ∈ s, (C i - c i) * B i) :
    (∑ i ∈ s, v i * ((W i : ℤ) - (h : ℤ))) ≤ ∑ i ∈ s, V i * max ((W i : ℤ) - (h : ℤ)) 0 := by
  have good := layers s W v h lower
  have step (i : I) :
      v i * ((W i : ℤ) - (h : ℤ)) =
        v i * max ((W i : ℤ) - (h : ℤ)) 0 - v i * max ((h : ℤ) - (W i : ℤ)) 0 := by
    rw [← mul_sub]
    congr 1
    omega
  have pos : 0 ≤ ∑ i ∈ s, (V i - v i) * max ((W i : ℤ) - (h : ℤ)) 0 := by
    rw [parts]
    exact sum_nonneg (fun i hi => mul_nonneg (sub_nonneg.mpr (caps i hi)) (increments i hi))
  simp_rw [step]
  rw [sum_sub_distrib]
  simp_rw [sub_mul, sum_sub_distrib] at pos
  exact le_trans (sub_le_self _ good) (sub_nonneg.mp pos)

end Erdos.P273Stair
