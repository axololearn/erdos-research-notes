module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Incidence blocks in the maximum-sum obstruction for problem 963. -/
@[expose] public section
namespace Erdos.P963Forest
open Finset

variable {I : Type*} [Fintype I]

def Signed (x : ℤ) := -1 ≤ x ∧ x ≤ 1

/-- The edge variables can be indexed by all ordered pairs with unused terms zero. -/
def row (w : I → ℤ) (a : I → I → ℤ) (i : I) :=
  w i - (∑ j, a i j) + ∑ j, a j i

theorem combine (w t : I → ℤ) (a : I → I → ℤ) :
    (∑ i, t i * row w a i) + ∑ i, ∑ j, (t i - t j) * a i j = ∑ i, t i * w i := by
  simp only [row, mul_add, mul_sub, mul_sum, sub_mul, sum_add_distrib, sum_sub_distrib]
  rw [sum_comm (f := fun i j => t i * a j i)]
  ring

theorem reserve (w : I → ℤ) (a : I → I → ℤ) (ok : I → Prop)
    (t : I → ℤ) (bits : ∀ i, 0 ≤ t i ∧ t i ≤ 1) (live : ∀ i, t i ≠ 0 → ok i) :
    ∃ c : I → I → ℤ, (∀ i j, Signed (c i j)) ∧
      (∀ i j, c i j ≠ 0 → ok i ∨ ok j) ∧
      (∑ i, t i * row w a i) + ∑ i, ∑ j, c i j * a i j = ∑ i, t i * w i := by
  refine ⟨fun i j => t i - t j, ?_, ?_, combine w t a⟩
  · intro i j
    have := bits i
    have := bits j
    change Signed (t i - t j)
    unfold Signed
    omega
  · intro i j hij
    change t i - t j ≠ 0 at hij
    by_cases hi : t i = 0
    · right
      apply live
      omega
    · exact Or.inl (live i hi)

/-- A positive weighting in the central coordinate permits powers of two in the rows. -/
theorem independent (w t : I → ℤ) (pos : ∀ i, 0 < w i)
    (zero : ∑ i, t i * w i = 0)
    (diam : ∀ i j, Signed (t i - t j)) : ∀ i, t i = 0 := by
  intro i
  by_contra h
  rcases lt_or_gt_of_ne h with hi | hi
  · have neg : 0 < ∑ j, -(t j * w j) := by
      apply sum_pos'
      · intro j _
        have hj := (diam j i).2
        exact neg_nonneg.mpr (mul_nonpos_of_nonpos_of_nonneg (by omega) (pos j).le)
      · exact ⟨i, mem_univ _, neg_pos.mpr (mul_neg_of_neg_of_pos hi (pos i))⟩
    rw [sum_neg_distrib] at neg
    omega
  · have pos' : 0 < ∑ j, t j * w j := by
      apply sum_pos'
      · intro j _
        have hj := (diam j i).1
        exact mul_nonneg (by omega) (pos j).le
      · exact ⟨i, mem_univ _, mul_pos hi (pos i)⟩
    omega

/-- Reduction in the coordinate of w for the color c + sx. -/
theorem charge {m α β s : ℤ} (hα : Signed α) (hβ : Signed β) (hs : Signed s)
    (eq : 30*m + 15*β - 10*α = 10 + 15*s) :
    α = -1 ∧ (β = s ∨ β = -s) := by
  unfold Signed at *
  omega

/-- The exact displacement from the sum of all F elements rules out the wrong sign. -/
theorem fixed {m α β s f M H w : ℤ} (hα : Signed α) (hβ : Signed β) (hs : Signed s)
    (eq : 30*m + 15*β - 10*α = 10 + 15*s)
    (color : f + α*H + β*(15*w) = 10*w + s*(15*w))
    (close : f = M ∨ f < M - 30*w)
    (gap : H = M - 10*w) (pos : 0 < w) :
    α = -1 ∧ β = s ∧ f = M := by
  have h := (charge hα hβ hs eq).1
  subst α
  subst H
  unfold Signed at hβ hs
  have h1 := mul_le_mul_of_nonneg_right hβ.1 pos.le
  have h2 := mul_le_mul_of_nonneg_right hβ.2 pos.le
  have h3 := mul_le_mul_of_nonneg_right hs.1 pos.le
  have h4 := mul_le_mul_of_nonneg_right hs.2 pos.le
  have hf : f = M := close.resolve_right (by linarith)
  refine ⟨rfl, ?_, hf⟩
  apply mul_right_cancel₀ pos.ne' (b := w)
  linarith

end Erdos.P963Forest
