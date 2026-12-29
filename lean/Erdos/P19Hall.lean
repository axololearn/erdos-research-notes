module
public import Mathlib.Combinatorics.Hall.Finite
public import Mathlib.Data.Finset.Max

/-! Hall's theorem in the column with a missing entry. The extremal
deficient sets give the two occupied rectangles. We recover the
simultaneous rematching directly from submodularity. -/
@[expose] public section
namespace Erdos.P19Hall
open Finset
variable {R C : Type*} [DecidableEq R] [DecidableEq C]

def Assign (V : Finset R) (A : R → Finset C) : Prop :=
  ∃ f : V → C, Function.Injective f ∧ ∀ x : V, f x ∈ A x

omit [DecidableEq R] in
theorem hall (V : Finset R) (A : R → Finset C) :
    Assign V A ↔ ∀ X ⊆ V, X.card ≤ (X.biUnion A).card := by
  classical
  let B : V → Finset C := fun i => A i
  change (∃ f : V → C, Function.Injective f ∧ ∀ x, f x ∈ B x) ↔ _
  rw [← all_card_le_biUnion_card_iff_existsInjective']
  have img (Y : Finset V) :
      (Y.image Subtype.val).biUnion A = Y.biUnion B := by
    ext c
    simp [mem_biUnion,B]
  constructor
  · intro hb X hv
    let Y := X.attach.image (fun i => (⟨i.val,hv i.property⟩ : V))
    have eq : Y.image Subtype.val = X := by simp [Y,image_image,Function.comp_def]
    have h := hb Y
    rw [← img Y,← card_image_of_injective Y (Subtype.val_injective),eq] at h
    exact h
  · intro h Y
    have hh := h (Y.image Subtype.val) (by
      intro i hi
      obtain ⟨a,_,rfl⟩ := mem_image.mp hi
      exact a.property)
    rwa [img Y, card_image_of_injective Y Subtype.val_injective] at hh

theorem submod (A : R → Finset C) (X Y : Finset R) :
    ((X ∪ Y).biUnion A).card + ((X ∩ Y).biUnion A).card ≤
    (X.biUnion A).card + (Y.biUnion A).card := by
  rw [union_biUnion, ← card_union_add_card_inter (X.biUnion A) (Y.biUnion A)]
  apply Nat.add_le_add_left
  apply card_le_card
  intro c hc
  obtain ⟨i,hi,ci⟩ := mem_biUnion.mp hc
  exact mem_inter.mpr ⟨mem_biUnion.mpr ⟨i,(mem_inter.mp hi).1,ci⟩,
    mem_biUnion.mpr ⟨i,(mem_inter.mp hi).2,ci⟩⟩

theorem extremes (V : Finset R) (A : R → Finset C)
    (fail : ¬ Assign V A)
    (near : ∀ X ⊆ V, X.card ≤ (X.biUnion A).card+1) :
    ∃ S W : Finset R, S ⊆ W ∧ W ⊆ V ∧
      S.card = (S.biUnion A).card+1 ∧ W.card = (W.biUnion A).card+1 ∧
      (∀ i ∈ S, ∀ c ∉ W.biUnion A, Assign (V.erase i) (fun j => (A j).erase c)) := by
  classical
  let D := V.powerset.filter fun X => (X.biUnion A).card < X.card
  have memD (X : Finset R) : X ∈ D ↔ X ⊆ V ∧ (X.biUnion A).card < X.card := by
    simp [D]
  have dne : D.Nonempty := by
    rw [hall] at fail
    push Not at fail
    obtain ⟨X,hx,he⟩ := fail
    exact ⟨X,(memD X).mpr ⟨hx,he⟩⟩
  obtain ⟨S,hS,hmin⟩ := exists_min_image D card dne
  obtain ⟨W,hW,hmax⟩ := exists_max_image D card dne
  obtain ⟨sv,sbad⟩ := (memD S).mp hS
  obtain ⟨wv,wbad⟩ := (memD W).mp hW
  have small (X : Finset R) (hx : X ∈ D) : S ⊆ X := by
    obtain ⟨xv,xbad⟩ := (memD X).mp hx
    have h1 := near (S ∪ X) (union_subset sv xv)
    have h2 := submod A S X
    have h3 := card_union_add_card_inter S X
    have h4 := hmin (S ∩ X) ((memD _).mpr ⟨(inter_subset_left.trans sv),by omega⟩)
    have h5 := eq_of_subset_of_card_le inter_subset_left h4
    exact h5 ▸ inter_subset_right (s₁:=S)
  have large (X : Finset R) (xv : X ⊆ V) (ht : (X.biUnion A).card ≤ X.card)
      (miss : ¬ S ⊆ X) : X ⊆ W := by
    have h1 : (W ∩ X).card ≤ ((W ∩ X).biUnion A).card := by
      by_contra! he
      apply miss
      exact (small _ ((memD _).mpr ⟨inter_subset_left.trans wv,he⟩)).trans inter_subset_right
    have h2 := submod A W X
    have h3 := card_union_add_card_inter W X
    have h4 := hmax (W ∪ X) ((memD _).mpr ⟨union_subset wv xv,by omega⟩)
    have h5 := eq_of_subset_of_card_le subset_union_left h4
    rw [h5]
    exact subset_union_right
  refine ⟨S,W,small W hW,wv,by have := near S sv; omega,by have := near W wv; omega,?_⟩
  intro i hi c hc
  rw [hall]
  intro X hx
  have xv := hx.trans (erase_subset i V)
  have notin : i ∉ X := fun hm => notMem_erase _ _ (hx hm)
  have cardX : X.card ≤ (X.biUnion A).card := by
    by_contra! he
    exact notin (small X ((memD _).mpr ⟨xv,he⟩) hi)
  have eq : X.biUnion (fun j => (A j).erase c) = (X.biUnion A).erase c := by
    ext y
    simp only [mem_biUnion, mem_erase]
    grind
  rw [eq]
  by_cases h : c ∈ X.biUnion A
  · have strict : X.card < (X.biUnion A).card := by
      by_contra! he
      exact hc (biUnion_subset_biUnion_of_subset_left A (large X xv he (fun sub => notin (sub hi))) h)
    rw [card_erase_of_mem h]
    omega
  · rwa [erase_eq_of_notMem h]


theorem near_of_partial (V : Finset R) (A : R → Finset C) (i : R)
    (partialMatch : Assign (V.erase i) A) :
    ∀ X ⊆ V, X.card ≤ (X.biUnion A).card+1 := by
  intro X hx
  have he := (hall _ _).mp partialMatch (X.erase i) (erase_subset_erase i hx)
  have hb := card_le_card (biUnion_subset_biUnion_of_subset_left A (erase_subset i X))
  by_cases hi : i ∈ X
  · have := card_erase_add_one hi
    omega
  · rw [erase_eq_of_notMem hi] at he
    omega

/-- V has exactly one unassigned row. S × U and W × T are the
occupied rectangles, with S ⊆ W and T ⊆ U. Every pair in S × T can
be exposed simultaneously. -/
theorem rectangles (V : Finset R) (P : Finset C) (A : R → Finset C)
    (i : R) (small : V.card ≤ P.card) (lists : ∀ j ∈ V, A j ⊆ P)
    (fail : ¬ Assign V A) (partialMatch : Assign (V.erase i) A) :
    ∃ (S W : Finset R) (T U : Finset C) (r : ℕ),
      S.Nonempty ∧ T.Nonempty ∧ S ⊆ W ∧ W ⊆ V ∧ T ⊆ U ∧ U ⊆ P ∧
      W.card = S.card+r ∧ U.card = T.card+r ∧ S.card+T.card+r = P.card+1 ∧
      (∀ j ∈ S, ∀ c ∈ U, c ∉ A j) ∧ (∀ j ∈ W, ∀ c ∈ T, c ∉ A j) ∧
      (∀ j ∈ S, ∀ c ∈ T, Assign (V.erase j) (fun y => (A y).erase c)) := by
  obtain ⟨S,W,sw,wv,ss,ww,free⟩ := extremes V A fail (near_of_partial V A i partialMatch)
  let T := P \ W.biUnion A
  let U := P \ S.biUnion A
  have inP : W.biUnion A ⊆ P := by
    intro x hx
    obtain ⟨j,hj,hx⟩ := mem_biUnion.mp hx
    exact lists j (wv hj) hx
  have sub := biUnion_subset_biUnion_of_subset_left A sw
  have ct : T.card + (W.biUnion A).card = P.card := card_sdiff_add_card_eq_card inP
  have cu : U.card + (S.biUnion A).card = P.card := card_sdiff_add_card_eq_card (sub.trans inP)
  have hw := card_le_card wv
  have hs := card_le_card sw
  refine ⟨S,W,T,U,W.card-S.card,card_pos.mp (by omega),card_pos.mp (by omega),sw,wv,
    sdiff_subset_sdiff (Subset.refl _) sub,sdiff_subset,by omega,by omega,by omega,?_,?_,?_⟩
  · exact fun j hj c hc h => (mem_sdiff.mp hc).2 (mem_biUnion.mpr ⟨j,hj,h⟩)
  · exact fun j hj c hc h => (mem_sdiff.mp hc).2 (mem_biUnion.mpr ⟨j,hj,h⟩)
  · exact fun j hj c hc => free j hj c (mem_sdiff.mp hc).2

end Erdos.P19Hall
