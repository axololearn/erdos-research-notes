module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Basic

/-! The obstruction by three neighbouring images, in finite cardinalities. -/
@[expose] public section
namespace Erdos.P616.Masks
open Finset
variable {α : Type*} [DecidableEq α]

/-- A distance spent entirely on U leaves the outside unchanged. -/
theorem same {X Y U : Finset α} {k d : ℕ}
    (hx : (U \ X).card = d) (hy : (U \ Y).card = d)
    (dis : Disjoint (U \ X) (U \ Y))
    (dx : (X \ Y).card ≤ d) (szx : X.card = k) (szy : Y.card = k) :
    X \ U = Y \ U := by
  have sub : U \ Y ⊆ X \ Y := by
    intro i hi
    have u := mem_sdiff.mp hi
    exact mem_sdiff.mpr ⟨by
      by_contra hn
      exact disjoint_left.mp dis (mem_sdiff.mpr ⟨u.1,hn⟩) hi, u.2⟩
  have eq := eq_of_subset_of_card_le sub (by omega)
  have sub' : X \ U ⊆ Y \ U := by
    intro i hi
    have u := mem_sdiff.mp hi
    refine mem_sdiff.mpr ⟨?_,u.2⟩
    by_contra hn
    have h : i ∈ X \ Y := mem_sdiff.mpr ⟨u.1,hn⟩
    rw [← eq] at h
    exact u.2 (mem_sdiff.mp h).1
  apply eq_of_subset_of_card_le sub'
  have a := card_sdiff_add_card_inter U X
  have b := card_sdiff_add_card_inter U Y
  rw [inter_comm] at a b
  have c := card_sdiff_add_card_inter X U
  have e := card_sdiff_add_card_inter Y U
  omega

/-- Z is the image of the input whose new positions are all outside U and V.
For each d-subset of U, F gives the corresponding image. -/
theorem impossible {U Z : Finset α} {k d : ℕ} (pos : 0 < d) (room : 2*d ≤ k)
    (nu : U.card = k) (nz : Z.card = k) (hz : (U \ Z).card = d)
    (F : Finset α → Finset α)
    (out : ∀ A ⊆ U, A.card = d →
       (F A).card = k ∧ (U \ F A).card = d ∧ Disjoint A (F A) ∧
       (F A \ Z).card = d)
    (iso : ∀ A ⊆ U, ∀ B ⊆ U, A.card = d → B.card = d →
       (F A \ F B).card = (A \ B).card) : False := by
  let B := U \ Z
  have cb : B.card = d := hz
  have sb : B ⊆ U := sdiff_subset
  obtain ⟨A,_,sub,ca⟩ := exists_subsuperset_card_eq
    (empty_subset (U \ B)) (by simp : (∅ : Finset α).card ≤ d)
    (by rw [card_sdiff_of_subset sb]; omega)
  have sa : A ⊆ U := sub.trans sdiff_subset
  have dis : Disjoint A B :=
    disjoint_left.mpr fun _ h => (mem_sdiff.mp (sub h)).2
  obtain ⟨na,ha,da,za⟩ := out A sa ca
  obtain ⟨nb,hb,db,zb⟩ := out B sb cb
  have ea : A = U \ F A := eq_of_subset_of_card_le
    (fun _ h => mem_sdiff.mpr ⟨sa h, disjoint_left.mp da h⟩) (by omega)
  have eb : B = U \ F B := eq_of_subset_of_card_le
    (fun _ h => mem_sdiff.mpr ⟨sb h, disjoint_left.mp db h⟩) (by omega)
  have ad : Disjoint (U \ F A) B := by rwa [← ea]
  have u := same ha hz ad za.le na nz
  have v := same ha hb (by rwa [← eb]) (by
    rw [iso A sa B sb ca cb, ← ca]
    exact card_le_card sdiff_subset) na nb
  have q : F B \ U = Z \ U := v.symm.trans u
  have emp : F B \ Z = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro i hi
    obtain ⟨hf,hn⟩ := mem_sdiff.mp hi
    by_cases hu : i ∈ U
    · exact disjoint_left.mp db (mem_sdiff.mpr ⟨hu,hn⟩) hf
    · have he : i ∈ F B \ U := mem_sdiff.mpr ⟨hf,hu⟩
      rw [q] at he
      exact hn (mem_sdiff.mp he).1
  rw [emp,card_empty] at zb
  omega

theorem quarters {e f g : ℕ} (s : e+f+g ≤ 4) (ef : 3 ≤ e+f)
    (eg : 3 ≤ e+g) (fg : 2 ≤ f+g) : e=2 ∧ f=1 ∧ g=1 := by omega

end Erdos.P616.Masks
