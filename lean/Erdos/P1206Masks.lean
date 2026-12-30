module
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-! Greedy selection along the infinite chain of label lists. -/
@[expose] public section
namespace Erdos.P1206Masks
open Finset
variable {U : Type*} [DecidableEq U]

def poor (A D : Finset U) (F : U → Finset U) : Finset U :=
  A.filter (fun x => D.card < 2 * (F x).card)

omit [DecidableEq U] in
theorem sparse (A D : Finset U) (F : U → Finset U) (pos : 0 < D.card)
    (h : 8 * ∑ x ∈ A, (F x).card ≤ A.card * D.card) :
    4 * (poor A D F).card ≤ A.card := by
  have small : poor A D F ⊆ A := filter_subset _ _
  have hm : ∑ x ∈ poor A D F, (F x).card ≤ ∑ x ∈ A, (F x).card :=
    sum_le_sum_of_subset_of_nonneg small (by intros; omega)
  have hs : ∑ _x ∈ poor A D F, D.card ≤ ∑ x ∈ poor A D F, 2 * (F x).card :=
    sum_le_sum (fun x hx => le_of_lt (mem_filter.mp hx).2)
  rw [sum_const, nsmul_eq_mul, Nat.cast_id, ← mul_sum] at hs
  apply Nat.le_of_mul_le_mul_right _ pos
  rw [mul_assoc]
  omega

def valid (A D B : Finset U) (F : U → Finset U) : Finset U :=
  A \ (B ∪ poor A D F)

theorem many (A D B : Finset U) (F : U → Finset U)
    (pos : 0 < D.card) (pa : 0 < A.card)
    (b : 8 * B.card ≤ A.card) (h : 8 * ∑ x ∈ A, (F x).card ≤ A.card * D.card) :
    A.card < 2 * (valid A D B F).card := by
  have t := sparse A D F pos h
  have eq := card_sdiff_add_card_inter A (B ∪ poor A D F)
  have ub := (card_le_card (inter_subset_right (s₁ := A) (s₂ := B ∪ poor A D F))).trans
    (card_union_le _ _)
  unfold valid
  omega

theorem chain (A B : ℕ → Finset U) (F : ℕ → U → Finset U)
    (pa : ∀ i, 0 < (A i).card) (b : ∀ i, 8 * (B i).card ≤ (A i).card)
    (h : ∀ i, 8 * ∑ x ∈ A i, (F i x).card ≤ (A i).card * (A (i+1)).card) :
    ∃ f : ℕ → U, ∀ i, f i ∈ A i ∧ f i ∉ B i ∧ f (i+1) ∉ F i (f i) := by
  let V (i : ℕ) := valid (A i) (A (i+1)) (B i) (F i)
  have hv (i : ℕ) : (A i).card < 2 * (V i).card :=
    many _ _ _ _ (pa _) (pa _) (b i) (h i)
  let T (i : ℕ) := {x // x ∈ V i}
  have safe (i : ℕ) (x : T i) :
      x.val ∈ A i ∧ x.val ∉ B i ∧ 2 * (F i x.val).card ≤ (A (i+1)).card := by
    obtain ⟨ha,hb⟩ := mem_sdiff.mp x.property
    refine ⟨ha, fun t => hb (mem_union_left _ t), le_of_not_gt ?_⟩
    intro t
    exact hb (mem_union_right _ (mem_filter.mpr ⟨ha,t⟩))
  have start : (V 0).Nonempty := card_pos.mp (by have := hv 0; omega)
  let base : T 0 := ⟨start.choose, start.choose_spec⟩
  have step (i : ℕ) (x : T i) : ∃ y : T (i+1), y.val ∉ F i x.val := by
    have e : ¬V (i+1) ⊆ F i x.val := by
      intro sub
      have := card_le_card sub
      have := hv (i+1)
      have := (safe i x).2.2
      omega
    obtain ⟨y,hy,hn⟩ := not_subset.mp e
    exact ⟨⟨y,hy⟩,hn⟩
  let path : (i : ℕ) → T i :=
    Nat.rec (motive := T) base (fun i x => (step i x).choose)
  exact ⟨fun i => (path i).val, fun i =>
    ⟨(safe i (path i)).1, (safe i (path i)).2.1, (step i (path i)).choose_spec⟩⟩

end Erdos.P1206Masks
