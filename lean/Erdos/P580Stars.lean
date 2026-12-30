module
public import Erdos.P580Urn

/-! Finite steps of the star embeddings. The constructions of the
tree order and of the reservoir remain in the written proof. -/
@[expose] public section
namespace Erdos.P580
open Finset

/-- With at most p absences per free position, the next centre can
be chosen when the number j of previous centres is small enough. -/
theorem star_next {α : Type} [DecidableEq α] (Z Y : Finset α)
    (N : α → Finset α) {w p a R j t : ℕ}
    (ht : 1 ≤ t) (hj : j + 2*t ≤ a)
    (length : a + 2*p ≤ w + 1) (room : p < 2*R)
    (rows : w ≤ #Y + p + j) (slots : #Z + 1 = R + t)
    (lost : ∀ v ∈ Z, #(Y.filter (fun y => v ∉ N y)) ≤ p) :
    ∃ y ∈ Y, t ≤ #(Z ∩ N y) := by
  by_contra h
  have bad : ∀ y ∈ Y, #(Z ∩ N y) < t := by
    intro y hy
    exact lt_of_not_ge (fun he => h ⟨y,hy,he⟩)
  have card := bad_rows Z Y N bad lost
  rw [show #Z + 1 - t = R by omega] at card
  have H₁ : 2*p + 2*t ≤ #Y + p + 1 := by omega
  have H₂ : 0 < R := by omega
  have H₃ := Nat.mul_le_mul_right R H₁
  have H₄ := Nat.mul_le_mul_right (t - 1) room.le
  have H₅ : t - 1 + 1 = t := by omega
  have H₆ := congrArg (fun z : ℕ => p*z) slots
  have H₇ := congrArg (fun z : ℕ => p*z) H₅
  have H₈ := congrArg (fun z : ℕ => R*z) H₅
  nlinarith only [card,H₃,H₄,H₆,H₇,H₈,H₂]

/-- The first failure forces the number of unplaced vertices on
the A side to fit the size limit of the reserve. -/
theorem star_remaining {α : Type} [DecidableEq α] (Z Y : Finset α)
    (N : α → Finset α) {k p a j t T l : ℕ}
    (pos : 0 < p) (first : t ≤ T) (used : l+j+T ≤ a)
    (rows : k ≤ #Y + p + j) (slots : #Z + 1 = p + t)
    (bad : ∀ y ∈ Y, #(Z ∩ N y) < t)
    (lost : ∀ v ∈ Z, #(Y.filter (fun y => v ∉ N y)) ≤ p) :
    k + 1 + l ≤ 2*p + a := by
  have card := bad_rows Z Y N bad lost
  rw [show #Z + 1 - t = p by omega] at card
  have := Nat.le_of_mul_le_mul_right card pos
  omega

/-- The ceiling parameters in the five-eighths theorem. -/
theorem star_ceiling {k a u p R : ℕ}
    (amin : 2*a ≤ k) (hu : u = (5*k+7)/8)
    (hp : p = (k+3)/4) (hr : R+a = u+1) :
    a + 2*p ≤ k + 1 ∧ p < 2*R := by omega

end Erdos.P580
