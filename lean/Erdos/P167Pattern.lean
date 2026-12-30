module
public import Mathlib.Data.Nat.Basic

/-! Numerical reductions in notes/167/tercios.md. All weight bounds
are inputs, expressed as integers in units of 1/60. -/
@[expose] public section
namespace Erdos.P167

/-- Raw HKT budget for a putative counterexample. The flags k, m, w
count copies of K5, K5 minus one edge, and the five-wheel. The second
hypothesis states that the structures alone do not already give the
clique count of the difference-two criterion. -/
theorem pieces {s d l k m w : ℕ}
    (gap : 6*s + 12*d + 6*l + 40*k + 36*m + 30*w < 40)
    (outside : 3 ≤ s+d+l+2*(k+m+w)) :
    k = 0 ∧ m = 0 ∧ ((w = 1 ∧ d = 0 ∧ s+l = 1) ∨
      (w = 0 ∧ s+2*d+l ≤ 6 ∧ 3 ≤ s+d+l)) := by
  omega

/-- r attachments in one component, h heavy nodes. A saving of one
heavy node contributes 12 units beyond the initial HKT budget.
If r = s the component must contain the first attachment. -/
theorem short_parallel {s d l r h : ℕ}
    (solitary : 0 < l) (rs : r ≤ s) (count : h ≤ r+2)
    (budget : 6*s+12*d+6*l+12*((2*r + if r = s then 1 else 0) - h) < 40) :
    r ≤ 2 := by
  split at budget <;> omega

/-- Savings on lonely triangles:
    none negative (120 units of weight or less),
    at least 10 when there are no attachments or when there is
    a single attachment and no diamond,
    at least 4 for one attachment with a diamond.
    A slack of 10 in the diamond-free case represents one lonely
    triangle of weight at most 100 instead of 110. -/
theorem final_patterns {s d l saving : ℕ}
    (raw : s+2*d+l ≤ 6) (many : 3 ≤ s+d+l) (more : d < l)
    (gap : 20*s+12*d+saving < 40)
    (zero : s = 0 → 10*l ≤ saving)
    (plain : d = 0 → s ≤ 1 → 10*l ≤ saving)
    (one : d = 1 → s = 1 → 4*l ≤ saving) :
    (s = 0 ∧ d = 0 ∧ l = 3 ∧ saving < 10*l+10) ∨
    (s = 0 ∧ d = 1 ∧ l = 2 ∧ saving < 30) := by
  omega

end Erdos.P167
