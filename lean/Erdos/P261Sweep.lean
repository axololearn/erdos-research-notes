module
public import Mathlib.Data.Int.Basic

/-! Update of integer remainder and signed interior state in the two sweeps.
k is the incoming index, x is the previous remainder. -/
@[expose] public section
namespace Erdos.P261.Sweep

def remStep (k x : ℤ) (take : Bool) : ℤ := if take then 2*x-k else 2*x

def signed (k x : ℤ) : ℤ := 2*x-(k+2)

def interior (k x y : ℤ) : Prop :=
  (∃ d, y = remStep k x d) ∧ 1 ≤ y ∧ y ≤ k+1

theorem signs (k x : ℤ) (d : Bool) :
    signed k (remStep k x d) = 2*signed (k-1) x + (if d then -k else k) := by
  cases d <;> simp [signed, remStep] <;> omega

theorem exit_iff {k x : ℤ} (hx : 1 ≤ x) :
    (∃ d, remStep k x d = 0) ↔ signed (k-1) x = -1 := by
  simp [Bool.exists_bool, remStep, signed]
  omega

theorem next_iff {k x : ℤ} (hx : 1 ≤ x) (hk : x ≤ k) (y : ℤ) :
    interior k x y ↔
    (2*x ≤ k+1 ∧ y = 2*x) ∨ (k+1 ≤ 2*x ∧ y = 2*x-k) := by
  simp [interior, Bool.exists_bool, remStep]
  omega

theorem paired {k x y : ℤ} :
    interior k x y ↔ interior k (k+1-x) (k+2-y) := by
  simp [interior, Bool.exists_bool, remStep]
  omega

theorem interior_state {k x y : ℤ} (hx : 1 ≤ x) (hk : x ≤ k) :
    interior k x y ↔
    (signed (k-1) x ≤ 0 ∧ signed k y = 2*signed (k-1) x+k) ∨
    (0 ≤ signed (k-1) x ∧ signed k y = 2*signed (k-1) x-k) := by
  rw [next_iff hx hk]
  unfold signed
  omega

theorem abs_step {k x y : ℤ} (hx : 1 ≤ x) (hk : x ≤ k) (hy : interior k x y) :
    (signed k y).natAbs = (2*((signed (k-1) x).natAbs:ℤ) - k).natAbs := by
  rw [interior_state hx hk] at hy
  rcases hy with h|h <;> omega

theorem insertion {k u : ℤ} (hu : 0 ≤ u) (hk : u ≤ k-1) :
    k-2 < ((2*u-k).natAbs:ℤ) ↔ u = 0 := by omega

end Erdos.P261.Sweep
