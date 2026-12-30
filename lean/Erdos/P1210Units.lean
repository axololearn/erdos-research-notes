module
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Tactic.Linarith

/-! The finite correction for the character moments in problem 1210. -/
@[expose] public section
namespace Erdos.P1210Units
open Finset

variable {I : Type*} [Fintype I]

noncomputable def adjust (A : I → I → ℂ) : (I → ℂ) →ₗ[ℂ] (I → ℂ) where
  toFun x i := x i + ∑ j, A i j * x j
  map_add' x y := by
    funext i
    simp only [Pi.add_apply, mul_add, sum_add_distrib]
    exact add_add_add_comm _ _ _ _
  map_smul' c x := by
    funext i
    simp only [Pi.smul_apply, RingHom.id_apply, smul_eq_mul, mul_add, mul_sum]
    simp only [mul_left_comm c]

theorem column (A : I → I → ℂ)
    (bound : ∀ j, ∑ i, ‖A i j‖ ≤ (1 : ℝ) / 10) (x : I → ℂ) :
    ∑ i, ‖adjust A x i - x i‖ ≤ (∑ j, ‖x j‖) / 10 := by
  have row (i : I) : ‖adjust A x i - x i‖ ≤ ∑ j, ‖A i j‖ * ‖x j‖ := by
    change ‖x i + (∑ j, A i j * x j) - x i‖ ≤ _
    rw [add_sub_cancel_left]
    simpa only [norm_mul] using norm_sum_le univ (fun j => A i j * x j)
  refine (sum_le_sum (fun i _ => row i)).trans ?_
  rw [sum_comm, div_eq_mul_inv, sum_mul]
  apply sum_le_sum
  intro j _
  rw [← sum_mul]
  linarith only [mul_le_mul_of_nonneg_right (bound j) (norm_nonneg (x j))]

theorem inverse (A : I → I → ℂ)
    (bound : ∀ j, ∑ i, ‖A i j‖ ≤ (1 : ℝ) / 10)
    (e : I → ℂ) (unit : ∑ i, ‖e i‖ = 1) :
    ∃ x, adjust A x = e ∧ ∑ i, ‖x i - e i‖ ≤ (1 : ℝ) / 9 := by
  have inj : Function.Injective (adjust A) := by
    rw [← LinearMap.ker_eq_bot]
    apply eq_bot_iff.mpr
    intro x hx
    have h0 := LinearMap.mem_ker.mp hx
    have h := column A bound x
    rw [h0] at h
    simp only [Pi.zero_apply, zero_sub, norm_neg] at h
    show x = 0
    funext i
    have hi := single_le_sum (f := fun j => ‖x j‖)
        (fun j _ => norm_nonneg (x j)) (mem_univ i)
    exact norm_le_zero_iff.mp (by linarith only [hi, h])
  obtain ⟨x, hx⟩ := LinearMap.injective_iff_surjective.mp inj e
  refine ⟨x, hx, ?_⟩
  have h := column A bound x
  rw [hx] at h
  simp only [norm_sub_rev (e _)] at h
  have hs : (∑ i, ‖x i‖) ≤ (∑ i, ‖x i - e i‖) + 1 := by
    rw [← unit, ← sum_add_distrib]
    exact sum_le_sum fun i _ => norm_le_norm_sub_add (x i) (e i)
  linarith only [h, hs]

open scoped ComplexConjugate

/-- Correct complex test functions by a real density. The distinguished index
is the trivial character and the family is closed under conjugation. -/
theorem corrected {J : Type*} [Fintype J] [DecidableEq I]
    (p : J → ℝ) (f : I → J → ℂ) (o : I)
    (hp : ∀ t, 0 ≤ p t) (one : ∀ t, f o t = 1)
    (char : ∀ i t, ‖f i t‖ = 1)
    (closed : ∀ i, ∃ j, (∀ t, conj (f j t) = f i t) ∧ (i = o ↔ j = o))
    (A : I → I → ℂ)
    (gram : ∀ i j, (∑ t, (p t : ℂ) * f i t * conj (f j t)) =
      (if j = i then 1 else 0) + A i j)
    (bound : ∀ j, ∑ i, ‖A i j‖ ≤ (1 : ℝ) / 10) :
    ∃ w : J → ℝ, (∀ t, |w t - 1| ≤ 1 / 9) ∧ (∀ t, 0 ≤ p t * w t) ∧
        (∀ i, ∑ t, (p t : ℂ) * f i t * (w t : ℂ) = if i = o then 1 else 0) := by
  let e (i : I) : ℂ := if i = o then 1 else 0
  have total : ∑ i, ‖e i‖ = 1 := by simp [e, apply_ite]
  obtain ⟨x, hx, close⟩ := inverse A bound e total
  let V (t : J) := ∑ j, conj (f j t) * x j
  have small (t : J) : |(V t).re - 1| ≤ 1 / 9 := by
    have h₁ : ∑ j, conj (f j t) * e j = 1 := by simp [e, mul_ite, one]
    have h₂ : V t - 1 = ∑ j, conj (f j t) * (x j - e j) := by
      simp only [mul_sub, sum_sub_distrib, h₁, V]
    have h₃ := Complex.abs_re_le_norm (V t - 1)
    simp only [Complex.sub_re, Complex.one_re] at h₃
    apply h₃.trans
    rw [h₂]
    refine (norm_sum_le _ _).trans ?_
    simpa only [norm_mul, Complex.norm_conj, char, one_mul] using close
  have moment (i : I) : ∑ t, (p t : ℂ) * f i t * V t = e i := by
    simp only [V, mul_sum, ← mul_assoc]
    rw [sum_comm]
    simp only [← sum_mul, gram, add_mul, sum_add_distrib, ite_mul, one_mul, zero_mul]
    simp only [sum_ite_eq', mem_univ, ite_true]
    exact congrFun hx i
  refine ⟨fun t => (V t).re, small, ?_, ?_⟩
  · intro t
    exact mul_nonneg (hp t) (by linarith [(abs_le.mp (small t)).1])
  · intro i
    obtain ⟨j, hj, ji⟩ := closed i
    have hc := congrArg (starRingEnd ℂ) (moment j)
    have he : conj (e j) = e i := by
      by_cases h : i = o
      · simp [e, h, ji.mp h]
      · simp [e, h, mt ji.mpr h]
    simp only [map_sum, map_mul, Complex.conj_ofReal, hj, he] at hc
    have hv (t : J) : ((V t).re : ℂ) * 2 = V t + conj (V t) := by
      rw [mul_two]
      apply Complex.ext <;> simp
    change (∑ t, (p t : ℂ) * f i t * ((V t).re : ℂ)) = e i
    apply mul_right_cancel₀ (show (2 : ℂ) ≠ 0 from two_ne_zero)
    rw [sum_mul]
    simp only [mul_assoc, hv, mul_add, sum_add_distrib]
    simp only [mul_assoc] at hc
    have hm := moment i
    simp only [mul_assoc] at hm
    rw [hc, hm, mul_two]

end Erdos.P1210Units
