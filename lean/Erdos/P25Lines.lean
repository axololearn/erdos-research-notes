module
public import Erdos.P25Select

/-! Dropping the middle block, and the resonant alternative for affine windows. -/
@[expose] public section
namespace Erdos.P25Lines
open Finset

theorem lists {ι κ : Type*} (A : Finset ι) (B : Finset κ)
    (w : ι → ℝ) (v : κ → ℝ) (hit : ι → κ → ℝ)
    (bound : ι → κ → ℝ) (err : ι → κ → ℝ)
    {p : ℝ} (hw : ∀ i ∈ A, 0 ≤ w i) (hv : ∀ j ∈ B, 0 ≤ v j)
    (mass : ∑ i ∈ A, w i = 1)
    (cover : ∀ i ∈ A, ∀ j ∈ B, hit i j ≤ bound i j + err i j)
    (inner : ∀ i ∈ A, ∑ j ∈ B, v j * bound i j ≤ p) :
    (∑ i ∈ A, w i * ∑ j ∈ B, v j * hit i j) ≤
      p + ∑ i ∈ A, w i * ∑ j ∈ B, v j * err i j := by
  calc
    _ ≤ ∑ i ∈ A, w i * (p + ∑ j ∈ B, v j * err i j) := by
      apply sum_le_sum
      intro i hi
      apply mul_le_mul_of_nonneg_left _ (hw i hi)
      calc
        _ ≤ ∑ j ∈ B, v j * (bound i j + err i j) := by
          apply sum_le_sum
          intro j hj
          exact mul_le_mul_of_nonneg_left (cover i hi j hj) (hv j hj)
        _ ≤ _ := by
          simp only [mul_add, sum_add_distrib]
          exact add_le_add_left (inner i hi) _
    _ = _ := by
      simp only [mul_add, sum_add_distrib, ← sum_mul, mass, one_mul]

theorem strip {x b d h a u e : ℝ}
    (hb : 0 ≤ b) (hd : 0 ≤ d) (hh : 0 ≤ h)
    (window : |x-u*(b*d)| ≤ e*d)
    (approx : b * |h*u-a| ≤ 1) (small : h*e ≤ 1) :
    |h*x-a*(b*d)| ≤ 2*d := by
  calc
    _ = |h*(x-u*(b*d)) + (h*u-a)*b*d| := by ring_nf
    _ ≤ |h*(x-u*(b*d))| + |(h*u-a)*b*d| := abs_add_le _ _
    _ ≤ h*(e*d) + 1*d := by
      rw [abs_mul,abs_mul,abs_mul,abs_of_nonneg hh,abs_of_nonneg hd,abs_of_nonneg hb]
      apply add_le_add (mul_le_mul_of_nonneg_left window hh)
      exact mul_le_mul_of_nonneg_right (by rwa [mul_comm]) hd
    _ ≤ _ := by linarith [mul_le_mul_of_nonneg_right small hd]

theorem five {d r t : ℤ} (hd : 0 < d) (hr : 0 ≤ r) (hR : r < d)
    (lo : -2*d ≤ t) (hi : t ≤ 2*d) (h : d ∣ t-r) :
    ∃ u : ℤ, -2 ≤ u ∧ u ≤ 2 ∧ t = r + d*u := by
  obtain ⟨u, hu⟩ := h
  refine ⟨u, ?_, ?_, by omega⟩
  · by_contra! bad
    have v : u ≤ -3 := by omega
    nlinarith
  · by_contra! bad
    nlinarith

end Erdos.P25Lines
