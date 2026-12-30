module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-! Fixed divisors for signed reciprocal sums. -/
@[expose] public section
namespace Erdos.P317Fixed
open Finset

/-- The same extraction step works after any number of variables has been summed. -/
theorem extract {ι : Type*} (s : Finset ι) (x w : ι → ℚ) (c : ℚ)
    (v : ℚ → ℝ) (mul : ∀ a b, v (a*b) = v a * v b)
    (add : ∀ a b, v (a+b) ≤ max (v a) (v b))
    (zero : v 0 = 0) (pos : ∀ a, 0 ≤ v a)
    {B L : ℝ} (hb : 0 ≤ B) (hl : 0 ≤ L)
    (hx : ∀ i ∈ s, v (x i) ≤ B)
    (hw : ∀ i ∈ s, v (w i) ≤ L)
    (expand : c = ∑ i ∈ s, x i * w i) : v c ≤ B * L := by
  classical
  rw [expand]
  clear expand
  induction s using Finset.induction_on with
  | empty => rw [sum_empty, zero]; exact mul_nonneg hb hl
  | @insert i t hi ih =>
    rw [sum_insert hi]
    refine (add _ _).trans (max_le ?_ ?_)
    · rw [mul]
      exact mul_le_mul (hx i (mem_insert_self ..)) (hw i (mem_insert_self ..)) (pos _) hb
    · exact ih (fun j hj => hx j (mem_insert_of_mem hj))
        (fun j hj => hw j (mem_insert_of_mem hj))

/-- Rounding one occupation, with no divisibility assumption on the mean. -/
theorem discrete (x q : ℕ) : 2*q*x ≤ x*(x-1) + q*(q+1) := by
  have a : x*(x-1)+x = x*x := by
    cases x with
    | zero => simp
    | succ y =>
      simp only [Nat.succ_sub_one]
      rw [Nat.mul_succ (Nat.succ y) y]
  rcases le_or_gt x q with h | h
  · nlinarith [Nat.mul_le_mul_left x h, Nat.mul_le_mul_right q h,
      Nat.sub_add_cancel h, Nat.zero_le ((q-x)^2)]
  · have he : q + 1 ≤ x := h
    have h1 : (x-q)*(x-(q+1)) + (x-q)*(q+1) = (x-q)*x := by
      rw [← Nat.left_distrib, Nat.sub_add_cancel he]
    have h2 : (x-q)*x + q*x = x*x := by
      rw [← Nat.right_distrib, Nat.sub_add_cancel (le_of_lt h)]
    have h3 : (x-q)*(q+1) + q*(q+1) = x*(q+1) := by
      rw [← Nat.right_distrib, Nat.sub_add_cancel (le_of_lt h)]
    nlinarith [Nat.zero_le ((x-q)*(x-(q+1)))]


theorem rounded {ι : Type*} (s : Finset ι) (x : ι → ℕ) (q : ℕ) :
    2*q*(∑ i ∈ s, x i) ≤ (∑ i ∈ s, x i*(x i-1)) + s.card * (q*(q+1)) := by
  have h := sum_le_sum (s := s) (fun i _ => discrete (x i) q)
  rw [← mul_sum, sum_add_distrib, sum_const, smul_eq_mul] at h
  exact h

theorem absolute {ι : Type*} (s : Finset ι) (x : ι → ℝ) (z : ℝ)
    (pos : ∀ i ∈ s, 0 ≤ x i) :
    (z + ∑ i ∈ s, x i)^2 ≤ (1+2*(s.card:ℝ)) *
      ((z^2-z + (∑ i ∈ s, x i*(x i-1))/2) + (z+∑ i ∈ s, x i)) := by
  have c := sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) x
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at c
  have aux : ∀ i ∈ s, 4*z*x i ≤ 4*z^2 + (x i)^2 := by
    intro i _
    nlinarith [sq_nonneg (2*z-x i)]
  have h := sum_le_sum aux
  rw [← mul_sum, sum_add_distrib, sum_const, nsmul_eq_mul] at h
  have he : (∑ i ∈ s, x i*(x i-1)) = (∑ i ∈ s, (x i)^2) - ∑ i ∈ s, x i := by
    simp only [mul_sub, mul_one, pow_two, sum_sub_distrib]
  rw [he]
  have hp := sum_nonneg pos
  have hn : (0:ℝ) ≤ s.card := Nat.cast_nonneg _
  linarith only [h, c, hp, mul_nonneg hn hp]

theorem balance {ι : Type*} (s : Finset ι) (m : ι → ℕ) (i : ι)
    (hi : i ∈ s) (d : ℕ) (total : ∑ j ∈ s, m j = d+1)
    (equitable : ∀ j ∈ s, m i ≤ m j + 1) :
    s.card * (m i - 1) ≤ d := by
  classical
  have hp : 1 ≤ m i ∨ m i = 0 := by omega
  rcases hp with hp | hp
  · have h : ∑ j ∈ s.erase i, (m i - 1) ≤ ∑ j ∈ s.erase i, m j := by
      exact sum_le_sum fun j hj => Nat.sub_le_iff_le_add.mpr
        (equitable j (mem_of_mem_erase hj))
    rw [sum_const, smul_eq_mul] at h
    rw [← add_sum_erase s m hi] at total
    rw [← card_erase_add_one hi, add_mul, one_mul]
    have e := Nat.sub_add_cancel hp
    linarith
  · rw [hp]
    simp
end Erdos.P317Fixed
