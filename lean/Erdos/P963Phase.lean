module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Separation and budget for consecutive phases in one dimension. -/
@[expose] public section
namespace Erdos.P963Phase
open Finset

theorem parity (r s a b : ℤ) :
    let k := (2*r+1)*(2*b+1) - (2*s)*(2*a+1)
    1 ≤ k ∨ k ≤ -1 := by
  dsimp
  have ident : (2*r+1)*(2*b+1) - (2*s)*(2*a+1) =
      2 * (2*r*b+r+b-2*s*a-s) + 1 := by ring
  rw [ident]
  omega

theorem pair (w v a b θ x y u z C : ℝ)
    (hw : 0 ≤ w) (hv : 0 ≤ v) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (sep : 1 ≤ w*b-v*a ∨ w*b-v*a ≤ -1)
    (h₀ : -(u*x) ≤ w*θ-a ∧ w*θ-a ≤ u*x)
    (h₁ : -(z*y) ≤ v*θ-b ∧ v*θ-b ≤ z*y)
    (h₂ : v*u ≤ 4*C) (h₃ : w*z ≤ 4*C) :
    1 ≤ 4*C*(x+y) := by
  have ax := mul_le_mul_of_nonneg_right h₂ hx
  have ay := mul_le_mul_of_nonneg_right h₃ hy
  rcases sep with p|p
  · linarith only [p,ax,ay,mul_le_mul_of_nonneg_left h₀.2 hv,
      mul_le_mul_of_nonneg_left h₁.1 hw]
  · linarith only [p,ax,ay,mul_le_mul_of_nonneg_left h₀.1 hv,
      mul_le_mul_of_nonneg_left h₁.2 hw]

theorem total {ι : Type*} (s : Finset ι) (x y : ι → ℝ) (C : ℝ)
    (hc : 0 ≤ C) (budget : ∑ i ∈ s, (x i + y i) ≤ 2)
    (cost : ∀ i ∈ s, 1 ≤ 4*C*(x i+y i)) :
    (s.card : ℝ) ≤ 8*C := by
  have hs := sum_le_sum cost
  rw [sum_const,nsmul_eq_mul,mul_one,← mul_sum] at hs
  nlinarith [mul_le_mul_of_nonneg_left budget hc]

end Erdos.P963Phase
