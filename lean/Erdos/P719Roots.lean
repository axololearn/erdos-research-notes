module
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-! Counting the marked positions of incompatible cycles. -/
@[expose] public section
namespace Erdos.P719.Roots
open Finset

/-- The values at a variable are its two requests for protection on S.
    An equal pair on S pays a leaf on S. The analogous rule holds on R. -/
def hits (b : Bool) : ℕ := if b then 1 else 0

theorem position (p q : Bool) :
    hits p + hits q + hits (!p && !q) = 1 + hits (p && q) := by
  cases p <;> cases q <;> decide

/-- The two requests of each variable are counted exactly once. With one
    failed constraint on each incompatible cycle, S has one extra request per cycle. -/
theorem balance {ι : Type*} (u : Finset ι) (first second : ι → Bool)
    (cycles : ℕ)
    (count : ∑ i ∈ u, (hits (first i) + hits (second i)) = u.card + cycles) :
    (∑ i ∈ u, hits (!(first i) && !(second i))) + cycles =
      ∑ i ∈ u, hits (first i && second i) := by
  have h := sum_congr (rfl : u = u) (fun i _ => position (first i) (second i))
  rw [sum_add_distrib, count, sum_add_distrib, sum_const] at h
  have e : u.card • (1 : ℕ) = u.card := Nat.mul_one _
  omega

/-- A residual optimum on each realization is available on the other side
    after reversing the free choices. -/
theorem cross {ι : Type*} (u : Finset ι) (first second : ι → Bool)
    (cycles : ℕ)
    (count : ∑ i ∈ u, (hits (first i) + hits (second i)) = u.card + cycles)
    (cover matching rest : Bool → ℕ)
    (cs : ∀ b, cover b ≤ rest b + ∑ i ∈ u, hits (first i && second i))
    (mr : ∀ b, rest (!b) + (∑ i ∈ u, hits (!(first i) && !(second i))) + cycles ≤ matching b) :
    ∃ b, cover b ≤ matching b := by
  have eq := balance u first second cycles count
  have a := mr false
  have b := mr true
  have c := cs false
  have d := cs true
  simp only [Bool.not_false, Bool.not_true] at a b
  by_cases h : cover false ≤ matching false
  · exact ⟨false,h⟩
  · exact ⟨true,by omega⟩

end Erdos.P719.Roots
