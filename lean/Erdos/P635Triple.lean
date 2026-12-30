module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Nat.Basic

/-! An obstruction to restricting a fractional cover to consecutive triples.
    This is not a counterexample to Erdős 635. -/
@[expose] public section
namespace Erdos.P635

def centers : List ℕ := [168,196,216,252,264,280,308,312,324,336,360,364,
  408,432,440,476,520,528,612,624,680]

def slots : List ℕ := [147,189,231,243,245,273,297,315,351,357,
  385,405,455,459,495,561,585,595,663,765]

theorem sizes : centers.Nodup ∧ slots.Nodup ∧ centers.length = 21 ∧
    slots.length = 20 ∧ (∀ y ∈ centers, y % 2 = 0 ∧ 0 < y ∧ y ≤ 680) ∧
    (∀ z ∈ slots, z % 2 = 1 ∧ z ≤ 765) := by decide +kernel

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 8000 in
theorem check_steps : ∀ y ∈ centers, ∀ d : Fin 681,
    20 ≤ d.val → d.val % 2 = 1 → y % d.val = 0 →
    y - d.val ∈ slots ∧ y + d.val ∈ slots ∧ y + 2*d.val ∉ centers := by
  decide +kernel

theorem odd_steps {y d : ℕ} (hy : y ∈ centers) (hd : 20 ≤ d)
    (ho : d % 2 = 1) (h : d ∣ y) :
    y-d ∈ slots ∧ y+d ∈ slots ∧ y+2*d ∉ centers := by
  obtain ⟨_,hp,hu⟩ := sizes.2.2.2.2.1 y hy
  have bound := Nat.le_of_dvd hp h
  exact check_steps y hy ⟨d,by omega⟩ hd ho (Nat.mod_eq_zero_of_dvd h)

theorem conflict : 168 ∈ centers ∧ 196 ∈ centers ∧ 20 ≤ (196 - 168 : ℕ)
    ∧ (196 - 168 : ℕ) ∣ 196 := by decide +kernel

end Erdos.P635
