module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Union
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Bounds and witnesses for the exterior-colour construction. -/
@[expose] public section
namespace Erdos.P19Palette
open Finset

theorem unused_row {R : Type*} [DecidableEq R] (I A B : Finset R)
    (m r k p t : ℕ) (hk : m+r ≤ k+1) (hi : I.card = k)
    (used : t+2 ≤ m) (occ : t+2*p ≤ m)
    (slot : A.card ≤ r) (colour : B.card+1 ≤ p+t) :
    ∃ i ∈ I, i ∉ A ∧ i ∉ B := by
  by_contra! neg
  have sub : I ⊆ A ∪ B := by
    intro i hi'
    by_cases h : i ∈ A
    · exact mem_union_left _ h
    · exact mem_union_right _ (neg i hi' h)
  have := (card_le_card sub).trans (card_union_le A B)
  omega

theorem enough (m k r b x : ℕ) (hm : 2 ≤ m) (hr : 1 ≤ r)
    (hb : b ≤ k) (shape : x=0 ∨ (x=1 ∧ k=m+r) ∨ (x=2 ∧ k+1=m+r)) :
    b*x ≤ m * min b (r+1) := by
  have h2 : m + r ≤ m * (r+1) := by nlinarith
  have h3 : 2*m+2*r ≤ m*(r+1)+2 := by
    nlinarith
  rcases shape with hz|⟨h,hk⟩|⟨h,hk⟩ <;>
    rcases min_choice b (r+1) with e|e <;> rw [e] <;> nlinarith

/-- A colour unused on Q and different from the colour of L would have
to occur in every exterior column of size k. Properness in the k rows
rules that out when m exceeds k. -/
theorem forced {R C : Type*} [DecidableEq R]
    (I : Finset R) (Q : Finset C) (wide : I.card < Q.card)
    (placement : C → R) (hit : ∀ j ∈ Q, placement j ∈ I)
    (unique : Set.InjOn placement (Q : Set C)) : False := by
  have hsub : Q.image placement ⊆ I := by
    intro a ha
    obtain ⟨j,hj,rfl⟩ := mem_image.mp ha
    exact hit _ hj
  have h := card_le_card hsub
  rw [card_image_iff.mpr unique] at h
  exact wide.not_ge h

end Erdos.P19Palette
