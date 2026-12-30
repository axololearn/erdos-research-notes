module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Two finite sum steps for the conditional variances of the sieve in #1210. -/
@[expose] public section
namespace Erdos.P1210Variance
open Finset

variable {I J : Type*} [Fintype I] [Fintype J]

/-- Each sample can use its own rectangles in the two decompositions. -/
theorem nodes (f : I → J → ℝ) (s : I → Finset J)
    (A B L : ℝ) (weight : J → ℝ) (hA : 0 ≤ A) (hL : 0 ≤ L)
    (h : ∀ i, ((s i).card : ℝ) ≤ L)
    (bound : ∀ j, ∑ i, (f i j)^2 ≤ A * weight j)
    (overlap : ∑ j, weight j ≤ B) :
    ∑ i, (∑ j ∈ s i, f i j)^2 ≤ L * (A * B) := by
  have hs (i : I) : (∑ j ∈ s i, f i j)^2 ≤ L * ∑ j, (f i j)^2 := by
    have hc := sum_mul_sq_le_sq_mul_sq (s i) (fun _ => (1:ℝ)) (f i)
    simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at hc
    refine hc.trans (mul_le_mul (h i) ?_ (sum_nonneg (fun j _ => sq_nonneg _)) hL)
    exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun j _ _ => sq_nonneg _)
  refine (sum_le_sum (fun i _ => hs i)).trans ?_
  rw [← mul_sum, sum_comm (s := univ) (t := univ)]
  apply mul_le_mul_of_nonneg_left _ hL
  exact (sum_le_sum (fun j _ => bound j)).trans
    (by rw [← mul_sum]; exact mul_le_mul_of_nonneg_left overlap hA)

/-- No stochastic independence between the choices at different steps is used. -/
theorem choices (n : I → ℕ) (a w : (i : I) → Fin (n i) → ℝ)
    (u v : I → ℝ) (hv : ∀ i, v i ≠ 0)
    (hw : ∀ i j, 0 ≤ w i j) (norm : ∀ i, ∑ j, w i j = 1)
    (cap : ∀ i j, (v i)^2 * w i j ≤ (u i)^2) :
    (∑ i, ∑ j, w i j * a i j)^2 ≤
      (∑ i, ((v i)⁻¹)^2) * ∑ i, (u i)^2 * ∑ j, (a i j)^2 := by
  let e (i : I) := ∑ j, w i j * a i j
  have hs (i : I) : (v i * e i)^2 ≤ (u i)^2 * ∑ j, (a i j)^2 := by
    have nn : 0 ≤ ∑ j, (w i j * (a i j)^2 - 2 * e i * (w i j * a i j)
        + w i j * (e i)^2) := by
      apply sum_nonneg
      intro j _
      nlinarith only [mul_nonneg (hw i j) (sq_nonneg (a i j - e i))]
    rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, ← sum_mul, norm, one_mul] at nn
    have ce : e i ^ 2 ≤ ∑ j, w i j * (a i j)^2 := by
      change 0 ≤ (∑ j, w i j * (a i j)^2) - 2 * e i * e i + (e i)^2 at nn
      nlinarith only [nn]
    rw [mul_pow]
    refine (mul_le_mul_of_nonneg_left ce (sq_nonneg (v i))).trans ?_
    rw [mul_sum, mul_sum]
    apply sum_le_sum
    intro j _
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (cap i j) (sq_nonneg _)
  have hc := sum_mul_sq_le_sq_mul_sq univ (fun i => (v i)⁻¹) (fun i => v i * e i)
  simp only [← mul_assoc, inv_mul_cancel₀ (hv _), one_mul] at hc
  exact hc.trans (mul_le_mul_of_nonneg_left (sum_le_sum fun i _ => hs i)
    (sum_nonneg fun i _ => sq_nonneg _))

end Erdos.P1210Variance
