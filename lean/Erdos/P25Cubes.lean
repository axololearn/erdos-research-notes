module
public import Erdos.P25Faces
/-! Finite checks for the bilinear correction and the maximal estimate over divisors. -/
@[expose] public section
namespace Erdos.P25Cubes
open Finset

variable {I : Type*} [DecidableEq I]

theorem correction {K : Type*} [CommRing K] (z : I → K) (s t : Finset I) :
    ∏ i ∈ s, (1 + (z i - 1) + (z i ^ 2 - z i) * (if i ∈ t then 1 else 0)) =
    (∏ i ∈ s, z i) * ∏ i ∈ s ∩ t, z i := by
  rw [← filter_mem_eq_inter, prod_filter, ← prod_mul_distrib]
  apply prod_congr rfl
  intro i _
  split <;> ring

theorem split (f g : ℝ) (hf : f^2 = f) : f - g^2 = f * (f-g) + g * (f-g) := by
  nlinarith

omit [DecidableEq I] in
theorem sublevel (b : I → ℤ) (s : Finset I) :
    |∑ i ∈ s, b i| ≤ ∑ i ∈ s, |b i| := by
  exact abs_sum_le_sum_abs _ _

omit [DecidableEq I] in
theorem variation (b : I → ℤ) (s : Finset I) (m : ℤ) (h : ∑ i ∈ s, |b i| ≤ m) :
    (∑ i ∈ s, |b i|)^2 ≤ m * ∑ i ∈ s, (b i)^2 := by
  rw [sq]
  refine mul_le_mul h ?_ (by positivity) (le_trans (by positivity) h)
  apply sum_le_sum
  intro i _
  rcases le_total (b i) 0 with hi|hi
  · rw [abs_of_nonpos hi]
    rcases lt_or_eq_of_le hi with lt|eq
    · have hl : b i ≤ -1 := by omega
      nlinarith
    · simp [eq]
  · rw [abs_of_nonneg hi]
    rcases lt_or_eq_of_le hi with lt|eq
    · have hl : 1 ≤ b i := by omega
      nlinarith
    · simp [← eq]

theorem telescope (n : ℕ) (p : ℕ → ℕ → ℝ) (a : ℝ) :
    a = p n n - (p 0 0 - a) -
        ∑ k ∈ range n, ((p (k+1) (k+1) - p (k+1) k) + (p (k+1) k - p k k)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ]
    linarith

theorem direction (D : Finset I) (i : I) (hi : i ∈ D) (b : Finset I → ℝ)
    (h : ∀ T ⊆ D.erase i, b T = b (insert i T)) :
    ∑ T ∈ D.powerset, (-1:ℝ)^T.card * b T = 0 := by
  nth_rw 1 [← insert_erase hi]
  rw [P25Faces.splitInsert i _ (notMem_erase i D), ← sum_add_distrib]
  apply sum_eq_zero
  intro T hT
  have e := mem_powerset.mp hT
  have n : i ∉ T := fun hiT => notMem_erase i D (e hiT)
  rw [card_insert_of_notMem n, pow_succ, h T e]
  ring
end Erdos.P25Cubes
