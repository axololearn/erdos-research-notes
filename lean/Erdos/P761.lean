module

public import Mathlib.Data.Finset.Powerset

/-! Bit patterns on edge sets. Each forbidden cyclic orientation is encoded
by a pair of its support and the edges directed with their reference sign.
Forcing a common sign in all forbidden patterns cannot decrease the count. -/
@[expose] public section
namespace Erdos.P761
open Finset

variable {α : Type*} [DecidableEq α]
variable {E Q A B : Finset α} {C : Finset (Finset α × Finset α)} {e : α}

def Avoid (C : Finset (Finset α × Finset α)) (Q A : Finset α) : Prop :=
  ∀ c ∈ C, ¬ ∀ a ∈ c.1, (a ∈ A ↔ a ∈ c.2 ∨ a ∈ Q)

noncomputable def family (E : Finset α) (C : Finset (Finset α × Finset α))
    (Q : Finset α) : Finset (Finset α) := by
  classical
  exact E.powerset.filter (Avoid C Q)

omit [DecidableEq α] in
theorem mem_family : A ∈ family E C Q ↔ A ⊆ E ∧ Avoid C Q A := by
  classical
  simp [family]

private theorem fixed (h : Avoid C Q A) (he : e ∉ A) : Avoid C (insert e Q) A := by
  intro c hc h'
  apply h c hc
  intro a ha
  have := h' a ha
  by_cases eq : a = e
  · subst a
    simp [he] at this
  · simpa [eq] using this

private theorem drop (h : Avoid C Q A) : Avoid C (insert e Q) (A.erase e) := by
  intro c hc h'
  apply h c hc
  intro a ha
  have := h' a ha
  by_cases eq : a = e
  · subst a
    simp at this
  · simpa [eq] using this

private theorem lift (h : Avoid C Q A) (h' : Avoid C Q (A.erase e)) :
    Avoid C (insert e Q) A := by
  intro c hc hh
  by_cases bit : e ∈ c.2 ∨ e ∈ Q
  · apply h c hc
    intro a ha
    have := hh a ha
    by_cases eq : a = e
    · subst a
      exact iff_of_true (this.mpr (Or.inr (mem_insert_self _ _))) bit
    · simpa [eq] using this
  · apply h' c hc
    intro a ha
    have := hh a ha
    by_cases eq : a = e
    · subst a
      simp [bit]
    · simpa [eq] using this

theorem force_one (E : Finset α) (C : Finset (Finset α × Finset α))
    (Q : Finset α) (e : α) :
    (family E C Q).card ≤ (family E C (insert e Q)).card := by
  classical
  let f (A : Finset α) := if Avoid C (insert e Q) A then A else A.erase e
  have inj : Set.InjOn f (↑(family E C Q)) := by
    intro A ha B hb eq
    obtain ⟨_, h⟩ := mem_family.mp ha
    obtain ⟨_, h'⟩ := mem_family.mp hb
    dsimp [f] at eq
    split at eq <;> split at eq
    · exact eq
    · rename_i _ hn
      exact (hn (lift h' (eq ▸ h))).elim
    · rename_i hn _
      exact (hn (lift h (eq.symm ▸ h'))).elim
    · rename_i hn hn'
      have he : e ∈ A := by_contra fun H => hn (fixed h H)
      have he' : e ∈ B := by_contra fun H => hn' (fixed h' H)
      simpa [he, he'] using congrArg (insert e) eq
  rw [← card_image_of_injOn inj]
  apply card_le_card
  intro S hs
  obtain ⟨A, ha, rfl⟩ := mem_image.mp hs
  obtain ⟨he, h⟩ := mem_family.mp ha
  apply mem_family.mpr
  dsimp [f]
  split
  · exact ⟨he, by assumption⟩
  · exact ⟨(erase_subset _ _).trans he, drop h⟩

def forests (E : Finset α) (C : Finset (Finset α × Finset α)) :=
  E.powerset.filter fun A => ∀ c ∈ C, ¬ c.1 ⊆ A

theorem orientations_le_forests (E : Finset α) (C : Finset (Finset α × Finset α)) :
    (family E C ∅).card ≤ (forests E C).card := by
  have step (Q : Finset α) : (family E C ∅).card ≤ (family E C Q).card := by
    induction Q using Finset.induction_on with
    | empty => exact le_rfl
    | @insert x S _ ih => exact ih.trans (force_one E C S x)
  refine (step E).trans (card_le_card ?_)
  intro A ha
  obtain ⟨sub, avoid⟩ := mem_family.mp ha
  refine mem_filter.mpr ⟨mem_powerset.mpr sub, ?_⟩
  intro c hc hsub
  apply avoid c hc
  intro x hx
  exact iff_of_true (hsub hx) (Or.inr (sub (hsub hx)))

end Erdos.P761
