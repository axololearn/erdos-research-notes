module
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Data.Finset.Card

/-! Recovery of the large control endpoints in the Kaiser–Stehlík graph. -/
@[expose] public section
namespace Erdos.P761.Kneser
open Finset

/-- The small control c and the large control d occupy equal ranks from
opposite ends. The wrapping interval contains 2c occupied symbols. -/
structure Pair (u : ℕ) (F C D : Finset ℕ) (c d : ℕ) : Prop where
  small : c ∈ C
  large : d ∈ D
  sep : c < d
  bound : d ≤ u
  ranks : #(Icc 1 c ∩ C) = #(Icc d u ∩ D)
  active : #((Icc 1 c ∪ Icc d u) \ (F ∪ C ∪ D)) = 2 * c

structure Controls (u : ℕ) (F C D : Finset ℕ) : Prop where
  free : Disjoint F (C ∪ D)
  order : ∀ c ∈ C, ∀ d ∈ D, c < d
  right : ∀ c ∈ C, ∃ d, Pair u F C D c d
  left : ∀ d ∈ D, ∃ c, Pair u F C D c d

variable {u c d : ℕ} {F C D : Finset ℕ}

theorem recover_rank (h : Controls u F C D) (p : Pair u F C D c d) :
    #(Icc d u \ F) = c + #(Icc 1 c ∩ F) + 2 * #(Icc 1 c ∩ C) := by
  have split : (Icc 1 c ∪ Icc d u) \ (F ∪ C ∪ D) =
      (Icc 1 c \ F) \ C ∪ (Icc d u \ F) \ D := by
    ext i
    simp only [mem_sdiff, mem_union, mem_Icc]
    have a (hi : i ∈ C) := h.order _ hi _ p.large
    have b (hi : i ∈ D) := h.order _ p.small _ hi
    by_cases hc : i ∈ C <;> by_cases hd : i ∈ D <;> by_cases hf : i ∈ F <;>
      simp [hc, hd, hf] at * <;> omega
  have dis : Disjoint ((Icc 1 c \ F) \ C) ((Icc d u \ F) \ D) := by
    rw [disjoint_left]
    intro i hi hj
    have hi' := (mem_Icc.mp (mem_sdiff.mp (mem_sdiff.mp hi).1).1).2
    have hj' := (mem_Icc.mp (mem_sdiff.mp (mem_sdiff.mp hj).1).1).1
    exact (p.sep.not_ge (hj'.trans hi'))
  have inter (A T : Finset ℕ) (ht : T ⊆ C ∪ D) : (A \ F) ∩ T = A ∩ T := by
    ext i
    simp only [mem_inter, mem_sdiff]
    exact ⟨fun k => ⟨k.1.1, k.2⟩, fun k =>
      ⟨⟨k.1, fun hi => disjoint_left.mp h.free hi (ht k.2)⟩, k.2⟩⟩
  have eq := p.active
  rw [split, card_union_of_disjoint dis] at eq
  have l := card_sdiff_add_card_inter (Icc 1 c \ F) C
  have r := card_sdiff_add_card_inter (Icc d u \ F) D
  have t := card_sdiff_add_card_inter (Icc 1 c) F
  rw [inter _ _ subset_union_left] at l
  rw [inter _ _ subset_union_right, ← p.ranks] at r
  rw [Nat.card_Icc] at t
  omega

theorem rank_lt {e : ℕ} (lt : d < e) (bd : d ≤ u) (fr : d ∉ F) :
    #(Icc e u \ F) < #(Icc d u \ F) := by
  apply card_lt_card
  constructor
  · intro i hi
    obtain ⟨h, hi⟩ := mem_sdiff.mp hi
    exact mem_sdiff.mpr ⟨mem_Icc.mpr ⟨lt.le.trans (mem_Icc.mp h).1, (mem_Icc.mp h).2⟩, hi⟩
  · intro h
    have m := h (show d ∈ Icc d u \ F from mem_sdiff.mpr ⟨mem_Icc.mpr ⟨le_rfl, bd⟩, fr⟩)
    exact lt.not_ge (mem_Icc.mp (mem_sdiff.mp m).1).1

theorem recover_large {E : Finset ℕ} (h : Controls u F C D) (k : Controls u F C E) :
    D = E := by
  suffices sub : ∀ A B, Controls u F C A → Controls u F C B → A ⊆ B from
    Subset.antisymm (sub _ _ h k) (sub _ _ k h)
  intro A B ha hb i hi
  obtain ⟨j, p⟩ := ha.left i hi
  obtain ⟨t, q⟩ := hb.right j p.small
  have same := (recover_rank ha p).trans (recover_rank hb q).symm
  have fi : i ∉ F := fun z => disjoint_left.mp ha.free z (mem_union_right _ hi)
  have ft : t ∉ F := fun z => disjoint_left.mp hb.free z (mem_union_right _ q.large)
  rcases lt_trichotomy i t with l | l | l
  · exact False.elim ((rank_lt l p.bound fi).ne same.symm)
  · exact l.symm ▸ q.large
  · exact False.elim ((rank_lt l q.bound ft).ne same)

end Erdos.P761.Kneser
