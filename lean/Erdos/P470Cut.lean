module
public import Mathlib.Data.Nat.Basic
public import Mathlib.Tactic.Ring

/-! Arithmetic checks for the two-prime cut. The prefix data and the
    congruence on the final product are hypotheses. -/
@[expose] public section
namespace Erdos.P470

theorem residue_lower {m R X Q : ℕ}
    (hsmall : X < Q) (cop : Nat.Coprime m Q)
    (hr : Q ∣ m*R+1) (hx : Q ∣ m*X+1) : X ≤ R := by
  by_contra! h
  have hd : Q ∣ m*(X-R) := by
    rw [Nat.mul_sub]
    have he : m*X-m*R = (m*X+1)-(m*R+1) := by omega
    rw [he]
    exact Nat.dvd_sub hx hr
  have := Nat.le_of_dvd (by omega : 0 < X-R) (cop.symm.dvd_of_dvd_mul_left hd)
  omega

theorem deficit_lower {D a r : ℕ} (hp : 0 < D) (hd : a < D*r) :
    D - a % D ≤ D*r - a := by
  have lo : a / D < r := (Nat.div_lt_iff_lt_mul hp).mpr (by
    rw [Nat.mul_comm r D]
    exact hd)
  have h := Nat.mul_le_mul_left D (show a/D+1 ≤ r by omega)
  rw [Nat.mul_succ] at h
  have := Nat.mod_add_div a D
  omega

theorem cut {X J a U r s d : ℕ}
    (rMax : r ≤ U) (rsMin : X ≤ r*s)
    (dMin : J ≤ d) (eqn : d*s+2 = a*(r+1)) :
    X*J ≤ U*a*(U+1) := by
  calc
    X*J ≤ (r*s)*d := Nat.mul_le_mul rsMin dMin
    _ = r*(d*s) := by ring
    _ ≤ U*(a*(r+1)) := Nat.mul_le_mul rMax (by omega)
    _ ≤ U*(a*(U+1)) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (by omega))
    _ = U*a*(U+1) := by ring

end Erdos.P470
