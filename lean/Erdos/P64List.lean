module
public import Erdos.P64Packing

/-! The unavoidable list itself is a hypothesis, as in Wang's candidate bound. -/
@[expose] public section
namespace Erdos.P64
open Finset

variable {E : Type*} [DecidableEq E]

theorem list_coverage (U : Finset E) (S : Finset ℕ) (h : ℕ)
    (ok : Finset E → Prop) (initial : h ≤ #U)
    (unavoidable : ∀ H ⊆ U, h ≤ #H →
      ∃ C ⊆ H, C.Nonempty ∧ ok C ∧ #C ∈ S) :
    ∃ p ∈ S, ∃ A : Finset (Finset E), A ⊆ U.powerset ∧
      Pack A (fun C => ok C ∧ #C = p) ∧ #U - h < #S * #(A.biUnion id) := by
  apply same_size
  intro R sub small
  have h' : h ≤ #(U \ R) := by rw [card_sdiff_of_subset sub]; omega
  obtain ⟨C,inc,ne,good,len⟩ := unavoidable _ sdiff_subset h'
  refine ⟨C,Subset.trans inc sdiff_subset,ne,⟨good,len⟩,?_⟩
  exact disjoint_left.mpr fun _ hC hR => (mem_sdiff.mp (inc hC)).2 hR

/-- Here q/p equals ε/2, and n is the order. -/
theorem coverage_rounding {n u h k a p q : ℕ}
    (hu : (p + 2*q)*n ≤ p*u)
    (hh : p*h < (p+q)*n + p)
    (ha : u - h < k*a) : q*n < p*(k*a) := by
  have hp' := Nat.mul_le_mul_left p (show u+1 ≤ h+k*a by omega)
  simp only [Nat.mul_add, Nat.mul_one] at hp'
  simp only [Nat.add_mul, Nat.mul_assoc] at hu hh
  omega

/-- During the second application, stop at N / 500 deletions. -/
theorem deficit_budget {n d r d' : ℕ}
    (n0 : 0 < n) (start : 2^211 * d ≤ n)
    (stopping : 500*r ≤ n) (charged : d' ≤ d+2*r) :
    200*d' < n := by
  omega

/-- After pruning, the edges lost and those incident with degree two
vertices cannot account for all remaining edges. -/
theorem edge_between_branches {n m lost touched : ℕ} (hm : 7*n < 5*m)
    (hl : lost ≤ n) (ht : 100*touched ≤ 6*n) : lost + touched < m := by
  omega

end Erdos.P64
