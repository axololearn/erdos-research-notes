module
public import Erdos.P19Hall
public import Mathlib.Data.Finset.Powerset

/-! Minimal balanced rows and their paired columns in notes/580/parejas.md. -/
@[expose] public section
namespace Erdos.P580
open Finset
variable {α β : Type} [DecidableEq α] [DecidableEq β]

theorem paired_rows (X : Finset α) (Y : Finset β) (N : α → Finset β)
    {d : ℕ} (dx : 0 < d) (ne : X.Nonempty) (eq : #X = #Y)
    (only : ∀ x ∈ X, N x ⊆ Y) (deg : ∀ x ∈ X, d ≤ #(N x)) :
    ∃ R ⊆ X, R.Nonempty ∧ ∃ f : R → β, Function.Injective f ∧
      (∀ x : R, f x ∈ N x) ∧ univ.image f = R.biUnion N ∧
      ∀ x : R, d ≤ #(univ.filter fun y : R => f y ∈ N x) := by
  classical
  let H := X.powerset.filter fun S => S.Nonempty ∧ #(S.biUnion N) ≤ #S
  have hX : X ∈ H := by
    refine mem_filter.mpr ⟨mem_powerset.mpr Subset.rfl,ne,?_⟩
    rw [eq]
    apply card_le_card
    intro y hy
    obtain ⟨x,hx,hy⟩ := mem_biUnion.mp hy
    exact only _ hx hy
  obtain ⟨R,hR,minR⟩ := exists_min_image H card ⟨X,hX⟩
  obtain ⟨sub,nr,le⟩ := mem_filter.mp hR
  have rx := mem_powerset.mp sub
  have low (S : Finset α) (sr : S ⊆ R) (ns : S.Nonempty) (lt : #S < #R) :
      #S < #(S.biUnion N) := by
    by_contra! h
    have hs : S ∈ H := mem_filter.mpr
      ⟨mem_powerset.mpr (sr.trans rx),ns,h⟩
    exact Nat.not_le.mpr lt (minR S hs)
  have bc : #R ≤ #(R.biUnion N) := by
    obtain ⟨x,hx⟩ := nr
    have subn : N x ⊆ R.biUnion N := fun _ h => mem_biUnion.mpr ⟨x,hx,h⟩
    have g := (deg x (rx hx)).trans (card_le_card subn)
    by_cases b : #R ≤ 1
    · omega
    have a := card_erase_of_mem hx
    have l := low _ (erase_subset x R) (card_pos.mp (by omega)) (by omega)
    have h := card_le_card (biUnion_subset_biUnion_of_subset_left N (erase_subset x R))
    omega
  obtain ⟨f,inj,adj⟩ := (Erdos.P19Hall.hall R N).mpr (by
    intro S sr
    by_cases z : S.Nonempty
    · by_cases e : S = R
      · subst S; exact bc
      exact (low _ sr z (card_lt_card ⟨sr,fun r => e (Subset.antisymm sr r)⟩)).le
    simp [not_nonempty_iff_eq_empty.mp z])
  have full : univ.image f = R.biUnion N := by
    apply eq_of_subset_of_card_le
    · intro y hy
      obtain ⟨x,_,rfl⟩ := mem_image.mp hy
      exact mem_biUnion.mpr ⟨x,x.property,adj x⟩
    · rw [card_image_of_injective _ inj]
      simpa using le
  refine ⟨R,rx,nr,f,inj,adj,full,?_⟩
  intro x
  let L := univ.filter fun y : R => f y ∈ N x
  have subl : N x ⊆ L.image f := by
    intro y hy
    have h : y ∈ R.biUnion N := mem_biUnion.mpr ⟨x,x.property,hy⟩
    rw [← full] at h
    obtain ⟨w,hw,rfl⟩ := mem_image.mp h
    exact mem_image.mpr ⟨w,mem_filter.mpr ⟨hw,hy⟩,rfl⟩
  exact (deg x (rx x.property)).trans ((card_le_card subl).trans card_image_le)

omit [DecidableEq α] in
theorem paired_next {R : Finset α} (f : R → β) (N : α → Finset β)
    (x : R) (U : Finset R) {d : ℕ} (used : x ∈ U)
    (room : #U < d) (deg : d ≤ #(univ.filter fun y : R => f y ∈ N x))
    (adj : ∀ y : R, f y ∈ N y) (inj : Function.Injective f) :
    ∃ y : R, y ≠ x ∧ y ∉ U ∧ f y ∉ U.image f ∧ f y ∈ N x ∧ f y ∈ N y := by
  obtain ⟨y,hy,hu⟩ := not_subset.mp (show ¬ (univ.filter fun y : R => f y ∈ N x) ⊆ U
    from fun h => Nat.not_le.mpr room (deg.trans (card_le_card h)))
  refine ⟨y,fun e => hu (e.symm ▸ used),hu,?_,(mem_filter.mp hy).2,adj y⟩
  intro h
  obtain ⟨w,hw,he⟩ := mem_image.mp h
  exact hu (inj he ▸ hw)

end Erdos.P580
