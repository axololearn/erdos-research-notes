module
public import Erdos.P23Variation

/-! Certificates in the proof with exceptional pairs.
Z and Y are the two disjoint neighbourhoods, A and B the other five pairs. -/

@[expose] public section
namespace Erdos.P23.Rare
open Finset

variable {V : Type*} [DecidableEq V]

private theorem twice (w : V → ℝ) (hw : ∀ i, 0 ≤ w i)
    {U X : Finset V} {c : ℝ} (h : c < ∑ i ∈ U ∩ X, w i)
    (h' : c < ∑ i ∈ U \ X, w i) : 2*c < ∑ i ∈ U, w i := by
  have hd : Disjoint (U ∩ X) (U \ X) := by
    apply Finset.disjoint_left.mpr
    exact fun i hi hj => (mem_sdiff.mp hj).2 (mem_inter.mp hi).2
  have hu : (U ∩ X) ∪ (U \ X) ⊆ U := by
    intro i hi
    rcases mem_union.mp hi with t|t
    · exact (mem_inter.mp t).1
    · exact (mem_sdiff.mp t).1
  have hl := sum_le_sum_of_subset_of_nonneg (f := w) hu (fun i _ _ => hw i)
  rw [sum_union hd] at hl
  linarith

theorem six [Fintype V] (w : V → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hn : ∑ i, w i = 1) {c : ℝ} (hc : 2/17 < c)
    (Z Y X : Finset V) (A B : Fin 5 → Finset V)
    (hZY : Disjoint Z Y)
    (hZ : c < ∑ i ∈ Z ∩ X, w i)
    (hY : c < ∑ i ∈ Y ∩ X, w i)
    (hd : c < ∑ i ∈ Z \ X, w i)
    (hgap : c < ∑ i ∈ X \ Y, w i → c < ∑ i ∈ Y \ X, w i)
    (hA : ∀ j, Disjoint Y (A j))
    (hB : ∀ j, Disjoint Z (B j))
    (hp : ∀ j k, j ≠ k → Disjoint (A j) (B k))
    (hm : ∀ j, c < ∑ i ∈ A j ∩ B j, w i) : False := by
  have hsub : Z ∩ X ⊆ X \ Y := by
    intro i hi
    obtain ⟨iz,ix⟩ := mem_inter.mp hi
    exact mem_sdiff.mpr ⟨ix,Finset.disjoint_left.mp hZY iz⟩
  have hxy := lt_of_lt_of_le hZ
    (sum_le_sum_of_subset_of_nonneg (f := w) hsub (fun i _ _ => hw i))
  have hz := twice w hw hZ hd
  have hy := twice w hw hY (hgap hxy)
  let F := fun j => A j ∩ B j
  have dis : (↑(univ : Finset (Fin 5)) : Set (Fin 5)).PairwiseDisjoint F := by
    intro i _ j _ hij
    exact Disjoint.mono inter_subset_left inter_subset_right (hp i j hij)
  have hd' : Disjoint (Z ∪ Y) (univ.biUnion F) := by
    apply (disjoint_biUnion_right _ _ _).mpr
    intro j _
    exact disjoint_union_left.mpr
      ⟨Disjoint.mono le_rfl inter_subset_right (hB j),
       Disjoint.mono le_rfl inter_subset_left (hA j)⟩
  have ht := sum_le_sum_of_subset_of_nonneg (f := w)
    (subset_univ ((Z ∪ Y) ∪ univ.biUnion F)) (fun i _ _ => hw i)
  rw [sum_union hd', sum_union hZY, sum_biUnion dis, hn] at ht
  have hh : (∑ _j : Fin 5, c) < ∑ j, ∑ i ∈ F j, w i :=
    sum_lt_sum_of_nonempty univ_nonempty (fun j _ => hm j)
  rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at hh
  norm_num at hh
  linarith

theorem capacity : (∑ i ∈ range 6, Nat.choose 64 i) = 8303633 := by
  simp_rw [Nat.choose_eq_descFactorial_div_factorial]
  decide

theorem budget {δ η D s : ℝ} (hδ : 0 < δ) (hη : η = δ / (2*2^24))
    (hD : D ≤ δ^2 / 2^26) (hs : s * η ≤ D) :
    s + 2^24*η ≤ δ := by
  subst η
  apply le_of_mul_le_mul_right _ hδ
  nlinarith

theorem trace_bound :
    (8303633:ℕ) < 11000000 ∧
      11000000*17^64+((2^24)*(2^24-1)/2)*13^64 < (2^24:ℕ)*17^64 := by
  exact ⟨by decide, by decide⟩

end Erdos.P23.Rare
