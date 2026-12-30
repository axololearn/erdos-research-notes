module
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Integer quotients and separation for projected directions of problem 312. -/
@[expose] public section
namespace Erdos.P312.Windows
open Finset

theorem nearest {p m h H a b : ℤ}
    (hp : 0 < p) (hm : 0 < m) (hh : 2 * H < m)
    (he : |h-p*a| * m ≤ H*p) (hb : |h-p*b| ≤ |h-p*a|) : b = a := by
  have u : 2 * |h-p*a| < p := (mul_lt_mul_iff_left₀ hm).mp
    (by nlinarith [mul_lt_mul_of_pos_right hh hp])
  have v : |p*(a-b)| < p := by
    rw [show p*(a-b) = (h-p*b) - (h-p*a) by ring]
    linarith [abs_sub (h-p*b) (h-p*a)]
  rw [abs_mul, abs_of_pos hp] at v
  have w : |a-b| < 1 := (mul_lt_mul_iff_right₀ hp).mp (by simpa using v)
  rw [abs_lt] at w
  omega

variable {ι : Type*} [Fintype ι]

theorem apart (a b h H : ι → ℤ) {x p : ℤ} (hx : 0 < x) (hp : 0 < p)
    (err : ∀ i, |h i - p * a i| * x ≤ H i * p)
    (cost : 4 * (∑ i, |b i| * H i) ≤ x)
    (nonzero : (∑ i, b i * a i) ≠ 0) :
    3*p ≤ 4 * |∑ i, b i * h i| := by
  have u : |(∑ i, b i * h i) - p * (∑ i, b i * a i)| * x ≤
      (∑ i, |b i| * H i) * p := by
    rw [mul_sum, ← sum_sub_distrib, sum_mul]
    refine (mul_le_mul_of_nonneg_right (abs_sum_le_sum_abs _ _) hx.le).trans ?_
    rw [sum_mul]
    refine sum_le_sum ?_
    intro i _
    rw [show b i * h i - p * (b i * a i) = b i * (h i - p * a i) by ring, abs_mul]
    nlinarith [mul_le_mul_of_nonneg_left (err i) (abs_nonneg (b i))]
  have v : 4 * |(∑ i, b i * h i) - p * (∑ i, b i * a i)| ≤ p :=
    (mul_le_mul_iff_left₀ hx).mp (by nlinarith [mul_le_mul_of_nonneg_right cost hp.le])
  have w : 1 ≤ |∑ i, b i * a i| := by
    have hn := abs_pos.mpr nonzero
    omega
  have t := abs_sub_abs_le_abs_sub (p * (∑ i, b i * a i)) (∑ i, b i * h i)
  rw [abs_mul p, abs_of_pos hp, abs_sub_comm] at t
  nlinarith [mul_le_mul_of_nonneg_left w hp.le]

end Erdos.P312.Windows
