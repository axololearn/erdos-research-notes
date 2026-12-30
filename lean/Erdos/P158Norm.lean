module
public import Mathlib.Algebra.Field.Basic
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring

@[expose] public section
namespace Erdos.P158Norm
variable {F : Type*} [Field F]

theorem outer (q d h j e m : F) (he : e^2 = 1)
    (hm : m = h*d+j*q^2+e*q*(d-j*h)) :
    m - 2*j*q^2 = (h+e*q)*(d-e*j*q) := by
  linear_combination hm + j*q^2*he

theorem center (q d h m : F)
    (hm : (m-d*h)^2 = q^2*(d^2+h^2+q^2)) :
    ((h^2-q^2)*d-m*h)^2 = q^2*(m^2+h^4-q^4) := by
  linear_combination (h^2-q^2)*hm

end Erdos.P158Norm
