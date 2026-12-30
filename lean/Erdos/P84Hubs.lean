module
public import Mathlib.Data.Set.Basic

@[expose] public section
namespace Erdos.P84.Hubs

theorem strips (a b c d α β : ℕ)
    (ha : α ≤ 1) (hb : β ≤ 1) (hab : a < b) (hbc : b < c) (hcd : c < d) :
    2*a+α < 2*b+β ∧ 2*b+β < 2*c+β ∧ 2*c+β < 2*d+α ∧
    4 + (2*b+β-(2*a+α)) + (2*d+α-(2*c+β)) =
      2 * (1 + (b-a) + (d-c)) + 2 := by omega

variable {ι : Type*}

/-- C and R hold the sets of local cycle and route lengths. -/
structure Data (ι : Type*) where
  C : ι → Set ℕ
  R : ι → Set ℕ
  even : ∀ i z, z ∈ C i → z % 2 = 0
  uniform : ∀ i x y, x ∈ R i → y ∈ R i → x % 2 = y % 2

namespace Data
variable (D : Data ι)

def lengths : Set ℕ :=
  {z | (∃ i, z ∈ D.C i) ∨
    ∃ i j x y, i ≠ j ∧ x ∈ D.R i ∧ y ∈ D.R j ∧ z = x + y}

def color (p : ℕ) : Set ℕ := {x | x % 2 = p ∧ ∃ i, x ∈ D.R i}

