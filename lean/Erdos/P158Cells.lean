module
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

@[expose] public section
open Finset
namespace Erdos.P158Cells

/-- Cells with positive mass, separated by the number of active blocks
in their column. T counts the columns meeting the threshold. -/
theorem retained {ι : Type*} (a b : Finset ι) (f : ι → ℕ)
    {C K H B T E : ℕ} (pos : 0 < E)
    (tot : (∑ i ∈ a, f i) + (∑ i ∈ b, f i) = E)
    (energy : (∑ i ∈ a, f i ^ 2) + (∑ i ∈ b, f i ^ 2) ≤ C * E)
    (few : a.card ≤ K * H) (many : b.card ≤ B * T)
    (budget : 4 * K * H * C ≤ E) :
    E ≤ 2 * (∑ i ∈ b, f i) ∧ E ≤ 4 * B * T * C := by
  have cs (s : Finset ι) :
      (∑ i ∈ s, f i)^2 ≤ s.card * (∑ i ∈ s, f i ^ 2) := by
    simpa using sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℕ)) f
  have h := (cs a).trans (Nat.mul_le_mul few ((Nat.le_add_right _ _).trans energy))
  have hc := (cs b).trans (Nat.mul_le_mul many ((Nat.le_add_left _ _).trans energy))
  have hi : 4 * (∑ i ∈ a, f i)^2 ≤ E^2 := by
    nlinarith only [h, Nat.mul_le_mul_right E budget]
  have h2 : E ≤ 2 * (∑ i ∈ b, f i) := by
    have h1 : 2 * (∑ i ∈ a, f i) ≤ E := by nlinarith only [hi]
    omega
  refine ⟨h2,Nat.le_of_mul_le_mul_right ?_ pos⟩
  nlinarith only [hc, Nat.mul_le_mul h2 h2]

end Erdos.P158Cells
