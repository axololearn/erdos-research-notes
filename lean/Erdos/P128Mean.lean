module
public import Erdos.P128Local

/-! Removal using a bound on the mean degree, with quadratic gain. -/
@[expose] public section
namespace Erdos.P128.Mean
open Finset Erdos.P128.Local

private theorem scalar {M m r d S t J : ℝ} (hm : m ≤ M)
    (hd : 0 ≤ d) (hd1 : d ≤ 1) (hr : 0 < r) (hr2 : 2*r < 1)
    (hMr : r ≤ M) (ht : t ≤ 1)
    (h : M*r ≤ 4*(1-t)*(M-r)*(1-r)) (hj : 0 ≤ J)
    (hs : M*d-(M-m)/2+(1-t)*(d-M)^2+J ≤ S) :
    ∃ p q : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ 0 ≤ q ∧ q ≤ 1 ∧ p*(1-q*d) = 1-r ∧
      p^2*(m-2*q*S) ≤ M*(1-2*r)-2*min r ((1-r)^2)*J := by
  have hm0 : 0 < M := hr.trans_le hMr
  by_cases hb : r ≤ d
  · have hp := hr.trans_le hb
    refine ⟨1,r/d,zero_le_one,le_rfl,div_nonneg hr.le hp.le,
      (div_le_one hp).mpr hb,by rw [one_mul,div_mul_cancel₀ _ hp.ne'],?_⟩
    rw [one_pow, one_mul, show 2*(r/d)*S = 2*r*S/d by ring]
    have hc : 2*r*M - (M-m)+2*min r ((1-r)^2)*J ≤ 2*r*S/d := by
      rw [le_div_iff₀ hp]
      have hv : min r ((1-r)^2)*d ≤ r := by
        apply le_trans (mul_le_mul_of_nonneg_right (min_le_left _ _) hd)
        simpa using mul_le_mul_of_nonneg_left hd1 hr.le
      linarith only [mul_le_mul_of_nonneg_left hs hr.le,
        mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hb),
        mul_nonneg (mul_nonneg hr.le (sub_nonneg.mpr ht)) (sq_nonneg (d-M)),
        mul_le_mul_of_nonneg_right hv hj]
    linarith only [hc]
  · have hb' : d < r := lt_of_not_ge hb
    have hp : 0 < 1-d := by linarith
    have hq : 0 < 1-r := by linarith
    refine ⟨(1-r)/(1-d),1,div_nonneg hq.le hp.le,
      (div_le_one hp).mpr (by linarith),zero_le_one,le_rfl,
      by rw [one_mul,div_mul_cancel₀ _ hp.ne'],?_⟩
    have hv : M*r*(r-d) ≤ (1-t)*(1-r)*(d-M)^2 := by
      linarith only [mul_le_mul_of_nonneg_right h (sub_nonneg.mpr hb'.le),
        mul_nonneg (mul_nonneg (sub_nonneg.mpr ht) hq.le) (sq_nonneg (M-2*r+d))]
    have hJ : min r ((1-r)^2)*(1-d)^2 ≤ (1-r)^2 := by
      apply le_trans (mul_le_mul_of_nonneg_right (min_le_right _ _) (sq_nonneg _))
      exact mul_le_of_le_one_right (sq_nonneg _) (by nlinarith)
    rw [div_pow, div_mul_eq_mul_div, div_le_iff₀ (by positivity : 0 < (1-d)^2)]
    linarith only [mul_le_mul_of_nonneg_left hs (sq_nonneg (1-r)),
      mul_le_mul_of_nonneg_right hv hq.le,
      mul_nonneg (mul_nonneg hm0.le (sub_nonneg.mpr hr2.le)) (sq_nonneg (r-d)),
      mul_le_mul_of_nonneg_right hJ hj]

variable {V : Type*} [Fintype V] (A : V → V → ℝ) (w : V → ℝ)

noncomputable def gain (M t : ℝ) :=
  (1/2-M)*(M-volume A w)+t*∑ i, w i*(deg A w i-M)^2

theorem sparse [Nonempty V] (ha : ∀ i j, A i j = A j i)
    (hA : ∀ i j, 0 ≤ A i j ∧ A i j ≤ 1)
    (ht : ∀ i j k, A i j * A i k * A j k = 0)
    (hw : ∑ i, w i = 1) (hp : ∀ i, 0 < w i)
    {M r t : ℝ} (hm : volume A w ≤ M) (hM : M ≤ 1/2)
    (hr : 0 < r) (hr2 : 2*r < 1) (hMr : r ≤ M)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (h : M*r ≤ 4*(1-t)*(M-r)*(1-r)) :
    ∃ u : V → ℝ, (∀ i, 0 ≤ u i ∧ u i ≤ w i) ∧ ∑ i, u i = 1-r ∧
      volume A u ≤ M*(1-2*r)-2*min r ((1-r)^2)*gain A w M t := by
  let d := deg A w
  let m := volume A w
  let J := gain A w M t
  let S := deg A (fun i => w i*d i)
  let F := fun i => M*d i-(M-m)/2+(1-t)*(d i-M)^2+J
  have hn : 0 ≤ J :=
    add_nonneg (mul_nonneg (sub_nonneg.mpr hM) (sub_nonneg.mpr hm))
      (mul_nonneg ht0 (sum_nonneg fun i _ => mul_nonneg (hp i).le (sq_nonneg _)))
  have hs : (∑ i, w i*F i) = ∑ i, w i*S i := by
    have h1 : ∀ i, w i*F i = w i*d i*d i - M*(w i*d i)
        + (M^2-(M-m)/2+J)*w i - t*(w i*(d i-M)^2) := by
      intro i
      unfold F
      ring
    have h2 : (∑ i, w i*S i) = ∑ i, w i*d i*d i :=
      cross A w ha (fun i => w i*d i)
    have h3 : (∑ i, w i*d i) = m := rfl
    rw [h2]
    simp only [h1, sum_sub_distrib, sum_add_distrib, ← mul_sum, hw, h3]
    change _ - M*m + (M^2-(M-m)/2+
      ((1/2-M)*(M-m)+t*∑ i, w i*(d i-M)^2))*1 - _ = _
    ring
  obtain ⟨x,hx⟩ : ∃ i, F i ≤ S i := by
    by_contra! hbad
    exact (ne_of_gt (sum_lt_sum_of_nonempty univ_nonempty
      (fun i _ => mul_lt_mul_of_pos_left (hbad i) (hp i)))) hs
  have hd : 0 ≤ d x :=
    sum_nonneg (fun j _ => mul_nonneg (hp j).le (hA x j).1)
  have hd1 : d x ≤ 1 := by
    apply le_trans _ hw.le
    exact sum_le_sum fun i _ => mul_le_of_le_one_right (hp i).le (hA x i).2
  obtain ⟨p,q,hp0,hp1,hq0,hq1,hunit,hcost⟩ :=
    scalar hm hd hd1 hr hr2 hMr ht1 h hn hx
  refine ⟨fun i => p * (w i - q * (w i * A x i)), ?_, ?_, ?_⟩
  · intro i
    have hu := mul_le_mul_of_nonneg_left (hA x i).2 (hp i).le
    have hl := mul_nonneg (hp i).le (hA x i).1
    have hv := mul_le_mul_of_nonneg_right hq1 hl
    have hz : 0 ≤ w i - q * (w i * A x i) := by linarith
    exact ⟨mul_nonneg hp0 hz, by linarith [mul_nonneg hq0 hl, mul_le_mul_of_nonneg_right hp1 hz]⟩
  · rw [← mul_sum, sum_sub_distrib, ← mul_sum, hw]
    exact hunit
  · rw [shift A w ha ht]
    exact hcost

end Erdos.P128.Mean
