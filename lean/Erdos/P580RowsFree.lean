module
public import Erdos.P580Third

/-! Vacating two selected rows, notes/580/tercio.md, final margin. -/
@[expose] public section
namespace Erdos.P580
open Finset
variable {α : Type} [DecidableEq α]

/-- N is the set of rows in the original F which see the old star centre.
M are all absences of the extra contact, Q is the reserve. If that contact
is itself in F it is the reserved row and its diagonal is counted in M. -/
theorem shift_one {F N M Q : Finset α} {D : ℕ}
    (room : D < #N) (free : N ⊆ F) (size : #M ≤ D) (reserve : #Q ≤ 1)
    (diag : #M < D ∨ ¬ M ⊆ F ∨ Q ⊆ M) :
    ∃ y ∈ N, y ∉ M ∧ y ∉ Q := by
  have h : #(M ∩ F ∪ Q) ≤ D := by
    have a := card_union_le (M ∩ F) Q
    have b := card_le_card (inter_subset_left (s₁ := M) (s₂ := F))
    rcases diag with d | d | d
    · omega
    · have s : M ∩ F ⊂ M := by
        refine ⟨inter_subset_left, fun h => d ?_⟩
        exact h.trans inter_subset_right
      have := card_lt_card s
      omega
    · exact (card_le_card (union_subset inter_subset_left d)).trans size
  have neg : ¬ N ⊆ M ∩ F ∪ Q := by
    intro sub
    exact (Nat.not_le_of_lt room) ((card_le_card sub).trans h)
  obtain ⟨y,hy,hn⟩ := not_subset.mp neg
  exact ⟨y,hy,fun e => hn (mem_union_left _ (mem_inter.mpr ⟨e,free hy⟩)),
    fun e => hn (mem_union_right _ e)⟩

/-- The second restriction can depend on the new row chosen at the first move. -/
theorem shift_two {F N L M : Finset α} {D : ℕ} (P : α → Finset α)
    (first : D < #N) (next : D < #L) (fnn : N ⊆ F) (fl : L ⊆ F)
    (miss : #M ≤ D) (bound : ∀ y ∈ N, #(P y) ≤ D)
    (diag : ∀ y ∈ N, #(P y) < D ∨ ¬ P y ⊆ F ∨ y ∈ P y) :
    ∃ y ∈ N, y ∉ M ∧ ∃ z ∈ L, z ∉ P y ∧ z ≠ y := by
  obtain ⟨y,hy,hym,_⟩ := shift_one (Q := ∅) first fnn miss (by simp) (by simp)
  obtain ⟨z,hz,hzp,hn⟩ := shift_one (Q := {y}) next fl (bound y hy)
    (by simp) (by simpa using diag y hy)
  exact ⟨y,hy,hym,z,hz,hzp,by simpa using hn⟩

end Erdos.P580
