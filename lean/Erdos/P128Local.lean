module
public import Erdos.P128Half
public import Erdos.P128Double

/-! Sparse selections in a weighted triangle-free graph after deleting up to one third. -/
@[expose] public section
namespace Erdos.P128.Local
open Finset

variable {V : Type*} [Fintype V]

noncomputable def deg (A : V → V → ℝ) (w : V → ℝ) (i : V) := ∑ j, w j * A i j
noncomputable def volume (A : V → V → ℝ) (w : V → ℝ) := ∑ i, w i * deg A w i
noncomputable def variance (A : V → V → ℝ) (w : V → ℝ) :=
  ∑ i, w i * (deg A w i - volume A w)^2

variable (A : V → V → ℝ) (w : V → ℝ)

theorem cross (ha : ∀ i j, A i j = A j i) (v : V → ℝ) :
    ∑ i, w i * deg A v i = ∑ i, v i * deg A w i := by
  simp only [deg, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl (fun i _ => sum_congr rfl (fun j _ => ?_))
  rw [ha j i]
  ring

theorem shift (ha : ∀ i j, A i j = A j i)
    (ht : ∀ i j k, A i j * A i k * A j k = 0) (x : V) (p q : ℝ) :
    volume A (fun i => p * (w i - q * (w i * A x i))) =
      p^2 * (volume A w - 2*q * deg A (fun i => w i * deg A w i) x) := by
  let v := fun i => w i * A x i
  have hv : volume A v = 0 := by
    simp only [volume, deg, mul_sum]
    refine sum_eq_zero fun i _ => sum_eq_zero fun j _ => ?_
    change w i * A x i * (w j * A x j * A i j) = 0
    rw [show w i * A x i * (w j * A x j * A i j) =
      w i * w j * (A x i * A x j * A i j) by ring, ht, mul_zero]
  have hd : ∀ i, deg A (fun j => p * (w j - q * v j)) i =
      p * (deg A w i - q * deg A v i) := by
    intro i
    simp only [deg, mul_sum, ← sum_sub_distrib]
    exact sum_congr rfl fun _ _ => by ring
  have hs : deg A (fun i => w i * deg A w i) x = ∑ i, v i * deg A w i := by
    unfold v
    rw [deg]
    exact sum_congr rfl fun _ _ => by ring
  change volume A (fun i => p * (w i - q * v i)) = _
  unfold volume at hv ⊢
  rw [hs]
  simp_rw [hd]
  have expand : ∀ i, p * (w i - q * v i) * (p * (deg A w i - q * deg A v i)) =
      p^2 * (w i * deg A w i - q * (w i * deg A v i) -
        q * (v i * deg A w i) + q^2 * (v i * deg A v i)) := fun _ => by ring
  simp only [expand, ← mul_sum, sum_add_distrib, sum_sub_distrib]
  rw [cross A w ha v, hv]
  ring

private theorem dispersion (hw : ∑ i, w i = 1) (ha : ∀ i j, A i j = A j i) :
    (∑ i, w i * deg A (fun j => w j * deg A w j) i) =
      variance A w + (volume A w)^2 := by
  rw [cross A w ha]
  have he : ∀ i, w i * (deg A w i - volume A w)^2 =
      w i * deg A w i * deg A w i - 2*volume A w*(w i * deg A w i) +
        (volume A w)^2 * w i := fun _ => by ring
  unfold variance
  simp only [he, sum_add_distrib, sum_sub_distrib, ← mul_sum, hw]
  unfold volume
  ring

private theorem scalar {d m S J D r : ℝ} (hd : 0 ≤ d) (hu : d ≤ D) (hD : D ≤ 1)
    (hb : r ≤ D) (hr : 0 < r) (hr3 : 3*r ≤ 1) (hj : 0 ≤ J)
    (hs : (D - (D-m)/(2*r))*d +
      ((1-2*r)/(2*r)*m - min ((1-2*r)/(2*r)*m) (D-m))*(D-d) + J ≤ S) :
    ∃ p q : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ 0 ≤ q ∧ q ≤ 1 ∧ p*(1-q*d) = 1-r ∧
      p^2*(m-2*q*S) ≤ D*(1-2*r)-2*r*J := by
  let L := D - (D-m)/(2*r)
  let C := (1-2*r)/(2*r)*m - min ((1-2*r)/(2*r)*m) (D-m)
  have hC : 0 ≤ C := sub_nonneg.mpr (min_le_left _ _)
  have hL : 2*r*L = m - D*(1-2*r) := by
    unfold L
    field_simp
    ring
  change L*d + C*(D-d) + J ≤ S at hs
  by_cases h : r ≤ d
  · have hp := hr.trans_le h
    refine ⟨1,r/d,zero_le_one,le_rfl,div_nonneg hr.le hp.le,
      (div_le_one hp).mpr h,by rw [one_mul,div_mul_cancel₀ _ hp.ne'],?_⟩
    have hx : L*d + d*J ≤ S := by
      linarith [mul_nonneg hC (sub_nonneg.mpr hu), mul_le_mul_of_nonneg_right (hu.trans hD) hj]
    have hq : r*(L+J) ≤ r/d*S := by
      rw [div_mul_eq_mul_div, le_div_iff₀ hp]
      linarith only [mul_le_mul_of_nonneg_left hx hr.le]
    linarith
  · have ht : d < r := lt_of_not_ge h
    have hp : 0 < 1-d := by linarith
    have hq : 0 < 1-r := by linarith
    refine ⟨(1-r)/(1-d),1,div_nonneg hq.le hp.le,
      (div_le_one hp).mpr (by linarith),zero_le_one,le_rfl,
      by rw [one_mul,div_mul_cancel₀ _ hp.ne'],?_⟩
    have hm : (1-r)*(L-C) ≤ D*(1-2*r) := by
      have hle : L-C ≤ L - ((1-2*r)/(2*r)*m - (D-m)) := by
        unfold C
        linarith only [min_le_right ((1-2*r)/(2*r)*m) (D-m)]
      apply le_trans (mul_le_mul_of_nonneg_left hle hq.le)
      have id : D*(1-2*r) - (1-r)*(L - ((1-2*r)/(2*r)*m - (D-m))) =
          D*(1-3*r)/(2*r) := by
        unfold L
        field_simp
        ring
      linarith only [id, div_nonneg (mul_nonneg (hr.le.trans hb) (sub_nonneg.mpr hr3))
        (show (0:ℝ) ≤ 2*r by positivity)]
    have hv : m-2*S+2*J ≤ D*(1-2*r)+2*(L-C)*(r-d) := by
      linarith only [hL,hs,mul_nonneg hC (sub_nonneg.mpr hb)]
    have ha : r*(1-d)^2 ≤ (1-r)^2 := by
      have h0 : (1-d)^2 ≤ 1 := by nlinarith
      linarith [sq_nonneg r, mul_le_mul_of_nonneg_left h0 hr.le]
    rw [div_pow, div_mul_eq_mul_div, div_le_iff₀ (by positivity : 0 < (1-d)^2)]
    linarith only [mul_le_mul_of_nonneg_left hv (sq_nonneg (1-r)),
      mul_le_mul_of_nonneg_right hm (mul_nonneg hq.le (sub_nonneg.mpr ht.le)),
      mul_nonneg (mul_nonneg (hr.le.trans hb) (show 0 ≤ 1-2*r by linarith)) (sq_nonneg (r-d)),
      mul_le_mul_of_nonneg_right ha hj]

noncomputable def saving (D r : ℝ) :=
  variance A w + min ((1-2*r)/(2*r)*volume A w) (D-volume A w) * (D-volume A w)

theorem local_density [Nonempty V] (ha : ∀ i j, A i j = A j i)
    (hA : ∀ i j, 0 ≤ A i j ∧ A i j ≤ 1)
    (ht : ∀ i j k, A i j * A i k * A j k = 0)
    (hw : ∑ i, w i = 1) (hp : ∀ i, 0 < w i)
    {D r : ℝ} (hD : D ≤ 1) (hdeg : ∀ i, deg A w i ≤ D)
    (hr : 0 < r) (hb : r ≤ D) (hr3 : 3*r ≤ 1) :
    ∃ u : V → ℝ, (∀ i, 0 ≤ u i ∧ u i ≤ w i) ∧ ∑ i, u i = 1-r ∧
      volume A u ≤ D*(1-2*r)-2*r*saving A w D r := by
  let d := deg A w
  let m := volume A w
  let S := deg A (fun i => w i * d i)
  let L := D - (D-m)/(2*r)
  let c := (1-2*r)/(2*r)
  let k := min (c*m) (D-m)
  let J := saving A w D r
  have hd : ∀ i, 0 ≤ d i := fun i =>
    sum_nonneg (fun j _ => mul_nonneg (hp j).le (hA i j).1)
  have hm : 0 ≤ m := sum_nonneg (fun i _ => mul_nonneg (hp i).le (hd i))
  have hdm : m ≤ D := by
    calc
      m ≤ ∑ i, w i * D := sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hdeg i) (hp i).le)
      _ = D := by rw [← sum_mul, hw, one_mul]
  have hj : 0 ≤ J := by
    have hc : 0 ≤ c := div_nonneg (by linarith) (by positivity)
    exact add_nonneg (sum_nonneg fun i _ => mul_nonneg (hp i).le (sq_nonneg _))
      (mul_nonneg (le_min (mul_nonneg hc hm) (sub_nonneg.mpr hdm)) (sub_nonneg.mpr hdm))
  have hsum : (∑ i, w i * (L*d i+(c*m-k)*(D-d i)+J)) = ∑ i, w i * S i := by
    have hv : (∑ i, w i * d i) = m := rfl
    have hx : ∀ i, w i * (L*d i+(c*m-k)*(D-d i)+J) =
        (L-(c*m-k))*(w i*d i) + ((c*m-k)*D+J)*w i := fun _ => by ring
    simp only [hx, sum_add_distrib, ← mul_sum, hv, hw]
    rw [show (∑ i, w i * S i) = variance A w + m^2 from dispersion A w hw ha]
    change (L-(c*m-k))*m+((c*m-k)*D+(variance A w+k*(D-m)))*1 =
      variance A w + m^2
    unfold L c
    field_simp
    ring
  obtain ⟨x,hx⟩ : ∃ i, L*d i+(c*m-k)*(D-d i)+J ≤ S i := by
    by_contra! h
    exact (ne_of_gt (sum_lt_sum_of_nonempty univ_nonempty
      (fun i _ => mul_lt_mul_of_pos_left (h i) (hp i)))) hsum
  obtain ⟨p,q,hp0,hp1,hq0,hq1,hunit,hcost⟩ :=
    scalar (hd x) (hdeg x) hD hb hr hr3 hj hx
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

private theorem mean_le (hw : ∑ i, w i = 1) (hp : ∀ i, 0 < w i)
    {D : ℝ} (hdeg : ∀ i, deg A w i ≤ D) : volume A w ≤ D := by
  calc
    volume A w ≤ ∑ i, w i * D :=
      sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hdeg i) (hp i).le)
    _ = D := by rw [← sum_mul, hw, one_mul]

