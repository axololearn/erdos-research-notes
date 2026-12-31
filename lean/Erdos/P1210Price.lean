module
public import Erdos.P461Project

/-! Summation by parts and the contraction in the comparison of sieve denominators. -/
@[expose] public section
namespace Erdos.P1210Price
open Finset

theorem parts (n : ℕ) (b H : ℕ → ℝ) :
    b n * H (n+1) + ∑ i ∈ range n, (b i - b (i+1)) * H (i+1) =
      b 0 * H 0 + ∑ i ∈ range (n+1), b i * (H (i+1)- H i) := by
  induction n with
  | zero => simp; ring
  | succ n ih =>
    rw [sum_range_succ, sum_range_succ (n := n+1)]
    linarith

theorem absorb (D e c : ℝ) (he : 0 ≤ e) (hc : 0 ≤ c) (hl : c < 1)
    (h : D ≤ max e (c * D + e)) : D ≤ e / (1-c) := by
  rw [le_div_iff₀ (by linarith : 0 < 1-c)]
  rcases le_max_iff.mp h with A | A
  · have B := mul_le_mul_of_nonneg_right A (show 0 ≤ 1-c by linarith)
    linarith [mul_nonneg he hc]
  · linarith

theorem secant {ι : Type*} (S : Finset ι)
    (w U v err : ι → ℝ) (c p : ℝ)
    (hw : ∀ i ∈ S, 0 ≤ w i) (hc : 0 ≤ c)
    (hu : ∀ i ∈ S, U i ≤ 1 + c * v i + err i)
    (hv : ∑ i ∈ S, w i * v i ≤ p) :
    ∑ i ∈ S, w i * U i ≤
      ∑ i ∈ S, w i + c * p + ∑ i ∈ S, w i * err i := by
  calc
    _ ≤ ∑ i ∈ S, (w i + c * (w i * v i) + w i * err i) := by
      apply sum_le_sum
      intro i hi
      linarith [mul_le_mul_of_nonneg_left (hu i hi) (hw i hi)]
    _ ≤ _ := by
      rw [sum_add_distrib, sum_add_distrib, ← mul_sum]
      linarith [mul_le_mul_of_nonneg_left hv hc]

end Erdos.P1210Price
