module
public import Mathlib.Data.Nat.Basic

/-! Exact subset sums for the seed 1155. The divisor list is explicit.
    The proof uses overlapping translations and linear arithmetic. -/
@[expose] public section
namespace Erdos.P470.Seed

def Has : List ℕ → ℕ → Prop
  | [], x => x = 0
  | d :: ds, x => Has ds x ∨ (d ≤ x ∧ Has ds (x-d))

def Profile (ds : List ℕ) (s : ℕ) : Prop :=
  ∀ x, Has ds x ↔ x ≤ s ∧ x ≠ 2 ∧ x+2 ≠ s

set_option maxHeartbeats 1000000 in
theorem base : Profile [7,5,3,1] 16 := by
  intro x
  simp only [Has]
  omega

theorem advance {ds : List ℕ} {s a : ℕ} (p : Profile ds s)
    (ha : 3 ≤ a) (hs : a+5 ≤ s) : Profile (a :: ds) (s+a) := by
  intro x
  rw [Has, p, p]
  omega

def proper : List ℕ := [385,231,165,105,77,55,35,33,21,15,11,7,5,3,1]

theorem seed : Profile proper 1149 := by
  exact (advance (advance (advance (advance (advance (advance (advance (advance (advance (advance (advance base
    (a := 11) (by decide) (by decide))
    (a := 15) (by decide) (by decide))
    (a := 21) (by decide) (by decide))
    (a := 33) (by decide) (by decide))
    (a := 35) (by decide) (by decide))
    (a := 55) (by decide) (by decide))
    (a := 77) (by decide) (by decide))
    (a := 105) (by decide) (by decide))
    (a := 165) (by decide) (by decide))
    (a := 231) (by decide) (by decide))
    (a := 385) (by decide) (by decide))

theorem multiples (r : ℕ) :
    Has (1155 :: proper) (3*r) ↔ r ≤ 768 ∧ r ≠ 384 := by
  rw [Has, seed, seed]
  omega

theorem reserve {r k : ℕ} (hr : r ≤ 375) (hk : k ≤ 8 ∨ k = 385) :
    Has (1155 :: proper) (3*(r+k)) := by
  rw [multiples]
  omega

end Erdos.P470.Seed
