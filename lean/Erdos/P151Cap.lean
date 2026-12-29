module
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Card

/-! Arithmetic of the fourth-vertex deletion and transfer of link excess. -/
@[expose] public section
namespace Erdos.P151
open Finset

def h (s : ℕ) : ℕ :=
  if 9 ≤ s then 4 else if 6 ≤ s then 3 else if 3 ≤ s then 2 else if 1 ≤ s then 1 else 0

def keep (d a b p : ℕ) : ℕ := h (d + p - (2+a+b))

def sqcost (i j k l a b c d p : ℕ) : ℕ :=
  (40 + p) - (a+b+c+d + keep i d a p + keep j a b p + keep k b c p + keep l c d p)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem square_nine : ∀ u s : Fin 12, ∀ p : Fin 4,
    2 ≤ u.val → 2 ≤ s.val → 1 ≤ p.val → p.val ≤ u.val → p.val ≤ s.val →
    sqcost 9 9 8 8 4 u.val s.val 3 p.val ≤ 25 := by decide +kernel

theorem square_ten : ∀ p : Fin 4,
    1 ≤ p.val → sqcost 10 8 8 8 3 3 3 3 p.val ≤ 25 := by decide +kernel

theorem square_eight : ∀ p : Fin 4,
    1 ≤ p.val → 25 < sqcost 8 8 8 8 3 3 3 3 p.val → p.val = 2 := by decide +kernel

theorem star (j a b c x y z : ℕ)
    (hx : x + 4 ≤ a) (hy : y + 4 ≤ b) (hz : z + 4 ≤ c)
    (cost : 26 + j + a + b + c ≤ 45) :
    j + x + y + z ≤ 7 := by omega

theorem transfer {V : Type*} [Fintype V] (e : V → ℤ)
    (marks : V → V → ℤ)
    (outgoing : ∀ v, 2 * max (e v) 0 ≤ ∑ u, marks v u)
    (incoming : ∀ u, (∑ v, marks v u) ≤ max (-e u) 0)
    (surplus : 0 ≤ ∑ v, e v) :
    ∀ v, e v = 0 := by
  have le : (∑ v, (2 * max (e v) 0)) ≤ ∑ v, max (-e v) 0 := by
    calc
      _ ≤ ∑ v, ∑ u, marks v u := sum_le_sum fun v _ => outgoing v
      _ = ∑ u, ∑ v, marks v u := sum_comm
      _ ≤ _ := sum_le_sum fun v _ => incoming v
  have z : (∑ v, |e v|) ≤ 0 := by
    calc
      _ = ∑ v, ((2 * max (e v) 0 - max (-e v) 0) * 2 - 3 * e v) := by
        apply sum_congr rfl
        intro i _
        rw [abs_eq_max_neg]
        omega
      _ ≤ 0 := by
        rw [sum_sub_distrib, ← sum_mul, sum_sub_distrib, ← mul_sum (a := (3 : ℤ))]
        omega
  intro v
  have v0 : |e v| ≤ ∑ w, |e w| :=
    single_le_sum (f := fun i => |e i|) (fun i _ => abs_nonneg _) (mem_univ v)
  exact abs_nonpos_iff.mp (le_trans v0 z)


variable {X : Type*} [DecidableEq X] [Fintype X]

def wt (A : Finset X) (x : X) : ℕ := if x ∈ A then 1 else 0

theorem total (A : Finset X) : (∑ x, wt A x) = A.card := by simp [wt]

theorem square_overlap (A B C D : Finset X) :
    (A ∪ B ∪ C ∪ D).card + (A ∩ B).card + (B ∩ C).card + (C ∩ D).card +
    (D ∩ A).card ≤ A.card + B.card + C.card + D.card + (A ∩ B ∩ C ∩ D).card := by
  simp only [← total, ← sum_add_distrib]
  apply sum_le_sum
  intro x _
  by_cases a : x ∈ A <;> by_cases b : x ∈ B <;> by_cases c : x ∈ C <;>
    by_cases d : x ∈ D <;> simp [wt,a,b,c,d]

set_option linter.unusedSimpArgs false in
theorem square_overlap_sub (A B C D AB BC CD DA : Finset X)
    (h₁ : AB ⊆ A ∩ B) (h₂ : BC ⊆ B ∩ C) (h₃ : CD ⊆ C ∩ D) (h₄ : DA ⊆ D ∩ A) :
    (A ∪ B ∪ C ∪ D).card + AB.card + BC.card + CD.card + DA.card ≤
      A.card + B.card + C.card + D.card + (AB ∩ BC ∩ CD ∩ DA).card := by
  simp only [← total, ← sum_add_distrib]
  apply sum_le_sum
  intro x _
  have a : wt AB x ≤ wt (A ∩ B) x := by
    unfold wt
    split <;> rename_i t
    · simp [h₁ t]
    · omega
  have b : wt BC x ≤ wt (B ∩ C) x := by
    unfold wt
    split <;> rename_i t
    · simp [h₂ t]
    · omega
  have c : wt CD x ≤ wt (C ∩ D) x := by
    unfold wt
    split <;> rename_i t
    · simp [h₃ t]
    · omega
  have d : wt DA x ≤ wt (D ∩ A) x := by
    unfold wt
    split <;> rename_i t
    · simp [h₄ t]
    · omega
  by_cases u : x ∈ AB ∩ BC ∩ CD ∩ DA
  · obtain ⟨⟨⟨h,i⟩,j⟩,k⟩ := by simpa only [mem_inter] using u
    simp [wt,h,i,j,k, (mem_inter.mp (h₁ h)).1, (mem_inter.mp (h₁ h)).2,
        (mem_inter.mp (h₃ j)).1, (mem_inter.mp (h₃ j)).2]
  · have t : wt AB x + wt BC x + wt CD x + wt DA x ≤ 3 := by
      by_cases i : x ∈ AB <;> by_cases j : x ∈ BC <;> by_cases k : x ∈ CD <;>
        by_cases l : x ∈ DA <;> simp [wt,i,j,k,l] at u ⊢
    by_cases e : x ∈ A <;> by_cases f : x ∈ B <;> by_cases g : x ∈ C <;>
      by_cases l : x ∈ D <;>
      simp only [wt,mem_inter,mem_union,e,f,g,l, and_false, false_and, true_and, and_true,
         false_or, or_false, or_true,true_or, ite_true, ite_false] at a b c d t ⊢ <;> omega

end Erdos.P151
