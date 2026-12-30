module
public import Std

/-! An alternating response strategy on arbitrarily many disjoint pairs.
There is a single free representative of the pair opened by the opponent.
Other pairs are still intact. The owner of the central edge is on move. -/
@[expose] public section
namespace Erdos.P778.Strategy

variable {α : Type}

def give (M : α → Prop) (u : α) : α → Prop := fun v => v = u ∨ M v
def del (F : α → Prop) (u : α) : α → Prop := fun v => F v ∧ v ≠ u

/-- A finite certificate for winning before or on the last turn of the owner.
A goal should be monotone in the owner's set. -/
inductive Win (goal : (α → Prop) → Prop) : (α → Prop) → (α → Prop) → Prop
  | last {M F : α → Prop} (u : α) (hu : F u) (done : goal (give M u)) : Win goal M F
  | turn {M F : α → Prop} (u v : α) (hu : F u) (hv : del F u v)
      (reply : ∀ w, del F u w → Win goal (give M u) (del (del F u) w)) : Win goal M F

def uses (a : α) (p : α × α) := a = p.1 ∨ a = p.2

/-- A list with disjoint endpoints, none equal to y. -/
def clear (y : α) : List (α × α) → Prop
  | [] => True
  | (u,v) :: ps => u ≠ v ∧ y ≠ u ∧ y ≠ v ∧
      (∀ p ∈ ps, ¬ uses u p ∧ ¬ uses v p) ∧ clear y ps

theorem forcePairs {goal : (α → Prop) → Prop} {M F : α → Prop} {y : α}
    (ps : List (α × α)) (h : clear y ps) (hy : F y)
    (hf : ∀ p ∈ ps, F p.1 ∧ F p.2)
    (both : ∀ p ∈ ps, ∀ S : α → Prop, S p.1 → S p.2 → goal S)
    (all : ∀ S : α → Prop, (∀ a, M a → S a) → S y → (∀ p ∈ ps, S p.1) → goal S) :
    Win goal M F := by
  induction ps generalizing M F with
  | nil =>
    exact .last y hy (all _ (fun _ a => Or.inr a) (Or.inl rfl) (by simp))
  | cons p ps ih =>
    rcases p with ⟨u,v⟩
    obtain ⟨huv, hyu, hyv, hps, hc⟩ := h
    obtain ⟨hu, hv⟩ := hf (u,v) (by simp)
    refine .turn u v hu ⟨hv, Ne.symm huv⟩ ?_
    intro w hw
    by_cases hwv : w = v
    · subst w
      refine ih hc ⟨⟨hy,hyu⟩,hyv⟩ ?_ ?_ ?_
      · intro p hp
        obtain ⟨ha,hb⟩ := hf p (List.mem_cons_of_mem _ hp)
        obtain ⟨h1,h2⟩ := hps p hp
        exact ⟨⟨⟨ha,fun e => h1 (.inl e.symm)⟩,fun e => h2 (.inl e.symm)⟩,
               ⟨⟨hb,fun e => h1 (.inr e.symm)⟩,fun e => h2 (.inr e.symm)⟩⟩
      · exact fun p hp => both p (List.mem_cons_of_mem _ hp)
      · intro S hS hyS ht
        apply all S (fun a ha => hS a (.inr ha)) hyS
        intro p hp
        rcases List.mem_cons.mp hp with rfl | hp
        · exact hS u (.inl rfl)
        · exact ht p hp
    · exact .last v ⟨⟨hv, Ne.symm huv⟩, Ne.symm hwv⟩
        (both (u,v) (by simp) _ (.inr (.inl rfl)) (.inl rfl))

end Erdos.P778.Strategy
