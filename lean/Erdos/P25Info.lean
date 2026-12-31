module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
/-! Symmetry and prediction bounds for delayed sieves. -/
@[expose] public section
namespace Erdos.P25Info
open Finset

variable {I : Type*} [Fintype I]

theorem two (g : I → ℕ) (w : I → ℝ) (h : ∀ i, 0 ≤ w i) :
    (∑ i, w i)^2 ≤ 2 * ∑ i, ∑ j, if g i ≤ g j then w i * w j else 0 := by
  let z (i j : I) := if g i ≤ g j then w i * w j else 0
  have k (i j : I) : w i * w j ≤ z i j + z j i := by
    dsimp [z]
    split <;> split
    · linarith only [mul_nonneg (h j) (h i)]
    · simp
    · simp [mul_comm]
    · omega
  have m := sum_le_sum (s:=univ) (fun i _ => sum_le_sum (s:=univ) (fun j _ => k i j))
  simp only [sum_add_distrib, ← mul_sum, ← sum_mul] at m
  rw [show ∑ i, ∑ j, z j i = ∑ j, ∑ i, z j i from sum_comm] at m
  rw [sq, two_mul]
  exact m

theorem predict (p a v : I → ℝ) (c : ℝ) (hv : ∀ i, 0 < v i)
    (hp : ∀ i, 0 ≤ p i) (cover : ∀ i, p i ≤ c*v i*a i) :
    ∑ i, (p i)^2/v i ≤ c * ∑ i, p i*a i := by
  rw [mul_sum]
  apply sum_le_sum
  intro i _
  apply (div_le_iff₀ (hv i)).mpr
  linarith only [mul_le_mul_of_nonneg_left (cover i) (hp i)]

theorem list (p v : I → ℝ) (h : ∀ i, 0 < v i) (s : Finset I) :
    (∑ i ∈ s, p i)^2 ≤ (∑ i ∈ s, v i) * ∑ i, (p i)^2/v i := by
  let a := ∑ i ∈ s, v i
  let b := ∑ i ∈ s, p i
  by_cases e : s = ∅
  · simp [e]
  have pa : 0 < a := sum_pos (fun i _ => h i) (ne_empty_iff_nonempty.mp e)
  have q (i : I) : 2*a*b*p i - b^2*v i ≤ a^2*((p i)^2/v i) := by
    rw [← mul_div_assoc, le_div_iff₀ (h i)]
    linarith only [sq_nonneg (a*p i - b*v i)]
  have t := sum_le_sum (s:=s) (fun i _ => q i)
  simp only [sum_sub_distrib, ← mul_sum] at t
  have t' := sum_le_sum_of_subset_of_nonneg (s:=s) (t:=univ) (f:=fun i => (p i)^2/v i)
      (subset_univ s) (fun i _ _ => div_nonneg (sq_nonneg _) (h i).le)
  change 2*a*b*b - b^2*a ≤ a^2 * _ at t
  change b^2 ≤ a * _
  apply (mul_le_mul_iff_right₀ pa).mp
  linarith only [t, mul_le_mul_of_nonneg_left t' (sq_nonneg a)]

omit [Fintype I] in
theorem compress (x y : Finset I) (w : I → ℝ) (m : ℝ)
    (nn : 0 ≤ m) (least : ∀ i, m ≤ w i)
    (good : ∀ i ∈ x, w i = m) (size : x.card ≤ y.card) :
    ∑ i ∈ x, w i ≤ ∑ i ∈ y, w i := by
  calc
    _ = ∑ _i ∈ x, m := sum_congr rfl good
    _ ≤ ∑ _i ∈ y, m := by
      simp only [sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr size) nn
    _ ≤ _ := sum_le_sum (fun i _ => least i)


/-- Finite first-crossing estimate. The sum rule is used on the
set of paths crossing for the first time at each fixed step. -/
theorem crossing (f Z : I → ℝ) (s : Finset I) (u : ℝ)
    (averages : ∑ i ∈ s, Z i = ∑ i ∈ s, f i)
    (large : ∀ i ∈ s, u ≤ Z i) (pos : ∀ i, 0 ≤ f i) :
    (s.card:ℝ) * u ≤ ∑ i, f i := by
  calc
    _ = ∑ _i ∈ s, u := by simp
    _ ≤ ∑ i ∈ s, Z i := sum_le_sum large
    _ = ∑ i ∈ s, f i := averages
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (subset_univ s) (fun i _ _ => pos i)

theorem stop (p v t : I → ℝ) (c u : ℝ) (hc : 0 ≤ c)
    (hv : ∀ i, 0 ≤ v i) (r : ∀ i, p i ≤ c*v i*t i)
    (small : ∀ i, t i ≤ u) :
    ∑ i, p i ≤ c*(∑ i, v i)*u := by
  rw [mul_sum, sum_mul]
  exact sum_le_sum fun i _ => (r i).trans (mul_le_mul_of_nonneg_left
    (small i) (mul_nonneg hc (hv i)))

end Erdos.P25Info
