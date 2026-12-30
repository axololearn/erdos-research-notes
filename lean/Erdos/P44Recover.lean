module
public import Mathlib.Data.Finset.Card

/-! Reinstating half of a finite family of discarded summands. Number the
vertices in decreasing order of the representative, so a successor has
smaller number. -/
@[expose] public section
namespace Erdos.P44Recover
open Finset

def paint (f : ℕ → ℕ) (x : ℕ) : Bool :=
  if _h : f x < x then !(paint f (f x)) else false
termination_by x

theorem alternating (f : ℕ → ℕ) (x : ℕ) (h : f x < x) :
    paint f x ≠ paint f (f x) := by
  rw [paint, dite_eq_left h]
  cases paint f (f x) <;> decide

/-- R is the orientation from a smaller summand to the larger one.
S is the set initially retained, V the recoverable vertices.
f gives the unique successor on V. -/
theorem recover (R : ℕ → ℕ → Prop) (S V : Finset ℕ) (f : ℕ → ℕ)
    (hs : ∀ x ∈ S, ∀ y, ¬R x y)
    (hv : ∀ x ∈ V, R x (f x))
    (hunique : ∀ x ∈ V, ∀ y, R x y → f x = y)
    (hdrop : ∀ x ∈ V, f x ∉ S)
    (hord : ∀ x y, R x y → y < x) :
    ∃ U : Finset ℕ, S ⊆ U ∧ U ⊆ S ∪ V ∧ 2*S.card + V.card ≤ 2*U.card ∧
      ∀ x ∈ U, ∀ y ∈ U, ¬R x y := by
  have hhalf : ∃ b : Bool, V.card ≤ 2*(V.filter (fun x => paint f x = b)).card := by
    have hsum := card_filter_add_card_filter_not (s := V) (fun x => paint f x = true)
    simp only [Bool.not_eq_true] at hsum
    by_cases h : V.card ≤ 2*(V.filter (fun x => paint f x = true)).card
    · exact ⟨true,h⟩
    · exact ⟨false, by omega⟩
  obtain ⟨b,hb⟩ := hhalf
  let W := V.filter (fun x => paint f x = b)
  have hw : W ⊆ V := filter_subset _ _
  have hd : Disjoint S W := by
    apply disjoint_left.mpr
    exact fun {x} hx hx' => hs x hx _ (hv x (hw hx'))
  refine ⟨S ∪ W, subset_union_left, union_subset_union (Subset.refl _) hw, ?_, ?_⟩
  · rw [card_union_of_disjoint hd]
    change V.card ≤ 2*W.card at hb
    omega
  · intro x hx y hy h
    rcases mem_union.mp hx with hx|hx
    · exact hs x hx y h
    obtain ⟨hvx,hx'⟩ := mem_filter.mp hx
    have he := hunique x hvx y h
    subst y
    rcases mem_union.mp hy with hy|hy
    · exact hdrop x hvx hy
    exact alternating f x (hord _ _ h) (hx'.trans (mem_filter.mp hy).2.symm)

end Erdos.P44Recover
