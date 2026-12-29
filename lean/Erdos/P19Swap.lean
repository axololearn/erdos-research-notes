module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Union
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Blocking a switch in another column and charging fixed entries. -/
@[expose] public section
namespace Erdos.P19Swap
open Finset
variable {R C : Type*} [DecidableEq R] [DecidableEq C]

/-- U is the list of the other column, B the occupied colours of the row,
D the rows occupying the colour c, and G the rows counted in the three
pieces of the rectangles. The obstruction to a swap forces each unused
choice to be displayed by a row in D. -/
theorem capacity (U B : Finset C) (D G : Finset R) (showing : R → C)
    (h k bi bc : ℕ)
    (palette : k ≤ U.card)
    (row : B.card + bi ≤ h) (col : D.card + bc ≤ h)
    (blocked : ∀ a ∈ U \ B, ∃ i ∈ D, showing i = a)
    (rows : G ⊆ D) (taken : ∀ i ∈ G, showing i ∈ B) :
    k + G.card + bi + bc ≤ 2*h ∧
    (k + G.card + bi + bc = 2*h →
      U.card = k ∧ B ⊆ U ∧ B.card+bi=h ∧ D.card+bc=h ∧
      (D \ G).image showing = U \ B) := by
  have sub : U \ B ⊆ (D \ G).image showing := by
    intro a ha
    obtain ⟨i,hi,rfl⟩ := blocked a ha
    exact mem_image.mpr ⟨i,mem_sdiff.mpr ⟨hi,fun ig => (mem_sdiff.mp ha).2 (taken i ig)⟩,rfl⟩
  have t1 := card_le_card sub
  have t2 : ((D \ G).image showing).card ≤ (D \ G).card := card_image_le
  have t3 := card_sdiff_add_card_eq_card rows
  have t4 := card_sdiff_add_card_inter U B
  have t5 := card_le_card (show U ∩ B ⊆ B from inter_subset_right)
  refine ⟨by omega,fun he => ⟨by omega,?_,by omega,by omega,?_⟩⟩
  · have hb := eq_of_subset_of_card_le (show U ∩ B ⊆ B from inter_subset_right) (by omega)
    exact hb ▸ (show U ∩ B ⊆ U from inter_subset_left)
  · exact (eq_of_subset_of_card_le sub (by omega)).symm

omit [DecidableEq R] [DecidableEq C] in
/-- Pay for each fixed cell from the non-fixed part of its row and its
column. F records the fixed pairs, and f,g their respective degrees. -/
theorem fixed (F : Finset (R × C)) (s t a : ℤ)
    (f : R → ℤ) (g : C → ℤ)
    (rows : ∀ p ∈ F, f p.1 ≤ s-a) (cols : ∀ p ∈ F, g p.2 ≤ t-a) :
    2*a*F.card ≤ (∑ p ∈ F, (t-f p.1)) + ∑ p ∈ F, (s-g p.2) := by
  rw [← sum_add_distrib]
  calc
    _ = ∑ _p ∈ F, 2*a := by simp [mul_comm]
    _ ≤ _ := sum_le_sum fun p hp => by linarith [rows p hp,cols p hp]

end Erdos.P19Swap
