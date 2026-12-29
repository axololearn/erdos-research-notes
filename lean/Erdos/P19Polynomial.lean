module
public import Mathlib.Combinatorics.Nullstellensatz
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.LinearAlgebra.Vandermonde

/-! List colouring of arbitrary incidence systems using the actual
Vandermonde product. The signed coefficients are provided externally. -/
@[expose] public section
namespace Erdos.P19Polynomial
open MvPolynomial Finset Matrix

variable {V E : Type*} [Fintype V] (d : V → ℕ)
    (edges : (v : V) → Fin (d v) → E)

noncomputable def coloring : MvPolynomial E ℤ :=
  ∏ v : V, (vandermonde (fun i => X (edges v i) : Fin (d v) → MvPolynomial E ℤ)).det

theorem homogeneous :
    IsHomogeneous (coloring d edges)
      (∑ v : V, ∑ i : Fin (d v), ∑ _j ∈ Ioi i, (1:ℕ)) := by
  simp only [coloring, det_vandermonde]
  apply IsHomogeneous.prod
  intro v _
  apply IsHomogeneous.prod
  intro i _
  apply IsHomogeneous.prod
  intro j _
  exact (isHomogeneous_X ℤ _).sub (isHomogeneous_X ℤ _)

/-- A single nonzero coefficient whose coordinates are smaller than
the list lengths certifies all the constraints simultaneously. -/
theorem certificate [Finite E] (t : E →₀ ℕ) (S : E → Finset ℤ)
    (nz : (coloring d edges).coeff t ≠ 0) (cap : ∀ i, t i < (S i).card) :
    ∃ c : E → ℤ, (∀ i, c i ∈ S i) ∧ ∀ v, Function.Injective (fun i => c (edges v i)) := by
  have hp : coloring d edges ≠ 0 := by
    intro h
    simp [h] at nz
  have ht : (coloring d edges).totalDegree = t.degree := by
    rw [(homogeneous d edges).totalDegree hp, Finsupp.degree_eq_weight_one]
    exact (homogeneous d edges nz).symm
  obtain ⟨c, hc, ev⟩ := combinatorial_nullstellensatz_exists_eval_ne_zero
    (coloring d edges) t nz ht S cap
  refine ⟨c,hc,?_⟩
  simp only [coloring, det_vandermonde, map_prod, map_sub, eval_X] at ev
  intro v
  apply (det_vandermonde_ne_zero_iff).mp
  rw [det_vandermonde]
  exact (prod_ne_zero_iff.mp ev) v (mem_univ _)

end Erdos.P19Polynomial
