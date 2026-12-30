module
public import Mathlib.Data.Fintype.Card

/-! Coding bounded downsets of a triangle and their use with the order on
the X pairs. The geometric hypotheses of the application are external. -/
@[expose] public section
namespace Erdos.P107.Shapes

abbrev Shape := Fin 4 × Fin 3 × Fin 2
abbrev h (s : Shape) : ℕ := s.1.val
abbrev short (s : Shape) : Prop := s.2.2.val = 0
abbrev ok (s : Shape) : Prop :=
  s.2.2.val ≤ s.2.1.val ∧ s.2.1.val ≤ s.1.val

def idx (s : Shape) : ℕ :=
  (if h s = 0 then 0 else if h s = 1 then 1 else if h s = 2 then 4 else 9)
  + (2 * s.2.1.val - 1 + s.2.2.val)
def small (s : Shape) : ℕ :=
  (if h s = 0 then 0 else if h s = 1 then 1 else 3) + s.2.1.val

set_option maxHeartbeats 4000000 in
theorem bounds :
    ∀ s : Shape, ok s → idx s < 14 ∧ (h s ≤ 2 → idx s < 9 ∧ small s < 6)
      ∧ (h s ≤ 1 → idx s < 4) := by
  intro s hs
  unfold ok at hs
  unfold idx small h
  split_ifs <;> omega

set_option maxHeartbeats 6000000 in
theorem unique :
    ∀ s t : Shape, ok s → ok t → idx s = idx t → s = t := by
  rintro ⟨a,b,c⟩ ⟨u,v,w⟩ hs ht e
  simp only [idx, h, ok] at *
  split_ifs at e <;> (congr 1 <;> first | omega | congr 1 <;> omega)

set_option maxHeartbeats 6000000 in
theorem unique_small :
    ∀ s t : Shape, ok s → ok t → h s ≤ 2 → h t ≤ 2 → short s → short t →
      small s = small t → s = t := by
  rintro ⟨a,b,c⟩ ⟨u,v,w⟩ hs ht hu hv hc hw e
  simp only [small, h, ok, short] at *
  split_ifs at e <;> (congr 1 <;> first | omega | congr 1 <;> omega)

variable {α : Type} [Fintype α]
  (D : α → Shape) (X : α → α → Prop) (valid : ∀ i, ok (D i))
  (same : ∀ i j, D i = D j → i = j ∨ X i j ∨ X j i)
include valid same

theorem two_before (A : α → ℕ) (limits : ∀ i, 1 ≤ A i ∧ A i ≤ 2 ∧ h (D i) ≤ A i)
    (down : ∀ i j, X i j → A j < A i) : Fintype.card α ≤ 13 := by
  let f (i : α) : Fin 13 := ⟨if A i = 1 then idx (D i) else 4 + idx (D i), by
    have b := bounds _ (valid i)
    have a := limits i
    split <;> omega⟩
  have inj : Function.Injective f := by
    intro i j he
    have hh := congrArg Fin.val he
    simp only [f] at hh
    have ai := limits i
    have aj := limits j
    have bi := bounds _ (valid i)
    have bj := bounds _ (valid j)
    have eq : idx (D i) = idx (D j) ∧ A i = A j := by
      split_ifs at hh <;> omega
    rcases same i j (unique _ _ (valid i) (valid j) eq.1) with e | x | x
    · exact e
    · have := down i j x
      omega
    · have := down j i x
      omega
  simpa using Fintype.card_le_of_injective f inj

theorem one_before (A : α → ℕ) (limits : ∀ i, 1 ≤ A i ∧ A i ≤ 3 ∧ h (D i) ≤ A i)
    (down : ∀ i j, X i j → A j < A i) : Fintype.card α ≤ 27 := by
  let f (i : α) : Fin 27 := ⟨if A i = 1 then idx (D i) else if A i = 2 then 4 + idx (D i) else 13 + idx (D i), by
    have b := bounds _ (valid i)
    have a := limits i
    split_ifs <;> omega⟩
  have inj : Function.Injective f := by
    intro i j he
    have hh := congrArg Fin.val he
    simp only [f] at hh
    have ai := limits i
    have aj := limits j
    have bi := bounds _ (valid i)
    have bj := bounds _ (valid j)
    have eq : idx (D i) = idx (D j) ∧ A i = A j := by
      split_ifs at hh <;> omega
    rcases same i j (unique _ _ (valid i) (valid j) eq.1) with e | x | x
    · exact e
    · have := down i j x
      omega
    · have := down j i x
      omega
  simpa using Fintype.card_le_of_injective f inj

theorem central (L : α → Bool)
    (sep : ∀ i j, X i j → L i = true ∧ L j = false ∧ short (D i) ∧ h (D j) ≤ 2) :
    Fintype.card α ≤ 20 := by
  let extra (i : α) : Prop := L i = false ∧ short (D i) ∧ h (D i) ≤ 2
  let : DecidablePred extra := fun i => by unfold extra short; infer_instance
  let f (i : α) : Fin 20 := ⟨if extra i then 14 + small (D i) else idx (D i), by
    have b := bounds _ (valid i)
    split
    · rename_i e
      have : h (D i) ≤ 2 := e.2.2
      omega
    · omega⟩
  have different (i j : α) (x : X i j) (e : D i = D j) : ¬ extra i ∧ extra j := by
    obtain ⟨a,b,c,d⟩ := sep i j x
    exact ⟨fun k => Bool.noConfusion (a.symm.trans k.1), b, e ▸ c, d⟩
  have inj : Function.Injective f := by
    intro i j he
    have hh := congrArg Fin.val he
    simp only [f] at hh
    have bi := bounds _ (valid i)
    have bj := bounds _ (valid j)
    have sub : D i = D j ∧ (extra i ↔ extra j) := by
      split_ifs at hh with a b
      · exact ⟨unique_small _ _ (valid i) (valid j) a.2.2 b.2.2 a.2.1 b.2.1 (by omega),
          iff_of_true a b⟩
      · omega
      · omega
      · exact ⟨unique _ _ (valid i) (valid j) hh, iff_of_false (by assumption) (by assumption)⟩
    rcases same i j sub.1 with e | x | x
    · exact e
    · obtain ⟨a,b⟩ := different i j x sub.1
      exact (a (sub.2.mpr b)).elim
    · obtain ⟨a,b⟩ := different j i x sub.1.symm
      exact (a (sub.2.mp b)).elim
  simpa using Fintype.card_le_of_injective f inj

end Erdos.P107.Shapes
