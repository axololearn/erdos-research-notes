module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-! Finite order filter on a symmetric kernel, and the transition between two marked cuts. -/
@[expose] public section
namespace Erdos.P84.Triangle
open Finset

theorem short_rows {α : Type*} [LinearOrder α] (L I : Finset α) (hi : I ⊆ L)
    (K : α → α → ℝ) (sym : ∀ i j, K i j = K j i) (pos : ∀ i j, 0 ≤ K i j)
    {D t : ℝ} (hD : 0 ≤ D) (ht : 0 ≤ t) (diag : ∀ i ∈ L, K i i ≤ D)
    (energy : (I.card : ℝ)^2 ≤ ∑ i ∈ I, ∑ j ∈ I, K i j)
    (small : ∀ i ∈ I, (∑ j ∈ L, if j < i then K i j else 0) ≤ t) :
    (I.card : ℝ) ≤ 2*t + D := by
  let P (i j : α) := if j < i then K i j else 0
  have rows : ∑ i ∈ I, ∑ j ∈ I, P i j ≤ I.card * t := by
    calc
      _ ≤ ∑ _ ∈ I, t := by
        apply sum_le_sum
        intro i hii
        refine le_trans (sum_le_sum_of_subset_of_nonneg hi ?_) (small i hii)
        intro j _ _
        dsimp [P]
        split
        · exact pos i j
        · exact le_rfl
      _ = _ := by simp
  have col : ∑ i ∈ I, ∑ j ∈ I, P j i ≤ I.card * t := by
    rw [sum_comm]
    exact rows
  have main : (I.card : ℝ)^2 ≤ I.card*t + I.card*t + I.card*D := by
    apply le_trans energy
    calc
      _ ≤ ∑ i ∈ I, ∑ j ∈ I, (P i j + P j i + if i = j then D else 0) := by
        refine sum_le_sum fun i hii => sum_le_sum fun j _ => ?_
        rcases lt_trichotomy i j with h | h | h
        · simp [P,h,h.ne,not_lt.mpr h.le,sym i j]
        · subst j
          simpa [P] using diag i (hi hii)
        · simp [P,h,h.ne',not_lt.mpr h.le]
      _ ≤ _ := by
        simp only [sum_add_distrib, sum_ite_eq]
        have hd : ∑ i ∈ I, (if i ∈ I then D else 0) = I.card * D := by
          rw [sum_congr rfl (fun i h => ite_eq_left h)]
          simp
        rw [hd]
        exact add_le_add (add_le_add rows col) le_rfl
  by_cases h0 : I.card = 0
  · rw [h0,Nat.cast_zero]
    positivity
  apply le_of_mul_le_mul_left _ (show 0 < (I.card : ℝ) by positivity)
  linarith only [main]

theorem free_slot (a b : ℕ → Prop) (n : ℕ) (h0 : a 0) (hn : ¬a n)
    (cover : ∀ i, i ≤ n → a i ∨ b i) :
    ∃ i < n, a i ∧ b (i+1) := by
  induction n with
  | zero => exact False.elim (hn h0)
  | succ n ih =>
    by_cases h : a n
    · exact ⟨n, Nat.lt_succ_self _, h, (cover _ le_rfl).resolve_left hn⟩
    · obtain ⟨i,hi,h'⟩ := ih h (fun j hj => cover _ (Nat.le_succ_of_le hj))
      exact ⟨i, Nat.lt_succ_of_lt hi, h'⟩

end Erdos.P84.Triangle
