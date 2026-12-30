module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Counting and averaging for block queries in Erdős 1146. -/
@[expose] public section
namespace Erdos.P1146.Blocks
open Finset

/-- A one-sided boundary bound suffices when the sections are permuted. -/
theorem crossings {α : Type*} [Fintype α] (T : Equiv.Perm α)
    (f B E : α → ℝ) (nn : ∀ x, 0 ≤ B (T x) + E x)
    (forward : ∀ x, f x - f (T x) ≤ B (T x) + E x) :
    (∑ x, |f x - f (T x)|) ≤ 2 * ((∑ x, B x) + ∑ x, E x) := by
  calc
    _ ≤ ∑ x, (2 * (B (T x) + E x) - (f x - f (T x))) := by
      apply sum_le_sum
      intro x _
      rw [abs_le]
      constructor <;> linarith only [nn x, forward x]
    _ = _ := by
      rw [sum_sub_distrib, ← mul_sum, sum_add_distrib, sum_sub_distrib,
          Equiv.sum_comp T B, Equiv.sum_comp T f]
      ring

/-- Replacing the conditional mean by the pairwise differences.
    The identity defining the mean is used without division. -/
theorem pairwise_mean {α : Type*} (S : Finset α) (p : α → ℝ) (m : ℝ)
    (mean : (∑ x ∈ S, p x) = (S.card : ℝ) * m) :
    (S.card : ℝ) * (∑ x ∈ S, |p x - m|) ≤ ∑ x ∈ S, ∑ y ∈ S, |p x - p y| := by
  rw [mul_sum]
  apply sum_le_sum
  intro x _
  have b := abs_sum_le_sum_abs (fun y => p x - p y) S
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul, mean, ← mul_sub, abs_mul,
      abs_of_nonneg (Nat.cast_nonneg S.card)] at b
  exact b

/-- Each level of the decision tree gives an increment of bounded mean size. -/
theorem levels {α : Type*} (A : Finset α) (P : ℕ → α → ℝ) (d : ℕ) (r : ℝ)
    (bound : ∀ i < d, (∑ x ∈ A, |P (i + 1) x - P i x|) ≤ r) :
    (∑ x ∈ A, |P d x - P 0 x|) ≤ (d : ℝ) * r := by
  induction d with
  | zero => simp
  | succ n ih =>
    have a := ih (fun i h => bound i (Nat.lt_succ_of_lt h))
    have b := bound n (Nat.lt_succ_self n)
    calc
      _ ≤ ∑ x ∈ A, (|P (n + 1) x - P n x| + |P n x - P 0 x|) := by
        exact sum_le_sum fun x _ => abs_sub_le _ _ _
      _ ≤ _ := by
        rw [sum_add_distrib, Nat.cast_succ, add_mul, one_mul]
        linarith only [a, b]

end Erdos.P1146.Blocks
