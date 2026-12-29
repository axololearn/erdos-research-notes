module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Positivity

/-! The scalar rounding inequality for an order-five character. -/
@[expose] public section
namespace Erdos.P128.Five

theorem linear {A B C d r L : ℝ}
    (hr : 0 < r) (hr' : r^2 = 5) (hc : 0 ≤ C)
    (hd : d ≤ 0.224) (deg : 5*d = C+2*B+2*A)
    (lam : 5*L = C+(r-1)*B/2-(r+1)*A/2)
    (spectral : d+L ≤ 0.14) :
    0.3426 + 0.309*C - 3*(0.224-d) ≤ A := by
  have lo : 2.236 < r := by nlinarith
  have hi : r < 2.2361 := by nlinarith
  have e : 5*(3+r)*d - 2.8 + (5-r)*C ≤ 4*r*A := by
    linarith only [spectral,lam,deg,congrArg (fun x => r*x) deg]
  apply le_of_mul_le_mul_left _ (show 0 < 4*r by positivity)
  apply le_trans _ e
  have t : 0 ≤ (7*r-15)*(0.224-d) := mul_nonneg (by linarith) (sub_nonneg.mpr hd)
  have k : 0 ≤ (5-r-4*r*0.309)*C := mul_nonneg (by linarith) hc
  linarith only [hi,t,k]

theorem positive {A : ℝ} (ha : 0 ≤ A) :
    0 < 0.309*(1.6*A-0.544)*(1-A)^2 -
      (0.6*(1-A)^2-0.2*A^2)*(A-0.3426) := by
  let z := A-0.384
  have eq : 0.309*(1.6*A-0.544)*(1-A)^2 -
      (0.6*(1-A)^2-0.2*A^2)*(A-0.3426) =
      0.0000497826816 - 0.0004178688*z + (0.2526432+0.0944*A)*z^2 := by
    dsimp [z]
    ring
  rw [eq]
  linarith only [sq_nonneg (z-0.0008357376), sq_nonneg z, mul_nonneg ha (sq_nonneg z)]

theorem cost {A B C d : ℝ} (ha : 0 ≤ A) (hc : 0 ≤ C)
    (hd : d ≤ 0.224) (deg : 5*d = C+2*B+2*A)
    (hb : 0 ≤ B) (he : 0.3426 + 0.309*C - 3*(0.224-d) ≤ A) :
    1.8*C + 2.4*B + 0.8*A - 0.2*C*A^2/(1-A)^2 < 0.8 := by
  have h1 : A ≤ 0.56 := by linarith
  have h2 : 0 < 1-A := by linarith
  have h3 : 0 < (1-A)^2 := by positivity
  have h4 : 0 ≤ 0.6*(1-A)^2 - 0.2*A^2 := by
    nlinarith [mul_nonneg ha (sub_nonneg.mpr h1)]
  have k := mul_le_mul_of_nonneg_left he h4
  have f := mul_nonneg (sub_nonneg.mpr hd) (show 0 ≤ 0.054*(1-A)^2+0.6*A^2 by positivity)
  have e := congrArg (fun x => x*(1-A)^2) deg
  field_simp
  linarith only [positive ha,k,f,e]


open Finset

theorem shifted {α : Type*} (E : Finset α) (w l r : α → ℝ) (A C : ℝ)
    (hw : ∑ i ∈ E, w i = C)
    (hl : ∑ i ∈ E, w i * l i = C*A)
    (hr : ∑ i ∈ E, w i * r i = C*A)
    (hindep : ∑ i ∈ E, w i * l i * r i = 0) :
    ∑ i ∈ E, w i*((l i-A)/(1-A))*((r i-A)/(1-A)) =
      -(C*A^2)/(1-A)^2 := by
  calc
    _ = ∑ i ∈ E, (w i*l i*r i - w i*l i*A - w i*r i*A + w i*A^2)/(1-A)^2 := by
      apply sum_congr rfl
      intro i _
      simp only [div_eq_mul_inv, ← inv_pow]
      ring
    _ = _ := by
      simp only [div_eq_mul_inv]
      rw [← sum_mul, sum_add_distrib, sum_sub_distrib, sum_sub_distrib,
        ← sum_mul, ← sum_mul, ← sum_mul, hw, hl, hr, hindep]
      ring

theorem shifted_mean {α : Type*} (S : Finset α) (w f : α → ℝ) (A : ℝ)
    (hw : ∑ i ∈ S, w i = 1) (hf : ∑ i ∈ S, w i * f i = A) :
    ∑ i ∈ S, w i*((f i-A)/(1-A)) = 0 := by
  simp_rw [← mul_div_assoc, mul_sub]
  simp only [div_eq_mul_inv]
  rw [← sum_mul, sum_sub_distrib, ← sum_mul, hw,hf]
  simp

theorem shifted_range {f A : ℝ} (h : 0 ≤ f ∧ f ≤ 1) (ha : A ≤ 1/2) :
    -1 ≤ (f-A)/(1-A) ∧ (f-A)/(1-A) ≤ 1 := by
  have hp : 0 < 1-A := by linarith
  rw [le_div_iff₀ hp, div_le_iff₀ hp]
  constructor <;> linarith [h.1,h.2]

/-- Sum of the 25 coarse entries with the central fibre replaced.
    First and second cyclic shifts count both orientations. -/
def form (A B C f0 f1 f2 f3 f4 : ℝ) : ℝ :=
    C*(f0^2+f1^2+f2^2+f3^2+f4^2)
    + 2*B*(f0*f1+f1*f2+f2*f3+f3*f4+f4*f0)
    + 2*A*(f0*f2+f1*f3+f2*f4+f3*f0+f4*f1)

theorem round {A B C d r L : ℝ}
    (hr : 0 < r) (hr' : r^2 = 5) (ha : 0 ≤ A) (hb : 0 ≤ B) (hc : 0 ≤ C)
    (hd : d ≤ 0.224) (deg : 5*d = C+2*B+2*A)
    (lam : 5*L = C+(r-1)*B/2-(r+1)*A/2)
    (spectral : d+L ≤ 0.14) :
    d + (form A B C 1 1 0 (-1) (-1) + -(C*A^2)/(1-A)^2)/25 < 0.16 := by
  have e := linear hr hr' hc hd deg lam spectral
  have h := cost ha hc hd deg hb e
  rw [show 0.2*C*A^2/(1-A)^2 = -(0.2 * (-(C*A^2)/(1-A)^2)) by ring] at h
  unfold form
  linarith only [h,deg]

end Erdos.P128.Five
