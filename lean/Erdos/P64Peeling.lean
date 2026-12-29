module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Budgets for the surviving part of a truncated-degree core. -/
@[expose] public section
namespace Erdos.P64
open Finset

/-- Total charge of the non-exceptional indices, allowing a separate loss
for the full contribution of the exceptional indices. The symbol m is
the total number of deletions, K their boundary bound. -/
theorem account {ι : Type*} (I : Finset ι) (cost size : ι → ℝ)
    {θ a K m s r q excess lost bS bR : ℝ}
    (each : ∀ i ∈ I, θ * size i + 7*K + a * size i ≤ cost i)
    (paid : ∑ i ∈ I, cost i ≤ bS + 3*K*m)
    (skip : (θ+a)*(s - ∑ i ∈ I, size i) + 7*K*(m-I.card) ≤ lost)
    (total : bS+bR ≤ θ*(s+r+q)+excess) :
    bR + 4*K*m ≤ θ*r+θ*q+excess-a*s+lost := by
  have h := sum_le_sum each
  rw [sum_add_distrib, sum_add_distrib, ← mul_sum, sum_const, nsmul_eq_mul, ← mul_sum] at h
  linarith only [h, paid, skip, total]

/-- A sufficient budget for the first round. The combined error is
eventually smaller than a(s+r), since a has order 1/log F. -/
theorem round_zero {K m θ a r s err bR marks x : ℝ}
    (km : 0 ≤ K*m) (size : 0 ≤ r)
    (bal : bR + 4*K*m ≤ θ*r-a*s+err)
    (first : x ≤ bR+K*m+marks)
    (sm : err+marks < a*(s+r)) (coef : (2:ℝ)^201 * (θ+a) ≤ 1) :
    2^201*x < r := by
  have h : x < (θ+a)*r := by linarith only [km,bal,first,sm]
  have t := mul_le_mul_of_nonneg_right coef size
  have u := mul_lt_mul_of_pos_left h (show (0:ℝ)<2^201 by exact pow_pos (by norm_num) _)
  rw [mul_assoc, one_mul] at t
  exact u.trans_le t

theorem peel_bound (B : ℕ → ℝ) (next : ∀ i, B (i+1) ≤ 2 * B i) (n : ℕ) :
    (∑ i ∈ range n, B i) + B 0 ≤ 2^n * B 0 ∧ B n ≤ 2^n * B 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, pow_succ]
    constructor <;> linarith only [ih.1, ih.2, next n]

theorem survives (B : ℕ → ℝ) (next : ∀ i, B (i+1) ≤ 2 * B i)
    {r : ℝ} (first : 0 ≤ B 0) (small : 2^201 * B 0 < r) :
    ∑ i ∈ range 200, B i < r := by
  have h := (peel_bound B next 200).1
  linarith only [h,first,small]

end Erdos.P64
