module
public import Erdos.P195Projection

/-! Deterministic mixed-sign implications for a block of reversed doubles. -/
@[expose] public section
namespace Erdos.P195.Relay
open Projection

def selected (T : Int → Nat) (t : Nat) (e y : Int) :=
  T (2*y-e) < T y ∧ T y ≤ t

theorem forcing {T : Int → Nat} (hi : Function.Injective T) (ha : Free T)
    {t : Nat} {e x h : Int} (a : selected T t e x)
    (b : selected T t e (x+h)) (fall : T (x+h) < T x)
    (late : t < T (e-2*h)) :
    T (2*x+(2*h-e)) < T x ∧ T (-(x+2*(2*h-e))) < T (e-2*h) := by
  have h₁ : T (2*x+(2*h-e)) < T x := by
    rw [show 2*x+(2*h-e)=2*(x+h)-e by omega]
    exact lt_trans b.1 fall
  have h₂ := fourth hi ha _ _ _ h₁ (lt_of_le_of_lt a.2 late) (by omega)
  rw [show 2*(e-2*h)-x= -(x+2*(2*h-e)) by omega] at h₂
  exact ⟨h₁,h₂⟩

theorem relay {T : Int → Nat} (hi : Function.Injective T) (ha : Free T)
    {t : Nat} {e x h : Int} (hh : 0 < h) (a : selected T t e x)
    (b : selected T t e (x+h)) (c : selected T t e (x+2*h))
    (d : selected T t e (x+3*h)) :
    T (e-2*h) ≤ t ∨ ∃ y ∈ ({x,x+h,x+2*h} : Finset Int), selected T t e y ∧
       T (2*y+(2*h-e)) < T y ∧ T (-(y+2*(2*h-e))) < T (e-2*h) := by
  by_cases old : T (e-2*h) ≤ t
  · exact Or.inl old
  right
  have late := lt_of_not_ge old
  have neq (u v : Int) (hne : u ≠ v) : T u ≠ T v := fun e => hne (hi e)
  rcases lt_or_gt_of_ne (neq x (x+h) (by omega)) with e₁|e₁
  · rcases lt_or_gt_of_ne (neq (x+h) (x+2*h) (by omega)) with e₂|e₂
    · have fall := ha x h (by omega) e₁ e₂
      have ne := neq (x+2*h) (x+3*h) (by omega)
      refine ⟨x+2*h,by simp,c,forcing hi ha c ?_ ?_ late⟩
      · rwa [show x+2*h+h=x+3*h by omega]
      · rw [show x+2*h+h=x+3*h by omega]
        omega
    · refine ⟨x+h,by simp,b,forcing hi ha b ?_ ?_ late⟩
      · rwa [show x+h+h=x+2*h by omega]
      · rwa [show x+h+h=x+2*h by omega]
  · exact ⟨x,by simp,a,forcing hi ha a b e₁ late⟩

end Erdos.P195.Relay
