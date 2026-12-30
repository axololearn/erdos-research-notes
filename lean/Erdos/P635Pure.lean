module
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Data.Int.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Tactic.NormNum.Prime

/-! Local estimates for the height lemma in notes/635/puros.md.
   All parameters here are integers. The sign and gcd reductions are on paper. -/
@[expose] public section
namespace Erdos.P635.Pure

theorem gcd_bound {d r g b : ℤ} (hd : 2 ≤ d) (hr : 2 ≤ r)
    (hg : g ≤ r+1) (hb : 0 < b) (he : r*d-1 ≤ g*b) :
    2*d-1 ≤ 3*b := by
  by_contra! h
  have hs : (r+1)*(2*d-1) ≤ 3*(r*d-1) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hr) (show 0 ≤ d+1 by omega)]
  nlinarith [mul_lt_mul_of_pos_left h (show 0 < r+1 by omega),
    mul_le_mul_of_nonneg_right hg hb.le]

theorem small_product {t d b k z : ℤ} (ht : 2 ≤ t) (hd : 2 ≤ d)
    (hb : 1 < b) (hbt : b < t) (hkt : k < t)
    (hg : 2*d-1 ≤ 3*b) (hz : z ≤ (d+1)*(b*k)) :
    z < 50*t^3 := by
  have a : b*k < t*t := by nlinarith
  have c : d+1 ≤ 2*t := by omega
  have h : z < (d+1)*(t*t) := lt_of_le_of_lt hz
    (mul_lt_mul_of_pos_left a (by omega))
  nlinarith [mul_le_mul_of_nonneg_right c (show 0 ≤ t*t by nlinarith),
    mul_pos (show 0 < t by omega) (show 0 < t*t by nlinarith)]

theorem no_two_types {d w t : ℤ} (ht : 2 ≤ t) (hd : 2 ≤ d)
    (hl : 2*d-1 ≤ 3*w) (hr : 2*w ≤ d+2) : d*w < 100*t^3 := by
  have a : d ≤ 8 := by omega
  have b : w ≤ 5 := by omega
  have c : 8 ≤ t*t*t := by
    nlinarith [mul_le_mul_of_nonneg_right (show 4 ≤ t*t by nlinarith)
      (show 0 ≤ t by omega)]
  nlinarith [mul_le_mul_of_nonneg_left b (show 0 ≤ d by omega)]

theorem witness_order {d p e f r : ℤ}
    (hd : 2 ≤ d) (hp : 3 ≤ p) (he : 2*d ≤ e)
    (hf : 3*(f-1) ≤ (d+1)*p)
    (hr : f = r*e) (hg : p ≤ r+1) : False := by
  have h : (p-1)*(2*d) ≤ f := by
    rw [hr]
    exact mul_le_mul (by omega) he (by omega) (by omega)
  nlinarith [mul_nonneg (show 0 ≤ d-2 by omega) (show 0 ≤ p-3 by omega)]

theorem second_mark {d e p u z n : ℤ}
    (hd : 4 ≤ d) (he : 2*d ≤ e) (hp : 18 < p)
    (hpe : p ≤ e+1) (hu : 3*u ≤ e+1)
    (hz : (e-1)*(d-1) ≤ z) (hZ : z ≤ (e+1)*(d-1))
    (hn : e*(d+1) ≤ n) : z + 2*u < n ∧ 2*(d*p) ≤ 3*z := by
  constructor
  · nlinarith
  · nlinarith [mul_nonneg (show 0 ≤ d-4 by omega)
      (show 0 ≤ e-17 by omega), mul_le_mul_of_nonneg_left hpe (show 0 ≤ d by omega)]

theorem shared_ends {a b e q n : ℤ}
    (hab : 4*a ≤ b) (hbe : b < e) (hq : 3 ≤ q)
    (hu : n ≤ a*(n-(e-1)*q)) (hv : (b+1)*(n-(e+1)*q) < 2*n)
    (hn : (e+1)*q ≤ n) : False := by
  have h : n < (4*a)*q := by
    nlinarith [mul_le_mul_of_nonneg_right (show 4*a ≤ b+1 by omega)
      (sub_nonneg.mpr hn)]
  nlinarith [mul_le_mul_of_nonneg_right (show 4*a ≤ e+1 by omega)
    (show 0 ≤ q by omega)]

theorem adjacent_scale {u v z : ℤ} (hu : u ≤ 2*z)
    (hv : 2*z ≤ 3*v) : u ≤ 3*v := hu.trans hv

theorem height {x y z t : ℤ} (hxy : x ≤ 3*y) (hyz : y ≤ 3*z)
    (hz : z < 3*(100*t^3)) : x < 2700*t^3 := by omega

theorem path_primes : Nat.Prime 2731 ∧ Nat.Prime 3 ∧ Nat.Prime 8191 ∧ Nat.Prime 5 := by
  norm_num

theorem example_path : (8*2731 : ℕ) = 21848 ∧ (8192*3 : ℕ) = 24576 ∧
    (4*8191 : ℕ) = 32764 ∧ (8192*5 : ℕ) = 40960 ∧
    (7*2731 : ℕ) = 19117 ∧ (9*2731 : ℕ) = 8193*3 ∧
    (8191*3 : ℕ) = 24573 ∧ (8191*5 : ℕ) = 40955 ∧
    40960 < (8193*5 : ℕ) ∧
    (∀ a ∈ [21848,24576,32764,40960], ∀ b ∈ [21848,24576,32764,40960],
      (a : ℕ) < b → ¬ b-a ∣ b) := by
  decide +kernel

end Erdos.P635.Pure
