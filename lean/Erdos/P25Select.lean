module
public import Erdos.P25Spectrum
public import Mathlib.Tactic.FieldSimp

/-! Finite fiber and tangent inequality in conservar. -/
@[expose] public section
namespace Erdos.P25Select
open Finset

noncomputable section

def den (t x : ℝ) : ℝ := 1-x+t*x
def bound (t x : ℝ) : ℝ := x*(1-x)/den t x
def slope (t x : ℝ) : ℝ := ((1-x)^2-t*x^2)/(den t x)^2

theorem strict {a t : ℝ} (lo : 0 ≤ a) (hi : a ≤ 1) (ht : 0 < t) :
    0 < den t a := by
  unfold den
  rcases hi.eq_or_lt with h|h
  · rw [h]; linarith
  · exact add_pos_of_pos_of_nonneg (by linarith) (mul_nonneg ht.le lo)

theorem tangent {a p t : ℝ} (ht : 0 < t) (aa : 0 ≤ a) (au : a ≤ 1)
    (pa : 0 ≤ p) (pu : p ≤ 1) :
    bound t a - a*slope t p ≤ bound t p - p*slope t p := by
  have ha := strict aa au ht
  have hp := strict pa pu ht
  have gap : bound t p - p*slope t p - (bound t a - a*slope t p) =
     t*(a-p)^2/(den t a*(den t p)^2) := by
    unfold bound slope
    field_simp
    unfold den
    ring
  apply sub_nonneg.mp
  rw [gap]
  positivity

theorem point {d g b M z : ℝ} (hd : 0 < d) (hg : 0 < g) (hz : d ≤ z) :
    d*M^2*(1-z/g) ≤ d*(M^2-2*b*M)+b^2*g := by
  apply le_of_mul_le_mul_left _ hg
  calc
    _ = d*M^2*(g-z) := by field_simp
    _ ≤ d*M^2*(g-d) := mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    _ ≤ _ := by nlinarith only [sq_nonneg (d*M-b*g)]

theorem fiber {ι : Type*} (U : Finset ι) (w g z : ι → ℝ) {a t d : ℝ}
    (aa : 0 ≤ a) (au : a ≤ 1) (ht : 0 < t) (hd : 0 < d)
    (hw : ∀ i ∈ U, 0 ≤ w i) (mass : ∑ i ∈ U, w i = 1-a)
    (hg : ∀ i ∈ U, 0 < g i) (hz : ∀ i ∈ U, d ≤ z i)
    (total : ∑ i ∈ U, w i * g i ≤ den t a * d) :
    (∑ i ∈ U, w i * (1-z i/g i))/t ≤ bound t a := by
  have hm := strict aa au ht
  apply (div_le_iff₀ ht).mpr
  apply le_of_mul_le_mul_left _ (show 0 < d*(den t a)^2 by positivity)
  calc
    _ ≤ ∑ i ∈ U, w i * (d*((den t a)^2-2*(1-a)*(den t a))+(1-a)^2*g i) := by
      rw [mul_sum]
      apply sum_le_sum
      intro i hi
      rw [mul_left_comm]
      exact mul_le_mul_of_nonneg_left (point hd (hg i hi) (hz i hi)) (hw i hi)
    _ = (1-a) * (d*((den t a)^2-2*(1-a)*(den t a))) +
        (1-a)^2 * (∑ i ∈ U, w i * g i) := by
      simp only [mul_add, sum_add_distrib]
      rw [← sum_mul, mass, mul_sum]
      congr 1
      exact sum_congr rfl (fun i _ => mul_left_comm _ _ _)
    _ ≤ (1-a) * (d*((den t a)^2-2*(1-a)*(den t a))) + (1-a)^2 * (den t a*d) := by
      exact add_le_add le_rfl (mul_le_mul_of_nonneg_left total (sq_nonneg _))
    _ = _ := by
      unfold bound
      field_simp
      unfold den
      ring

end
end Erdos.P25Select
