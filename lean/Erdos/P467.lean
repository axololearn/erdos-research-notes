module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! Local counts and the three orders of the medium primes. -/
@[expose] public section
namespace Erdos.P467

theorem repeated (m : ℕ) (hm : 2 ≤ m) : m ≤ 2*(m-1) := by omega

theorem product (x y b : ℝ) (hx : x ≤ b) (hy : y ≤ b) :
    b * (x + y - b) ≤ x * y := by
  linarith [mul_nonneg (sub_nonneg.mpr hx) (sub_nonneg.mpr hy)]

noncomputable def two (x y : ℝ) : ℝ :=
  ((1/2+x)*(1/2+y)+(1/2-x)*(1/2-y))/2 - 1/4

noncomputable def three (x y z : ℝ) : ℝ :=
  (1/2+x)*(1/2+y)*(1/2+z)+(1/2-x)*(1/2-y)*(1/2-z)-1/4

theorem pair (x y : ℝ) : two x y = x*y := by unfold two; ring
theorem triple (x y z : ℝ) :
    three x y z = x*y + x*z + y*z := by unfold three; ring

theorem orders {x y z : ℝ} (xy : x < y) (yz : y < z) (h : x+y+z < 1)
    (a b c : ℝ) :
    (if y+2*x < 1 then two a b else 0) +
    (if z+2*x < 1 then two a c else 0) +
    (if z+2*y < 1 then two b c - three a b c else 0) =
    if z+2*y < 1 then 0 else a*(b+c) := by
  have h₁ : y+2*x < 1 := by linarith
  have h₂ : z+2*x < 1 := by linarith
  rw [ite_eq_left h₁, ite_eq_left h₂, pair, pair, pair, triple]
  by_cases h₃ : z+2*y < 1
  · rw [ite_eq_left h₃, ite_eq_left h₃]
    ring
  · rw [ite_eq_right h₃, ite_eq_right h₃]
    ring

end Erdos.P467
