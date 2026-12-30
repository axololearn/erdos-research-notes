module
public import Erdos.P23Pairs

/-! Local and aggregate estimates for a large C5-colourable induced subgraph. -/
@[expose] public section
namespace Erdos.P23.Core

theorem extremum {r d b v S T : ℝ} (hv : 0 ≤ r-d-v) (hw : r-d-v ≤ v)
    (hs : S+T ≤ d) (ht : S ≤ d-b/2) :
    v*(r-d-v)+v*S+(r-d-v)*T ≤ (r^2-2*d*b+b^2)/4 := by
  linarith only [mul_le_mul_of_nonneg_left hs hv,
    mul_le_mul_of_nonneg_left ht (sub_nonneg.mpr hw), sq_nonneg (v-(r-b)/2)]

theorem first {D d b : ℝ} (hd : 0 ≤ D) (hb : b ≤ d)
    (he : 2*d*b-b^2 ≤ D^2) : b ≤ D := by
  by_contra! h
  have hpos : 0 ≤ b := hd.trans h.le
  linarith only [he, mul_nonneg (sub_nonneg.mpr hb) hpos,
    mul_pos (sub_pos.mpr h) (show 0 < b+D by linarith)]

theorem second {r D d b : ℝ} (hb : b ≤ d)
    (he : 2*d*b-b^2 ≤ D^2) (hr : d ≤ r) (hl : 3*r ≤ 5*D) :
    d+b ≤ 2*D := by
  by_contra! h
  have h1 : 0 ≤ d-D := by linarith
  have h2 : 0 < 2*(d-D)-(d-b) := by linarith
  linarith only [he, mul_nonneg h1 (show 0 ≤ 5*D-3*d by linarith),
    mul_pos h2 (show 0 < 2*(d-D)+(d-b) by linarith)]

theorem charge {z B g W t : ℝ} (hz : 0 < z)
    (h : t*z*B ≤ z*(z*W-g)) : g+t*B ≤ z*W := by
  apply le_of_mul_le_mul_left _ hz
  linarith

theorem finish {z r L p D β : ℝ} (hl : 4*z ≤ L)
    (ha : p/2+z*L ≤ 1/5) (hb : (r^2-L^2)/4+2*z*L ≤ 1/5)
    (h1 : D ≤ L → 5*β ≤ p/2+z*L)
    (h2 : L < D → 5*β ≤ (r^2-D^2)/4+2*z*D) : β ≤ 1/25 := by
  rcases le_or_gt D L with h | h
  · linarith [h1 h]
  · linarith only [hb,h2 h,
      mul_nonneg (sub_nonneg.mpr h.le) (show 0 ≤ D+L-8*z by linarith)]

theorem constants {p : ℝ} (hp : p ≤ 3197/10000) :
    let z : ℝ := 636/10000
    let r := 1-z
    let L : ℝ := 6312/10000
    3*r/5 ≤ L ∧ r/2+2*z ≤ L ∧ 4*z ≤ L ∧ p/2+z*L ≤ 1/5 ∧
      (r^2-L^2)/4+2*z*L ≤ 1/5 := by
  dsimp only
  exact ⟨by norm_num, by norm_num, by norm_num, by linarith, by norm_num⟩


open Finset

theorem charging {ι : Type*} (s : Finset ι) (m g : ι → ℝ) (w : ι → ι → ℝ)
    (sym : ∀ i j, w i j = w j i) (z W t : ℝ)
    (hZ : ∑ i ∈ s, m i = z) (hz : 0 < z)
    (hg : ∀ i ∈ s, g i ≤ W)
    (hw : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ w i j)
    (hr : ∀ i ∈ s, ∑ j ∈ s, w i j ≤ z*m i)
    (he : ∀ i ∈ s, ∀ j ∈ s, 0 < w i j → g i+g j ≤ 2*W-t*z) :
    (∑ i ∈ s, m i * g i) + t * ((∑ i ∈ s, ∑ j ∈ s, w i j)/2) ≤ z*W := by
  have inner (i : ι) (hi : i ∈ s) :
      ∑ j ∈ s, w i j*(W-g i) ≤ z*m i*(W-g i) := by
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (hr i hi) (sub_nonneg.mpr (hg i hi))
  have hsum := sum_le_sum inner
  have flip : (∑ i ∈ s, ∑ j ∈ s, w i j*(W-g j)) =
      (∑ i ∈ s, ∑ j ∈ s, w i j*(W-g i)) := by
    conv_lhs => rw [sum_comm]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intro j _
    rw [sym j i]
  have pair (i : ι) (hi : i ∈ s) (j : ι) (hj : j ∈ s) :
      t*z*w i j ≤ w i j*(W-g i)+w i j*(W-g j) := by
    rcases (hw i hi j hj).eq_or_lt with h | h
    · rw [← h]
      simp
    · linarith only [mul_le_mul_of_nonneg_left (he i hi j hj h) h.le]
  have htot := sum_le_sum (fun i hi => sum_le_sum (pair i hi))
  simp only [sum_add_distrib, ← mul_sum, flip] at htot
  have expr : (∑ i ∈ s, z*m i*(W-g i)) =
      z*(z*W - ∑ i ∈ s, m i*g i) := by
    simp only [mul_assoc, ← mul_sum, mul_sub, sum_sub_distrib, ← sum_mul, hZ]
  apply charge hz
  linarith only [htot, hsum, expr]

theorem balances {p A G D U V X Y Z F J β : ℝ}
    (ht : p/2=A+G+D+U+V+X+Y+Z)
    (hc : 5*β ≤ A+2*D+U+3*V+2*X+3*Y+5*Z)
    (hD : D=2*(F-A)) (hG : J-G=X) :
    5*β ≤ 3*p/2-(2*F+3*J+2*U-2*X-2*Z) := by
  linarith

end Erdos.P23.Core
