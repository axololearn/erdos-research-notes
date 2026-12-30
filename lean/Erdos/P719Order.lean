module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Weighted minimum and the one-step deletion comparison for #719. -/

@[expose] public section
namespace Erdos.P719.Order
open Finset

noncomputable def score (r n t : ℝ) := max 0 (n - r*t)

theorem deletion (r n t : ℝ) (hr : 1 ≤ r) (hn : r < n)
    (ht : 0 ≤ t) (hl : t ≤ n-r) :
    (n-r)*(n-1)*score r n t ≤
        n * (t * score r (n-1) (t-1) + (n-r-t)*score r (n-1) t) := by
  have np : 0 ≤ n := by linarith
  have sp : 0 ≤ n - r - t := by linarith
  unfold score
  rcases le_total (n-r*t) 0 with h|h
  · rw [max_eq_left h, mul_zero]
    exact mul_nonneg np (add_nonneg (mul_nonneg ht (le_max_left _ _))
      (mul_nonneg sp (le_max_left _ _)))
  rw [max_eq_right h]
  calc
    _ ≤ n * (t * (n-1-r*(t-1)) + (n-r-t)*(n-1-r*t)) := by
      nlinarith [mul_nonneg (sq_nonneg r) ht]
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (add_le_add (mul_le_mul_of_nonneg_left (le_max_right _ _) ht)
        (mul_le_mul_of_nonneg_left (le_max_right _ _) sp)) np

variable {E : Type*}

theorem estimate (G U : Finset E) (hsub : G ⊆ U)
    (t : E → ℝ) (n r D m : ℝ) (hr : 0 ≤ r)
    (h : ∑ e ∈ G, t e ≤ n*m + D) :
    n * (G.card - r*m) ≤ (∑ e ∈ U, score r n (t e)) + r*D := by
  have hs : (∑ e ∈ G, (n - r*t e)) ≤ ∑ e ∈ U, score r n (t e) := by
    apply le_trans (b := ∑ e ∈ G, score r n (t e))
    · exact sum_le_sum fun _ _ => le_max_right _ _
    exact sum_le_sum_of_subset_of_nonneg hsub fun _ _ _ => le_max_left _ _
  rw [sum_sub_distrib, ← mul_sum, sum_const, nsmul_eq_mul] at hs
  linarith [mul_le_mul_of_nonneg_left h hr]

theorem conclusion (G U : Finset E) (hsub : G ⊆ U)
    (t : E → ℝ) (n r D m T : ℝ) (hn : 0 < n) (hr : 0 ≤ r)
    (h : ∑ e ∈ G, t e ≤ n*m + D)
    (hD : 29*r*D ≤ n * U.card)
    (hmargin : 29*(∑ e ∈ U, score r n (t e)) + n * U.card < 29*n*T) :
    (G.card : ℝ) - r*m < T := by
  exact lt_of_mul_lt_mul_left
    (show n * (G.card - r*m) < n*T by
      linarith [estimate G U hsub t n r D m hr h]) (le_of_lt hn)

end Erdos.P719.Order
