module
public import Mathlib.Algebra.Field.Basic
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring

@[expose] public section
namespace Erdos.P158Shift
variable {F : Type*} [Field F]

def value (α β γ x : F) := α*x^2 + β*x + γ

def pair (α β γ x y : F) :=
  value α β γ (x+y) + value α β γ (x-y)

/-- The two consecutive discrepancies use the same rational approximation. -/
theorem shifts (α u γ d s h q t a : F)
    (hd : 2*t*d = h^2 + q^2 - t^2)
    (hs : q*(s+q) = d*h - a) :
    pair α (2*α*u) γ (s+q) (d+t) - pair α (2*α*u) γ s (d+h) =
      4*α*(q*u-a) ∧
    pair α (2*α*u) γ (s+2*q) (d-h) - pair α (2*α*u) γ (s+q) (d+t) =
      4*α*(q*u-a) := by
  unfold pair value
  constructor
  · linear_combination 2*α*hd + 4*α*hs
  · linear_combination -2*α*hd + 4*α*hs

/-- The second difference uses only the first quadratic identity. -/
theorem second (α β γ d s h q t : F) (hd : 2*t*d = h^2 + q^2 - t^2) :
    value α β γ (s+(d+h)) - 2*value α β γ ((s+q)+(d+t)) +
      value α β γ ((s+2*q)+(d-h)) =
      -4*α*(t*s + q*(h+t)) - 2*β*t := by
  unfold value
  linear_combination -2*α*hd

end Erdos.P158Shift
