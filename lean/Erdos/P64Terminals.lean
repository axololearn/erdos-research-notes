module
public import Erdos.P64Peeling

/-! Finite accounting for marked and free slots. -/
@[expose] public section
namespace Erdos.P64
open Finset

theorem root_budget {Z F M outside : ℝ}
    (z : 0 ≤ Z) (mk : M ≤ 2.3)
    (identity : M+F = 2*Z+1-(Z-1)/(27/50)-outside)
    (contacts : outside ≤ 0.145*(Z+2)) : 1/5 < F := by
  linarith

/-- Cost of the two smaller sparse graphs if their common vertices are charged twice. -/
theorem split_density {e a b second first n x y total S C : ℝ}
    (c : 0 ≤ C) (covered : e ≤ first+second)
    (f : first ≤ C*(a-x/2)) (s : second ≤ C*(b-y/2))
    (split : a+b = n+S) (small : 2*S ≤ x+y-total) :
    e ≤ C*(n-total/2) := by
  have le : a-x/2+(b-y/2) ≤ n-total/2 := by linarith
  linarith only [covered, f, s, mul_le_mul_of_nonneg_left le c]

/-- w i is the square root of the piece size. W bounds all the w i. -/
theorem terminal_bound {ι : Type*} (I : Finset ι) (w free : ι → ℝ)
    (active : ι → Prop) [DecidablePred active]
    {W b g x : ℝ} (k : ℕ) (capacity : ℕ → ℝ) (C : ℝ)
    (wn : 0 ≤ W) (nonneg : ∀ i ∈ I, 0 ≤ w i)
    (limit : ∀ i ∈ I, w i ≤ W)
    (fl : ∀ i ∈ I, 0 ≤ free i)
    (localBound : ∀ i ∈ I, ¬ active i → w i ≤ 10*free i)
    (cost : ∑ i ∈ I, free i ≤ 30*b+(∑ i ∈ I, w i)/20)
    (choices : (∑ i ∈ I, if active i then (1:ℝ) else 0) ≤ ∑ d ∈ range k, capacity d)
    (cap : ∀ d ∈ range k, capacity d ≤ C*x)
    (order : g ≤ x+3*(∑ i ∈ I, (w i)^2)+30*b) :
    g ≤ x+30*b+1800*W*b+6*W^2*k*C*x := by
  have atoms : ∀ i ∈ I, w i ≤ 10*free i + W*(if active i then (1:ℝ) else 0) := by
    intro i hi
    by_cases h : active i
    · rw [ite_eq_left h]
      linarith only [limit i hi, fl i hi]
    · rw [ite_eq_right h, mul_zero, add_zero]
      exact localBound i hi h
  have add := sum_le_sum atoms
  rw [sum_add_distrib, ← mul_sum, ← mul_sum] at add
  have edges := choices.trans (sum_le_sum cap)
  rw [sum_const, card_range, nsmul_eq_mul] at edges
  have all : (∑ i ∈ I, w i) ≤ 600*b+2*W*k*C*x := by
    linarith only [cost, add, mul_le_mul_of_nonneg_left edges wn]
  have sq : ∀ i ∈ I, (w i)^2 ≤ W*w i := by
    intro i hi
    rw [sq]
    exact mul_le_mul_of_nonneg_right (limit i hi) (nonneg i hi)
  have total := sum_le_sum sq
  rw [← mul_sum] at total
  linarith only [order, total, mul_le_mul_of_nonneg_left all wn]

end Erdos.P64
