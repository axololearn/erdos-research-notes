module
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

/-! Numerical charges for the terminal branches in Problem 580.
The permutation and coupling arguments producing the charges are external. -/
@[expose] public section
namespace Erdos.P580
open Finset

def rate : ℚ := 3469/5625

/-- A terminal of load at least three, using ranks two and three. -/
theorem three {t : ℚ} (ht : 0 ≤ t) (ht' : t ≤ 1) :
    rate * min 1 (2*t) ≤ t + t*(1-t)/2 := by
  unfold rate
  rcases le_total (2*t) 1 with h|h
  · rw [min_eq_right h]
    nlinarith
  · rw [min_eq_left h]
    nlinarith

/-- A terminal of load two, including the two-leaf event at rank one.
Here D = d - 1, t = h/D, and q is the lower bound on the conditional
probability for the next usable point to occur before the next mark. -/
theorem two {k D t q : ℚ} (hk : 62 ≤ k) (hd : 28*k ≤ 62*D)
    (hd' : D ≤ k-1) (ht' : t ≤ 1)
    (hq : 0 ≤ q) (hq' : q ≤ 1)
    (e : q*(k-1) = (1-q)*(D*(1-t)-1)) :
    rate * min 1 (2*t) ≤ t + (1-t)*q + q^2 := by
  unfold rate
  have qa : (13/75-q)*(k-1) ≤ (1-q)*D*(t-1/2)*(1-13/75) := by
    linarith only [e,mul_nonneg (sub_nonneg.mpr hq')
      (show 0 ≤ 62*D - 26*k - 98 by linarith)]
  rcases le_total (13/75) q with h|h
  · have hh : t + (1-t)*(13/75) + (13/75)^2 ≤ t + (1-t)*q + q^2 := by
      nlinarith
    apply le_trans _ hh
    rcases le_total (2*t) 1 with v|v
    · rw [min_eq_right v]
      linarith
    · rw [min_eq_left v]
      linarith
  · have hv : 1/2 ≤ t := by
      by_contra! hn
      have hh := mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ k-1 by linarith)
      have hD : 0 < (1-q)*D := mul_pos (by linarith) (by linarith)
      have hi := mul_neg_of_pos_of_neg hD (sub_neg.mpr hn)
      linarith only [qa,hh,hi]
    have hb : 13/75-q ≤ (1-q)*(t-1/2) := by
      apply le_of_mul_le_mul_right _ (show 0 < k-1 by linarith)
      have hh := mul_le_mul_of_nonneg_left
        (show D*(1-13/75) ≤ k-1 by linarith)
        (mul_nonneg (sub_nonneg.mpr hq') (sub_nonneg.mpr hv))
      linarith only [qa,hh]
    rw [min_eq_left (show 1 ≤ 2*t by linarith)]
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ 1/2-q-13/75 by linarith)]

end Erdos.P580
