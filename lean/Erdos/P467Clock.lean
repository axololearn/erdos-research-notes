module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-! Change of scale and the estimate at an approximate record. -/
@[expose] public section
namespace Erdos.P467Clock

theorem order {s a v : ℝ} (h : v^2 * a ≤ 1) :
    s * v^2 - 1 ≤ v^2 * (s - a) := by linarith

theorem gain {a u v r : ℝ} (h : a ≤ u) (hu : 0 ≤ u)
    (hvr : v^2 ≤ r^2) :
    v^2 - 1 + (1-r^2*u) ≤ v^2 * (1-a) := by
  linarith [mul_le_mul_of_nonneg_left h (sq_nonneg v), mul_le_mul_of_nonneg_right hvr hu]

theorem record {M : ℝ → ℝ} {s r v c e : ℝ}
    (high : c*(v-s) - (M v-M s) ≤ c*(r-s) - (M r-M s) + e) :
    M r - M v ≤ c*(r-v) + e := by linarith

theorem history {s r c mass : ℝ} (cost : 0 ≤ mass)
    (hc : 0 < c) (hc' : c ≤ 1) :
    (c*(r-s)-mass)/c ≤ (1-c)*(r-s) + (c*(r-s)-mass) := by
  apply (div_le_iff₀ hc).2
  linarith [mul_le_mul_of_nonneg_right hc' cost]

theorem absorb {M C c : ℝ} (hm : 1 ≤ M) (hc : 0 ≤ c) (hc' : c < 1)
    (hC : 0 ≤ C) (major : M ≤ C*(1+M^c)) :
    M ≤ (2*C)^((1-c)⁻¹) := by
  have hm' : 0 < M := by linarith
  have step : M^(1-c) ≤ 2*C := by
    rw [Real.rpow_sub hm', Real.rpow_one]
    apply (div_le_iff₀ (Real.rpow_pos_of_pos hm' c)).2
    linarith [mul_le_mul_of_nonneg_left (Real.one_le_rpow hm hc) hC]
  have h : 0 < 1-c := by linarith
  have h₁ := Real.rpow_le_rpow (Real.rpow_pos_of_pos hm' _).le step (inv_pos.mpr h).le
  rwa [← Real.rpow_mul hm'.le, mul_inv_cancel₀ h.ne', Real.rpow_one] at h₁

end Erdos.P467Clock
