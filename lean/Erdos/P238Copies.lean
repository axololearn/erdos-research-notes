module
public import Mathlib.Analysis.Convex.SpecificFunctions.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-! Affine copies with competitors at the same prime. -/

@[expose] public section
namespace Erdos.P238Copies

open Finset

theorem chord {u W : ℝ} (hu : 0 ≤ u) (hw : 0 < W) (hl : u ≤ W) :
    W * Real.exp u ≤ W + u * (Real.exp W - 1) := by
  have h := convexOn_exp.2 (Set.mem_univ (0:ℝ)) (Set.mem_univ W)
    (sub_nonneg.mpr ((div_le_one hw).mpr hl))
    (div_nonneg hu hw.le) (sub_add_cancel 1 (u/W))
  simp only [smul_eq_mul, mul_zero, zero_add, div_mul_cancel₀ _ hw.ne', Real.exp_zero, mul_one] at h
  refine (mul_le_mul_of_nonneg_left h hw.le).trans_eq ?_
  rw [mul_add, mul_sub, mul_one, ← mul_assoc, mul_div_cancel₀ _ hw.ne']
  ring

variable {I P : Type*} [Fintype I] [Fintype P]

theorem ceiling (w : I → ℝ) (label : I → ℕ) {W : ℝ} (hw : 0 < W)
    (pos : ∀ i, 0 ≤ w i)
    (cap : ∑ i, w i ≤ 2 * W)
    (sep : ∀ i j, label i ≠ label j → w i + w j ≤ W) :
    ∃ h : ℕ, (∑ i ∈ univ.filter (fun i => label i ≠ h), Real.exp (2 * w i)) ≤
      (Fintype.card I : ℝ) + 4 * (Real.exp W - 1) := by
  obtain ⟨h, ht⟩ : ∃ h : ℕ, ∀ i, label i ≠ h → 2 * w i ≤ W := by
    by_cases hi : ∃ i, W < 2 * w i
    · obtain ⟨i, hi⟩ := hi
      refine ⟨label i, fun j hj => ?_⟩
      linarith [sep j i hj]
    · push Not at hi
      exact ⟨0, fun i _ => hi i⟩
  refine ⟨h, ?_⟩
  let a := univ.filter (fun i => label i ≠ h)
  have ha : (∑ i ∈ a, w i) ≤ 2*W :=
    (sum_le_univ_sum_of_nonneg (fun i => pos i)).trans cap
  have hb : (a.card : ℝ) ≤ Fintype.card I := by exact_mod_cast card_le_univ a
  have hc : 0 ≤ Real.exp W - 1 := sub_nonneg.mpr (Real.one_le_exp_iff.mpr hw.le)
  apply le_of_mul_le_mul_left _ hw
  rw [mul_sum]
  refine (sum_le_sum (s := a) fun i hi => chord (mul_nonneg (by norm_num) (pos i)) hw
    (ht i (mem_filter.mp hi).2)).trans ?_
  rw [sum_add_distrib, sum_const, nsmul_eq_mul, ← sum_mul, ← mul_sum]
  nlinarith only [mul_le_mul_of_nonneg_right ha hc, mul_le_mul_of_nonneg_right hb hw.le]

end Erdos.P238Copies

namespace Erdos.P238Copies

open Finset

variable {I P : Type*} [Fintype I] [Fintype P]

/-- A local budget of four overlaps, with at most two across different labels. -/
theorem copies (r : P → ℝ) (v : I → P → ℝ) (label : I → ℕ)
    (hw : 0 < ∑ p, r p)
    (pos : ∀ i p, 0 ≤ v i p)
    (cap : ∀ p, ∑ i, v i p ≤ 2 * r p)
    (sep : ∀ i j, label i ≠ label j → ∀ p, v i p + v j p ≤ r p) :
    ∃ h : ℕ, (∑ i ∈ univ.filter (fun i => label i ≠ h), Real.exp (2 * ∑ p, v i p)) ≤
      (Fintype.card I : ℝ) + 4 * (Real.exp (∑ p, r p) - 1) := by
  refine ceiling (fun i => ∑ p, v i p) label hw (fun i => sum_nonneg fun p _ => pos i p) ?_ ?_
  · rw [sum_comm, mul_sum]
    exact sum_le_sum fun p _ => cap p
  · intro i j hij
    rw [← sum_add_distrib]
    exact sum_le_sum fun p _ => sep i j hij p

end Erdos.P238Copies
