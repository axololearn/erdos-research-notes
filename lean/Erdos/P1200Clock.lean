module
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity

/-! A scalar certificate for the integral operator in resto.md. -/
@[expose] public section
namespace Erdos.P1200.Clock
open Real

theorem expBounds : exp (1/10) < 1.106 ∧
    0.904 ≤ exp (-(1/10)) ∧ exp (-(1/10)) ≤ 0.908 := by
  have he : exp (1/10) < 1.106 := by
    rw [show (1:ℝ)/10 = (↑(10:ℕ):ℝ)*(1/100) by norm_num, exp_natCast_mul]
    have h : exp (1/100) ≤ 1 / (1 - 1/100) :=
      exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)
    exact lt_of_le_of_lt (pow_le_pow_left₀ (exp_pos _).le h 10) (by norm_num)
  have hf : 1.1025 ≤ exp (1/10) := by
    rw [show (1:ℝ)/10 = (↑(2:ℕ):ℝ)*(1/20) by norm_num, exp_natCast_mul]
    exact le_trans (by norm_num : (1.1025:ℝ) ≤ (1/20 + 1)^2)
      (pow_le_pow_left₀ (by norm_num) (add_one_le_exp _) 2)
  have hp : exp (-(1/10))*exp (1/10)=1 := by
    rw [← exp_add, neg_add_cancel, exp_zero]
  have hn := (exp_pos (-(1/10))).le
  refine ⟨he, ?_, ?_⟩
  · linarith [mul_le_mul_of_nonneg_left he.le hn]
  · linarith [mul_le_mul_of_nonneg_left hf hn]

theorem tangent {t : ℝ} (ht : 1.99 ≤ t) :
    0.908*(t-0.75) ≤ t^(7/3:ℝ)/(t+1)^(4/3:ℝ) := by
  have hx : 0 < t := by linarith
  have hb : 0 < t+1 := by linarith
  apply (le_div_iff₀ (rpow_pos_of_pos hb _)).2
  have hi : 0 ≤ 0.908*(t-0.75) := by linarith
  refine (pow_le_pow_iff_left₀ (mul_nonneg hi (rpow_pos_of_pos hb _).le)
    (rpow_pos_of_pos hx _).le (by decide : 3 ≠ 0)).1 ?_
  rw [mul_pow, ← Real.rpow_natCast ((t+1) ^ (4/3:ℝ)) 3, ← rpow_mul hb.le,
    ← Real.rpow_natCast (t ^ (7/3:ℝ)) 3, ← rpow_mul hx.le,
    show (4/3:ℝ) * ↑(3:ℕ) = ↑(4:ℕ) by norm_num,
    show (7/3:ℝ) * ↑(3:ℕ) = ↑(7:ℕ) by norm_num, rpow_natCast, rpow_natCast]
  have h₁ : 0 ≤ 64*t^5+48*t^4-36*t^3-39*t^2+6*t+9 := by
    have h₂ : 0 ≤ 64*t^3+48*t^2-36*t-39 := by
      nlinarith [show 0 ≤ t^3 by positivity]
    linarith [mul_nonneg h₂ (sq_nonneg t)]
  have h₂ := mul_nonneg h₁ (sq_nonneg (t-3))
  have h₃ : 0 ≤ (4*t-3)^3*(t+1)^4 := by
    have : 0 ≤ 4*t-3 := by linarith
    positivity
  linarith only [h₂,h₃]

theorem weight {t : ℝ} (ht : 1.99 ≤ t) :
    exp (1/10) - exp ((1.99-t)/10) < t^(7/3:ℝ)/(t+1)^(4/3:ℝ)/10 := by
  obtain ⟨he,hl,hr⟩ := expBounds
  have h := mul_le_mul_of_nonneg_left (add_one_le_exp (0.299-t/10))
    (exp_pos (-(1/10))).le
  rw [← exp_add, show -(1/10:ℝ)+(0.299-t/10)=(1.99-t)/10 by ring] at h
  linarith only [tangent ht, he, hl, h,
    mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr ht)]

end Erdos.P1200.Clock
