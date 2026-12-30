module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Range

/-! Additional forced labels that cannot be read off from the initial cone alone. -/
@[expose] public section
namespace Erdos.P195.Projection

def Free (t : Int → Nat) :=
  ∀ a h : Int, h ≠ 0 → t a < t (a+h) → t (a+h) < t (a+2*h) →
    ¬ t (a+2*h) < t (a+3*h)

theorem fourth {t : Int → Nat} (hi : Function.Injective t) (ha : Free t)
    (a b c : Int) (hab : t a < t b) (hbc : t b < t c) (hc : c = 2*b-a) :
    t (2*c-b) < t c := by
  have hn : b-a ≠ 0 := by
    intro e
    rw [show b = a by omega] at hab
    omega
  have h := ha a (b-a) hn
  rw [show a+(b-a)=b by omega, show a+2*(b-a)=c by omega,
    show a+3*(b-a)=2*c-b by omega] at h
  have neq : t c ≠ t (2*c-b) := fun e => by have := hi e; omega
  exact lt_of_le_of_ne (le_of_not_gt (h hab hbc)) (Ne.symm neq)

/-- Two paths through a common point force the orientation of the projected pair. -/
theorem projected {t : Int → Nat} (hi : Function.Injective t) (ha : Free t)
    (x w y : Int)
    (a : t (-2*y) < t (-y)) (b : t (-y) < t 0)
    (c : t (3*y-2*w) < t (2*y-w)) (d : t (2*y-w) < t y)
    (e : t (3*w-2*x) < t (2*w-x)) (f : t (2*w-x) < t w)
    (g : t (2*x-y) < t x) :
    t x < t w ∧ t w < t y ∧ t y < t 0 ∧ t (2*y-x) < t y := by
  have y0 := fourth hi ha _ _ _ a b (by omega)
  have wy := fourth hi ha _ _ _ c d (by omega)
  have xw := fourth hi ha _ _ _ e f (by omega)
  rw [show (2 : Int)*0- -y=y by omega] at y0
  rw [show 2*y-(2*y-w)=w by omega] at wy
  rw [show 2*w-(2*w-x)=x by omega] at xw
  exact ⟨xw,wy,y0,fourth hi ha _ _ _ g (lt_trans xw wy) (by omega)⟩

/-- Distinct projected values give a lower bound over and above a baseline F
    (prefix plus the known reachable labels). -/
theorem waiting {t : Int → Nat} (hi : Function.Injective t) (ha : Free t)
    (F H : Finset Int) (dis : Disjoint F H) (early : ∀ z ∈ F, t z < t 0)
    (w : Int) (witness : ∀ z ∈ H, ∃ x y : Int,
      z = 2*y-x ∧ t (-2*y) < t (-y) ∧ t (-y) < t 0 ∧
      t (3*y-2*w) < t (2*y-w) ∧ t (2*y-w) < t y ∧
      t (3*w-2*x) < t (2*w-x) ∧ t (2*w-x) < t w ∧ t (2*x-y) < t x) :
    F.card + H.card ≤ t 0 := by
  rw [← Finset.card_union_of_disjoint dis, ← Finset.card_range (t 0)]
  apply Finset.card_le_card_of_injOn t _ hi.injOn
  intro z hz
  apply Finset.mem_range.mpr
  rcases Finset.mem_union.mp hz with h | h
  · exact early z h
  · obtain ⟨x,y,rfl,a,b,c,d,e,f,g⟩ := witness z h
    obtain ⟨_,_,hy,hz⟩ := projected hi ha x w y a b c d e f g
    exact lt_trans hz hy

end Erdos.P195.Projection
