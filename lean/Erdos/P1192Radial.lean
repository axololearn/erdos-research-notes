module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

/-! Finite numerical inequalities for the radial comparison. -/
@[expose] public section
namespace Erdos.P1192.Radial

noncomputable def c : ℝ := 21/50
noncomputable def δ : ℝ := 61/600
noncomputable def η : ℝ := δ/16
noncomputable def h : ℝ := c - 1/(3*(1+η))
noncomputable def b : ℝ := c^2 - 2*c/(3*(1+η)) + (2+4*η)/3 - 2/(9*(1+η)^2)
noncomputable def lambda₂ : ℝ := 3919/22500
noncomputable def lambda₃ : ℝ := 2669/22500
noncomputable def remainder : ℝ := 15271187/168750000

theorem beta_bound (β : ℝ) (hl : 0 ≤ β) (hu : β ≤ 1/9) :
    c^4 - 4/3*c^3 + 8/9*c^2 + 4*(c^2-2*c)*β + 24*β^2 ≤ remainder := by
  unfold c remainder
  nlinarith only [hu, hl, mul_nonneg hl (sub_nonneg.mpr hu)]

noncomputable def cost : ℝ :=
  (1+η)*(2*b^2+4*b*h^2) + remainder*(4+δ) -4*lambda₂^2 -36*lambda₃^2/(6+δ)

set_option maxHeartbeats 800000 in
theorem certificate : cost < 431/1000 ∧ 21/100 < 2/9 - δ*lambda₃ ∧
    δ*cost + 44/100000 < (2/9 - δ*lambda₃)^2 := by
  unfold cost b h η c remainder δ lambda₂ lambda₃
  norm_num

theorem obstruction {L H d u : ℝ}
    (hL : 0 < L) (hle : L ≤ H) (hd : 0 ≤ d) (he : 17*H*d = L^2)
    (hu : H-d ≤ u) (hcs : (L-d)^2 ≤ d*(9*(2*H-L+d)-u)) : False := by
  have h1 : 17*d ≤ L := by
    apply le_of_mul_le_mul_left _ hL
    nlinarith only [he, mul_le_mul_of_nonneg_right hle hd]
  have h2 : 0 < d := by
    by_contra! h
    have hz := le_antisymm h hd
    rw [hz,mul_zero] at he
    nlinarith only [he,hL]
  nlinarith only [he,hcs,mul_le_mul_of_nonneg_left hu hd,
    mul_pos (show 0 < 7*L - 9*d by linarith) h2]

end Erdos.P1192.Radial

namespace Erdos.P1192.Radial
noncomputable def reduced (r x : ℝ) (tail : Bool) : ℝ :=
  let t : ℝ := 19/15
  let A : ℝ := 369481/50625
  let h := 1+(t-1)^2
  let e := x^2/15
  let B := 1+(t-1)^2/r+7*e
  let g := t-1+e
  let D := (1+e)*(2*r/(r-1)*B^2 + 4*B*g^2 + g^4)
  let G := ((r-1)*h+1)^2/(r*(r-1))
  D+A-h^2+2*A*e - (if tail then h^2 else G+(A-2*h)*x)

set_option maxHeartbeats 4000000 in
theorem finite_range :
    reduced 2 (1/2) false < 7454/1000 ∧
    reduced 3 (1/3) false < 6723/1000 ∧
    reduced 4 (1/6) false < 6981/1000 ∧
    reduced 5 (1/10) false < 7143/1000 ∧
    reduced 6 (1/20) false < 7307/1000 ∧
    reduced 7 (1/35) false < 7367/1000 ∧
    reduced 8 (1/70) false < 7408/1000 ∧
    reduced 9 (1/126) false < 7417/1000 ∧
    reduced 10 (1/252) false < 7419/1000 ∧
    reduced 11 (1/462) false < 7414/1000 ∧
    reduced 12 (1/924) false < 7407/1000 ∧
    reduced 13 (1/1716) false < 7400/1000 ∧
    reduced 14 (1/3432) true < 7471/1000 := by
  norm_num [reduced]

end Erdos.P1192.Radial
