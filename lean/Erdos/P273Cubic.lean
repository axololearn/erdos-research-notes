module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

@[expose] public section
namespace Erdos.P273Cubic

theorem cost (x : ℝ) (hx : 0 ≤ x) :
    3/2 * max (x - 1/3) 0 ≤ 2*x^3 := by
  rcases le_total (x - 1/3) 0 with h|h
  · rw [max_eq_right h, mul_zero]
    positivity
  · rw [max_eq_left h]
    nlinarith [mul_nonneg (sq_nonneg (2*x-1)) (show 0 ≤ x+1 by linarith)]

theorem factor (p : ℝ) (hp : 2000 ≤ p) :
    3/2 * (7*p^2-2*p+1)*p ≤ 11*(p-1)^3 := by
  nlinarith [mul_le_mul_of_nonneg_right hp (sq_nonneg p)]

theorem next (p a b c : ℝ) (hp : 1 ≤ p) (ha : a ≤ b)
    (hc : b + 11*b/p + 1/(p-1)^3 ≤ c) : a*(1+11/p) + 1/(p-1)^3 ≤ c := by
  have h := mul_le_mul_of_nonneg_right ha (show 0 ≤ 1+11/p by
    have : 0 < p := by linarith
    positivity)
  apply le_trans _ hc
  rw [show b + 11*b/p = b * (1+11/p) by ring]
  exact add_le_add_left h _

end Erdos.P273Cubic
