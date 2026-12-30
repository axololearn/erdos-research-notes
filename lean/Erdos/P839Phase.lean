module
public import Mathlib.Data.Int.Basic
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! Finite witnesses for the shifts of the rational scale process in #839. -/
@[expose] public section
namespace Erdos.P839.Phase

def mark (u : ℤ) (xs : List ℤ) : ℤ := xs.sum - u

theorem shiftSum (xs : List ℤ) (t : ℤ) :
    (xs.map (fun z => z-t)).sum = xs.sum - xs.length * t := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
    push_cast
    ring

theorem shift (xs : List ℤ) (u t v : ℤ) :
    mark (u + v - xs.length*t) (xs.map (fun z => z-t)) =
      mark u xs - v := by
  unfold mark
  rw [shiftSum]
  ring

theorem avoid (xs : List ℤ) (u t v : ℤ) (target : ℤ → Prop)
    (old : ¬ target (mark u xs)) :
    ¬ target (mark (u + v - xs.length*t) (xs.map (fun z => z-t)) + v) := by
  rwa [shift, sub_add_cancel]

theorem composed (k l u v a b c : ℤ) :
    l * (u+b-k*a) + (v+c-l*b) = (l*u+v)+c-(l*k)*a := by
  ring

end Erdos.P839.Phase
