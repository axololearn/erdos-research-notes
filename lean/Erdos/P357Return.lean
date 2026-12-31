module
public import Mathlib.Data.Int.Basic
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Arithmetic of changes and returns to a step over a modular parabola. -/
@[expose] public section
namespace Erdos.P357Return

def Step (P a b k h g : ℤ) : Prop :=
  P ∣ g - ((2*a*k + b)*h + a*h^2)

theorem step_of_marks {P a b c B k h x y : ℤ}
    (hx : P ∣ x - (B*k + a*k^2 + b*k + c))
    (hy : P ∣ y - (B*(k+h) + a*(k+h)^2 + b*(k+h) + c)) :
    Step P a (B+b) k h (y-x) := by
  obtain ⟨i, hi⟩ := hx
  obtain ⟨j, hj⟩ := hy
  refine ⟨j-i, ?_⟩
  linear_combination hj - hi

theorem change {P a b k h l g f : ℤ}
    (h₁ : Step P a b k h g) (h₂ : Step P a b (k+h) l f) :
    P ∣ h*(f-g) + (h-l)*g - a*h*l*(h+l) := by
  obtain ⟨i, hi⟩ := h₁
  obtain ⟨j, hj⟩ := h₂
  refine ⟨h*j - l*i, ?_⟩
  linear_combination h * hj - l * hi

theorem revisit {P a b k l h g f : ℤ}
    (h₁ : Step P a b k h g) (h₂ : Step P a b l h f) :
    P ∣ f - g - 2*a*h*(l-k) := by
  obtain ⟨i, hi⟩ := h₁
  obtain ⟨j, hj⟩ := h₂
  refine ⟨j-i, ?_⟩
  linear_combination hj - hi

theorem unwrapped {P x y : ℤ}
    (hP : 0 < P) (hx : x < P) (hy : 0 ≤ y) (h : P ∣ x-y) :
    x ≤ y := by
  obtain ⟨i, hi⟩ := h
  by_cases hpos : 0 < i
  · have := mul_le_mul_of_nonneg_left (show 1 ≤ i by omega) hP.le
    linarith
  · have := mul_nonpos_of_nonneg_of_nonpos hP.le (le_of_not_gt hpos)
    linarith

theorem bridge {P a b k l h g f d : ℤ}
    (h₁ : Step P a b k h g) (h₂ : Step P a b l h f)
    (hd : P ∣ 2*a*h^2-d) (hP : 0 < P) (hx : h*(f-g) < P)
    (hpos : 0 ≤ d) (hkl : k ≤ l) :
    h*(f-g) ≤ d*(l-k) := by
  apply unwrapped hP hx (mul_nonneg hpos (sub_nonneg.mpr hkl))
  obtain ⟨i, hi⟩ := revisit h₁ h₂
  obtain ⟨j, hj⟩ := hd
  refine ⟨h*i + (l-k)*j, ?_⟩
  linear_combination h * hi + (l-k) * hj

theorem proportional {P a r h d z : ℤ}
    (hd : P ∣ 2*a*h^2-d) (hz : P ∣ 2*a*r-z)
    (hP : 0 < P) (hl : -P < r*d-z*h^2) (hu : r*d-z*h^2 < P) :
    r*d = z*h^2 := by
  have hv : P ∣ r*d-z*h^2 := by
    obtain ⟨i, hi⟩ := hd
    obtain ⟨j, hj⟩ := hz
    refine ⟨h^2*j-r*i, ?_⟩
    linear_combination h^2 * hj - r * hi
  have hn : r*d-z*h^2 ≤ 0 :=
    unwrapped hP hu le_rfl (by simpa using hv)
  have hp : -(r*d-z*h^2) ≤ 0 :=
    unwrapped hP (by linarith) le_rfl (by obtain ⟨i, hi⟩ := hv; refine ⟨-i, ?_⟩; linear_combination -hi)
  linarith

end Erdos.P357Return
