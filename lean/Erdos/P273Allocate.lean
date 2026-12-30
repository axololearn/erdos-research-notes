module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-! Finite allocation by minimizing squared deficits. -/
@[expose] public section
namespace Erdos.P273Allocate
open Finset

theorem quadratic (u d t : ℝ) : max (u - t * d) 0 ^ 2 ≤
    max u 0 ^ 2 - 2*t*(max u 0 * d) + t^2 * d^2 := by
  have ht : max (u - t*d) 0 ≤ max (max u 0 - t*d) 0 := by
    exact max_le_max (sub_le_sub_right (le_max_left _ _) _) le_rfl
  have hp : 0 ≤ max (u - t*d) 0 := le_max_right _ _
  have hs : (max (u-t*d) 0)^2 ≤ (max (max u 0 - t*d) 0)^2 := by
    exact pow_le_pow_left₀ hp ht _
  refine le_trans hs ?_
  rw [show max u 0 ^2 - 2*t*(max u 0 * d) + t^2*d^2 =
      (max u 0 - t*d)^2 from by ring]
  rcases le_total (max u 0 - t*d) 0 with h|h
  · rw [max_eq_right h, zero_pow (by decide : 2 ≠ 0)]
    exact sq_nonneg _
  rw [max_eq_left h]

theorem step {b c : ℝ} (hb : 0 < b) :
    ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ t^2*c < 2*t*b := by
  by_cases h : c ≤ b
  · exact ⟨1, by norm_num, le_rfl, by nlinarith⟩
  have h' : 0 < c := lt_trans hb (lt_of_not_ge h)
  let t := b / c
  have ht : 0 < t := div_pos hb h'
  refine ⟨t, ht.le, (div_le_one h').mpr (lt_of_not_ge h).le, ?_⟩
  have hmul : t*c = b := div_mul_cancel₀ b h'.ne'
  nlinarith [congrArg (fun x : ℝ => t*x) hmul, mul_pos ht hb]

/-- Given a minimizer of the squared positive deficits, universal weighted
bounds imply actual coverage. -/
theorem cover {Y : Type*} (s : Finset Y) (target : Y → ℝ)
    (P : (Y → ℝ) → Prop) (c : Y → ℝ)
    (mix : ∀ d, P d → ∀ t : ℝ, 0 ≤ t → t ≤ 1 →
      P (fun y => c y + t*(d y - c y)))
    (least : ∀ d, P d → (∑ y ∈ s, max (target y - c y) 0 ^ 2) ≤
      ∑ y ∈ s, max (target y - d y) 0 ^ 2)
    (weighted : ∀ w : Y → ℝ, (∀ y, 0 ≤ w y) →
      ∃ d, P d ∧ (∑ y ∈ s, w y * target y) ≤ ∑ y ∈ s, w y * d y) :
    ∀ y ∈ s, target y ≤ c y := by
  let u (y : Y) := target y - c y
  let w (y : Y) := max (u y) 0
  obtain ⟨d,hd,hw⟩ := weighted w (fun _ => le_max_right _ _)
  let a (y : Y) := d y - c y
  intro y hy
  by_contra h
  have hu : 0 < u y := sub_pos.mpr (lt_of_not_ge h)
  have pos : 0 < ∑ i ∈ s, w i * (target i - c i) := by
    apply sum_pos'
    · intro i _
      change 0 ≤ max (u i) 0 * u i
      rcases le_total (u i) 0 with h|h
      · rw [max_eq_right h, zero_mul]
      rw [max_eq_left h]
      exact mul_nonneg h h
    · refine ⟨y,hy,?_⟩
      exact mul_pos (lt_of_lt_of_le hu (le_max_left _ _)) hu
  have hp : 0 < ∑ i ∈ s, w i * a i := by
    simp only [a,mul_sub,sum_sub_distrib] at pos ⊢
    exact lt_of_lt_of_le pos (sub_le_sub_right hw _)
  obtain ⟨t,h0,h1,hh⟩ := step (c := ∑ i ∈ s, a i ^ 2) hp
  have bound := least _ (mix d hd t h0 h1)
  have aux (i : Y) : max (target i - (c i + t*(d i - c i))) 0 ^ 2 ≤
      w i ^ 2 - 2*t*(w i * a i) + t^2 * a i^2 := by
    rw [← sub_sub]
    exact quadratic (u i) (a i) t
  have comp := bound.trans (sum_le_sum (fun i _ => aux i))
  rw [sum_add_distrib,sum_sub_distrib,← mul_sum,← mul_sum] at comp
  change (∑ i ∈ s, w i ^ 2) ≤ _ at comp
  linarith

end Erdos.P273Allocate
