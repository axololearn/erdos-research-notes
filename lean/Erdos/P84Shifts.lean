module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Finset.Prod
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Fintype.BigOperators

/-! A finite tail estimate for simultaneously translated bits of the odd spectrum. -/
@[expose] public section
namespace Erdos.P84.Shifts
open Finset

def test (S : Finset ℤ) (j : ℤ) : Finset ℤ := S.image (j + ·)

theorem test_card (S : Finset ℤ) (j : ℤ) : (test S j).card = S.card := by
  apply card_image_of_injective
  intro x y h
  exact add_left_cancel h

theorem choose_disjoint (S R : Finset ℤ) (hs0 : S.Nonempty) {t : ℕ}
    (h : (t-1)*S.card*S.card < R.card) :
    ∃ A ⊆ R, A.card = t ∧ (A.biUnion (test S)).card = t * S.card := by
  induction t with
  | zero => exact ⟨∅, empty_subset _, by simp⟩
  | succ t ih =>
    rw [Nat.succ_sub_one] at h
    obtain ⟨A,hA,ht,hB⟩ := ih
      (lt_of_le_of_lt (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.sub_le t 1))) h)
    let B := A.biUnion (test S)
    let F := (B ×ˢ S).image fun p => p.1 - p.2
    have hf : F.card < R.card := by
      apply lt_of_le_of_lt card_image_le
      rw [card_product, show B.card = _ from hB]
      exact h
    obtain ⟨j,hj,hj'⟩ := exists_mem_notMem_of_card_lt_card hf
    have hd : Disjoint (test S j) B := by
      apply disjoint_left.mpr
      intro x hx hx'
      obtain ⟨s,hs,rfl⟩ := mem_image.mp hx
      exact hj' (mem_image.mpr ⟨(j+s,s), mem_product.mpr ⟨hx',hs⟩, by simp⟩)
    have hn : j ∉ A := by
      intro hjA
      obtain ⟨s,hs⟩ := hs0
      have hm : j+s ∈ test S j := mem_image.mpr ⟨s,hs,rfl⟩
      exact disjoint_left.mp hd hm (mem_biUnion.mpr ⟨j,hjA,hm⟩)
    refine ⟨insert j A, insert_subset hj hA,by rw [card_insert_of_notMem hn,ht],?_⟩
    rw [biUnion_insert,card_union_of_disjoint hd,test_card, hB, Nat.succ_mul, Nat.add_comm]


theorem supersets_bound (V T : Finset ℤ) (k : ℕ) (hk : T.card = k) :
    (V.powerset.filter (T ⊆ ·)).card ≤ 2^(V.card - k) := by
  by_cases ht : T ⊆ V
  · rw [← hk, ← card_sdiff_of_subset ht, ← card_powerset]
    refine card_le_card_of_injOn (fun U => U \ T) ?_ ?_
    · intro U hu
      exact mem_powerset.mpr (sdiff_subset_sdiff
        (mem_powerset.mp (mem_filter.mp hu).1) (Subset.refl _))
    · intro U hu W hw h
      ext x
      by_cases hx : x ∈ T
      · exact iff_of_true ((mem_filter.mp hu).2 hx) ((mem_filter.mp hw).2 hx)
      · have he := congrArg (fun Z : Finset ℤ => x ∈ Z) h
        simpa [hx] using he
  · have he : V.powerset.filter (T ⊆ ·) = ∅ := by
      apply eq_empty_of_forall_notMem
      intro U hu
      exact ht (Subset.trans (mem_filter.mp hu).2 (mem_powerset.mp (mem_filter.mp hu).1))
    simp [he]

def hits (S W Y : Finset ℤ) := W.filter (fun j => test S j ⊆ Y)

/-- Exceptional data for a fixed set of shifts. The new rows already
exclude positions using the deterministic Hamiltonian bit. -/
theorem shifts_bound (V S W : Finset ℤ) (hs : S.Nonempty) (t : ℕ) :
    (V.powerset.filter fun Y => (t-1)*S.card*S.card < (hits S W Y).card).card ≤
      W.card.choose t * 2^(V.card - t*S.card) := by
  let U := (W.powersetCard t).filter fun A => (A.biUnion (test S)).card = t*S.card
  let F (A : Finset ℤ) := V.powerset.filter (A.biUnion (test S) ⊆ ·)
  have hb : U.card ≤ W.card.choose t := by
    rw [← card_powersetCard]
    exact card_le_card (filter_subset _ _)
  apply le_trans (b := (U.biUnion F).card)
  · apply card_le_card
    intro Y hy
    obtain ⟨hv,hc⟩ := mem_filter.mp hy
    obtain ⟨A,ha,hk,he⟩ := choose_disjoint S (hits S W Y) hs hc
    have haW : A ⊆ W := Subset.trans ha (filter_subset _ _)
    refine mem_biUnion.mpr ⟨A, mem_filter.mpr ⟨mem_powersetCard.mpr ⟨haW,hk⟩,he⟩,
      mem_filter.mpr ⟨hv,?_⟩⟩
    intro x hx
    obtain ⟨j,hj,hxj⟩ := mem_biUnion.mp hx
    exact (mem_filter.mp (ha hj)).2 hxj
  · calc
      _ ≤ ∑ A ∈ U, (F A).card := card_biUnion_le
      _ ≤ ∑ _A ∈ U, 2^(V.card - t*S.card) := by
        exact sum_le_sum fun A hA => supersets_bound V _ _ (mem_filter.mp hA).2
      _ ≤ _ := by
        rw [sum_const,nsmul_eq_mul,Nat.cast_id]
        exact Nat.mul_le_mul_right _ hb

end Erdos.P84.Shifts
