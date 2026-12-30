module
public import Erdos.P23Pairs

/-! Numerical and polynomial lemmas for the edge-direction rounding. -/
@[expose] public section
namespace Erdos.P23.Gram

noncomputable def F (t : ℝ) := (1 - t) * (t - 1/5)^2
noncomputable def D (t : ℝ) := (13/5 - t) * (t + 3/5)^2
noncomputable def Phi (t : ℝ) := (25/32) * (t - 1/5) * (t - 1)

theorem tangent (t : ℝ) : F t = 128/125 - (16/5)*(t+3/5) + D t := by
  unfold F D
  ring

theorem nonedge {t : ℝ} (hl : -1 ≤ t) (hh : t ≤ 1) :
    (Phi t)^2 ≤ 1.34 * F t := by
  have hp : 0 ≤ (1-t)*(t-1/5)^2 := mul_nonneg (by linarith) (sq_nonneg _)
  have hq : (25/32:ℝ)^2 * (1-t) ≤ 1.34 := by linarith
  unfold F Phi
  linarith only [mul_le_mul_of_nonneg_right hq hp]

theorem edge {t : ℝ} (hl : -1 ≤ t) (hh : t ≤ 1) :
    (1-Phi t)^2 ≤ 1.34 * D t := by
  have hq : (25/32:ℝ)^2 * (t-1.8)^2 ≤ 1.34*(2.6-t) := by
    linarith only [mul_nonneg (sub_nonneg.mpr hh) (sub_nonneg.mpr hl), hl]
  unfold D Phi
  linarith only [mul_le_mul_of_nonneg_right hq (sq_nonneg (t+3/5))]

theorem rounding {p delta beta : ℝ} (hp : 0.31244 ≤ p)
    (hd : delta = 1.024*(0.3125-p)) (he : 4*beta ≤ 0.125 + 546*delta) :
    beta < 1/25 := by linarith

theorem budget {p : ℝ} (hp : 0.2486 ≤ p) :
    137.5*(1/200000) < p * 0.053^2 ∧
    (5/8)*(1/200000) < p * 0.004^2 := by constructor <;> linarith

theorem moments :
    25*(1/200000:ℝ) / 0.44 < (0.070-0.053)^2 ∧
    25*(1/200000:ℝ) < (0.065-0.053)^2 ∧
    1.34*(1/200000:ℝ) < 0.0026^2 := by constructor <;> norm_num

theorem final_bound {beta p b a u : ℝ} (hp : p ≤ 0.3197)
    (hb : b ≤ 0.065^2) (ha : a ≤ 0.070^2)
    (hu : 0.947^2 ≤ (5/2)^2 * 0.808 * u)
    (h : 4*beta ≤ p + 0.0026 + (25/32)*(b+0.2*a)-(15/16)*u) :
    beta < 1/25 := by linarith

noncomputable def q (t : ℝ) := t^3 - 1.24*t + 0.24

