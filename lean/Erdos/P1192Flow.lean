module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FieldSimp

/-! Finite algebraic steps in the Abel distribution argument. -/
@[expose] public section
namespace Erdos.P1192.Flow

theorem chain_rule (r w z g f p q : ℝ)
    (hp : w*p = g) (hq : p + w*q = f) :
    p*(z-r*w) + q*(w*z) = f*z-r*g := by
  rw [← hq, ← hp]
  ring

theorem gamma_four (g : ℝ) :
    g^4 - 4*g^4 + 6*g^3*(g+1) - 4*g^2*(g+1)*(g+2) +
      g*(g+1)*(g+2)*(g+3) = 3*g^2 + 6*g := by ring

theorem gamma_bound {g : ℝ} (hg : 1/2 ≤ g) :
    1+4/g ≤ 60 ∧ 3/g^2 + 6/g^3 ≤ 60 := by
  have gp : 0 < g := by linarith
  have h2 := pow_le_pow_left₀ (show (0:ℝ) ≤ 1/2 by norm_num) hg 2
  have h3 := pow_le_pow_left₀ (show (0:ℝ) ≤ 1/2 by norm_num) hg 3
  have hu : 4/g ≤ 8 := by rw [div_le_iff₀ gp]; linarith
  have hv : 3/g^2 ≤ 12 := by rw [div_le_iff₀ (by positivity)]; linarith
  have hw : 6/g^3 ≤ 48 := by rw [div_le_iff₀ (by positivity)]; linarith
  constructor <;> linarith

theorem tails {r : ℝ} (hr : 32 ≤ r) :
    (3*r/8)^2 ≤ (r/2-1)*(r/2-6) ∧
    3*r/4+5 ≤ 15*r/16 ∧ 2*((2:ℝ)/3)^6+2*(5/8)^6 < 3/10 := by
  refine ⟨?_, by linarith, by norm_num⟩
  nlinarith [sq_nonneg (r-32)]

theorem min_derivative {u v q : ℝ} (he : 1/960 ≤ v^2+q*u^2)
    (hq : q ≤ 4) (hu : |u| ≤ 1/10000) : 1/32 ≤ |v| := by
  have h := abs_le.mp hu
  have hb : u^2 ≤ (1/10000:ℝ)^2 := by nlinarith [h.1, h.2]
  have hc := mul_le_mul_of_nonneg_right hq (sq_nonneg u)
  by_contra! hn
  rw [abs_lt] at hn
  nlinarith [hn.1,hn.2]

theorem good_mass {r m a d : ℝ} (hr : 0 < r) (hm : r/5 ≤ m)
    (ha : (r*m/2)^2 ≤ a*(120*r^2*m))
    (hd : 2*(1/10000)^2*a ≤ 3*r*d) : 1/10^12 < d := by
  have hm' : 0 < m := by linarith
  have hb : m/480 ≤ a := by
    apply le_of_mul_le_mul_left _ (show 0 < 120*r^2*m by positivity)
    nlinarith only [ha]
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ 3*r by positivity)
  linarith

theorem half_gap {H L K M T A B ε : ℝ}
    (h0 : 0 < H) (hm : M ≤ K / H + ε)
    (ht : T ≤ M-H+L+ε) (hi : H-ε ≤ A)
    (hj : L/2-ε ≤ B) (hs : A+B = T) :
    2*H^2-H*L/2-4*H*ε ≤ K := by
  have h : 2*H-L/2-4*ε ≤ K/H := by linarith
  rw [le_div_iff₀ h0] at h
  nlinarith only [h]

end Erdos.P1192.Flow
