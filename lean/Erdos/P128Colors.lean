module
public import Erdos.P128Local

/-! Complementary transfers for weighted colour classes.
The input comprises the two mean costs and the incidence totals. -/
@[expose] public section
namespace Erdos.P128.Colors
open Finset

theorem transfer {s A B C E b : ℝ} (hs : 0 < s) (hS : s ≤ 1)
    (e : A+B+C = E)
    (hh : s*b ≤ (1-s)*A) (hl : s*b ≤ s*B+(s-1/2)*C) :
    2*s*b ≤ (1-s)*(2*s*E-C) := by
  subst E
  linarith only [mul_le_mul_of_nonneg_left hh hs.le,
    mul_le_mul_of_nonneg_left hl (sub_nonneg.mpr hS)]

theorem four {s C E b z : ℝ} (hs : 0 < s) (hS : s ≤ 1)
    (hE : 0 ≤ E) (hC : 2*E ≤ 3*C)
    (h : 2*s*b ≤ (1-s)*(2*s*E-C)) (hz : 3*z^2 = 1) :
    b ≤ (1-z)^2*E := by
  apply le_of_mul_le_mul_left _ (show 0 < 2*s by positivity)
  linarith only [h, mul_le_mul_of_nonneg_left hC (sub_nonneg.mpr hS),
    mul_nonneg hE (sq_nonneg (s-z)), congrArg (fun x : ℝ => x*E*(s-1)) hz]

theorem four_threshold {E b z : ℝ} (hz : 3*z^2 = 1)
    (h : b ≤ (1-z)^2*E) (hE : 100*E ≤ 6+9*z) :
    b ≤ 1/50 := by
  linarith only [h, mul_le_mul_of_nonneg_left hE (sq_nonneg (1-z)),
    congrArg (fun x : ℝ => x*(3*z-4)) hz]

theorem heavy_pair {A E b p : ℝ} (he : 0 ≤ E-A)
    (h : b ≤ A) (hp : b ≤ p*(1-p)*(E-A)) : 5*b ≤ E := by
  linarith only [h,hp,mul_nonneg he (sq_nonneg (2*p-1))]

theorem five {E b : ℝ} (hb : 0 ≤ b)
    (s C : Fin 10 → ℝ) (hs : ∀ i, s i < 1)
    (ht : ∀ i, 2*s i*b ≤ (1-s i)*(2*s i*E-C i))
    (hS : ∑ i, s i = 6) (hC : ∑ i, C i = 6*E) : 5*b ≤ E := by
  have hr : ∀ i, (25*s i-9)*b ≤ 4*s i*E-2*C i := by
    intro i
    apply le_of_mul_le_mul_left _ (sub_pos.mpr (hs i))
    linarith only [ht i, mul_nonneg hb (sq_nonneg (5*s i-3))]
  have hp := sum_le_sum (s := univ) fun i _ => hr i
  simp only [← sum_mul, sum_sub_distrib, ← mul_sum, hS, hC, sum_const,
    card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat] at hp
  linarith only [hp]

end Erdos.P128.Colors
