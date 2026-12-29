module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Union

/-! Rigidity of saturated groups at the endpoint of the EFL extension. -/
@[expose] public section
namespace Erdos.P19Equal
open Finset
variable {R C J : Type*} [DecidableEq R] [DecidableEq C]

/-- The rows (or colours) split into overlapping groups, one per column.
Agreement on each group propagates to the whole ground set. -/
theorem same {β : Type*} (S : Finset R) (G : J → Finset R) (F : R → β)
    (cover : ∀ i ∈ S, ∃ j, i ∈ G j)
    (inside : ∀ j, G j ⊆ S) (big : ∀ j, S.card < 2*(G j).card)
    (localEq : ∀ j, ∀ i ∈ G j, ∀ x ∈ G j, F i = F x) :
    ∀ i ∈ S, ∀ x ∈ S, F i = F x := by
  intro i hi x hx
  obtain ⟨j,ij⟩ := cover i hi
  obtain ⟨k,xk⟩ := cover x hx
  have h := card_union_add_card_inter (G j) (G k)
  have h' := card_le_card (union_subset (inside j) (inside k))
  have hj := big j
  have hk := big k
  obtain ⟨r,hr⟩ := card_pos.mp (show 0 < (G j ∩ G k).card by omega)
  obtain ⟨rj,rk⟩ := mem_inter.mp hr
  exact (localEq j i ij r rj).trans (localEq k r rk x xk)

omit [DecidableEq C] in
/-- One row outside the group showing a colour not occupied by a row
in the group contradicts agreement of all occupied colour sets. -/
theorem many_rows (S : Finset R) (G : J → Finset R) (F : R → Finset C)
    (cover : ∀ i ∈ S, ∃ j, i ∈ G j)
    (inside : ∀ j, G j ⊆ S) (big : ∀ j, S.card < 2*(G j).card)
    (localEq : ∀ j, ∀ i ∈ G j, ∀ x ∈ G j, F i = F x)
    (witness : ∃ j, ∃ i ∈ G j, ∃ x ∈ S, ∃ c ∈ F x, c ∉ F i) : False := by
  obtain ⟨j,i,ij,x,hx,c,hc,hn⟩ := witness
  exact hn ((same S G F cover inside big localEq i (inside j ij) x hx).symm ▸ hc)

omit [DecidableEq R] in
/-- In the transposed case, a row lying in the common occupied row
set would have to contain the entire colour set and an extra colour. -/
theorem many_colours (T : Finset C) (G : J → Finset C)
    (F : C → Finset R) (B : R → Finset C)
    (cover : ∀ c ∈ T, ∃ j, c ∈ G j)
    (inside : ∀ j, G j ⊆ T) (big : ∀ j, T.card < 2*(G j).card)
    (localEq : ∀ j, ∀ c ∈ G j, ∀ x ∈ G j, F c = F x)
    (capacity : ∀ i, (B i).card ≤ T.card)
    (inc : ∀ c ∈ T, ∀ i ∈ F c, c ∈ B i)
    (witness : ∃ j, ∃ c ∈ G j, ∃ i ∈ F c, ∃ x ∈ B i, x ∉ T) : False := by
  obtain ⟨j,c,cj,i,hi,x,hx,hn⟩ := witness
  have sub : T ⊆ B i := by
    intro a ha
    apply inc a ha
    rwa [same T G F cover inside big localEq a ha c (inside j cj)]
  have equal := eq_of_subset_of_card_le sub (capacity i)
  exact hn (equal.symm ▸ hx)

end Erdos.P19Equal
