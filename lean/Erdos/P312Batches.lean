module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Pairs of adjacent changes in a box with bounded integral coordinates. -/
@[expose] public section
namespace Erdos.P312.Batches
open Finset

variable {ι : Type*} [DecidableEq ι]

noncomputable def score (v : ι → ℝ) (S : Finset ι) := ∑ i ∈ S, v i

theorem two (v : ι → ℝ) (U V W : Finset ι)
    (a : score v U < score v V) (b : score v V < score v W)
    (only : ∀ Z : Finset ι, Z ⊆ U → score v U < score v Z → score v Z < score v W →
      Z = V) :
    ¬ V ⊆ U ∨ ¬ W ⊆ V := by
  by_contra! h
  obtain ⟨vu,wv⟩ := h
  let Z := (U \ V) ∪ W
  have disj : Disjoint (U \ V) W := by
    rw [Finset.disjoint_left]
    exact fun _ i w => (mem_sdiff.mp i).2 (wv w)
  have eq : score v Z + score v V = score v U + score v W := by
    unfold score
    rw [show Z = (U \ V) ∪ W from rfl, sum_union disj, add_right_comm,
      sum_sdiff vu]
  have zu : Z ⊆ U := by
    intro i h
    rcases mem_union.mp h with q|q
    · exact (mem_sdiff.mp q).1
    · exact vu (wv q)
  have zv := only Z zu (by linarith) (by linarith)
  have uv : U ⊆ V := by
    intro i h
    by_contra n
    have iz : i ∈ Z := mem_union.mpr (Or.inl (mem_sdiff.mpr ⟨h,n⟩))
    exact n (zv ▸ iz)
  exact a.ne (congrArg (score v) (Subset.antisymm uv vu))

theorem small (v : ι → ℝ) (L : ℕ → Finset ι) (r : ℕ) (pos : 0 < r) (S : ℝ)
    (span : score v (L (2*r)) - score v (L 0) ≤ S)
    (rise : ∀ j < 2*r, score v (L j) < score v (L (j+1)))
    (adj : ∀ i < r, ∀ Z : Finset ι, Z ⊆ L (2*i) →
      score v (L (2*i)) < score v Z → score v Z < score v (L (2*i+2)) →
      Z = L (2*i+1)) :
    ∃ j < 2*r, (¬ L (j+1) ⊆ L j) ∧ (r:ℝ)*(score v (L (j+1)) - score v (L j)) ≤ S := by
  by_contra! fail
  have pr : 0 < (r:ℝ) := by exact_mod_cast pos
  have block (i : ℕ) (hi : i < r) :
      S < (r:ℝ)*(score v (L (2*i+2)) - score v (L (2*i))) := by
    have a := rise (2*i) (by omega)
    have b := rise (2*i+1) (by omega)
    rcases two v (L (2*i)) (L (2*i+1)) (L (2*i+2)) a b (adj i hi) with f|f
    · have h := fail (2*i) (by omega) f
      linarith [mul_lt_mul_of_pos_left b pr]
    · have h := fail (2*i+1) (by omega) f
      linarith [mul_lt_mul_of_pos_left a pr]
  have all (j : ℕ) (hj : j < r) :
      ((j:ℝ)+1)*S < (r:ℝ)*(score v (L (2*(j+1))) - score v (L 0)) := by
    induction j with
    | zero => simpa using block 0 hj
    | succ j ih =>
      have b := block (j+1) hj
      rw [Nat.mul_add 2 (j+1), Nat.mul_one, Nat.cast_succ]
      linarith [ih (by omega)]
  obtain ⟨j,h⟩ : ∃ j : ℕ, r=j+1 := ⟨r-1, by omega⟩
  have f := all j (by omega)
  rw [← Nat.cast_succ, Nat.succ_eq_add_one, ← h] at f
  exact (not_lt_of_ge (mul_le_mul_of_nonneg_left span pr.le)) f

end Erdos.P312.Batches