theorem q_nonedge {t : ℝ} (hl : -1 ≤ t) (hh : t ≤ 1) :
    (q t)^2 ≤ 1.3^2 * F t := by
  have h : (1-t)*(t+1.2)^2 ≤ 1.3^2 := by
    linarith only [mul_nonneg (sq_nonneg (t-4/15)) (show 0 ≤ t+29/15 by linarith)]
  have h' := mul_le_mul_of_nonneg_right h (show 0 ≤ (1-t)*(t-0.2)^2 from
    mul_nonneg (by linarith) (sq_nonneg _))
  unfold q F
  linarith only [h']

theorem q_edge {t : ℝ} (hl : -1 ≤ t) (hh : t ≤ 1) :
    (q t - 0.768)^2 ≤ 1.3^2 * D t := by
  have a : 0 ≤ 1 + (t^2-0.6*t-0.88) := by linarith only [sq_nonneg (t-0.3)]
  have b : 0 ≤ 1 - (t^2-0.6*t-0.88) := by
    linarith only [hl, mul_nonneg (sub_nonneg.mpr hh) (sub_nonneg.mpr hl)]
  have h : (t^2-0.6*t-0.88)^2 ≤ 1.3^2*(2.6-t) := by linarith only [hh, mul_nonneg a b]
  unfold q D
  linarith only [mul_le_mul_of_nonneg_right h (sq_nonneg (t+0.6))]

theorem triangle {a b c : ℝ} (ha : a ≤ 1) (hb : b ≤ 1) (hc : c ≤ 1)
    (hs : -1.5 ≤ a + b + c) : 0.048 ≤ D a + D b + D c := by
  unfold D
  linarith only [hs, sq_nonneg (a+0.5), sq_nonneg (b+0.5), sq_nonneg (c+0.5),
    mul_nonneg (sub_nonneg.mpr ha) (sq_nonneg (a+0.6)),
    mul_nonneg (sub_nonneg.mpr hb) (sq_nonneg (b+0.6)),
    mul_nonneg (sub_nonneg.mpr hc) (sq_nonneg (c+0.6))]

theorem triangle_loss {t z S : ℝ} (ht : 0 ≤ t) (hu : t^2 ≤ 2 + 2*z)
    (hs : 0.048 ≤ S) (hz : 1.6*(z+0.6)^2 ≤ S) : (t-0.4)^2 ≤ 11*S := by
  rcases le_total z (-0.44) with h|h
  · have ht' : t ≤ 1.06 := by nlinarith
    linarith only [ht', hs, mul_nonneg ht (sub_nonneg.mpr ht')]
  · have ht' : t ≤ 1.5+z := by linarith only [hu,sq_nonneg (t-1)]
    have h' : (t-0.4)^2 ≤ (0.5+(z+0.6))^2 := by
      linarith only [mul_nonneg (sub_nonneg.mpr ht') (show 0 ≤ t+z+0.7 by linarith)]
    linarith only [h', hz, h, sq_nonneg (z+0.44)]

theorem unrestricted {beta p b a u : ℝ} (hp : p ≤ 0.3165)
    (hb : b ≤ 0.070^2) (ha : a ≤ 0.075^2)
    (hu : 0.942^2 ≤ (5/2)^2 * 0.808 * u)
    (h : 4*beta ≤ p + 0.0026 + (25/32)*(b+0.2*a)-(15/16)*u) :
    beta < 1/25 := by linarith

theorem equality_masses {d b : ℝ}
    (h : b-0.6*d+0.2*(1-b-d)=0) (h' : b-0.216*d+0.008*(1-b-d)=0) :
    b=1/16 ∧ d=5/16 := by constructor <;> linarith

theorem positive_part {t l x : ℝ} (hx : 0 ≤ x) :
    -l*x-(7/16)*x^2 ≤ t*x + (4/7)*(max (-l-t) 0)^2 := by
  rcases le_total (-l-t) 0 with h|h
  · rw [max_eq_right h]
    linarith only [mul_nonpos_of_nonpos_of_nonneg h hx,sq_nonneg x]
  · rw [max_eq_left h]
    linarith only [sq_nonneg (x-(8/7)*(-l-t))]

theorem attain (t l : ℝ) :
    let r := max (-l-t) 0;
    -l*((8/7)*r)-(7/16)*((8/7)*r)^2 = t*((8/7)*r) + (4/7)*r^2 := by
  dsimp
  rcases le_total (-l-t) 0 with h|h
  · rw [max_eq_right h]
    ring
  · rw [max_eq_left h]
    ring

theorem dual {ι : Type*} (s : Finset ι) (l x : ι → ℝ) (t : ℝ)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hs : ∑ i ∈ s, x i = 1) :
    (∑ i ∈ s, (-l i*x i-(7/16)*(x i)^2)) ≤
         t + (4/7)*∑ i ∈ s, (max (-l i-t) 0)^2 := by
  have h := Finset.sum_le_sum (s := s)
    (fun i hi => positive_part (t := t) (l := l i) (hx i hi))
  rwa [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hs, mul_one] at h

end Erdos.P23.Gram
