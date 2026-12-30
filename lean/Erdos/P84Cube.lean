module
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Max
public import Mathlib.Tactic.Ring

/-! Distinct sums guaranteed by positive distinct increments, including the empty sum. -/
@[expose] public section
namespace Erdos.P84.Cube
open Finset

def sums (U : Finset ℕ) := U.powerset.image fun A => ∑ x ∈ A, x

theorem grow (U : Finset ℕ) (d : ℕ) (hp : ∀ i ∈ U, 0 < i)
    (hd : ∀ i ∈ U, i < d) (h0 : 0 < d) :
    (sums U).card + (U.card+1) ≤ (sums (insert d U)).card := by
  let M := ∑ x ∈ U, x
  let B := (insert 0 U).image fun x => M+d-x
  have hne : d ∉ U := fun h => lt_irrefl _ (hd d h)
  have hlo (x : ℕ) (hx : x ∈ insert 0 U) : x < d :=
    (mem_insert.mp hx).elim (by intro e; omega) (hd x)
  have hB : B.card = U.card+1 := by
    have hn : 0 ∉ U := fun h => lt_irrefl _ (hp 0 h)
    apply Eq.trans (card_image_of_injOn (by
      intro i hi j hj he
      change M+d-i = M+d-j at he
      have := hlo i hi
      have := hlo j hj
      omega))
    exact card_insert_of_notMem hn
  have dis : Disjoint (sums U) B := by
    apply disjoint_left.mpr
    intro y hy hb
    obtain ⟨A,hA,rfl⟩ := mem_image.mp hy
    obtain ⟨i,hi,h⟩ := mem_image.mp hb
    have hA' : (∑ x ∈ A, x) ≤ M :=
      sum_le_sum_of_subset (mem_powerset.mp hA)
    have := hlo i hi
    change M+d-i = ∑ x ∈ A, x at h
    omega
  rw [← hB,← card_union_of_disjoint dis]
  apply card_le_card
  intro y hy
  rcases mem_union.mp hy with h|h
  · obtain ⟨A,hA,rfl⟩ := mem_image.mp h
    exact mem_image.mpr ⟨A, mem_powerset.mpr
      (Subset.trans (mem_powerset.mp hA) (subset_insert _ _)),rfl⟩
  · obtain ⟨i,hi,rfl⟩ := mem_image.mp h
    have e : (∑ x ∈ insert d U, x) = M+d := by rw [sum_insert hne, Nat.add_comm]
    rcases mem_insert.mp hi with rfl|hi'
    · exact mem_image.mpr ⟨insert d U,mem_powerset.mpr (Subset.refl _), by simpa using e⟩
    · refine mem_image.mpr ⟨(insert d U).erase i,mem_powerset.mpr (erase_subset _ _),?_⟩
      have hI : i ∈ insert d U := mem_insert_of_mem hi'
      have := sum_erase_add _ (fun x : ℕ => x) hI
      change (∑ x ∈ (insert d U).erase i, x) = M+d-i
      omega

theorem quadratic (U : Finset ℕ) (hp : ∀ i ∈ U, 0 < i) :
    2+U.card*(U.card+1) ≤ 2*(sums U).card := by
  induction U using Finset.induction_on_max with
  | empty => simp [sums]
  | @insert d U hd ih =>
    have hn : d ∉ U := fun h => lt_irrefl _ (hd d h)
    have hu (i) (hi : i ∈ U) := hp i (mem_insert_of_mem hi)
    have h := grow U d hu hd (hp d (mem_insert_self _ _))
    have he := ih hu
    rw [card_insert_of_notMem hn, show (U.card+1)*(U.card+1+1) =
      U.card*(U.card+1) + 2*(U.card+1) by ring]
    omega

end Erdos.P84.Cube
