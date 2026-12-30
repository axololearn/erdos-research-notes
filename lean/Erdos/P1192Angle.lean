module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FieldSimp

/-! Exact polynomial certificate and moment comparison at order three. -/
@[expose] public section
namespace Erdos.P1192.Angle

def defect (x : ℝ) := x^2 * (x^2 - 2)^2

private theorem pos_cubic {z : ℝ} (hz : 0 ≤ z) :
    0 ≤ 48/17 - (3874/289)*z + 16*z^2+z^3 := by
  nlinarith only [sq_nonneg (9248*z-3874), pow_nonneg hz 3]

private theorem pos_quad {z : ℝ} (hz : 0 ≤ z) (v : ℝ) :
    0 ≤ ((1+15*z+15*z^2+z^3)/16)*v^2 -
          (1+(112/17)*z)*v + 4*(1+z) := by
  let a := (1+15*z+15*z^2+z^3)/16
  let b := 1+(112/17)*z
  have ha : 0 < a := by unfold a; positivity
  have hd : 0 ≤ 16*a*(1+z)-b^2 := by
    have he : 16*a*(1+z)-b^2 = z*(48/17-(3874/289)*z+16*z^2+z^3) := by
      unfold a b
      ring
    rw [he]
    exact mul_nonneg hz (pos_cubic hz)
  change 0 ≤ a*v^2-b*v+4*(1+z)
  apply nonneg_of_mul_nonneg_left _ (show 0 < 4*a by positivity)
  nlinarith only [hd,sq_nonneg (2*a*v-b)]

set_option maxHeartbeats 800000 in
theorem angular (a b : ℝ) :
    (a^2-b^2)^2 ≤ (17/10)*(a-b)^4 + (17/5)*(defect a + defect b) := by
  by_cases h : a+b=0
  · have hb : b = -a := by linarith
    rw [hb]
    unfold defect
    rw [neg_sq,sub_self,zero_pow (by decide : 2 ≠ 0)]
    positivity
  let z := (a-b)^2/(a+b)^2
  have hz : 0 ≤ z := by unfold z; positivity
  have he : (17/10)*(a-b)^4+(17/5)*(defect a + defect b)-(a^2-b^2)^2 =
      (17/10)*(a+b)^2*(((1+15*z+15*z^2+z^3)/16)*((a+b)^2)^2 -
          (1+(112/17)*z)*(a+b)^2 + 4*(1+z)) := by
    unfold z defect
    field_simp
    ring
  rw [← sub_nonneg,he]
  exact mul_nonneg (by positivity) (pos_quad hz _)


/-- epsilon bounds the errors in the three restricted integrals. The
fourth moment of the translated difference needs no error term. -/
theorem combine (eps e m sixth lhs fourth hx hy : ℝ)
    (hl : 2*(1-(34/39:ℝ)^2) ≤ lhs+eps)
    (hf : fourth ≤ 8*(1-(34/39:ℝ))^2 + 16*e)
    (hxy : lhs ≤ (17/10)*fourth + (17/5)*(hx+hy))
    (hx' : hx ≤ sixth-m-4-4*e+eps)
    (hy' : hy ≤ sixth-m-4-4*e+eps) :
    m+4+25/663 ≤ sixth+(39/34)*eps := by
  linarith

theorem prefix_bound {m K : ℝ} (hm : 6 ≤ m)
    (h : m * (m+4+25/663) ≤ K) :
    60 + 50/221 ≤ K := by
  nlinarith [sq_nonneg (m-6)]

theorem few_omissions {m K : ℝ} (hm : 6*(1-1/10000000) ≤ m)
    (h : m * (m+4+25/663) ≤ K) :
    60 + 226/1000 < K := by
  nlinarith [sq_nonneg (m-6)]

end Erdos.P1192.Angle
