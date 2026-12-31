module
public import Erdos.P461Flow

/-! Conditional weights for a finite family of projections. -/
@[expose] public section
namespace Erdos.P461Project
open Finset

theorem energy {ι κ : Type*} (U : Finset ι) (S : Finset κ)
    (f : ι → κ → ℝ) (a b e : ℝ)
    (h : ∀ i ∈ U, ∑ j ∈ S, f i j = a)
    (norm : ∑ _j ∈ S, b = a)
    (coll : ∑ i ∈ U, ∑ j ∈ S, f i j ^ 2 ≤ (∑ _i ∈ U, b*a) + e) :
    ∑ i ∈ U, ∑ j ∈ S, (f i j - b)^2 ≤ e := by
  have hi : ∀ i ∈ U, ∑ j ∈ S, (f i j - b)^2 = (∑ j ∈ S, f i j^2) - b*a := by
    intro i hi'
    calc
      _ = ∑ j ∈ S, ((f i j)^2 - (2*b)*f i j + b*b) := by
        apply sum_congr rfl
        intros
        ring
      _ = _ := by
        rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum, norm, h i hi']
        ring
  rw [sum_congr rfl hi, sum_sub_distrib]
  linarith

theorem cross {ι : Type*} (S : Finset ι)
    (w : ι → ℝ) (c : ι → ι → ℝ) (b : ℝ)
    (hw : ∀ i ∈ S, 0 ≤ w i)
    (cap : ∀ i ∈ S, w i ≤ b)
    (pair : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → c i j ≤ 1)
    (q : ℝ) (hq : 0 ≤ q)
    (diag : ∀ i ∈ S, c i i ≤ q) :
    ∑ i ∈ S, ∑ j ∈ S, w i*w j*c i j ≤
      (∑ i ∈ S, w i)^2 + (q*b)*(∑ i ∈ S, w i) := by
  classical
  rw [sq, sum_mul, mul_sum, ← sum_add_distrib]
  apply sum_le_sum
  intro i hi
  rw [mul_sum]
  have aux : ∑ j ∈ S, (if i = j then q*b*w i else 0) = q*b*w i := by
    simp [hi]
  rw [← aux, ← sum_add_distrib]
  apply sum_le_sum
  intro j hj
  split
  · subst j
    nlinarith [mul_le_mul_of_nonneg_left (diag i hi) (sq_nonneg (w i)),
      mul_le_mul_of_nonneg_right (cap i hi) (mul_nonneg hq (hw i hi)), sq_nonneg (w i)]
  · rename_i hij
    nlinarith [mul_le_mul_of_nonneg_left (pair i hi j hj hij)
      (mul_nonneg (hw i hi) (hw j hj))]
end Erdos.P461Project
