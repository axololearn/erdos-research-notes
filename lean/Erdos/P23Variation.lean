module
public import Erdos.P23Pairs

/-! Consequences of the simultaneous insertion inequality and perturbation identities. -/
@[expose] public section
namespace Erdos.P23.Variation
open Finset

theorem insert_bounds {B t Q M d : ℝ} (ht : 0 < t) (hl : B - d ≤ Q)
    (hM : 2 * Q ≤ M) (h : Q + t * M ≤ (1+t)^2 * B) :
    Q ≤ B + B * t^2 / (1 + 2*t) ∧ M ≤ 2*B + B*t + d/t := by
  constructor
  · rw [← sub_le_iff_le_add', le_div_iff₀ (by positivity : 0 < 1 + 2*t)]
    nlinarith [mul_le_mul_of_nonneg_left hM ht.le]
  · rw [← sub_le_iff_le_add', le_div_iff₀ ht]
    nlinarith

theorem variation {ι : Type*} (s : Finset ι) (w v d z : ι → ℝ) (t : ℝ) :
    (∑ i ∈ s, (w i+t*v i)*(d i+t*z i)^2) +
    (∑ i ∈ s, (w i-t*v i)*(d i-t*z i)^2) -
    2 * (∑ i ∈ s, w i*d i^2) =
    2 * t^2 * (∑ i ∈ s, (w i*(z i)^2 + 2*v i*d i*z i)) := by
  rw [← sum_add_distrib, mul_sum, ← sum_sub_distrib, mul_sum]
  exact sum_congr rfl (fun _ _ => by ring)

theorem field_zero {A C t : ℝ} (ht : t ≠ 0) (ha : 0 ≤ A) (hc : 0 ≤ C)
    (h : 2 * t^2 * (A + 2*C) ≤ 0) : A = 0 := by
  have : 0 < 2*t^2 := by positivity
  by_contra hn
  exact (not_lt.mpr h) (mul_pos this (by linarith [lt_of_le_of_ne ha (Ne.symm hn)]))

theorem separation {s η : ℝ} (hs : 0 < s) (h : s*η ≤ s^2/2) :
    2*η ≤ s := by
  apply le_of_mul_le_mul_left _ hs
  nlinarith

end Erdos.P23.Variation
