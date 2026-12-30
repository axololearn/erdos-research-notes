module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Averaging and charges for the clipped Shearer estimate. -/
@[expose] public section
namespace Erdos.P719.Slope
open Finset

theorem step {ι : Type*} (V : Finset ι) (degree L J : ι → ℝ)
    (n d B c f g a : ℝ)
    (hn : (V.card : ℝ) = n) (pos : 0 < n)
    (degrees : ∑ v ∈ V, degree v = n*d)
    (loss : n*d^2 ≤ ∑ v ∈ V, (L v + J v))
    (extra : ∀ v ∈ V, 0 ≤ J v)
    (slope : g ≤ 0) (clip : -2*g ≤ c)
    (ode : (d+1)*f+(d^2-d)*g ≤ 1)
    (ind : ∀ v ∈ V,
      1+(n-1-degree v)*(f-d*g)+(n*d-2*L v)*g-(B-J v)*c ≤ a) :
    n*f-B*c ≤ a := by
  apply le_of_mul_le_mul_left _ pos
  have h := sum_le_sum ind
  simp only [sum_add_distrib, sum_sub_distrib, ← sum_mul,
    sum_const,nsmul_eq_mul,hn,degrees] at h
  rw [← mul_sum] at h
  rw [sum_add_distrib] at loss
  linarith only [h, mul_le_mul_of_nonneg_left ode pos.le,
    mul_le_mul_of_nonneg_left loss (neg_nonneg.mpr slope),
    mul_le_mul_of_nonneg_right clip (sum_nonneg extra)]

theorem budget (r v N b s t g h c a m z : ℝ)
    (pos : 0 < m) (wc : 0 ≤ c) (gain : 0 ≤ g - r*h*c/2)
    (red : 2*b ≤ r*N*s)
    (extra : 2*t ≤ r*N*z)
    (charges : 3*s/2 + z = h)
    (ind : N*g - (3*b/2 + t)*c ≤ a) (upper : a ≤ m)
    (size : r*v*m ≤ N) :
    r*v * (g - r*h*c/2) ≤ 1 := by
  apply le_of_mul_le_mul_left _ pos
  linarith only [mul_le_mul_of_nonneg_right red wc,
    mul_le_mul_of_nonneg_right extra wc, ind, upper, mul_le_mul_of_nonneg_right size gain,
    congrArg (fun v => r*N*v*c) charges]

theorem net :
    (12288 - 6 : ℝ)*(1.24407/12288) - 0.002992 - 1/32
      - 0.178608 - 0.008722 - 0.017407 > 1.004 := by
  norm_num

end Erdos.P719.Slope
