module
public import Erdos.P261
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Integer potential for common extensions of nonuniform fibers. -/
@[expose] public section
namespace Erdos.P261
open Finset

theorem classes (A a b : ℤ) (v : ℕ) (hv : v < 8)
    (h : A-a = (2:ℤ)^v*(2*b+1)) :
    let j := a+(v:ℤ)
    (A-j)%2 = 1 ∨ (A-j)%8 = 2 ∨ (A-j)%32 = 12 := by
  dsimp
  have : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 ∨ v=6 ∨ v=7 := by omega
  rcases this with h'|h'|h'|h'|h'|h'|h'|h' <;> subst v <;> norm_num at * <;> omega

def potential (J : Finset ℕ) (w : ℕ → ℕ) (x : ℕ) :=
  ∑ j ∈ J, w j * min x j

theorem clip (C : Finset ℕ) (f : ℕ → ℕ) (z j : ℕ)
    (mean : ∑ x ∈ C, f x = C.card * z) :
    ∑ x ∈ C, min (f x) j ≤ C.card * min z j := by
  rcases le_total z j with h|h
  · rw [min_eq_left h, ← mean]
    exact sum_le_sum fun x _ => min_le_left _ _
  · rw [min_eq_right h]
    have hb := sum_le_sum (s := C) fun x _ => min_le_right (f x) j
    simpa using hb

theorem strict_clip (C : Finset ℕ) (f : ℕ → ℕ) (z : ℕ)
    (mean : ∑ x ∈ C, f x = C.card * z) (change : ∃ x ∈ C, f x ≠ z) :
    ∑ x ∈ C, min (f x) z < C.card * z := by
  obtain ⟨x,hx,hne⟩ := change
  rcases lt_or_gt_of_ne hne with h|h
  · have hb := sum_lt_sum (s := C) (fun y _ => min_le_right (f y) z)
      ⟨x,hx,lt_of_le_of_lt (min_le_left _ _) h⟩
    simpa using hb
  · rw [← mean]
    exact sum_lt_sum (fun y _ => min_le_left (f y) z)
      ⟨x,hx,lt_of_le_of_lt (min_le_right _ _) h⟩

/-- Each clipping term decreases weakly and the term at z
decreases by at least the cardinality of the set of continuations. -/
theorem drift (C J : Finset ℕ) (f w : ℕ → ℕ) (z : ℕ)
    (hz : z ∈ J) (weight : C.card ≤ w z)
    (mean : ∑ x ∈ C, f x = C.card * z) (change : ∃ x ∈ C, f x ≠ z) :
    (∑ x ∈ C, potential J w (f x)) + C.card ≤ C.card * potential J w z := by
  unfold potential
  rw [sum_comm, mul_sum, ← add_sum_erase _ _ hz, ← add_sum_erase J (fun j => C.card * (w j * min z j)) hz]
  have good : ∀ j, (∑ x ∈ C, w j * min (f x) j) ≤ C.card * (w j * min z j) := by
    intro j
    rw [← mul_sum, mul_left_comm C.card]
    exact Nat.mul_le_mul_left _ (clip C f z j mean)
  have better : (∑ x ∈ C, w z * min (f x) z) + C.card ≤ C.card * (w z * min z z) := by
    have h := Nat.mul_le_mul_left (w z) (Nat.succ_le_of_lt (strict_clip C f z mean change))
    rw [Nat.mul_succ] at h
    rw [← mul_sum, min_self, mul_left_comm C.card]
    exact (Nat.add_le_add_left weight _).trans h
  rw [add_right_comm]
  exact Nat.add_le_add better (sum_le_sum fun j _ => good j)

end Erdos.P261
