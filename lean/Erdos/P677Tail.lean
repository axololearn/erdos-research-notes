module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity

/-! Summing the signed cut and using a cleared integer difference for problem 677. -/
@[expose] public section
namespace Erdos.P677Tail
open Finset

theorem abel (w s : ℕ → ℝ) (n : ℕ) :
    ∑ i ∈ range n, (s (i+1) - s i)*w i =
      (∑ i ∈ range n, s (i+1) * (w i - w (i+1))) +
      s n * w n - s 0 * w 0 := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih, sum_range_succ]; ring

theorem signs (w s : ℕ → ℝ) (d : ℝ) (n : ℕ) (hn : 0 < n)
    (h0 : s 0 = 0) (h1 : 0 < s 1) (hd : ∀ i ≤ n, s i ≤ d)
    (hs : ∀ i ≤ n, 0 ≤ s i) (hw : ∀ i < n, w (i+1) < w i) (last : w n = 0) :
    0 < ∑ i ∈ range n, (s (i+1) - s i)*w i ∧
        (∑ i ∈ range n, (s (i+1) - s i)*w i) ≤ d*w 0 := by
  rw [abel,last,h0,zero_mul,mul_zero,sub_zero,add_zero]
  constructor
  · refine sum_pos' ?_ ⟨0,mem_range.mpr hn,?_⟩
    · intro i hi
      exact mul_nonneg (hs _ (mem_range.mp hi)) (sub_nonneg.mpr (hw _ (mem_range.mp hi)).le)
    · exact mul_pos h1 (sub_pos.mpr (hw 0 hn))
  · calc
      _ ≤ ∑ i ∈ range n, d * (w i - w (i+1)) := by
        apply sum_le_sum
        intro i hi
        exact mul_le_mul_of_nonneg_right (hd _ (mem_range.mp hi)) (sub_nonneg.mpr
          (hw _ (mem_range.mp hi)).le)
      _ = _ := by
        rw [← mul_sum, sum_range_sub', last, sub_zero]

theorem difference (A B D V U f g p q : ℝ)
    (hA : 0 < A) (hB : A < B) (hD : 0 < D) (hV : 0 < V) (hU : V < U)
    (hp : p = f + U) (hq : q = g + V) (hid : A*g = B*f) (hz : ∃ i : ℤ,
       D*(B*p-A*q) = i) : 1 < D*B*U := by
  obtain ⟨i,hi⟩ := hz
  have h : D*(B*p-A*q) = D*(B*U-A*V) := by rw [hp,hq]; linear_combination -D*hid
  have hpos : 0 < D*(B*p-A*q) := by
    rw [h]
    exact mul_pos hD (sub_pos.mpr (mul_lt_mul hB hU.le hV (hA.trans hB).le))
  have h1 : (1:ℝ) ≤ D*(B*p-A*q) := by
    rw [hi] at hpos ⊢
    have hp' : 0 < i := by exact_mod_cast hpos
    have h1' : 1 ≤ i := hp'
    exact_mod_cast h1'
  rw [h] at h1
  linarith only [h1, show 0 < D*A*V by positivity]

end Erdos.P677Tail
