module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Finite threshold counting in the triangle argument of Erdős 1146. -/
@[expose] public section
namespace Erdos.P1146.Thresholds
open Finset

/-- A section of each triangle contributes over a set of threshold strips.
    The two rank functions are counted by threshold maxima of bases. -/
theorem strips {ι κ : Type*} (S : Finset ι) (T : Finset κ)
    (g : ι → κ → ℝ) (U V r : κ → ℝ) (c A B M : ℝ)
    (mass : ∀ i ∈ S, c ≤ ∑ t ∈ T, g i t)
    (rank : ∀ t ∈ T, (∑ i ∈ S, g i t) ≤ U t + V t - r t)
    (wx : ∑ t ∈ T, U t ≤ A)
    (wz : ∑ t ∈ T, V t ≤ B)
    (budget : A + B ≤ M + ∑ t ∈ T, r t) :
    S.card * c ≤ M := by
  have h := sum_le_sum mass
  rw [sum_const, nsmul_eq_mul, sum_comm (f := fun i t => g i t)] at h
  have h' := sum_le_sum rank
  rw [sum_sub_distrib, sum_add_distrib] at h'
  linarith only [h, h', wx, wz, budget]

/-- Every sufficiently long diagonal slice has distinct starting coordinates. -/
theorem separated (x y u v t s : ℝ)
    (h₁ : t + s ≤ x + y) (h₂ : t + s ≤ u + v)
    (disjoint : -x + (x + y - t) ≤ -u ∨ -u + (u + v - t) ≤ -x) :
    s ≤ |x - u| := by
  rcases disjoint with a | a
  · exact le_trans (by linarith : s ≤ x - u) (le_abs_self _)
  · exact le_trans (by linarith : s ≤ -(x - u)) (neg_le_abs _)

/-- Savings from the three maximum-weight bases after removing one root at each place. -/
theorem product_gap {K b P W : ℝ} (hk : 2 ≤ K) (hb : 0 ≤ b)
    (roots : P ≤ (2*K+2)*b) (cost : 5*K*b ≤ W) :
    P - W ≤ -(K*b) := by
  nlinarith

end Erdos.P1146.Thresholds
