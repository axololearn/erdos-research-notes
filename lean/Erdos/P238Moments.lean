module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Choose.Sum
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-! The finite binomial inversion for the Laguerre argument of problem 238. -/
@[expose] public section
namespace Erdos.P238Moments
open Finset

theorem single (n r : ℕ) :
    (∑ j ∈ range (n+1), ((-1:ℤ)^j * n.choose j) * ((-1:ℤ)^r * j.choose r)) =
    if n = r then 1 else 0 := by
  by_cases hr : r ≤ n
  · let f := fun j => ((-1:ℤ)^j * n.choose j) * ((-1:ℤ)^r * j.choose r)
    have hzero : ∑ j ∈ range r, f j = 0 := by
      exact sum_eq_zero fun j hj => by simp [f,Nat.choose_eq_zero_of_lt (mem_range.mp hj)]
    have hterm (i : ℕ) : f (r+i) =
        (n.choose r : ℤ) * ((-1:ℤ)^i * (n-r).choose i) := by
      have h := Nat.choose_mul (n := n) (Nat.le_add_right r i)
      rw [Nat.add_sub_cancel_left] at h
      unfold f
      rw [pow_add]
      have hs : ((-1:ℤ)^r)^2 = 1 := by rw [← pow_mul, Nat.mul_comm, pow_mul]; simp
      calc
        _ = ((-1:ℤ)^r)^2 * (-1:ℤ)^i * ((n.choose (r+i) * (r+i).choose r : ℕ) : ℤ) := by
          push_cast
          ring
        _ = _ := by rw [hs,h];push_cast; ring
    change (∑ j ∈ range (n+1), f j) = _
    rw [show n+1 = r+(n-r+1) by omega, sum_range_add, hzero,zero_add]
    simp only [hterm, ← mul_sum, Int.alternating_sum_range_choose]
    by_cases he : n = r
    · simp [he]
    · simp [he, show n-r ≠ 0 by omega]
  · rw [ite_eq_right (by omega)]
    exact sum_eq_zero fun j hj => by
      have := mem_range.mp hj
      simp [Nat.choose_eq_zero_of_lt (show j < r by omega)]


def mask (K j : ℕ) : ℤ :=
  ∑ r ∈ range (K+1), (-1:ℤ)^r * j.choose r

theorem mask_zero (K : ℕ) : mask K 0 = 1 := by
  unfold mask
  rw [sum_range_succ']
  simp

theorem mask_succ {K : ℕ} (he : Even K) (j : ℕ) :
    mask K (j+1) = (j.choose K : ℤ) := by
  unfold mask
  rw [Int.alternating_sum_range_choose_eq_choose,he.neg_one_pow,one_mul]

theorem invert (K n : ℕ) :
    (∑ j ∈ range (n+1), ((-1:ℤ)^j * n.choose j) * mask K j) =
    if n ≤ K then 1 else 0 := by
  unfold mask
  simp only [mul_sum]
  rw [sum_comm]
  simp only [single]
  by_cases h : n ≤ K
  · simp [h, mem_range, Nat.lt_succ_of_le h]
  · simp [h, mem_range, show ¬ n < K + 1 by omega]

theorem invert_real (K n N : ℕ) (hn : n ≤ N) :
    (∑ j ∈ range (N+1), ((-1:ℝ)^j * n.choose j) * mask K j) =
    if n ≤ K then 1 else 0 := by
  rw [← sum_subset (s₁ := range (n+1)) (s₂ := range (N+1)) (range_mono (by omega))]
  · have h := congrArg (fun m : ℤ => (m:ℝ)) (invert K n)
    push_cast at h
    exact h
  · intro j _ hj
    simp only [mem_range] at hj
    simp [Nat.choose_eq_zero_of_lt (show n < j by omega)]

def moment (N : ℕ) (c : ℕ → ℝ) (j : ℕ) :=
  ∑ n ∈ range (N+1), ((-1:ℝ)^j * n.choose j) * c n

theorem cumulate (N K : ℕ) (c : ℕ → ℝ) :
    (∑ n ∈ range (N+1), if n ≤ K then c n else 0) =
    ∑ j ∈ range (N+1), moment N c j * mask K j := by
  simp only [moment, sum_mul]
  rw [sum_comm (s := range (N+1)) (t := range (N+1))]
  apply sum_congr rfl
  intro n hn
  have h := congrArg (fun x => x * c n) (invert_real K n N (by simpa using hn))
  simp only [sum_mul, ite_mul,one_mul,zero_mul] at h
  rw [← h]
  exact sum_congr rfl fun j _ => by ring

theorem compare (N K : ℕ) (c : ℕ → ℝ) (he : Even K)
    (h : ∀ j, K < j → j ≤ N → 0 ≤ moment N c j) :
    moment N c 0 ≤ ∑ n ∈ range (N+1), if n ≤ K then c n else 0 := by
  rw [cumulate, sum_range_succ', mask_zero, Int.cast_one, mul_one]
  apply le_add_of_nonneg_left
  apply sum_nonneg
  intro j hj
  rw [mask_succ he]
  by_cases hk : j < K
  · simp [Nat.choose_eq_zero_of_lt hk]
  exact mul_nonneg (h _ (by omega) (mem_range.mp hj)) (by simp)

end Erdos.P238Moments
