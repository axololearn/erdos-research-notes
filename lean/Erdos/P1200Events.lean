module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Conditional error estimates in the abstract sieve. -/
@[expose] public section
namespace Erdos.P1200.Events
open Finset

theorem conditional {ι : Type*} (S : Finset ι) (m b : ι → ℝ)
    {x y : ℝ} (hx : 0 < x) (hb : ∀ i ∈ S, 0 ≤ b i)
    (single : |x-y| ≤ ∑ i ∈ S, |m i - y * b i|) :
    x * (∑ i ∈ S, |m i / x - b i|) ≤
       (1 + ∑ i ∈ S, b i) * (∑ i ∈ S, |m i - y * b i|) := by
  have point : ∀ i ∈ S, x * |m i / x - b i| ≤
      |m i - y * b i| + b i * |x-y| := by
    intro i hi
    have h : x * (m i / x - b i) = (m i - y * b i) - b i * (x-y) := by
      rw [mul_sub, mul_div_cancel₀ _ hx.ne']
      ring
    calc
      _ = |(m i - y * b i) - b i * (x-y)| := by
        rw [← h, abs_mul, abs_of_pos hx]
      _ ≤ _ := by
        simpa only [abs_mul, abs_of_nonneg (hb i hi)] using
          abs_sub (m i - y * b i) (b i * (x-y))
  have h := sum_le_sum point
  rw [← mul_sum, sum_add_distrib, ← sum_mul] at h
  rw [add_mul, one_mul]
  exact h.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left single (sum_nonneg hb)))

theorem mass {ι : Type*} (S : Finset ι) (x y err : ι → ℝ)
    {C : ℝ}
    (hs : ∀ i ∈ S, |x i - y i| ≤ err i)
    (val : ι → ℝ) (hc : ∀ i ∈ S, |val i| ≤ C) :
    |(∑ i ∈ S, x i * val i) - ∑ i ∈ S, y i * val i| ≤
      (∑ i ∈ S, err i) * C := by
  rw [← sum_sub_distrib, sum_mul]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum ?_)
  intro i hi
  rw [← sub_mul, abs_mul]
  exact mul_le_mul (hs i hi) (hc i hi) (abs_nonneg _)
    ((abs_nonneg _).trans (hs i hi))

end Erdos.P1200.Events
