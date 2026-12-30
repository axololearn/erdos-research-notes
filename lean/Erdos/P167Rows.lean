module
public import Mathlib.Data.Finset.Card

/-! The two crossing families of ordinary edge pairs in the last case
of notes/167/diferencia.md. -/
@[expose] public section
namespace Erdos.P167
open Finset

variable {α : Type} [DecidableEq α]

private theorem pair_inside {X Y Z : Finset α} (cardZ : #Z = 2)
    (d : Disjoint X Y) (dx : ¬ Disjoint Z X) (dy : ¬ Disjoint Z Y) :
    Z ⊆ X ∪ Y := by
  obtain ⟨x, hx, hx'⟩ := not_disjoint_iff.mp dx
  obtain ⟨y, hy, hy'⟩ := not_disjoint_iff.mp dy
  have ne : x ≠ y := fun h => disjoint_left.mp d hx' (h.symm ▸ hy')
  have hxy : ({x,y} : Finset α) ⊆ Z := by
    intro z hz
    simp only [mem_insert,mem_singleton] at hz
    rcases hz with rfl | rfl
    · exact hx
    · exact hy
  have eq := eq_of_subset_of_card_le hxy (by simp [cardZ,ne])
  rw [← eq]
  intro z hz
  simp only [mem_insert,mem_singleton] at hz
  rcases hz with rfl | rfl
  · exact mem_union_left _ hx'
  · exact mem_union_right _ hy'

/-- In the geometric application A and B consist of pairs of ordinary
edges. Excluding a complete graph on four resources uses the geometry
of a star and the fact that the two blocks share one vertex. -/
theorem cross_cover (A B : Finset (Finset α)) (ha : A.Nonempty) (hb : B.Nonempty)
    (pairs : ∀ X ∈ A ∪ B, #X = 2)
    (cross : ∀ X ∈ A, ∀ Y ∈ B, ¬ Disjoint X Y)
    (missing : ∀ V : Finset α, #V = 4 → ∃ Z ⊆ V, #Z = 2 ∧ Z ∉ A ∪ B) :
    ∃ W : Finset α, #W = 2 ∧ ∀ X ∈ A ∪ B, ¬ Disjoint X W := by
  by_contra! h
  obtain ⟨P, hp⟩ := ha
  obtain ⟨Q, hq⟩ := hb
  have p := pairs P (mem_union_left _ hp)
  have q := pairs Q (mem_union_right _ hq)
  obtain ⟨P', hp', dp⟩ := h P p
  obtain ⟨Q', hq', dq⟩ := h Q q
  have p' := pairs P' hp'
  have q' := pairs Q' hq'
  have ha' : P' ∈ A := (mem_union.mp hp').resolve_right fun t => cross P hp P' t dp.symm
  have hb' : Q' ∈ B := (mem_union.mp hq').resolve_left fun t => cross Q' t Q hq dq
  have ca : ∀ X ∈ A, X ⊆ Q' ∪ Q := fun X hx =>
    pair_inside (pairs X (mem_union_left _ hx)) dq (cross X hx _ hb') (cross X hx _ hq)
  have cb : ∀ X ∈ B, X ⊆ P' ∪ P := fun X hx =>
    pair_inside (pairs X (mem_union_right _ hx)) dp
      (fun h => cross P' ha' X hx h.symm) (fun h => cross P hp X hx h.symm)
  have sub := union_subset (cb Q' hb') (cb Q hq)
  have cv : #(P' ∪ P) = 4 := by rw [card_union_of_disjoint dp,p',p]
  obtain ⟨Z, sz, cz, nz⟩ := missing (P' ∪ P) cv
  have cw : #((P' ∪ P) \ Z) = 2 := by rw [card_sdiff_of_subset sz,cv,cz]
  obtain ⟨X,hx,dx⟩ := h _ cw
  have sx : X ⊆ P' ∪ P := (mem_union.mp hx).elim
    (fun haX => (ca X haX).trans sub) (cb X)
  have xz : X ⊆ Z := by
    intro x hx'
    by_contra hn
    exact disjoint_left.mp dx hx' (mem_sdiff.mpr ⟨sx hx',hn⟩)
  have eq := eq_of_subset_of_card_le xz (by rw [pairs X hx,cz])
  exact nz (eq ▸ hx)

end Erdos.P167
