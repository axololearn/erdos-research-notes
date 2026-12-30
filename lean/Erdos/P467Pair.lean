module
public import Erdos.P467Record
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! The logarithmic budget for nested hits and the error on disjoint first hits. -/
@[expose] public section
namespace Erdos.P467Pair

theorem slack {T r w d u : ℝ} (hw : 0 < w)
    (gap : r*w^2 ≤ T*(1-d)) :
    T/w^2 * (u-1+d) ≤ T/w^2 * u-r := by
  have h : r ≤ T/w^2*(1-d) := by
    rw [div_mul_eq_mul_div]
    exact (le_div_iff₀ (pow_pos hw 2)).mpr gap
  linarith

theorem tail {d e t : ℝ} (he : 0 < e)
    (ht : d^2 ≤ e + t) (small : t ≤ e) :
    d^4 ≤ 4*e^2 := by
  have h : d^2 ≤ 2*e := by linarith
  nlinarith [mul_le_mul h h (sq_nonneg d) (by linarith : 0 ≤ 2*e)]

theorem reserve {D s x p v w b y : ℝ} (hD : 0 ≤ D) (hs : 0 ≤ s)
    (hw : 0 < w) (hv : v^2 ≤ w^2)
    (cut : p ≤ D/w^2) (budget : D*s+b ≤ x) (child : x-p ≤ y) :
    D/w^2 * (s*v^2-1)+b ≤ y := by
  linarith [Erdos.P467Record.rescale hD hs hw hv cut]

theorem first {N : ℕ} {V c b : ℝ} {M E F : ℕ → ℝ}
    (bands : ∀ j ∈ Finset.range N, M j ≤ F j + E j)
    (ideal : ∑ j ∈ Finset.range N, F j = b - V)
    (cost : ∑ j ∈ Finset.range N, E j ≤ V / 2)
    (total : b-c ≤ ∑ j ∈ Finset.range N, M j) :
    V / 2 ≤ c := by
  have h := Finset.sum_le_sum bands
  rw [Finset.sum_add_distrib, ideal] at h
  linarith

end Erdos.P467Pair
