module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.LinearCombination

/-! The estimate for windows and the exponent in the second interpolation. -/
@[expose] public section
namespace Erdos.P357Poly
open Finset

theorem window {ι : Type*} (s : Finset ι) (w g : ι → ℝ)
    (x y A : ℝ) (lo : ∀ i ∈ s, x ≤ g i) (hi : ∀ i ∈ s, g i ≤ y)
    (hxy : x ≤ y) (cost : ∑ i ∈ s, |w i| ≤ A) :
    |(∑ i ∈ s, w i * g i) - (∑ i ∈ s, w i) * x| ≤ A * (y-x) := by
  rw [sum_mul, ← sum_sub_distrib]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_right cost (sub_nonneg.mpr hxy))
  rw [sum_mul]
  apply sum_le_sum
  intro i h
  rw [← mul_sub, abs_mul, abs_of_nonneg (sub_nonneg.mpr (lo i h))]
  exact mul_le_mul_of_nonneg_left (by linarith [hi i h]) (abs_nonneg _)

theorem telescoping (x y X Y a b B t h g r : ℝ)
    (hx : X = B*a+x) (hy : Y = B*b+y) (hs : Y-X = t*g)
    (hk : b-a = h) (hr : h = t*r) :
    t * (g-B*r) = y-x := by
  linear_combination hy - hx - hs + B * hk + B * hr

theorem exponent (n k : ℤ) :
    k*(n+1)*(k*(n+1)-1) - k*k*n*(n+1) = k*(n+1)*(k-1) := by ring

theorem tally (d e : ℤ) (he : 2*e = d*(d-1)) :
    d + 2*(e+1) = d^2 + 2 := by linarith

end Erdos.P357Poly
