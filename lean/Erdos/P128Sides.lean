module
public import Erdos.P128Local

/-! Scalar steps for the threshold on two parts of a triangle-free graph. -/
@[expose] public section
namespace Erdos.P128.Sides

theorem equal_window {e a x h X : ℝ}
    (h1 : 2*e ≤ a) (h2 : a ≤ h) (h3 : h ≤ e+x)
    (h4 : x ≤ X) (h5 : X ≤ e) :
    x = X ∧ X = e ∧ a = 2*e ∧ h = a := by
  constructor
  · linarith
  constructor
  · linarith
  constructor <;> linarith

theorem equal_cycles {a b c d k l : ℝ}
    (h1 : a + 4*b ≥ 2) (h2 : c + 4*d ≥ 2)
    (h3 : a ≤ 2*k) (h4 : c ≤ 2*l)
    (h5 : 1-2*b ≥ l) (h6 : 1-2*d ≥ k) :
    k = l ∧ a = 2*k ∧ c = 2*l ∧ a + 4*b = 2 ∧ c + 4*d = 2 := by
  exact ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩

theorem odd_cost {r u v C B : ℝ} (hr : 2 ≤ r) (h : u+v=1)
    (hC : 1 ≤ C) (hR : 4*C ≤ r^2)
    (hB : B*(2*r+1)^2 ≤ u/2+C*u*v-(u-1/2)*v) :
    B ≤ 1/50 := by
  apply le_of_mul_le_mul_right _
    (show 0 < (2*r+1)^2 by nlinarith)
  have hp : u*v ≤ 1/4 := by nlinarith [sq_nonneg (u-v)]
  linarith only [hB, h, hR, hr, mul_nonneg (sub_nonneg.mpr hC)
    (sub_nonneg.mpr hp), sq_nonneg (r-2)]

theorem signs {B u v k z t : ℝ} (h : u+v=1) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hz : 0 ≤ z) (hk : z^2 = k/2)
    (ht : 0 ≤ t) (hb : t ≤ 16/15)
    (h1 : B ≤ u*v*k/4) (h2 : B ≤ u*v*t/8*(1-z)) :
    B ≤ 1/50 := by
  have hp : u*v ≤ 1/4 := by nlinarith [sq_nonneg (u-v)]
  by_cases ha : k ≤ 8/25
  · linarith only [h1, hp, mul_le_mul_of_nonneg_left ha (mul_nonneg hu hv)]
  have h40 : 2/5 ≤ z := by nlinarith
  linarith only [h2, hp, mul_le_mul_of_nonneg_left hb (mul_nonneg hu hv),
    mul_nonneg (mul_nonneg (mul_nonneg hu hv) ht) (sub_nonneg.mpr h40)]

theorem balanced {B u v k z r : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hz : 0 ≤ z) (hk : z^2 = k/2) (hr : r^2=17) (hr0 : 1 ≤ r)
    (h1 : B ≤ u*v*k/4) (h2 : B ≤ u*v/8*(1-z)) :
    B ≤ u*v*(9-r)/64 := by
  by_cases ha : 8*z ≤ r-1
  · have hc : 8*z^2 ≤ (9-r)/4 := by nlinarith
    linarith only [h1, mul_le_mul_of_nonneg_left hc (mul_nonneg hu hv),
      congrArg (fun x : ℝ => x*u*v) hk]
  linarith only [h2, mul_le_mul_of_nonneg_left (not_le.mp ha).le (mul_nonneg hu hv)]

end Erdos.P128.Sides
