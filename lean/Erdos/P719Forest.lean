module
public import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Deterministic certificate behind the local obstruction in rank at least three.
    Labels are the faces. Rows are represented by their sets of labels. -/
@[expose] public section
namespace Erdos.P719.Forest
open Finset
variable {α : Type*} [DecidableEq α]
abbrev Family (α : Type*) := Finset (Finset α)

def Packed (M : Family α) : Prop :=
  ∀ e ∈ M, ∀ f ∈ M, ∀ a ∈ e, a ∈ f → e = f

def Inside (M U : Family α) (e : Finset α) : Prop :=
  ∀ f ∈ M, (∃ a ∈ e, a ∈ f) → f ∈ U

/-- Each small nonempty set of owners supports fewer interactions than owners. -/
theorem strict {t : ℕ} {M E P : Family α}
    (sparse : ∀ U ⊆ M, 0 < U.card → U.card ≤ t →
       ∀ S ⊆ E, (∀ e ∈ S, Inside M U e) → S.card < U.card)
    (hp : Packed P) (sub : P ⊆ M ∪ E)
    (lo : 0 < (M \ P).card) (hi : (M \ P).card ≤ t) :
    P.card < M.card := by
  have out : P \ M ⊆ E := by
    intro e he
    obtain ⟨ep,em⟩ := mem_sdiff.mp he
    exact (mem_union.mp (sub ep)).resolve_left em
  have hin : ∀ e ∈ P \ M, Inside M (M \ P) e := by
    intro e he f fm h
    obtain ⟨ep,em⟩ := mem_sdiff.mp he
    obtain ⟨a,ae,af⟩ := h
    exact mem_sdiff.mpr ⟨fm, fun fp => em ((hp e ep f fp a ae af).symm ▸ fm)⟩
  have lt := sparse _ sdiff_subset lo hi _ out hin
  have p := card_sdiff_add_card_inter P M
  have m := card_sdiff_add_card_inter M P
  rw [inter_comm M P] at m
  omega

/-- An exterior label can be replaced everywhere it matters by a red label. -/
theorem cover {R C : Finset α} {E : Family α} {a : ℕ}
    (small : ∀ S ⊆ R, (∀ e ∈ E, ¬ (e ∩ R ⊆ S)) → S.card ≤ a)
    (red : ∀ e ∈ E, ∃ y ∈ e, y ∈ R)
    (unique : ∀ x ∉ R, ∀ e ∈ E, ∀ f ∈ E, x ∈ e → x ∈ f → e = f)
    (hit : ∀ e ∈ E, ∃ y ∈ e, y ∈ C) :
    R.card ≤ C.card + a := by
  classical
  have pick : ∀ x : α, ∃ y : α, ∀ e ∈ E, x ∈ e → y ∈ e ∩ R := by
    intro x
    by_cases xr : x ∈ R
    · exact ⟨x, fun _ _ he => mem_inter.mpr ⟨he,xr⟩⟩
    by_cases ex : ∃ e ∈ E, x ∈ e
    · obtain ⟨e,he,xe⟩ := ex
      obtain ⟨y,ye,yr⟩ := red e he
      refine ⟨y, ?_⟩
      intro f hf xf
      rw [unique x xr f hf e he xf xe]
      exact mem_inter.mpr ⟨ye,yr⟩
    exact ⟨x, fun e he xe => False.elim (ex ⟨e,he,xe⟩)⟩
  choose g hg using pick
  have b : (R \ C.image g).card ≤ a := by
    refine small _ sdiff_subset ?_
    intro e he h
    obtain ⟨x,xe,xc⟩ := hit e he
    exact (mem_sdiff.mp (h (hg x e he xe))).2 (mem_image_of_mem _ xc)
  have count := card_sdiff_add_card_inter R (C.image g)
  have bound := card_le_card (inter_subset_right (s₁ := R) (s₂ := C.image g))
  have im : (C.image g).card ≤ C.card := card_image_le
  omega

end Erdos.P719.Forest
