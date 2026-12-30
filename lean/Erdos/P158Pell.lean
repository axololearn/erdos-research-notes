module
public import Mathlib.Algebra.Field.Basic
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring

@[expose] public section
namespace Erdos.P158Pell
variable {F : Type*} [Field F]

def radius (s b d : F) := (s+b)^2 + d^2

/-- Four abscissas in progression on one circle. -/
theorem four (Q x y S : F) (h : x^2 - 17*y^2 = 8*Q^2) (hs : S*Q = 156*x*y) :
    radius S (-135*Q) (195*y+108*x) = radius S (-45*Q) (117*x+60*y) ∧
    radius S (-45*Q) (117*x+60*y) = radius S (45*Q) (117*x-60*y) ∧
    radius S (45*Q) (117*x-60*y) = radius S (135*Q) (195*y-108*x) := by
  unfold radius
  refine ⟨?_,?_,?_⟩
  · linear_combination -2025*h - 180*hs
  · linear_combination -180*hs
  · linear_combination 2025*h - 180*hs

def T (u m n : F) := (m+u)^2+(n+u)^2

theorem shift (u N S b c d e : F) (h : radius S b d = radius S c e) :
    T u (N+b+d) (N+b-d) - T u (N+c+e) (N+c-e) =
      4*(N+u-S)*(b-c) := by
  unfold radius at h
  unfold T
  linear_combination 2*h

end Erdos.P158Pell
