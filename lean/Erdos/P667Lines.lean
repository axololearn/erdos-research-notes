module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Union
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! Finite counts for the projective flag obstruction in #667. -/
@[expose] public section
namespace Erdos.P667.Lines
open Finset
variable {ι κ : Type*}

def score (P : Finset ι) (A : ι → κ → ℤ) (w : ι → ℤ) (j : κ) : ℤ :=
  ∑ i ∈ P, w i * A i j

theorem energy (P : Finset ι) (F : Finset κ)
    (A : ι → κ → ℤ) (w : ι → ℤ) (K L : ℤ)
    (hk : 0 ≤ K) (hw : ∀ i ∈ P, 0 ≤ w i ∧ w i ≤ L)
    (diag : ∀ i ∈ P, ∑ j ∈ F, A i j ^ 2 ≤ K)
    (off : ∀ i ∈ P, ∀ k ∈ P, i ≠ k → ∑ j ∈ F, A i j * A k j ≤ 0) :
    ∑ j ∈ F, score P A w j ^ 2 ≤ K * L * ∑ i ∈ P, w i := by
  classical
  have row (i : ι) (hi : i ∈ P) :
      ∑ j ∈ F, A i j * score P A w j ≤ K * L := by
    unfold score
    simp only [mul_sum]
    rw [sum_comm]
    calc
      _ ≤ ∑ k ∈ P, if i = k then K * L else (0 : ℤ) := by
        apply sum_le_sum
        intro k h
        have eq : ∑ j ∈ F, A i j * (w k * A k j) =
            (∑ j ∈ F, A i j * A k j) * w k := by
          rw [sum_mul]
          exact sum_congr rfl fun _ _ => by ring
        rw [eq]
        split
        · subst k
          simp only [← sq]
          exact (mul_le_mul_of_nonneg_right (diag i hi) (hw i hi).1).trans
            (mul_le_mul_of_nonneg_left (hw i hi).2 hk)
        · exact mul_nonpos_of_nonpos_of_nonneg (off i hi k h ‹i ≠ k›) (hw k h).1
      _ = K * L := by simp [hi]
  have rewriteScore (j : κ) :
      score P A w j ^ 2 = ∑ i ∈ P, w i * (A i j * score P A w j) := by
    simp only [← mul_assoc, ← sum_mul]
    rw [sq]
    rfl
  simp only [rewriteScore]
  rw [sum_comm, mul_sum]
  apply sum_le_sum
  intro i hi
  rw [← mul_sum, mul_comm (K * L)]
  exact mul_le_mul_of_nonneg_left (row i hi) (hw i hi).1

theorem few (F S : Finset κ) (sub : S ⊆ F) (A : κ → ℤ) (t : ℤ)
    (ht : 0 ≤ t) (bad : ∀ j ∈ S, 2 * A j ≤ -t) :
    (S.card : ℤ) * t^2 ≤ 4 * ∑ j ∈ F, A j ^ 2 := by
  calc
    _ = ∑ _j ∈ S, t^2 := by rw [sum_const, nsmul_eq_mul]
    _ ≤ ∑ j ∈ S, 4 * A j ^ 2 := by
      apply sum_le_sum
      intro j hj
      have := bad j hj
      nlinarith
    _ ≤ ∑ j ∈ F, 4 * A j ^ 2 := by
      apply sum_le_sum_of_subset_of_nonneg sub
      intro i _ _
      exact mul_nonneg (by decide) (sq_nonneg _)
    _ = _ := (mul_sum _ _ _).symm

theorem deletion [DecidableEq ι] (cert : Finset ι) (cuts : Finset κ)
    (hit : κ → Finset ι) (cap : ℕ)
    (loads : ∀ e ∈ cuts, (hit e).card ≤ cap)
    (broken : ∀ x ∈ cert, ∃ e ∈ cuts, x ∈ hit e) :
    cert.card ≤ cuts.card * cap := by
  have sub : cert ⊆ cuts.biUnion hit := fun i hi => mem_biUnion.mpr (broken i hi)
  calc
    _ ≤ (cuts.biUnion hit).card := card_le_card sub
    _ ≤ ∑ e ∈ cuts, (hit e).card := card_biUnion_le
    _ ≤ ∑ _e ∈ cuts, cap := sum_le_sum loads
    _ = _ := by simp

end Erdos.P667.Lines
