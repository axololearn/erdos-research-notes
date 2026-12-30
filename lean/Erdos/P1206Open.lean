module
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith

/-! Consequences of the absence of short Berge cycles for a single update. -/
@[expose] public section
namespace Erdos.P1206Open
open Finset
variable {V E : Type*} {R : E → V → Prop}

def adj (R : E → V → Prop) (v x : V) := ∃ e, R e v ∧ R e x

structure Sparse (R : E → V → Prop) : Prop where
  linear : ∀ {e f u v}, e ≠ f → R e u → R f u → R e v → R f v → u = v
  three : ∀ {e f g v x y}, e ≠ f → e ≠ g → f ≠ g →
    v ≠ x → v ≠ y → x ≠ y →
    R e v → R e x → R f x → R f y → R g y → R g v → False
  four : ∀ {e f g h v x y z}, e ≠ f → e ≠ g → e ≠ h → f ≠ g → f ≠ h → g ≠ h →
    v ≠ x → v ≠ y → v ≠ z → x ≠ y → x ≠ z → y ≠ z →
    R e v → R e x → R f x → R f y → R g y → R g z → R h z → R h v → False

theorem adjacent {v x z : V} {f : E} (s : Sparse R)
    (vx : v ≠ x) (vz : v ≠ z) (xz : x ≠ z)
    (a : adj R v x) (b : adj R v z) (fx : R f x) (fz : R f z) : R f v := by
  obtain ⟨e, ev, ex⟩ := a
  obtain ⟨g, gv, gz⟩ := b
  by_contra h
  have ef : e ≠ f := fun t => h (t ▸ ev)
  have fg : f ≠ g := fun t => h (t.symm ▸ gv)
  have eg : e ≠ g := by
    intro t
    subst g
    exact xz (s.linear ef ex fx gz fz)
  exact s.three ef eg fg vx vz xz ev ex fx fz gz gv

theorem outside {v y x z : V} (s : Sparse R) (miss : ¬adj R v y)
    (vx : v ≠ x) (vz : v ≠ z) (vy : v ≠ y)
    (a : adj R v x) (b : adj R v z) (c : adj R x y) (d : adj R z y) : x = z := by
  have xy : x ≠ y := fun t => miss (t ▸ a)
  have yz : y ≠ z := fun t => miss (t.symm ▸ b)
  obtain ⟨e, ev, ex⟩ := a
  obtain ⟨f, fx, fy⟩ := c
  obtain ⟨g, gz, gy⟩ := d
  obtain ⟨h, hv, hz⟩ := b
  have ef : e ≠ f := fun t => miss ⟨f, t ▸ ev, fy⟩
  have eg : e ≠ g := fun t => miss ⟨g, t ▸ ev, gy⟩
  have fh : f ≠ h := fun t => miss ⟨f, t.symm ▸ hv, fy⟩
  have gh : g ≠ h := fun t => miss ⟨g, t.symm ▸ hv, gy⟩
  by_contra xz
  by_cases eh : e = h
  · subst h
    by_cases fg : f = g
    · subst g
      exact xz (s.linear ef ex fx hz gz)
    exact s.three ef eg fg (Ne.symm xz) yz.symm xy hz ex fx fy gy gz
  by_cases fg : f = g
  · subst g
    exact s.three ef eh fh vx vz xz ev ex fx gz hz hv
  exact s.four ef eg eh fg fh gh vx vy vz xy xz yz ev ex fx fy gy gz hz hv

def closes (R : E → V → Prop) (chosen : V → Prop) (y x : V) :=
  ∃ e, R e x ∧ R e y ∧ ∀ v, R e v → v ≠ x → v ≠ y → chosen v

theorem single_update {v y x z : V} {chosen : V → Prop} (s : Sparse R)
    (hv : ¬chosen v) (vy : v ≠ y) (vx : v ≠ x) (vz : v ≠ z)
    (a : adj R v x) (b : adj R v z)
    (cx : x = y ∨ closes R chosen y x) (cz : z = y ∨ closes R chosen y z) :
    x = z := by
  by_cases hit : adj R v y
  · have eq (u : V) (vu : v ≠ u) (near : adj R v u)
        (d : u = y ∨ closes R chosen y u) : u = y := by
      rcases d with d | ⟨f,fu,fy,c⟩
      · exact d
      by_contra ne
      exact hv (c v (adjacent s vu vy ne near hit fu fy) vu vy)
    exact (eq x vx a cx).trans (eq z vz b cz).symm
  rcases cx with d | ⟨f,fx,fy,_⟩
  · exact (hit (d ▸ a)).elim
  rcases cz with d | ⟨g,gz,gy,_⟩
  · exact (hit (d ▸ b)).elim
  exact outside s hit vx vz vy a b ⟨f,fx,fy⟩ ⟨g,gz,gy⟩

end Erdos.P1206Open