private theorem scaled (p : ℝ) : volume A (fun i => p*w i) = p^2 * volume A w := by
  simp only [volume, deg, mul_sum]
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  ring

theorem sparse [Nonempty V] (ha : ∀ i j, A i j = A j i)
    (hA : ∀ i j, 0 ≤ A i j ∧ A i j ≤ 1)
    (ht : ∀ i j k, A i j * A i k * A j k = 0)
    (hw : ∑ i, w i = 1) (hp : ∀ i, 0 < w i)
    {D r : ℝ} (hD : D ≤ 1) (hdeg : ∀ i, deg A w i ≤ D)
    (hr : 0 ≤ r) (hb : r ≤ D) (hr3 : 3*r ≤ 1) :
    ∃ u : V → ℝ, (∀ i, 0 ≤ u i ∧ u i ≤ w i) ∧ ∑ i, u i = 1-r ∧
      volume A u ≤ D*(1-2*r) ∧
      (volume A u = D*(1-2*r) → ∀ i, deg A w i = D) := by
  have hm := mean_le A w hw hp hdeg
  have eq : volume A w = D → ∀ i, deg A w i = D := by
    intro h i
    by_contra hi
    have hlt : volume A w < ∑ j, w j * D :=
      sum_lt_sum (fun j _ => mul_le_mul_of_nonneg_left (hdeg j) (hp j).le)
      ⟨i, mem_univ _, mul_lt_mul_of_pos_left (lt_of_le_of_ne (hdeg i) hi) (hp i)⟩
    rw [← sum_mul,hw,one_mul] at hlt
    exact hlt.ne h
  rcases hr.eq_or_lt with h|h
  · subst r
    exact ⟨w,fun i => ⟨(hp i).le,le_rfl⟩,by simpa using hw,
      by simpa using hm,by simpa using eq⟩
  by_cases hm0 : 0 < volume A w
  · obtain ⟨u,hu,hs,hcost⟩ := local_density A w ha hA ht hw hp hD hdeg h hb hr3
    have hvariance : 0 ≤ variance A w :=
      sum_nonneg fun i _ => mul_nonneg (hp i).le (sq_nonneg _)
    have hc : 0 < (1-2*r)/(2*r) := div_pos (by linarith) (by linarith)
    rcases hm.eq_or_lt with he|hlt
    · refine ⟨u,hu,hs,?_,fun _ => eq he⟩
      unfold saving at hcost
      rw [he, sub_self, mul_zero, add_zero] at hcost
      exact hcost.trans (sub_le_self _ (mul_nonneg (by linarith) hvariance))
    · have hsave : 0 < saving A w D r := add_pos_of_nonneg_of_pos hvariance
        (mul_pos (lt_min (mul_pos hc hm0) (sub_pos.mpr hlt)) (sub_pos.mpr hlt))
      have hl := hcost.trans_lt (sub_lt_self _ (mul_pos (show 0 < 2*r by linarith) hsave))
      exact ⟨u,hu,hs,hl.le,fun hx => (hl.ne hx).elim⟩
  · have ht0 : volume A (fun i => (1-r)*w i) < D*(1-2*r) := by
      rw [scaled]
      exact lt_of_le_of_lt (mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) (le_of_not_gt hm0))
        (mul_pos (h.trans_le hb) (by linarith))
    exact ⟨_,fun i => ⟨mul_nonneg (by linarith) (hp i).le,by nlinarith [hp i]⟩,
      by rw [← mul_sum,hw,mul_one],ht0.le,fun hx => (ht0.ne hx).elim⟩

theorem regular (ha : ∀ i j, A i j = A j i)
    (hA : ∀ i j, 0 ≤ A i j) (hw : ∑ i, w i = 1)
    {D r : ℝ} (hdeg : ∀ i, deg A w i = D)
    (u : V → ℝ) (hu : ∀ i, u i ≤ w i) (hs : ∑ i, u i = 1-r) :
    D*(1-2*r) ≤ volume A u := by
  let v := fun i => w i-u i
  have hn : ∀ i, 0 ≤ v i := fun i => sub_nonneg.mpr (hu i)
  have h0 : 0 ≤ volume A v := sum_nonneg fun i _ =>
    mul_nonneg (hn i) (sum_nonneg fun j _ => mul_nonneg (hn j) (hA i j))
  have hd : ∀ i, deg A v i = deg A w i - deg A u i := by
    intro i
    simp only [deg, v, sub_mul, sum_sub_distrib]
  unfold volume at h0 ⊢
  simp only [hd] at h0
  unfold v at h0
  simp only [sub_mul, mul_sub, sum_sub_distrib] at h0
  rw [cross A w ha u] at h0
  simp only [hdeg, ← sum_mul,hw,hs] at h0
  linarith

end Erdos.P128.Local
