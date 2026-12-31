module
public import Erdos.P719Holes

/-! Reverse multiplicity in the graph of minimum simplex covers. -/
@[expose] public section
namespace Erdos.P719.Orbit
open Finset
variable {α : Type*} [DecidableEq α]

/-- Pairs of adjacent private rows have a public row with no third owner.
The index set V describes the possible arrivals at a fixed ordered double.
Z is its union of two private rows and b the intersection. -/
theorem inverse (b Z V : Finset α) (a : α → α)
    (inside : V ⊆ b)
    (miss : ∀ i ∈ V, a i ∈ b.erase i)
    (same : ∀ i ∈ V, ∀ j ∈ V, i ≠ j → a i = a j)
    (pair : ∀ i ∈ V, ∀ j ∈ V, i ≠ j → ∀ t ∈ V,
      (Z.erase (a t)).erase t ⊆ Z.erase (a i) → t = i ∨ t = j) :
    V.card ≤ min 2 (b.card - 1) := by
  by_cases h : V.Nonempty
  · obtain ⟨i,hi⟩ := h
    have c : ∀ t ∈ V, a t = a i := by
      intro t ht
      by_cases e : t = i
      · rw [e]
      · exact same t ht i hi e
    apply le_min
    · by_cases h : ∃ j ∈ V, i ≠ j
      · obtain ⟨j,hj,ne⟩ := h
        have sub : V ⊆ ({i,j} : Finset α) := by
          intro t ht
          rw [mem_insert, mem_singleton]
          apply pair i hi j hj ne t ht
          rw [c t ht]
          exact erase_subset _ _
        exact (card_le_card sub).trans (by simp [ne])
      · have sub : V ⊆ ({i} : Finset α) := by
          intro t ht
          rw [mem_singleton]
          exact Eq.symm (by_contra fun ne => h ⟨t,ht,ne⟩)
        exact (card_le_card sub).trans (by simp)
    · have sub : V ⊆ b.erase (a i) := by
        intro t ht
        rw [← c t ht]
        exact mem_erase.mpr ⟨(mem_erase.mp (miss t ht)).1.symm,inside ht⟩
      have bmem := (mem_erase.mp (miss i hi)).2
      exact (card_le_card sub).trans_eq (card_erase_of_mem bmem)
  · simp [not_nonempty_iff_eq_empty.mp h]

theorem secant (h j : ℤ) :
    (2*j-h)*(h+1) ≤ j*(j+1) := by
  by_cases hle : j ≤ h
  · nlinarith [mul_nonneg (show 0 ≤ h-j by omega) (show 0 ≤ h-j+1 by omega)]
  · nlinarith [mul_nonneg (show 0 ≤ j-h by omega) (show 0 ≤ j-h-1 by omega)]

/-- X counts central patterns, Y singleton patterns, D the total number
of doubles. The support has r+2 points, of which 2h+3 remain active. -/
theorem conditional (r h X Y D : ℤ)
    (moves : 2*(r+2-(2*h+3))*X = (2*h+3-1)*Y)
    (doubles : D = h*X + (h+1)*Y) :
    D = (r-1-h)*X := by
  linarith

end Erdos.P719.Orbit
