module
public import Erdos.P23Pairs

/-! Rational certificates used in the version independent of external MaxCut bounds. -/
@[expose] public section
namespace Erdos.P23.Rates

theorem cycle {p : ℝ} (hp : 0 ≤ p) (hp' : p < 1) :
    p/4 - p^3/(2*(1-p)) < 7/125 := by
  have hd : 0 < 1-p := sub_pos.mpr hp'
  apply lt_of_mul_lt_mul_left _ hd.le
  field_simp
  linarith only [mul_nonneg hp (sq_nonneg (p-63/200)),
    sq_nonneg (2*(226/100)*p-142245/100000)]

theorem small {M : ℝ} (hm : M ≤ 23/125) : M*(1-M)/4 ≤ 47/1250 := by
  linarith only [hm, sq_nonneg (M-23/125)]

theorem first {M : ℝ} (hm : 23/125 ≤ M) :
    M*(1-M)/8 + (7/125)*(1-M)^2*M/(4*(M-2*(7/125)*(1-M))) ≤ 47/1250 := by
  have hd : 0 < M-2*(7/125)*(1-M) := by linarith
  rw [← le_sub_iff_add_le', div_le_iff₀ (show 0 < 4*(M-2*(7/125)*(1-M)) by positivity)]
  linarith only [mul_nonneg (sub_nonneg.mpr hm) (sq_nonneg (M-432/1000)),
    sq_nonneg (2*(6/125)*M-868/78125)]

theorem second {M : ℝ} (hm : 23/125 ≤ M) (hM : M ≤ 1) :
    M*(1-M)*(M+16*(7/125)*(1-M)*(9/2-1))/
      (4*(9/2*M+16*(7/125)*(1-M)*(9/2-1))) ≤ 47/1250 := by
  have hd : 0 < 4*((9:ℝ)/2*M+16*(7/125)*(1-M)*(9/2-1)) := by linarith
  rw [div_le_iff₀ hd]
  linarith only [mul_nonneg (sub_nonneg.mpr hM) (sq_nonneg (M-351/1000)),
    sq_nonneg (2*(102283/62500)*M-146028133/125000000)]

theorem threshold {P H β : ℝ} (hH : 0 < H)
    (hb : β ≤ 47/1250+45*P/(2*H)) (hp : P ≤ H/9375) : β ≤ 1/25 := by
  apply hb.trans
  apply le_of_mul_le_mul_left _ hH
  field_simp
  linarith

end Erdos.P23.Rates
