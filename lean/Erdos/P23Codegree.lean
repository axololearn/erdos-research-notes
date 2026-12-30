module
public import Erdos.P23Variation

/-! Arithmetic for the common-neighbour classification. -/
@[expose] public section
namespace Erdos.P23.Codegree
open Finset

theorem threshold {c e : ℝ} (he : e = 1 - 8*c) (hc : 3/25 < c) :
    3*e < c ∧ 1 < 10*c - 5*e ∧ e < 1/25 := by
  constructor
  · linarith
  constructor <;> linarith

theorem maximum {c e r t u v a b g : ℝ} (he : e = 1 - 8*c) (hc : 3/25 < c)
    (hr : r ≤ e) (ht : t+u ≤ c+e-r+a) (hv : t+v ≤ c+e-r+b)
    (hu : c-g ≤ u+v) (hdis : a+b+g ≤ r) :
    2*t ≤ c+2*e-r ∧ t < c-r := by
  constructor <;> linarith

theorem consecutive {c e r u v a b g : ℝ} (he : e = 1 - 8*c) (hc : 3/25 < c)
    (hu : c-a-e ≤ u) (hv : c-b-e ≤ v) (ht : u+v ≤ c+e-r+g)
    (hdis : a+b+g ≤ r) : False := by
  linarith

theorem charges {c e q t : ℝ} (hq : 0 ≤ q) (ht : t ≤ c/2+e)
    (hu : c/2-e ≤ t) (he : e = 1-8*c) :
    (c+q-t)^2+t^2 ≤ (1/8)^2/2+(q-e/8)/8+(q-e/8)^2/2+2*(e+q/2)^2 := by
  have h : (t-(c+q)/2)^2 ≤ (e+q/2)^2 := by
    nlinarith [mul_nonneg (show 0 ≤ e+q/2-(t-(c+q)/2) by linarith)
      (show 0 ≤ e+q/2+(t-(c+q)/2) by linarith)]
  rw [show c = (1-e)/8 by linarith] at h ⊢
  nlinarith

theorem cost {c e : ℝ} (he : e = 1-8*c) (hn : 0 ≤ e) (hc : 3/25 < c)
    (q t : Fin 8 → ℝ) (hq : ∀ i, 0 ≤ q i) (hs : ∑ i, q i = e)
    (ht : ∀ i, t i ≤ c/2+e) (hu : ∀ i, c/2-e ≤ t i) :
    (∑ i, ((c+q i-t i)^2+(t i)^2)) ≤ 1/16+19*e^2 ∧
    (5/16+19*e^2)/10 < 1/25 := by
  constructor
  · have h : ∀ i, q i ≤ e := by
      intro i
      rw [← hs]
      exact single_le_sum (f := q) (fun j _ => hq j) (mem_univ i)
    have hx : ∀ i, (c+q i-t i)^2+(t i)^2 ≤
        (1/128-e/64+257*e^2/128)+(1/8+23*e/8)*q i := by
      intro i
      nlinarith [charges (hq i) (ht i) (hu i) he,
        mul_le_mul_of_nonneg_right (h i) (hq i)]
    apply le_trans (sum_le_sum (fun i _ => hx i))
    rw [sum_add_distrib, ← mul_sum, hs, sum_const, card_univ, Fintype.card_fin]
    norm_num
    nlinarith [sq_nonneg e]
  · nlinarith [mul_nonneg hn (sub_nonneg.mpr (threshold he hc).2.2.le)]
end Erdos.P23.Codegree
