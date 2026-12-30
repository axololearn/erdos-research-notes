module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-! Cutting a prime list at bad gaps and averaging over a finite law. -/

@[expose] public section
namespace Erdos.P238Rows
open Finset

def first : List Bool → ℕ
  | [] => 1
  | false :: _ => 1
  | true :: xs => first xs + 1

def longest : List Bool → ℕ
  | [] => 1
  | x :: xs => max (first (x :: xs)) (longest xs)

theorem first_le (xs : List Bool) : first xs ≤ longest xs := by
  cases xs with
  | nil => exact le_rfl
  | cons x xs => exact le_max_left _ _

theorem prefix_bound (xs : List Bool) :
    xs.length + 1 ≤ first xs + xs.count false * longest xs := by
  induction xs with
  | nil => simp [first]
  | cons x xs ih =>
    cases x with
    | false =>
      have h := first_le xs
      have ht : longest xs ≤ longest (false :: xs) := le_max_right _ _
      have hu := Nat.mul_le_mul_left (xs.count false) ht
      simp only [List.length_cons, List.count_cons_self, first, Nat.add_mul, one_mul]
      omega
    | true =>
      have ht : longest xs ≤ longest (true :: xs) := le_max_right _ _
      have hu := Nat.mul_le_mul_left (xs.count false) ht
      simp [first]
      omega

theorem cut (xs : List Bool) :
    xs.length + 1 ≤ (xs.count false + 1) * longest xs := by
  rw [Nat.add_mul, one_mul, Nat.add_comm (_ * _)]
  exact (prefix_bound xs).trans (Nat.add_le_add_right (first_le xs) _)

variable {I : Type*} [Fintype I]

/-- Empty rows have zero contribution to mass and are not eligible as witnesses. -/
theorem row (xs : I → List Bool) (mass cost prob : I → ℝ) (A : ℕ)
    (hp : ∀ i, 0 ≤ prob i)
    (hm : ∀ i, mass i ≤ ((xs i).length : ℝ) + 1)
    (hc : ∀ i, ((xs i).count false : ℝ) ≤ cost i)
    (h : (A : ℝ) * (∑ i, prob i * (cost i + 1)) < ∑ i, prob i * mass i) :
    ∃ i, 0 < mass i ∧ A < longest (xs i) := by
  by_contra! he
  apply h.not_ge
  rw [mul_sum]
  apply sum_le_sum
  intro i _
  rw [mul_left_comm]
  apply mul_le_mul_of_nonneg_left _ (hp i)
  have c : 0 ≤ cost i := (Nat.cast_nonneg _).trans (hc i)
  by_cases hi : 0 < mass i
  · have bound : ((xs i).length : ℝ) + 1 ≤
        (((xs i).count false : ℝ) + 1) * longest (xs i) := by
      exact_mod_cast cut (xs i)
    rw [mul_comm]
    exact ((hm i).trans bound).trans
      (mul_le_mul (by linarith [hc i]) (by exact_mod_cast he i hi)
        (Nat.cast_nonneg _) (by linarith))
  · exact (le_of_not_gt hi).trans (mul_nonneg (Nat.cast_nonneg _) (by linarith))

end Erdos.P238Rows
