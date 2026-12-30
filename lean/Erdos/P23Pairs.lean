module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FieldSimp

/-! The two-edge cancellation and local estimates for triangle-free bipartization. -/
@[expose] public section
namespace Erdos.P23.Pairs
open Finset

theorem cancel {ι : Type*} (s : Finset ι) (mass value : ι → ℝ)
    (R : ι → ι → Prop) [DecidableRel R] (sym : ∀ i j, R i j ↔ R j i) :
    ∑ i ∈ s, mass i * ∑ j ∈ s, (if R i j then mass j * (value j - value i) else 0) = 0 := by
  let F := fun i j => mass i * (if R i j then mass j * (value j - value i) else 0)
  have aux : ∀ i j, F i j = -F j i := by
    intro i j
    unfold F
    simp only [sym i j]
    split <;> ring
  have h : (∑ i ∈ s, ∑ j ∈ s, F i j) = -(∑ i ∈ s, ∑ j ∈ s, F i j) := by
    conv_lhs => rw [sum_comm]
    simp only [← sum_neg_distrib]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    exact fun j _ => aux j i
  simp only [mul_sum]
  change (∑ i ∈ s, ∑ j ∈ s, F i j) = 0
  linarith

theorem local_pair {M x y h : ℝ} (hx : 0 ≤ x) (hy : x ≤ y) (hh : 0 ≤ h) :
    M/2 * (2/3 * min (x+y) (h+2*x) + (1-2/3)*(h+2*x)) ≤
      M^2/8 + h*(h+x+y-M/2) + 3*x*y := by
  rcases le_total y (h+x) with hs | hs
  · rw [min_eq_left (show x+y ≤ h+2*x by linarith)]
    rcases le_total (h+3*x) (M/3) with ht | ht
    · linarith only [mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr hs),
        sq_nonneg (h+x-M/4), mul_nonneg hx (add_nonneg hh hx)]
    · linarith only [mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr hy),
        sq_nonneg (6*x-M+2*h), sq_nonneg (h-M/4)]
  · rw [min_eq_right (show h+2*x ≤ x+y by linarith)]
    linarith only [mul_nonneg (show 0 ≤ h+3*x by positivity) (sub_nonneg.mpr hs),
      sq_nonneg (h+x-M/4), mul_nonneg hx (add_nonneg hh hx)]

/-- The C5-free dual bound without normalized variables. -/
theorem no_pentagon {M y h a : ℝ} (hM : 0 ≤ M) (hy : 0 ≤ y) (hh : 0 ≤ h) :
    M/2 * min h (y+a) ≤ (M+a)^2/8 + h*(h+y-M/2) := by
  rcases le_total (2*h) M with ht | ht
  · linarith only [mul_le_mul_of_nonneg_left (min_le_left h (y+a)) (sub_nonneg.mpr ht),
      mul_le_mul_of_nonneg_left (min_le_right h (y+a)) hh, sq_nonneg (M+a-4*h)]
  · linarith only [mul_le_mul_of_nonneg_left (min_le_right h (y+a)) hM,
      mul_nonneg (sub_nonneg.mpr ht) (add_nonneg hy hh), sq_nonneg (M-a)]

theorem cheap {M y h : ℝ} (hy : 0 ≤ y) (hh : 0 ≤ h) :
    M/2 * h ≤ M^2/4 + h*(h+y-M/2) := by
  linarith only [sq_nonneg (M-2*h), mul_nonneg hy hh]

theorem maximize {M b c : ℝ} (hb : 0 ≤ b) (hM : 2*b*c < M) (t : ℝ) :
    c*(M+4*b*t)^2/8 - M*b*t^2 ≤ M*(M*c/8 + b*c^2*M/(4*(M-2*b*c))) := by
  have hd : 0 < M-2*b*c := sub_pos.mpr hM
  apply le_of_mul_le_mul_left _ hd
  field_simp
  linarith only [mul_nonneg hb (sq_nonneg (2*(M-2*b*c)*t-c*M))]

