module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.LinearCombination

/-! Two pointwise approximants for a union and the pair charge. -/
@[expose] public section
namespace Erdos.P25Spectrum
open Finset

variable {I : Type*} [Fintype I]

noncomputable def unionHit (c : I → ℝ) := if (∑ i, c i) = 0 then (0:ℝ) else 1

theorem top (c : I → ℝ) (bit : ∀ i, c i = 0 ∨ c i = 1)
    (g e : ℝ) (he : 0 < e) :
    unionHit c ≤ (1+e)*g^2 + (1+e⁻¹)*(∑ i, c i)*(1-g)^2 := by
  have hn (i : I) : 0 ≤ c i := by rcases bit i with a | a <;> simp [a]
  have h := sum_nonneg (s:=univ) (fun i _ => hn i)
  unfold unionHit
  split
  · positivity
  next nz =>
    have ex : ∃ i, c i ≠ 0 := by
      by_contra! bad
      simp [bad] at nz
    obtain ⟨i, hi⟩ := ex
    have b : 1 ≤ ∑ i, c i := by
      simpa only [(bit i).resolve_left hi] using
        single_le_sum (s:=univ) (f:=c) (fun j _ => hn j) (mem_univ i)
    have inv : 0 < e⁻¹ := by positivity
    have t := mul_nonneg (sub_nonneg.mpr b) (show 0 ≤ (1+e⁻¹)*(1-g)^2 by positivity)
    have a := mul_nonneg inv.le (sq_nonneg (e*g-(1-g)))
    have aa : 0 ≤ e*g^2-2*g*(1-g)+e⁻¹*(1-g)^2 := by
      have k := inv_mul_cancel₀ he.ne'
      linear_combination a + (e*g^2-2*g*(1-g))*k
    linarith only [aa,t]

theorem bot (c h a : I → ℝ) (bit : ∀ i, c i = 0 ∨ c i = 1)
    (first : unionHit c = ∑ i, c i*h i) :
    let H := ∑ i, c i*a i
    unionHit c - (∑ i, c i)*(∑ i, c i*(a i-h i)^2) ≤ 2*H-H^2 ∧
    2*H-H^2 ≤ unionHit c := by
  intro H
  have t := sum_mul_sq_le_sq_mul_sq univ c (fun i => c i*(a i-h i))
  have tt (i : I) : c i*(c i*(a i-h i)) = c i*a i-c i*h i := by
    rcases bit i with u | u <;> simp [u]
  have ta (i : I) : (c i)^2 = c i := by rcases bit i with u | u <;> simp [u]
  simp only [tt,mul_pow,ta,sum_sub_distrib,← first] at t
  change (H - unionHit c)^2 ≤ _ at t
  unfold unionHit at *
  split at *
  next nz =>
    have zz : ∀ i, c i = 0 := by
      intro i
      have hn (j : I) : 0 ≤ c j := by rcases bit j with a | a <;> simp [a]
      exact le_antisymm ((single_le_sum (s:=univ) (f:=c)
        (fun j _ => hn j) (mem_univ i)).trans_eq nz) (hn i)
    simp [H,zz]
  next n => simp only [ite_eq_right n] at t ⊢; constructor <;> linarith only [t, sq_nonneg (H-1)]



/-- Freezing two independent samples and then choosing one by a bit. -/
theorem lift_two (u v : I → ℝ) (h : ∑ i, u i = 0)
    (k : ∑ i, v i = 0) (sg : ℝ) (hs : sg^2 = 1) :
    ∑ i, ∑ j, ((u i + sg*u j)/2)*((v i + sg*v j)/2) =
       (Fintype.card I:ℝ)/2*(∑ i, u i*v i) := by
  have z (i j : I) :
      ((u i + sg*u j)/2)*((v i + sg*v j)/2) =
      (u i*v i + u j*v j + (sg*u i)*v j + (sg*v i)*u j)/4 := by
    linear_combination u j*v j/4*hs
  simp only [z]
  simp only [div_eq_mul_inv, ← sum_mul, sum_add_distrib, ← mul_sum, h,k, mul_zero,
    add_zero, sum_const, card_univ, nsmul_eq_mul]
  simp only [mul_assoc, ← mul_sum]
  ring

theorem live_cost (w B : ℝ) (pos : 0 < B) (a : 0 ≤ w) (b : w ≤ B) :
    let r := w/(100*B)
    2*r / (1-r) ≤ 3*w/(100*B) := by
  intro r
  have p : 0 < 100*B := by positivity
  have e : r ≤ 1/100 := (div_le_iff₀ p).mpr (by linarith)
  have n : 0 ≤ r := div_nonneg a p.le
  rw [show 3*w/(100*B) = 3*r by dsimp [r]; ring]
  apply (div_le_iff₀ (by linarith : 0 < 1-r)).mpr
  linarith only [mul_le_mul_of_nonneg_left e n,n]

end Erdos.P25Spectrum
