module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Lattice.Union

/-! Local disagreement witnesses for the common-colour paths and
the degree accounting in the first-separation argument. -/
@[expose] public section
namespace Erdos.P810.Centers
variable {V C : Type}

structure Matrix (E : V → V → C → Prop) : Prop where
  left : ∀ {x y z c}, E x y c → E x z c → y=z
  right : ∀ {x y z c}, E x z c → E y z c → x=y
  rainbow : ∀ {x y u w c a b}, x ≠ u → y ≠ w →
      E x y c → E u w c → E x w a → E u y b → False

variable {E : V → V → C → Prop}

def cell (E : V → V → C → Prop) (x y : V) : Prop := ∃ c, E x y c

def forward (E : V → V → C → Prop) (c : C) (i j : V) : Prop :=
  ∃ z, E i z c ∧ cell E j z

def backward (E : V → V → C → Prop) (c : C) (i j : V) : Prop :=
  ∃ x, cell E x i ∧ E x j c

theorem disagreement (h : Matrix E) {x y z w : V} {c : C}
    (ha : E x y c) (hb : E y z c) (hc : cell E x w) (hd : cell E w z)
    (neq : y ≠ w) : forward E c y w ∧ ¬ backward E c y w := by
  refine ⟨⟨z,hb,hd⟩,?_⟩
  rintro ⟨u,⟨b,hb'⟩,hu⟩
  obtain ⟨a,ha'⟩ := hc
  have ne : x ≠ u := by
    rintro rfl
    exact neq (h.left ha hu)
  exact h.rainbow ne neq ha hu ha' hb'

theorem recover (h : Matrix E) {x x' y z z' : V} {c : C}
    (ha : E x y c) (hb : E y z c) (ha' : E x' y c) (hb' : E y z' c) :
    x=x' ∧ z=z' := ⟨h.right ha ha',h.left hb hb'⟩

theorem induced {T : V → Prop} {y w x z : V} (hw : T w) (hne : y ≠ w)
    (kept : ∀ v, T v → y ≠ v → cell E x v → cell E v z → False)
    (hx : ∃ a, E x w a) (hz : ∃ b, E w z b) : False :=
  kept w hw hne hx hz

open Finset

/-- X and Y here encode memberships, before complementing the second bit. -/
theorem distance [DecidableEq V] (T X Y : Finset V) (hx : X ⊆ T)
    (hy : Y ⊆ T) (i : V) (hi : i ∈ X ∩ Y) :
    ((X ∩ Y).card + (T \ (X ∪ Y)).card) + X.card + Y.card =
       2 + T.card + 2*((X ∩ Y).erase i).card := by
  have hsub : X ∪ Y ⊆ T := union_subset hx hy
  have hh := card_sdiff_add_card_eq_card hsub
  have hu := card_union_add_card_inter X Y
  have he := card_erase_add_one hi
  omega

end Erdos.P810.Centers
