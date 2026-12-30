module
public import Erdos.P580Switch
public import Mathlib.Data.Fintype.EquivFin

/-! Use the unoccupied position z as the name of the missing leaf.
S consists of the old occupied positions together with z. -/
@[expose] public section
namespace Erdos.P580
variable {α : Type} [DecidableEq α]
open Finset

theorem assign_free (y : α) (W P : Finset α) (hp : W.card ≤ P.card) :
    ∃ f : α → α, Set.InjOn f (W : Set α) ∧ ∀ w ∈ W, f w ∈ P := by
  have h : Fintype.card W ≤ Fintype.card P := by simpa using hp
  obtain ⟨g⟩ := Function.Embedding.nonempty_of_card_le h
  let f := fun x => if hx : x ∈ W then (g ⟨x,hx⟩).val else y
  refine ⟨f, ?_, ?_⟩
  · intro x hx t ht eq
    change x ∈ W at hx
    change t ∈ W at ht
    simp only [f, dite_eq_left hx, dite_eq_left ht] at eq
    exact congrArg Subtype.val (g.injective (Subtype.ext eq))
  · intro w hw
    simp only [f, dite_eq_left hw]
    exact (g ⟨w,hw⟩).property

def place (W : Finset α) (f : α → α) (z y x : α) : α :=
  if x ∈ W then f x else flipAt z y x

theorem place_inj (S W P : Finset α) (z y : α) (hz : z ∈ S) (hy : y ∈ S)
    (hp : ∀ x ∈ P, x ∉ S) (f : α → α)
    (hinj : Set.InjOn f (W : Set α)) (hf : ∀ w ∈ W, f w ∈ P) :
    Set.InjOn (place W f z y) (S : Set α) := by
  have inside (x : α) (hx : x ∈ S) : flipAt z y x ∈ S := by
    unfold flipAt
    split
    · exact hy
    split
    · exact hz
    exact hx
  intro x hx t ht eq
  by_cases a : x ∈ W <;> by_cases b : t ∈ W <;> simp only [place, a, b, ite_eq_left] at eq
  · exact hinj a b eq
  · exact False.elim (hp _ (hf x a) (eq.symm ▸ inside _ ht))
  · exact False.elim (hp _ (hf t b) (eq ▸ inside _ hx))
  · exact flip_inj z y eq

theorem together (R E : α → α → Prop) (S W P : Finset α) (z y p : α)
    (symR : ∀ x t, R x t → R t x) (symE : ∀ x t, E x t → E t x)
    (irr : ∀ x, ¬ R x x)
    (hz : z ∈ S) (hy : y ∈ S) (hyz : y ≠ z) (hw : y ∉ W) (hz' : z ∉ W)
    (leaf : ∀ t, R z t → t = p) (parent : p ∉ W) (hpz : p ≠ z) (hpy : p ≠ y)
    (hp : E y p) (prior : ∀ x t, x ≠ z → t ≠ z → R x t → E x t)
    (hUn : ∀ x ∈ P, x ∉ S) (room : W.card ≤ P.card)
    (indep : ∀ w ∈ W, ∀ t, R w t → t ∉ W)
    (hstay : ∀ t, R y t → t ∉ W → E z t)
    (hslots : ∀ x ∈ P, E z x)
    (hnext : ∀ x ∈ P, ∀ w ∈ W, ∀ t, R w t → t ≠ y → E x t) :
    ∃ g : α → α, Set.InjOn g (S : Set α) ∧ ∀ x t, R x t → E (g x) (g t) := by
  obtain ⟨f, inj, hf⟩ := assign_free y W P room
  let g := place W f z y
  have ez : g z = y := by simp [g, place, hz', flipAt]
  have ey : g y = z := by simp [g, place, hw, flipAt, hyz]
  have fixed (x : α) (a : x ∉ W) (b : x ≠ z) (c : x ≠ y) :
      g x = x := by simp [g, place, a, flipAt, b, c]
  have atZ (t : α) (h : R z t) : E (g z) (g t) := by
    rw [ez, leaf t h, fixed p parent hpz hpy]
    exact hp
  have atY (t : α) (h : R y t) (ht : t ≠ z) : E (g y) (g t) := by
    rw [ey]
    by_cases a : t ∈ W
    · simpa only [g, place, ite_eq_left a] using hslots _ (hf t a)
    rw [fixed t a ht (by rintro rfl; exact irr _ h)]
    exact hstay t h a
  have atW (w t : α) (a : w ∈ W) (h : R w t) (b : t ≠ z) (c : t ≠ y) :
      E (g w) (g t) := by
    rw [fixed t (indep _ a t h) b c]
    simpa only [g, place, ite_eq_left a] using hnext _ (hf w a) w a t h c
  refine ⟨g, place_inj S W P z y hz hy hUn f inj hf, ?_⟩
  intro x t h
  by_cases a : x = z
  · subst x; exact atZ t h
  by_cases b : t = z
  · subst t; exact symE _ _ (atZ x (symR _ _ h))
  by_cases c : x = y
  · subst x; exact atY _ h b
  by_cases d : t = y
  · subst t; exact symE _ _ (atY _ (symR _ _ h) a)
  by_cases i : x ∈ W
  · exact atW _ _ i h b d
  by_cases j : t ∈ W
  · exact symE _ _ (atW _ _ j (symR _ _ h) a c)
  rw [fixed x i a c, fixed t j b d]
  exact prior x t a b h

end Erdos.P580
