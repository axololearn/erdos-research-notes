module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! Local truncations of periodic gap sequences for #839. -/
@[expose] public section
namespace Erdos.P839.Mesh
open Finset

theorem repeatSum (f : ℕ → ℤ) (d t : ℕ)
    (period : ∀ j, j+d < t*d → f (j+d) = f j) :
    (∑ j ∈ range (t*d), f j) = t * ∑ j ∈ range d, f j := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Nat.succ_mul] at period ⊢
    have prev := ih (fun j hj => period j (by omega))
    rw [Nat.add_comm, sum_range_add, add_comm]
    have shift : (∑ j ∈ range (t*d), f (d+j)) = ∑ j ∈ range (t*d), f j := by
      refine sum_congr rfl ?_
      intro j hj
      rw [Nat.add_comm]
      have := mem_range.mp hj
      exact period j (by omega)
    rw [shift, prev]
    push_cast
    ring

def marks (a : ℤ → ℤ) (i : ℤ) (j : ℕ) : ℤ :=
  a (i+j+1) + a (i-j-1)

def centered (a : ℤ → ℤ) (i : ℤ) (h : ℕ) : ℤ :=
  a i + ∑ j ∈ range h, marks a i j

theorem localSum (a : ℤ → ℤ) (i T : ℤ) (d t : ℕ)
    (step : ∀ j : ℤ, i - (t*d : ℕ) ≤ j → j + d ≤ i + (t*d : ℕ) →
      a (j+d) = a j + T) :
    centered a i (t*d) = a i + t * ∑ j ∈ range d, marks a i j := by
  unfold centered
  congr 1
  apply repeatSum
  intro j hj
  have right := step (i+j+1) (by omega) (by omega)
  have left := step (i-(j+d : ℕ)-1) (by omega) (by omega)
  rw [show i-(j+d : ℕ)-1+d = i-j-1 by omega] at left
  unfold marks
  rw [show i+(j+d : ℕ)+1 = i+j+1+d by omega, right,left]
  ring

def anchor (a : ℤ → ℤ) (i : ℤ) (d : ℕ) : ℤ :=
  ∑ j ∈ range d, marks a i j

theorem forbidden (a : ℤ → ℤ) (i T b y : ℤ) (d t : ℕ)
    (positive : 0 < d)
    (step : ∀ j : ℤ, i - (t*d : ℕ) ≤ j → j + d ≤ i + (t*d : ℕ) →
      a (j+d) = a j + T)
    (offset : anchor a i d = 2*d*a i + b)
    (adm : centered a i (t*d) ≠ y) :
    2*d*y+b ≠ (1+2*d*t) * (2*d*a i+b) := by
  rw [localSum a i T d t step] at adm
  change a i + t * anchor a i d ≠ y at adm
  rw [offset] at adm
  intro eq
  apply adm
  apply mul_left_cancel₀ (show (2:ℤ)*d ≠ 0 by omega)
  linarith

end Erdos.P839.Mesh
