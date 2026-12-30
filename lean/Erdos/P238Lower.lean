module
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-! A uniform obstruction to cancellation by a nilpotent lowering operator. -/

@[expose] public section
namespace Erdos.P238Lower
open Finset

variable {E : Type*} [NormedAddCommGroup E]

theorem telescoping (D : AddMonoid.End E) (x : E) (k : ℕ) :
    ‖x‖ ≤ (∑ i ∈ range k, ‖(D ^ i) (x + D x)‖) + ‖(D ^ k) x‖ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ, add_assoc]
    refine ih.trans (add_le_add le_rfl ?_)
    rw [map_add, pow_succ]
    simpa using norm_sub_le ((D ^ k) x + (D ^ k) (D x)) ((D ^ k) (D x))

theorem geometric (q : ℝ) (hq : 0 ≤ q) (k : ℕ) :
    (1-q) * (∑ i ∈ range k, q^i) ≤ 1 := by
  have h : (1-q) * (∑ i ∈ range k, q^i) = 1-q^k := by
    induction k with
    | zero => simp
    | succ k ih => rw [sum_range_succ, mul_add, ih, pow_succ]; ring
  rw [h]
  exact sub_le_self _ (pow_nonneg hq k)

theorem lower (D : AddMonoid.End E) (x : E) {k : ℕ} (nil : (D ^ k) x = 0)
    {a : ℝ} (ha : 0 ≤ a)
    (decay : ∀ i < k, ∀ y : E, ‖(D ^ i) y‖^2 ≤ a^i / i.factorial * ‖y‖^2)
    {q : ℝ} (hq : 0 < q) (hq' : q < 1) :
    (1-q) * ‖x‖^2 ≤ Real.exp (a/q) * ‖x + D x‖^2 := by
  let y := x + D x
  have cs : (∑ i ∈ range k, ‖(D ^ i) y‖)^2 ≤
      (∑ i ∈ range k, q^i) * ∑ i ∈ range k, (a/q)^i / i.factorial * ‖y‖^2 := by
    apply sum_sq_le_sum_mul_sum_of_sq_le_mul
    · intro i _; positivity
    · intro i _; positivity
    intro i hi
    refine (decay i (mem_range.mp hi) y).trans_eq ?_
    rw [div_pow, ← mul_assoc, ← mul_div_assoc, ← mul_div_assoc, mul_comm (q^i),
      mul_div_cancel_right₀ _ (pow_ne_zero _ hq.ne')]
  have hs := telescoping D x k
  rw [nil, norm_zero, add_zero] at hs
  have ht := (pow_le_pow_left₀ (norm_nonneg x) hs 2).trans cs
  rw [← sum_mul] at ht
  refine (mul_le_mul_of_nonneg_left ht (sub_nonneg.mpr hq'.le)).trans ?_
  rw [← mul_assoc]
  have hp := geometric q hq.le k
  refine (mul_le_mul_of_nonneg_right hp (mul_nonneg (sum_nonneg fun i _ => by positivity) (sq_nonneg ‖y‖))).trans ?_
  rw [one_mul]
  exact mul_le_mul_of_nonneg_right (Real.sum_le_exp_of_nonneg (by positivity) k) (sq_nonneg _)

end Erdos.P238Lower

namespace Erdos.P238Lower

/-- The numerical optimization after charging the used support once per pair. -/
theorem ceiling {a b c t : ℝ} (ha : a ≤ 1) (hb : 0 ≤ b) (hba : b ≤ a)
    (ht : t ^ 2 = b) :
    (a - b) * (c + t)^2 ≤ a * (1 + c^2) := by
  have h₁ : (c + t)^2 ≤ (1 + b)*(1 + c^2) := by
    rw [← ht]
    nlinarith only [sq_nonneg (1-c*t)]
  have h₂ : (a-b)*(1+b) ≤ a := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr ha) hb, sq_nonneg b]
  refine (mul_le_mul_of_nonneg_left h₁ (sub_nonneg.mpr hba)).trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right h₂ (by positivity)

end Erdos.P238Lower
