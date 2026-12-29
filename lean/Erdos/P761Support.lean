module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Summing a local supporting inequality, including vertices lost by
pruning and the gaps at degrees different from the mean. -/
@[expose] public section
namespace Erdos.P761
open Finset

/-- Here `B` is the local expected excess, `D` the logarithmic cost,
`gap` the gap of the tangent line, `gain` any nonnegative part of the
gap that remains available in the pointwise inequality. -/
theorem support_sum {ι : Type*} (V : Finset ι) (b D B gap gain : ι → ℝ)
    {m n m' n' d a y s L : ℝ}
    (density : d*n ≤ 2*m) (prune : m-m' ≤ n-n') (lost : m' ≤ m)
    (hd : 0 ≤ d) (ha : 0 ≤ a)
    (coefficient : 2*L*y ≤ a*(d-2))
    (degrees : ∑ i ∈ V, b i = 2*m')
    (global : 2*m'*s + a*(2*m'-d*n') + (∑ i ∈ V, b i * gap i) ≤
      ∑ i ∈ V, b i * D i)
    (pointwise : ∀ i ∈ V, b i * D i ≤
      b i*s + L*(B i - b i*y) + b i*gap i - gain i) :
    2*m*L*y + (∑ i ∈ V, gain i) ≤ L*(∑ i ∈ V, B i) := by
  have cost := global.trans (sum_le_sum pointwise)
  rw [sum_sub_distrib, sum_add_distrib, sum_add_distrib,
      ← sum_mul, ← mul_sum, sum_sub_distrib, ← sum_mul, degrees] at cost
  have extra : (d-2)*(m-m') ≤ 2*m'-d*n' := by
    linarith only [density, mul_le_mul_of_nonneg_left prune hd]
  linarith only [cost, mul_le_mul_of_nonneg_left extra ha,
    mul_le_mul_of_nonneg_right coefficient (sub_nonneg.mpr lost)]

theorem support_bound {m L y gain total : ℝ} (hL : 0 < L) (hgain : 0 ≤ gain)
    (h : 2*m*L*y + gain ≤ L * total) : 2*m*y ≤ total := by
  apply le_of_mul_le_mul_left _ hL
  linarith

/-- The Hessian along the zero-sum plane at the symmetric point has
this sign after multiplication by the positive factor d(d-1)^2. -/
theorem hessian_sign {ι : Type*} (V : Finset ι) (x : ι → ℝ)
    {d : ℝ} (hd : 3 ≤ d) (hne : ∃ i ∈ V, x i ≠ 0) :
    (1 - (d-1)^2) * (∑ i ∈ V, x i ^ 2) < 0 := by
  apply mul_neg_of_neg_of_pos
  · nlinarith
  · obtain ⟨i, hi, hx⟩ := hne
    exact sum_pos' (fun i _ => sq_nonneg (x i)) ⟨i, hi, sq_pos_of_ne_zero hx⟩

end Erdos.P761
