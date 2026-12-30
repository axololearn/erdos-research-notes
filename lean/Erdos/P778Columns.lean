module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! The one-column estimate, the Hall descent and the terminal comparison. -/
@[expose] public section
namespace Erdos.P778.Columns
open Finset

theorem incidence {r U red blue first : ℝ}
    (total : red + blue + first = r*U)
    (pair : blue ≤ red) (one : first ≤ U) :
    (r-1)*U ≤ 2*red := by linarith

theorem contract {ι : Type*} (J : Finset ι) (w f m : ι → ℝ) {r c : ℝ}
    (chord : ∀ j ∈ J, f j ≤ w j - c*(m j*w j)) (pos : 0 ≤ c)
    (gain : (r-1)*(∑ j ∈ J, w j) ≤ 2*(∑ j ∈ J, m j*w j)) :
    ∑ j ∈ J, f j ≤ (1 - c*(r-1)/2)*(∑ j ∈ J, w j) := by
  have h := sum_le_sum chord
  rw [sum_sub_distrib, ← mul_sum] at h
  linarith only [h, mul_le_mul_of_nonneg_left gain pos]

theorem hallStep {p q a b : ℕ} (gap : q < p)
    (red : p + q ≤ 2*(a+(q-b))) (priority : 2*b ≤ q) :
    b < a ∧ (q > 0 → b < q) ∧ p-q ≤ 2*(a-b) := by omega

theorem sameColumn {D r extra : ℕ} (even : D = r+(r-1)+(2*extra+1))
    (hr : 0 < r) : D < 2*(r+extra+1) := by omega

theorem parityFinish {n red blue : ℕ} (total : red+blue = 2*n)
    (response : blue ≤ red+1) : blue ≤ red := by omega

theorem opposite {a b m t : ℤ} (joint : (0 ≤ t ∧ 2 ≤ a+b) ∨ (1 ≤ t ∧ 0 ≤ a+b)) :
    0 < (m+a) + (2*t-m+b) := by omega

theorem ordinary {a b m t K B : ℤ} (hi : 1 ≤ a)
    (hj : -(B+K) ≤ b) (load : B+K ≤ 2*t) :
    0 < (m+a)+(2*t-m+b) := by omega

theorem column {a b m : ℤ} (hi : 1 ≤ a) (hj : 1-m ≤ b) :
    0 < (m+a)+b := by omega

end Erdos.P778.Columns