theorem odd (p z : ℕ) (hp : p ≤ 1) (hz : z % 2 = 1) :
    z ∈ D.lengths ↔ ∃ x ∈ D.color p, ∃ y ∈ D.color (1-p), z = x+y := by
  constructor
  · rintro (⟨i,hi⟩ | ⟨i,j,x,y,_,hx,hy,hz'⟩)
    · have := D.even i z hi
      omega
    by_cases h : x % 2 = p
    · exact ⟨x,⟨h,i,hx⟩,y,⟨by omega,j,hy⟩,hz'⟩
    exact ⟨y,⟨by omega,j,hy⟩,x,⟨by omega,i,hx⟩,by omega⟩
  rintro ⟨x,⟨hxp,i,hx⟩,y,⟨hyp,j,hy⟩,h⟩
  refine Or.inr ⟨i,j,x,y,?_,hx,hy,h⟩
  rintro rfl
  have := D.uniform i x y hx hy
  omega

def aux (d : ι) (p : ℕ) : Set ℕ :=
  {x | x % 2 = p ∧ ∃ i, i ≠ d ∧ x ∈ D.R i}

variable (d : ι) (p : ℕ)

theorem odd_split (hp : p ≤ 1) (hd : ∀ x ∈ D.R d, x % 2 = p)
    (z : ℕ) (hz : z % 2 = 1) :
    z ∈ D.lengths ↔ ∃ x ∈ D.R d ∪ D.aux d p, ∃ y ∈ D.aux d (1-p), z = x+y := by
  rw [D.odd p z hp hz]
  constructor
  · rintro ⟨x,⟨hxp,i,hx⟩,y,⟨hyp,j,hy⟩,h⟩
    refine ⟨x,?_,y,⟨hyp,j,?_,hy⟩,h⟩
    · by_cases hi : i = d
      · exact Or.inl (hi ▸ hx)
      exact Or.inr ⟨hxp,i,hi,hx⟩
    rintro rfl
    have := hd y hy
    omega
  rintro ⟨x,hx,y,⟨hyp,j,_,hy⟩,h⟩
  refine ⟨x,?_,y,⟨hyp,j,hy⟩,h⟩
  rcases hx with hxd | ⟨hxp,i,_,hi⟩
  · exact ⟨hd x hxd,d,hxd⟩
  exact ⟨hxp,i,hi⟩

theorem large_even (hd : ∀ x ∈ D.R d, x % 2 = p)
    (B : ℕ) (hc : ∀ i, i ≠ d → ∀ z ∈ D.C i, z ≤ 2*B)
    (hr : ∀ i j, i ≠ d → j ≠ d → i ≠ j → ∀ x ∈ D.R i, ∀ y ∈ D.R j, x+y ≤ 2*B)
    (z : ℕ) (hz : z % 2 = 0) (hb : 2*B < z) :
    z ∈ D.lengths ↔ z ∈ D.C d ∨ ∃ x ∈ D.R d, ∃ y ∈ D.aux d p, z = x+y := by
  constructor
  · rintro (⟨i,hi⟩ | ⟨i,j,x,y,hij,hx,hy,hz'⟩)
    · by_cases h : i = d
      · exact Or.inl (h ▸ hi)
      exact (Nat.not_le.mpr hb (hc i h z hi)).elim
    right
    by_cases h : i = d
    · subst i
      have := hd x hx
      exact ⟨x,hx,y,⟨by omega,j,Ne.symm hij,hy⟩,hz'⟩
    by_cases k : j = d
    · subst j
      have := hd y hy
      exact ⟨y,hy,x,⟨by omega,i,h,hx⟩,by omega⟩
    have h1 := hr i j h k hij x hx y hy
    omega
  rintro (hc' | ⟨x,hx,y,⟨_,j,hj,hy⟩,h⟩)
  · exact Or.inl ⟨d,hc'⟩
  exact Or.inr ⟨d,j,x,y,Ne.symm hj,hx,hy,h⟩

structure Dominates (B : ℕ) : Prop where
  smallC : ∀ i, i ≠ d → ∀ z ∈ D.C i, z ≤ 2*B
  smallR : ∀ i j, i ≠ d → j ≠ d → i ≠ j → ∀ x ∈ D.R i, ∀ y ∈ D.R j, x+y ≤ 2*B
  parity : ∀ x ∈ D.R d, x % 2 = p
  low : ∀ z, 4 ≤ z → z ≤ 2*B → z % 2 = 0 → z ∈ D.lengths
  simple : ∀ z ∈ D.lengths, 3 ≤ z

theorem determined {κ : Type*} (E : Data κ) (e : κ) (B : ℕ) (hp : p ≤ 1)
    (hd : D.Dominates d p B) (he : E.Dominates e p B)
    (hc : D.C d = E.C e) (hr : D.R d = E.R e)
    (hs : D.aux d p = E.aux e p) (ht : D.aux d (1-p) = E.aux e (1-p)) :
    D.lengths = E.lengths := by
  ext z
  by_cases hz : z % 2 = 1
  · rw [D.odd_split d p hp hd.parity z hz, E.odd_split e p hp he.parity z hz, hr,hs,ht]
  have hz' : z % 2 = 0 := by omega
  by_cases hb : 2*B < z
  · rw [D.large_even d p hd.parity B hd.smallC hd.smallR z hz' hb,
      E.large_even e p he.parity B he.smallC he.smallR z hz' hb,hc,hr,hs]
  constructor
  · intro h
    have := hd.simple z h
    exact he.low z (by omega) (by omega) hz'
  intro h
  have := he.simple z h
  exact hd.low z (by omega) (by omega) hz'

end Data
end Erdos.P84.Hubs


namespace Erdos.P84.Hubs.Data
variable {ι : Type*} (D : Data ι)

theorem budget (d : ι) (cost : ι → ℕ) (q : ℕ)
    (hc : ∀ i, i ≠ d → ∀ z ∈ D.C i, z ≤ cost i + 2)
    (hr : ∀ i, i ≠ d → ∀ x ∈ D.R i, x ≤ cost i + 1)
    (one : ∀ i, i ≠ d → cost i ≤ q)
    (two : ∀ i j, i ≠ d → j ≠ d → i ≠ j → cost i + cost j ≤ q) :
    (∀ i, i ≠ d → ∀ z ∈ D.C i, z ≤ 2*(q/2+2)) ∧
    (∀ i j, i ≠ d → j ≠ d → i ≠ j → ∀ x ∈ D.R i, ∀ y ∈ D.R j, x+y ≤ 2*(q/2+2)) := by
  constructor
  · intro i hi z hz
    have := hc i hi z hz
    have := one i hi
    omega
  intro i j hi hj hij x hx y hy
  have := two i j hi hj hij
  have := hr i hi x hx
  have := hr j hj y hy
  omega

end Erdos.P84.Hubs.Data
