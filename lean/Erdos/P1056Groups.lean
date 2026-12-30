module
public import Mathlib.Data.Finset.Max
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-! Weighted extraction for disjoint coordinate supports. -/
@[expose] public section
namespace Erdos.P1056Groups
open Finset
variable {U V : Type*} [DecidableEq U] [DecidableEq V]

def hits (A : Finset U) (S : U → Finset V) (x : U) : Finset U :=
  A.filter (fun y => ¬Disjoint (S x) (S y))

theorem select (S : U → Finset V) (w : U → ℕ) (A : Finset U)
    (ne : ∀ x ∈ A, (S x).Nonempty)
    (bd : ∀ x ∈ A, (hits A S x).card ≤ 16) :
    ∃ B ⊆ A, (∀ x ∈ B, ∀ y ∈ B, x ≠ y → Disjoint (S x) (S y)) ∧
      ∑ x ∈ A, w x ≤ 16 * ∑ x ∈ B, w x := by
  by_cases hem : A.Nonempty
  · obtain ⟨x,hx,hm⟩ := exists_max_image A w hem
    let D := hits A S x
    have ds : D ⊆ A := filter_subset _ _
    have xd : x ∈ D := mem_filter.mpr ⟨hx, by
      obtain ⟨v,hv⟩ := ne x hx
      intro h
      exact disjoint_left.mp h hv hv⟩
    have sub : A \ D ⊆ A := sdiff_subset
    have ll : (A \ D).card < A.card :=
      card_lt_card ⟨sub, fun h => (mem_sdiff.mp (h hx)).2 xd⟩
    have step : ∀ y ∈ A \ D, (hits (A \ D) S y).card ≤ 16 := by
      intro y hy
      have t : hits (A \ D) S y ⊆ hits A S y :=
        fun z hz => mem_filter.mpr ⟨sub (mem_filter.mp hz).1,(mem_filter.mp hz).2⟩
      exact (card_le_card t).trans (bd y (sub hy))
    obtain ⟨B,hB,hPair,hW⟩ := select S w (A \ D) (fun y hy => ne y (sub hy)) step
    have good : ∀ y ∈ B, Disjoint (S x) (S y) := by
      intro y hy
      by_contra h
      exact (mem_sdiff.mp (hB hy)).2 (mem_filter.mpr ⟨sub (hB hy),h⟩)
    refine ⟨insert x B, insert_subset hx (hB.trans sub), ?_, ?_⟩
    · intro y hy z hz hn
      rcases mem_insert.mp hy with hyy|hy
      · subst y
        rcases mem_insert.mp hz with hzz|hz
        · exact (hn hzz.symm).elim
        · exact good z hz
      rcases mem_insert.mp hz with hzz|hz
      · subst z
        exact (good y hy).symm
      · exact hPair y hy z hz hn
    · have xb : x ∉ B := fun h => (mem_sdiff.mp (hB h)).2 xd
      have u : ∑ y ∈ D, w y ≤ ∑ _y ∈ D, w x := sum_le_sum (fun y hy => hm y (ds hy))
      rw [sum_const, nsmul_eq_mul, Nat.cast_id] at u
      have v := u.trans (Nat.mul_le_mul_right (w x) (show D.card ≤ 16 from bd x hx))
      have t := sum_sdiff ds (f := w)
      rw [sum_insert xb]
      omega
  · rw [not_nonempty_iff_eq_empty.mp hem]
    exact ⟨∅,Subset.rfl,by simp,by simp⟩
termination_by A.card

theorem contacts (S : U → Finset V) (A : Finset U)
    (hS : ∀ x ∈ A, (S x).card ≤ 4)
    (hA : ∀ v, (A.filter (fun y => v ∈ S y)).card ≤ 4) :
    ∀ x ∈ A, (hits A S x).card ≤ 16 := by
  intro x hx
  let T (v : V) := A.filter (fun y => v ∈ S y)
  have inc : hits A S x ⊆ (S x).biUnion T := by
    intro y hy
    obtain ⟨ha,hn⟩ := mem_filter.mp hy
    obtain ⟨v,hv,ht⟩ := not_disjoint_iff.mp hn
    exact mem_biUnion.mpr ⟨v,hv,mem_filter.mpr ⟨ha,ht⟩⟩
  have bound : ∑ v ∈ S x, (T v).card ≤ ∑ _v ∈ S x, 4 :=
    sum_le_sum (fun v _ => hA v)
  have res := ((card_le_card inc).trans card_biUnion_le).trans bound
  rw [sum_const,nsmul_eq_mul,Nat.cast_id] at res
  have := hS x hx
  omega

end Erdos.P1056Groups
