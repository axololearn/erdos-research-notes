module
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Triangle packings with up to four shared edges.
The graph-theoretic premises are set out in notes/167/cuatro.md. -/
@[expose] public section
namespace Erdos.P167
open Finset

variable {α ι : Type} [DecidableEq α] [DecidableEq ι]

/-- G is the global packing gain, C the global cover size.
touch i U means that a triangle of piece i uses exactly U of the shared edges.
The property strictGrow only requires an increment when an optimal cover
attains twice the packing number on the smaller restriction. -/
structure Data (I : Finset ι) (S : Finset α) where
  b : ι → ℕ
  f : ι → Finset α → ℕ
  t : ι → Finset α → ℕ
  touch : ι → Finset α → Prop
  G : ℕ
  C : ℕ
  base : ∀ i ∈ I, f i ∅ = 0
  localBound : ∀ i ∈ I, ∀ T ⊆ S, t i T ≤ 2 * (b i + f i T)
  pack : ∀ i ∈ I, ∀ T ⊆ S, f i T ≤ G
  separate : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → ∀ T ⊆ S, ∀ U ⊆ S,
    Disjoint T U → f i T + f j U ≤ G
  buy : ∀ T ⊆ S, C ≤ #(S \ T) + ∑ i ∈ I, t i T
  single : ∀ a ∈ I, (∀ i ∈ I, ∀ U ⊆ S, 1 ≤ #U → #U ≤ 2 → touch i U → i = a) →
    C ≤ t a S + ∑ i ∈ I.erase a, t i ∅
  witness : ∀ i ∈ I, ∀ T ⊆ S, 0 < f i T → ∃ U ⊆ T, 0 < #U ∧ touch i U
  strictGrow : ∀ i ∈ I, ∀ T ⊆ S, t i T = 2*(b i + f i T) →
    ∀ V ⊆ S, T ⊆ V → ∀ U ⊆ V, ¬U ⊆ T → touch i U → f i T < f i V
  star : #S = 4 → (∀ U ⊆ S, #U = 2 → ∃ i ∈ I, touch i U) →
    ∃ a ∈ I, ∀ U ⊆ S, #U = 2 → touch a U

variable {I : Finset ι} {S : Finset α} (D : Data I S)

private theorem sum_base (a : ι) (T : Finset α) (ht : T ⊆ S)
    (h : ∀ j ∈ I, j ≠ a → D.f j T = 0) :
    (∑ i ∈ I.erase a, D.t i T) ≤ 2 * ∑ i ∈ I.erase a, D.b i := by
  rw [mul_sum]
  apply sum_le_sum
  intro i hi
  obtain ⟨ne,hm⟩ := mem_erase.mp hi
  have ub := D.localBound i hm T ht
  rw [h i hm ne] at ub
  simpa using ub

private theorem finish (a : ι) (ha : a ∈ I)
    (own : ∀ i ∈ I, ∀ U ⊆ S, 1 ≤ #U → #U ≤ 2 → D.touch i U → i = a) :
    D.C ≤ 2*((∑ i ∈ I, D.b i) + D.G) := by
  have cap := D.single a ha own
  have z := sum_base D a ∅ (empty_subset _) (fun j hj _ => D.base j hj)
  have u := D.localBound a ha S (Subset.refl _)
  have l := D.pack a ha S (Subset.refl _)
  rw [← add_sum_erase _ _ ha]
  omega

private theorem inactive (hg : D.G = 1)
    (bad : 2*((∑ i ∈ I, D.b i) + D.G) < D.C)
    (e : α) (he : e ∈ S) (a : ι) (ha : a ∈ I) : D.f a {e} = 0 := by
  by_contra h
  have hp : 0 < D.f a {e} := Nat.pos_of_ne_zero h
  have hs : ({e} : Finset α) ⊆ S := singleton_subset_iff.mpr he
  have ht := erase_subset e S
  have no : ∀ j ∈ I, j ≠ a → D.f j (S.erase e) = 0 := by
    intro j hj ne
    have d := D.separate a ha j hj (Ne.symm ne) _ hs _ ht (by simp)
    omega
  have cap := D.buy _ ht
  have card : #(S \ (S.erase e)) = 1 := by
    rw [card_sdiff_of_subset ht,card_erase_of_mem he]
    have p : 0 < #S := card_pos.mpr ⟨e,he⟩
    omega
  rw [card, ← add_sum_erase _ _ ha] at cap
  rw [← add_sum_erase _ _ ha] at bad
  have z := sum_base D a _ ht no
  have u := D.localBound a ha _ ht
  have l := D.pack a ha _ ht
  have exactFee : D.t a (S.erase e) = 2*(D.b a + D.f a (S.erase e)) := by omega
  obtain ⟨U,hU,hcard,touch⟩ := D.witness a ha _ hs hp
  have ne : ¬ U ⊆ S.erase e := by
    obtain ⟨x,hx⟩ := card_pos.mp hcard
    have hxe := mem_singleton.mp (hU hx)
    subst x
    exact fun sub => (mem_erase.mp (sub hx)).1 rfl
  have l' := D.pack a ha S (Subset.refl _)
  have ineq := D.strictGrow a ha _ ht exactFee S (Subset.refl _) ht U
    (Subset.trans hU hs) ne touch
  omega


private theorem buy_flat (T : Finset α) (ht : T ⊆ S)
    (h : ∀ j ∈ I, D.f j T = 0) :
    D.C ≤ #(S \ T) + 2*(∑ i ∈ I, D.b i) := by
  apply (D.buy T ht).trans
  rw [mul_sum]
  apply Nat.add_le_add_left
  apply sum_le_sum
  intro j hj
  have u := D.localBound j hj _ ht
  rw [h j hj] at u
  simpa using u

theorem four (small : #S ≤ 4) : D.C ≤ 2*((∑ i ∈ I, D.b i) + D.G) := by
  by_contra! bad
  have hzero : 0 < D.G := by
    by_contra! h
    have t := buy_flat D S (Subset.refl _) (by
      intro i hi
      exact Nat.eq_zero_of_le_zero ((D.pack i hi _ (Subset.refl _)).trans h))
    simp at t
    omega
  have hg : D.G = 1 := by
    have t := buy_flat D ∅ (empty_subset _) D.base
    simp at t
    omega
  have flat := inactive D hg bad
  have free : 0 < #S := by
    have t := buy_flat D ∅ (empty_subset _) D.base
    simp at t
    omega
  have fourS : #S = 4 := by
    obtain ⟨e,he⟩ := card_pos.mp free
    have hs : ({e} : Finset α) ⊆ S := singleton_subset_iff.mpr he
    have t := buy_flat D {e} hs (flat e he)
    rw [card_sdiff_of_subset hs,card_singleton] at t
    omega
  have exactOne : ∀ e ∈ S, ∀ a ∈ I, D.t a {e} = 2*(D.b a + D.f a {e}) := by
    intro e he a ha
    have hs : ({e} : Finset α) ⊆ S := singleton_subset_iff.mpr he
    have z := sum_base D a _ hs (fun j hj _ => flat e he j hj)
    have cap := D.buy _ hs
    rw [card_sdiff_of_subset hs,card_singleton, ← add_sum_erase _ _ ha] at cap
    have u := D.localBound a ha _ hs
    have f := flat e he a ha
    have b' := bad
    rw [← add_sum_erase _ _ ha] at b'
    omega
  have someGain : ∀ U ⊆ S, #U = 2 → ∃ i ∈ I, 0 < D.f i U := by
    intro U hu h2
    by_contra! hn
    have t := buy_flat D U hu (fun j hj => Nat.eq_zero_of_le_zero (hn j hj))
    rw [card_sdiff_of_subset hu,h2,fourS] at t
    omega
  have fromTouch : ∀ i ∈ I, ∀ U ⊆ S, #U = 2 →
      ∀ V ⊆ U, 0 < #V → D.touch i V → 0 < D.f i U := by
    intro i hi U hu h2 V hv hp h
    obtain ⟨x,hx⟩ := card_pos.mp hp
    obtain ⟨y,hy,ne⟩ := exists_mem_ne (show 1 < #U by omega) x
    have hs := hu hy
    have n : ¬ V ⊆ ({y} : Finset α) :=
      fun sub => ne (mem_singleton.mp (sub hx)).symm
    have t := D.strictGrow i hi {y} (singleton_subset_iff.mpr hs) (exactOne y hs i hi)
      U hu (singleton_subset_iff.mpr hy) V hv n h
    omega
  have cross : ∀ a ∈ I, ∀ i ∈ I, ∀ U ⊆ S, #U = 2 → 0 < D.f i U →
      0 < D.f a (S \ U) → i = a := by
    intro a ha i hi U hu _ fi fa
    by_contra ne
    have z := D.separate i hi a ha ne U hu _ sdiff_subset disjoint_sdiff
    omega
  have unique : ∀ a ∈ I, ∀ i ∈ I, ∀ U ⊆ S, #U = 2 → 0 < D.f i U →
      0 < D.f a U → i = a := by
    intro a ha i hi U hu h2 fi fa
    have hc : #(S \ U) = 2 := by rw [card_sdiff_of_subset hu,h2,fourS]
    obtain ⟨j,hj,fj⟩ := someGain (S \ U) sdiff_subset hc
    exact (cross j hj i hi U hu h2 fi fj).trans (cross j hj a ha U hu h2 fa fj).symm
  by_cases page : ∃ a ∈ I, ∃ x ∈ S, D.touch a {x}
  · obtain ⟨a,ha,x,hx,t⟩ := page
    apply (not_lt_of_ge (finish D a ha ?_)) bad
    intro i hi V hv h1 h2 v
    have contain : ∃ U ⊆ S, #U = 2 ∧ V ⊆ U := by
      rcases eq_or_lt_of_le h2 with l|l
      · exact ⟨V,hv,l,Subset.refl _⟩
      obtain ⟨y,rfl⟩ := card_eq_one.mp (show #V = 1 by omega)
      obtain ⟨z,hz,n⟩ := exists_mem_ne (show 1 < #S by omega) y
      exact ⟨{z,y},insert_subset hz hv,card_pair n,subset_insert _ _⟩
    obtain ⟨U,hu,u2,sub⟩ := contain
    have fi := fromTouch i hi U hu u2 V sub h1 v
    by_cases q : x ∈ U
    · exact unique a ha i hi U hu u2 fi (fromTouch a ha U hu u2 {x}
        (singleton_subset_iff.mpr q) (by simp) t)
    · have hc : #(S \ U) = 2 := by rw [card_sdiff_of_subset hu,u2,fourS]
      exact cross a ha i hi U hu u2 fi (fromTouch a ha _ sdiff_subset hc {x}
        (singleton_subset_iff.mpr (mem_sdiff.mpr ⟨hx,q⟩)) (by simp) t)
  · have full : ∀ i ∈ I, ∀ U ⊆ S, 0 < #U → D.touch i U → 2 ≤ #U := by
      intro i hi U hu hp t
      by_contra! h
      obtain ⟨x,rfl⟩ := card_eq_one.mp (show #U = 1 by omega)
      exact page ⟨i,hi,x,singleton_subset_iff.mp hu,t⟩
    obtain ⟨a,ha,all⟩ := D.star fourS (by
      intro U hu h2
      obtain ⟨i,hi,f⟩ := someGain U hu h2
      obtain ⟨V,hv,p,t⟩ := D.witness i hi U hu f
      have l := full i hi V (Subset.trans hv hu) p t
      have eq := eq_of_subset_of_card_le hv (show #U ≤ #V by omega)
      exact ⟨i,hi,eq ▸ t⟩)
    apply (not_lt_of_ge (finish D a ha ?_)) bad
    intro i hi U hu hp h2 t
    have u := le_antisymm h2 (full i hi U hu hp t)
    exact unique a ha i hi U hu u (fromTouch i hi U hu u U (Subset.refl _) hp t)
      (fromTouch a ha U hu u U (Subset.refl _) hp (all U hu u))

end Erdos.P167
