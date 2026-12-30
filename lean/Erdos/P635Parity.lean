module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Tactic.Ring

/-! The parity obstruction to small interpolation error, after odd denominators
    have been cleared. The Lagrange coefficients and size estimates are on paper. -/
@[expose] public section
namespace Erdos.P635

open Finset

theorem odd_combination {ι : Type*} (s : Finset ι) (c v : ι → ℤ) (a b : ℤ) :
    ∃ k : ℤ, (2*a+1)*(2*b+1) + ∑ i ∈ s, (2*c i)*v i = 2*k+1 := by
  refine ⟨2*a*b+a+b+∑ i ∈ s, c i*v i, ?_⟩
  simp only [mul_assoc (2 : ℤ), ← mul_sum]
  ring

theorem odd_error {ι : Type*} (s : Finset ι) (c v : ι → ℤ) (a b : ℤ)
    (g : ℚ) (f : ι → ℚ)
    (exact_interp : (2*(a : ℚ)+1)*g + ∑ i ∈ s, (2*(c i : ℚ))*f i = 0) :
    (1 : ℚ) ≤ |(2*(a : ℚ)+1)*((2*(b : ℚ)+1)-g)| +
        ∑ i ∈ s, |(2*(c i : ℚ))*((v i : ℚ)-f i)| := by
  obtain ⟨k,hk⟩ := odd_combination s c v a b
  have h : (1 : ℤ) ≤ |2*k+1| := by
    rw [le_abs]
    omega
  have q : (1 : ℚ) ≤ |2*(k : ℚ)+1| := by exact_mod_cast h
  have qk : (2*(a : ℚ)+1)*(2*(b : ℚ)+1) + ∑ i ∈ s, (2*(c i : ℚ))*(v i : ℚ)
      = 2*(k : ℚ)+1 := by exact_mod_cast hk
  have e : (2*(a : ℚ)+1)*((2*(b : ℚ)+1)-g) +
      ∑ i ∈ s, (2*(c i : ℚ))*((v i : ℚ)-f i) = 2*(k : ℚ)+1 := by
    simp only [mul_sub, sum_sub_distrib]
    rw [← qk, ← sub_zero ((2*(a : ℚ)+1)*(2*(b : ℚ)+1) + ∑ i ∈ s, (2*(c i : ℚ))*(v i : ℚ))]
    rw [← exact_interp]
    ring
  rw [← e] at q
  exact q.trans ((abs_add_le _ _).trans (add_le_add le_rfl (abs_sum_le_sum_abs ..)))

end Erdos.P635
