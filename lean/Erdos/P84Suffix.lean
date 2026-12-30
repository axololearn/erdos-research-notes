module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Max

/-! Sparse suffixes in triangular sumsets. The second list keeps its
original coordinates during the induction, with its minimum at r. -/
@[expose] public section
namespace Erdos.P84.Suffix
open Finset

private theorem sum_aux (t : ℕ) (C : Finset ℕ)
    (hs : ∀ m, 0 < m → m ≤ t → 2*(C.filter fun x => t-m ≤ x).card < m)
    (len r : ℕ) (A B : Finset ℕ) (eq : t = r+len)
    (ha : 0 ∈ A) (hb : r ∈ B) (ua : ∀ x ∈ A, x+r < t)
    (ub : ∀ y ∈ B, r ≤ y ∧ y < t)
    (h : ∀ x ∈ A, ∀ y ∈ B, x+y < t → x+y ∈ C) :
    3*(A.card+B.card) ≤ 2*len := by
  induction len using Nat.strong_induction_on generalizing r A B with
  | ind len ih =>
    let a := A.max' ⟨0,ha⟩
    have aa : a ∈ A := max'_mem _ _
    have ar := ua a aa
    let S := insert t (B.filter fun b => t ≤ a+b)
    have st : t ∈ S := mem_insert_self _ _
    let m := S.min' ⟨t,st⟩
    have mt : m ≤ t := min'_le _ _ st
    have sm : m ∈ S := min'_mem _ _
    have mm : t ≤ a+m ∧ (m=t ∨ m ∈ B) := by
      rcases mem_insert.mp sm with he | he
      · exact ⟨by omega,Or.inl he⟩
      · exact ⟨(mem_filter.mp he).2,Or.inr (mem_filter.mp he).1⟩
    have mb : ∀ y ∈ B, y < m → a+y < t := by
      intro y hy lt
      by_contra he
      exact Nat.not_le.mpr lt (min'_le S y (mem_insert_of_mem (mem_filter.mpr ⟨hy,by omega⟩)))
    let P := A.filter fun x => t-m ≤ x
    let Q := B.filter fun y => y < m
    let X := P.image fun x => x+r
    let Y := Q.image fun y => a+y
    let Z := C.filter fun z => t-(m-r) ≤ z
    have px : X.card = P.card := card_image_of_injective _ (by
      intro x y e
      change x+r=y+r at e
      omega)
    have qy : Y.card = Q.card := card_image_of_injective _ (by
      intro x y e
      change a+x=a+y at e
      omega)
    have he : (X ∪ Y).card ≤ Z.card := by
      apply card_le_card
      intro z hz
      rcases mem_union.mp hz with h1 | h1
      · obtain ⟨x,hx,rfl⟩ := mem_image.mp h1
        obtain ⟨xh,xm⟩ := mem_filter.mp hx
        exact mem_filter.mpr ⟨h _ xh r hb (ua _ xh),by omega⟩
      · obtain ⟨y,hy,rfl⟩ := mem_image.mp h1
        obtain ⟨yh,ym⟩ := mem_filter.mp hy
        have := ub _ yh
        exact mem_filter.mpr ⟨h a aa _ yh (mb _ yh ym),by omega⟩
    have hf : (X ∩ Y).card ≤ ({a+r} : Finset ℕ).card := by
      apply card_le_card
      intro z hz
      obtain ⟨zx,zy⟩ := mem_inter.mp hz
      obtain ⟨x,xh,hx⟩ := mem_image.mp zx
      obtain ⟨y,yh,hy⟩ := mem_image.mp zy
      have xa : x ≤ a := le_max' A x (mem_filter.mp xh).1
      have yr := ub y (mem_filter.mp yh).1
      exact mem_singleton.mpr (by omega)
    rw [card_singleton] at hf
    have zp : 0 < Z.card := card_pos.mpr ⟨a+r,mem_filter.mpr ⟨h _ aa _ hb ar,by omega⟩⟩
    have zc : 2*Z.card < m-r := hs (m-r) (by omega) (by omega)
    have count : 3*(P.card + Q.card) ≤ 2*(m-r) := by
      have := card_union_add_card_inter X Y
      omega
    let A' := A.filter fun x => ¬t-m ≤ x
    let B' := B.filter fun y => ¬y < m
    have pa : P.card + A'.card = A.card := card_filter_add_card_filter_not _
    have qb : Q.card + B'.card = B.card := card_filter_add_card_filter_not _
    rcases mm.2 with em | bm
    · have ea : A' = ∅ := by
        apply eq_empty_of_forall_notMem
        intro x hx
        have := (mem_filter.mp hx).2
        omega
      have eb : B' = ∅ := by
        apply eq_empty_of_forall_notMem
        intro y hy
        obtain ⟨yh,ym⟩ := mem_filter.mp hy
        have := ub y yh
        omega
      rw [ea,card_empty] at pa
      rw [eb,card_empty] at qb
      omega
    · have mm' := ub m bm
      have next := ih (t-m) (by omega) m A' B' (by omega)
        (mem_filter.mpr ⟨ha,by omega⟩) (mem_filter.mpr ⟨bm,by omega⟩)
        (by intro x hx; have := (mem_filter.mp hx).2; omega)
        (by
          intro y hy
          obtain ⟨yh,ym⟩ := mem_filter.mp hy
          have := ub y yh
          omega)
        (by intro x hx y hy; exact h x (mem_filter.mp hx).1 y (mem_filter.mp hy).1)
      omega

theorem half (t : ℕ) (A B C : Finset ℕ) (ha : 0 ∈ A) (hb : 0 ∈ B)
    (ua : ∀ x ∈ A, x < t) (ub : ∀ y ∈ B, y < t)
    (h : ∀ x ∈ A, ∀ y ∈ B, x+y < t → x+y ∈ C)
    (hs : ∀ m, 0 < m → m ≤ t → 2*(C.filter fun x => t-m ≤ x).card < m) :
    3*(A.card+B.card) ≤ 2*t :=
  sum_aux t C hs t 0 A B (by omega) ha hb ua (fun y hy => ⟨Nat.zero_le y,ub y hy⟩) h
end Erdos.P84.Suffix