theorem condition {M b c : ℝ} (hM : 2*b*c < M)
    (hs : 0 ≤ 8*b*M - 16*b^2*c - M^2*c) :
    M*c/8 + b*c^2*M/(4*(M-2*b*c)) ≤ b := by
  have hd : 0 < M-2*b*c := sub_pos.mpr hM
  apply le_of_mul_le_mul_left _ hd
  field_simp
  linarith

theorem lower_root {z b c M : ℝ}
    (hc : c*(1+z^2) = 2*z) (hm : M+c=1)
    (hl : z*(1-z)^2 ≤ 4*b*(1+z^2)) (hh : 4*b*z ≤ M) :
    0 ≤ 8*b*M - 16*b^2*c - M^2*c := by
  have hid : M*(1+z^2)=(1-z)^2 := by
    linarith only [hc, congrArg (fun x : ℝ => x*(1+z^2)) hm]
  have ha : z*M ≤ 4*b := by
    apply le_of_mul_le_mul_right _ (show 0 < 1+z^2 by positivity)
    linarith only [hl, congrArg (fun x : ℝ => z*x) hid]
  apply nonneg_of_mul_nonneg_left _ (show 0 < 1+z^2 by positivity)
  linarith only [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hh),
    congrArg (fun x : ℝ => (16*b^2+M^2)*x) hc]


theorem cubic {M : ℝ} (hm : 3/20 ≤ M) :
    0 ≤ 8*(200/5931)*M-16*(200/5931)^2*(1-M)-M^2*(1-M) := by
  linarith only [mul_nonneg (sub_nonneg.mpr hm) (sq_nonneg (M-4563/10000)),
    sq_nonneg (2*(313/5000)*M-200988931630409/3517676100000000)]

theorem bound {M : ℝ} (hm : 0 ≤ M) (t : ℝ) :
    min (M^2*(1-M)/4)
      ((1-M)*(M+4*(200/5931)*t)^2/8 - M*(200/5931)*t^2) ≤ M*(200/5931) := by
  rcases le_total M (3/20) with h | h
  · apply min_le_of_left_le
    have h' : M*(1-M)/4 ≤ 200/5931 := by
      linarith only [h, sq_nonneg (M-3/20)]
    linarith only [mul_le_mul_of_nonneg_left h' hm]
  · apply min_le_of_right_le
    have hd : 2*(200/5931)*(1-M) < M := by linarith
    exact (maximize (by norm_num) hd t).trans
      (mul_le_mul_of_nonneg_left (condition hd (cubic h)) hm)



/-- The final summation, conditional on the two cut bounds for each edge. -/
theorem combine {ι : Type*} (s : Finset ι) (mass M t : ι → ℝ)
    (R : ι → ι → Prop) [DecidableRel R] (sym : ∀ i j, R i j ↔ R j i)
    (hm : ∀ i ∈ s, 0 ≤ mass i) (hv : ∀ i ∈ s, 0 ≤ M i)
    (hp : 0 < ∑ i ∈ s, mass i * M i) (β : ℝ)
    (h : ∀ i ∈ s, M i * β ≤
        min ((M i)^2*(1-M i)/4)
          ((1-M i)*(M i+4*(200/5931)*t i)^2/8 - M i*(200/5931)*(t i)^2) +
        ∑ j ∈ s, (if R i j then mass j*(M j-M i) else 0)) :
    β ≤ 200/5931 := by
  have hsum := sum_le_sum (s := s) (fun i hi =>
    mul_le_mul_of_nonneg_left ((h i hi).trans
      (add_le_add_left (bound (hv i hi) (t i)) _)) (hm i hi))
  simp only [mul_add, sum_add_distrib, cancel s mass M R sym] at hsum
  apply le_of_mul_le_mul_left _ hp
  rw [sum_mul, sum_mul]
  simpa only [mul_assoc, add_zero] using hsum

end Erdos.P23.Pairs
