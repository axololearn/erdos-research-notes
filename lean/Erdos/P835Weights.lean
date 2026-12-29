module
public import Erdos.P835Shears
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Ring

@[expose] public section
namespace Erdos.P835.Weights
open Finset

theorem expansion {R : Type*} [CommRing R] {t : R} (ht : t^2 = 0)
    {ι : Type*} (s : Finset ι) (w : ι → R) :
    (∏ i ∈ s, (1+t*w i)) = 1+t*∑ i ∈ s, w i := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [prod_insert hi,ih,sum_insert hi]
    calc
      _ = 1+t*(w i+∑ j ∈ s,w j) + t^2*w i*(∑ j ∈ s,w j) := by ring
      _ = _ := by simp [ht]

theorem reciprocal {R : Type*} [CommRing R] {t : R} (ht : t^2 = 0)
    {ι : Type*} (s : Finset ι) (w : ι → R) :
    (∏ i ∈ s, (1-t*w i)) * (1+t*∑ i ∈ s, w i) = 1 := by
  rw [← expansion ht s w, ← prod_mul_distrib]
  apply prod_eq_one
  intro i _
  rw [show (1-t*w i)*(1+t*w i) = 1-t^2*(w i)^2 by ring,ht]
  ring

theorem congruence {R : Type*} [CommRing R] (M D t x y z : R)
    (h : M*(1-(1+t*x)-(1+t*y)-(1+t*z))+2*D = 0) :
    2*D=M*(2+t*(x+y+z)) := by
  calc
    _ = M*(2+t*(x+y+z)) + (M*(1-(1+t*x)-(1+t*y)-(1+t*z))+2*D) := by ring
    _ = _ := by rw [h,add_zero]

theorem numerator {R : Type*} [CommRing R] {t : R} (ht : t^2=0)
    (h2 : IsUnit (2 : R)) (M D x y z I J K : R)
    (h : 2*D=M*(2+t*(x+y+z))) :
    M*(1+(t*I-1)*(1+t*x)+(t*J-1)*(1+t*y)+(t*K-1)*(1+t*z)) +
      ((t*I-1)*(t*J-1)-(t*K-1))*D = 0 := by
  apply h2.mul_left_cancel
  rw [mul_zero]
  calc
    _ = (2*D - M*(2+t*(x+y+z)))*(2-t*(I+J+K)) +
        t^2 * (M*(2*(I*x+J*y+K*z)-(I+J+K)*(x+y+z))+2*D*I*J) := by ring
    _ = _ := by simp [h,ht]

theorem square (p : ℕ) : (↑p : ZMod (p^2))^2=0 := by
  rw [← Nat.cast_pow,ZMod.natCast_self]

theorem two {p : ℕ} (hp : p.Prime) (hp' : 2 < p) :
    IsUnit (2 : ZMod (p^2)) := by
  have hnp : ¬ p ∣ 2 := fun h => hp'.not_ge (Nat.le_of_dvd (by decide) h)
  simpa using (ZMod.isUnit_iff_coprime 2 (p^2)).mpr
    (((hp.coprime_iff_not_dvd).mpr hnp).symm.pow_right 2)

end Erdos.P835.Weights
