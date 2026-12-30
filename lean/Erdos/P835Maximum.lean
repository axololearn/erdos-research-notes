module
public import Erdos.P835Line

@[expose] public section
namespace Erdos.P835.Maximum
open Finset

/-- Triple count in a cut by the largest red neighbourhood. R marks the
    closed neighbourhoods within X and C marks red edges from X to Y. -/
theorem triples {α β : Type*} (X : Finset α) (Y : Finset β)
    (R : α → α → ℝ) (C : α → β → ℝ) (h : α → ℝ)
    (c H b S W w D t : ℝ)
    (hc : 0 < c) (xs : (X.card : ℝ) = c*H) (ys : (Y.card : ℝ) = c*b)
    (hs : ∑ x ∈ X, h x = c*S)
    (hr : (∑ x ∈ X, ∑ z ∈ X, R x z) = c^2*(S-W))
    (nonneg : ∀ x ∈ X, ∀ z ∈ X, 0 ≤ R x z)
    (lower : ∀ x ∈ X, ∀ j ∈ Y, c*(h x-3*D+t) ≤ ∑ z ∈ X, R x z*C z j)
    (upper : ∀ z ∈ X, ∑ j ∈ Y, C z j ≤ c*(H-w)) :
    b*(S-H*(3*D-t)) ≤ (H-w)*(S-W) := by
  apply le_of_mul_le_mul_left _ (show (0:ℝ) < c^3 by positivity)
  calc
    _ = ∑ x ∈ X, ∑ _j ∈ Y, c*(h x-3*D+t) := by
      simp only [sum_const, nsmul_eq_mul, ← mul_sum, sum_add_distrib,
        sum_sub_distrib, xs, ys, hs]
      ring
    _ ≤ ∑ x ∈ X, ∑ j ∈ Y, ∑ z ∈ X, R x z*C z j :=
      sum_le_sum fun x hx => sum_le_sum fun j hj => lower x hx j hj
    _ ≤ ∑ x ∈ X, ∑ z ∈ X, R x z*(c*(H-w)) := by
      apply sum_le_sum
      intro x hx
      rw [sum_comm]
      apply sum_le_sum
      intro z hz
      rw [← mul_sum]
      exact mul_le_mul_of_nonneg_left (upper z hz) (nonneg x hx z hz)
    _ = _ := by
      simp only [← sum_mul, hr]
      ring

theorem bound (H b S W w D t A : ℝ) (hb : 0 ≤ b)
    (weight : H-w ≤ b/2) (h₁ : A ≤ S+W) (h₂ : H*w ≤ S-W)
    (h₃ : b*(S-H*(3*D-t)) ≤ (H-w)*(S-W)) :
    b*(A + H*w - 2*H*(3*D-t)) ≤ 2*H*w*(H-w) := by
  have f := mul_le_mul_of_nonneg_left h₁ hb
  have g := mul_le_mul_of_nonneg_left h₂ (show 0 ≤ b-2*(H-w) by linarith)
  linarith only [h₃, f, g]

end Erdos.P835.Maximum
