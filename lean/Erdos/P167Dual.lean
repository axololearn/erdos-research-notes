module
public import Erdos.P167

/-! Parity of a family of faces, and the numerical rounding criterion. -/
@[expose] public section
namespace Erdos.P167.Dual
open Finset

/-- E can be the set of edges incident with one endpoint of e.
Every triangular face uses zero or two of them. -/
theorem another_odd {α β : Type} [DecidableEq α]
    (E : Finset α) (F : Finset β) (use : α → β → ℕ)
    (cycles : ∀ f ∈ F, 2 ∣ ∑ a ∈ E, use a f)
    (e : α) (he : e ∈ E) (single : ∑ f ∈ F, use e f = 1) :
    ∃ a ∈ E, a ≠ e ∧ ¬ 2 ∣ ∑ f ∈ F, use a f := by
  have even : 2 ∣ ∑ a ∈ E, ∑ f ∈ F, use a f := by
    rw [sum_comm]
    exact dvd_sum cycles
  by_contra bad
  have rem : 2 ∣ ∑ a ∈ E.erase e, ∑ f ∈ F, use a f := by
    refine dvd_sum ?_
    intro a ha
    obtain ⟨ne, mem⟩ := mem_erase.mp ha
    by_contra odd
    exact bad ⟨a, mem, ne, odd⟩
  have total := sum_erase_add (s := E) (fun a => ∑ f ∈ F, use a f) he
  rw [single] at total
  omega

/-- Sum the certificate over edge-disjoint components. q i counts
exceptional copies, with a loss of two in units of one eighth. -/
theorem components {ι : Type} (I : Finset ι) (h q n : ι → ℕ)
    (bound : ∀ i ∈ I, 3 * h i ≤ 8 * n i + 2 * q i) :
    3 * ∑ i ∈ I, h i ≤ 8 * ∑ i ∈ I, n i + 2 * ∑ i ∈ I, q i := by
  rw [mul_sum, mul_sum, mul_sum, ← sum_add_distrib]
  exact sum_le_sum bound

/-- All subtractions in the paper are moved across the inequality,
so the same conclusion holds over natural numbers. -/
theorem rounding {m t h s z p q d τ ν : ℕ}
    (load : 2 * m = 6 * t + 3 * h + s + 2 * z)
    (packing : 8 * t + 3 * h ≤ 8 * ν + 3 * d + 2 * q)
    (cut : 2 * τ + p ≤ m) :
    4 * τ + 2 * t + 2 * p ≤ 8 * ν + s + 2 * z + 3 * d + 2 * q ∧
    (s + 2 * z + 3 * d + 2 * q < 2 * t + 2 * p + 4 → τ ≤ 2 * ν) := by
  omega

end Erdos.P167.Dual
