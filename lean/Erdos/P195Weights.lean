import Erdos.P195Clock

/-! Discrete transport with three anchors. For b/d in (0,1), all weights
    at depth k are in units of 1 / (3^k d). -/
namespace Erdos.P195.Transport

def start (d b j : Int) : Int := if j%2 = 0 then 2*d-b else b

def arrive (w : Int → Int) (j : Int) : Int :=
  let u := 3*(j/2)
  if j%2 = 0 then 2*(w u + w (u-1)) else 2*w (u+1)

def left₁ (d b j : Int) : Int :=
  if j%4=0 then d else if j%4=1 then 0 else if j%4=2 then 3*d-2*b else 2*d-2*b

def left₂ (d b j : Int) : Int :=
  if j%8=0 then 7*d-4*b else if j%8=1 then 0 else if j%8=2 then 9*d-4*b
  else if j%8=3 then 2*d else if j%8=4 then 3*d else if j%8=5 then 4*d-4*b
  else if j%8=6 then 5*d else 6*d-4*b

def right₁ (d b j : Int) := 3*d-2*b-left₁ d b (j+1)
def right₂ (d b j : Int) := 9*d-4*b-left₂ d b (j+1)

structure Balance (w L D : Int → Int) (p unit period : Int) : Prop where
  sum : ∀ j, L j + p + D j = w j
  target : ∀ j, D j + L (j+1) = unit-p
  odd : 0 < p
  even : ∀ j, (j%period = 1 ∧ L j = 0 ∧ D j = 0) ∨
      (j%period ≠ 1 ∧ 0 < L j ∧ 0 < D j)

theorem first (d b : Int) (bp : 0 < b) (bd : b < d) :
    Balance (arrive (start d b)) (left₁ d b) (right₁ d b) (2*b) (3*d) 4 := by
  constructor
  · intro j
    have h : j%4=0 ∨ j%4=1 ∨ j%4=2 ∨ j%4=3 := by omega
    rcases h with h|h|h|h <;>
      simp (disch := omega) only [right₁, left₁, arrive, start, ite_eq_left, ite_eq_right] <;> omega
  · intro j
    unfold right₁
    omega
  · omega
  · intro j
    have h : j%4=0 ∨ j%4=1 ∨ j%4=2 ∨ j%4=3 := by omega
    rcases h with h|h|h|h <;>
      simp (disch := omega) only [right₁, left₁, ite_eq_left, ite_eq_right, true_and] <;> omega

theorem second (d b : Int) (bp : 0 < b) (bd : b < d) :
    Balance (arrive (arrive (start d b))) (left₂ d b) (right₂ d b) (4*b) (9*d) 8 := by
  constructor
  · intro j
    have h : j%8=0 ∨ j%8=1 ∨ j%8=2 ∨ j%8=3 ∨ j%8=4 ∨ j%8=5 ∨ j%8=6 ∨ j%8=7 := by omega
    rcases h with h|h|h|h|h|h|h|h <;>
      simp (disch := omega) only [right₂, left₂, arrive, start, ite_eq_left, ite_eq_right] <;> omega
  · intro j
    unfold right₂
    omega
  · omega
  · intro j
    have h : j%8=0 ∨ j%8=1 ∨ j%8=2 ∨ j%8=3 ∨ j%8=4 ∨ j%8=5 ∨ j%8=6 ∨ j%8=7 := by omega
    rcases h with h|h|h|h|h|h|h|h <;>
      simp (disch := omega) only [right₂, left₂, ite_eq_left, ite_eq_right, true_and] <;> omega

end Erdos.P195.Transport

namespace Erdos.P195.Transport

def Edge (L D : Int → Int) (p j z : Int) : Prop :=
  (z = 2*j-2 ∧ 0 < L j) ∨ (z = 2*j-1 ∧ 0 < p) ∨ (z = 2*j ∧ 0 < D j)

theorem Balance.neighbors {w L D : Int → Int} {p u q : Int}
    (h : Balance w L D p u q) (hq : q = 4 ∨ q = 8) (j : Int) :
    ∃ x y, Edge L D p j x ∧ Edge L D p (j+1) y ∧ x ≤ y ∧ y ≤ x+1 := by
  rcases h.even j with a|a
  · have b := h.even (j+1)
    have c := h.odd
    exact ⟨2*j-1,2*j,by unfold Edge; rcases hq with rfl|rfl <;> omega⟩
  rcases h.even (j+1) with b|b
  · have c := h.odd
    exact ⟨2*j,2*j+1,by unfold Edge; omega⟩
  · exact ⟨2*j,2*j,by unfold Edge; omega⟩

def shrink (j : Int) := (2*j+2)/3

theorem shrink_neighbors (j : Int) :
    shrink j ≤ shrink (j+1) ∧ shrink (j+1) ≤ shrink j + 1 ∧
    (shrink j = shrink (j+1) ↔ j%3=2) := by
  unfold shrink
  omega

end Erdos.P195.Transport
