module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Scalar form of the collision profile estimate. -/
@[expose] public section
namespace Erdos.P1200.Profile
open Finset

theorem pair {x y z : ℝ} (hx : x^2 ≤ 4) (hy : y^2 ≤ 4)
    (lo : -1 ≤ z) (hi : z ≤ 1) : z * (x * y) ≤ 4 := by
  rcases le_total 0 z with h|h
  · have t : x*y ≤ 4 := by nlinarith [sq_nonneg (x-y)]
    linarith [mul_le_mul_of_nonneg_left t h]
  · have t : -4 ≤ x*y := by nlinarith [sq_nonneg (x+y)]
    linarith [mul_le_mul_of_nonpos_left t h]

theorem profile {ι κ : Type*} (P : Finset ι) (H : Finset κ)
    (I : ι → κ → ℝ) (v b : ι → ℝ) (N D : ℝ)
    (hN : 0 ≤ N) (bound : ∀ p ∈ P, (v p)^2 ≤ 4)
    (centred : ∑ p ∈ P, b p * v p = 0)
    (budget : ∑ p ∈ P, ∑ n ∈ H, (I p n)^2 ≤ 2 * D)
    (inter : ∀ p ∈ P, ∀ q ∈ P, p ≠ q →
      let e := (∑ n ∈ H, I p n * I q n) - N * b p * b q
      (-1) ≤ e ∧ e ≤ 1) :
    ∑ n ∈ H, (∑ p ∈ P, I p n * v p)^2 ≤ 8*D + 4*(P.card:ℝ)^2 := by
  classical
  let f := fun p q => ∑ n ∈ H, (I p n * v p) * (I q n * v q)
  have one : ∀ p ∈ P, ∀ q ∈ P,
      f p q ≤ N*(b p * v p)*(b q * v q) + 4 +
        if p = q then 4 * (∑ n ∈ H, (I p n)^2) else 0 := by
    intro p hp q hq
    by_cases h : p = q
    · subst q
      rw [ite_eq_left rfl, mul_sum]
      have hl : f p p ≤ ∑ n ∈ H, 4 * (I p n)^2 := by
        refine sum_le_sum fun n _ => ?_
        nlinarith only [mul_le_mul_of_nonneg_right (bound p hp) (sq_nonneg (I p n))]
      linarith only [hl, mul_nonneg hN (sq_nonneg (b p * v p))]
    · obtain ⟨lo,hi⟩ := inter p hp q hq h
      have eq : f p q = (∑ n ∈ H, I p n * I q n) * (v p * v q) := by
        rw [sum_mul]
        exact sum_congr rfl fun _ _ => by ring
      rw [ite_eq_right h, eq]
      linarith only [pair (bound p hp) (bound q hq) lo hi]
  have row : ∀ p ∈ P, ∑ q ∈ P, f p q ≤
      P.card * (4:ℝ) + 4 * (∑ n ∈ H, (I p n)^2) := by
    intro p hp
    have l := sum_le_sum (one p hp)
    simpa only [sum_add_distrib, ← mul_sum, centred, mul_zero, zero_add,
      sum_const, nsmul_eq_mul, sum_ite_eq, ite_eq_left hp] using l
  have total := sum_le_sum row
  rw [sum_add_distrib, sum_const, nsmul_eq_mul, ← mul_sum] at total
  have eq : ∑ n ∈ H, (∑ p ∈ P, I p n * v p)^2 =
      ∑ p ∈ P, ∑ q ∈ P, f p q := by
    simp only [pow_two, sum_mul, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun _ _ => ?_
    rw [sum_comm]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => mul_comm _ _
  rw [eq]
  linarith only [total,budget]

end Erdos.P1200.Profile

namespace Erdos.P1200.Profile

theorem localBudget (w u c T : ℝ)
    (hw : 1 ≤ w) (hu : 0 ≤ u*(u-1)*(u-2))
    (hc : 0 ≤ c) (ht : 0 ≤ T) (threshold : 4 ≤ c*T) :
    c^3*T*(w*(w-1)) ≤
      c^3*T^2*(w-1) + c*T*(u-2*c*w)^2 + 4*(u*(u-1)*(u-2)) := by
  have wp : 0 ≤ w := by linarith
  have cw := mul_nonneg hc wp
  have cp := mul_nonneg hc ht
  have cp' := mul_nonneg (mul_nonneg (pow_nonneg hc 3) ht) (sub_nonneg.mpr hw)
  have a := mul_nonneg cp (sq_nonneg (u-2*c*w))
  have b := mul_nonneg (mul_nonneg (pow_nonneg hc 3) (sq_nonneg T)) (sub_nonneg.mpr hw)
  rcases le_total w T with h|h
  · linarith only [hu,a,mul_le_mul_of_nonneg_left h cp']
  rcases le_total u (c*w) with g|g
  · have j : (c*w)^2 ≤ (u-2*c*w)^2 := by
      nlinarith only [sq_nonneg (u-c*w), mul_le_mul_of_nonneg_right g cw]
    linarith only [hu,b,mul_le_mul_of_nonneg_left j cp,
      mul_nonneg (mul_nonneg (pow_nonneg hc 3) ht) wp]
  have us := threshold.trans ((mul_le_mul_of_nonneg_left h hc).trans g)
  have j : u^2 ≤ 4*(u-1)*(u-2) := by
    nlinarith only [us,sq_nonneg (u-4)]
  have k := mul_le_mul_of_nonneg_left j (cw.trans g)
  have l := pow_le_pow_left₀ cw g 3
  linarith only [a,b,k,l,
    mul_nonneg (mul_nonneg (pow_nonneg hc 3) ht) wp,
    mul_le_mul_of_nonneg_left h (mul_nonneg (pow_nonneg hc 3) (sq_nonneg w))]

theorem tail {ι : Type*} (H : Finset ι) (w u : ι → ℝ)
    (c T : ℝ) (hw : ∀ i ∈ H, 1 ≤ w i)
    (hu : ∀ i ∈ H, 0 ≤ u i*(u i-1)*(u i-2))
    (hc : 0 ≤ c) (ht : 0 ≤ T) (threshold : 4 ≤ c*T) :
    c^3*T*(∑ i ∈ H, w i * (w i-1)) ≤
      c^3*T^2*(∑ i ∈ H, (w i-1)) +
      c*T*(∑ i ∈ H, (u i-2*c*w i)^2) +
      4*(∑ i ∈ H, u i*(u i-1)*(u i-2)) := by
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun i hi => localBudget _ _ c T (hw i hi) (hu i hi) hc ht threshold

end Erdos.P1200.Profile
