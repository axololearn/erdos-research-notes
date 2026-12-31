module
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Nat.Basic

/-! Charging the two scales of the cyclic transversal obstruction. -/
@[expose] public section
namespace Erdos.P195.Fiber
open Finset

/-- s and t count distinct residues among x and y arrivals in one fibre.
The finite obstruction supplies the alternative on the last line. -/
theorem charge {x y s t a b : ℕ} (sx : s ≤ x) (sy : t ≤ y)
    (lo : s ≤ 4) (hi : t ≤ 16)
    (alt : 0 < a ∨ 0 < b ∨ x < 4 ∨ s < x ∨ y < 15 ∨ t < y) :
    2 + 4*s + 3*t ≤ 8 + 16 + 2*x + 2*y + 2*a + 2*b := by
  omega

theorem total {α : Type*} (S : Finset α) (X Y U V A B : α → ℕ) {d e a b : ℕ}
    (xs : ∑ i ∈ S, X i = 4*S.card) (ys : ∑ i ∈ S, Y i = 16*S.card)
    (us : (∑ i ∈ S, U i) + d = 4*S.card) (vs : (∑ i ∈ S, V i) + e = 16*S.card)
    (asum : ∑ i ∈ S, A i ≤ a) (bsum : ∑ i ∈ S, B i ≤ b)
    (prem : ∀ i ∈ S, U i ≤ X i ∧ V i ≤ Y i ∧ U i ≤ 4 ∧ V i ≤ 16 ∧
      (0 < A i ∨ 0 < B i ∨ X i < 4 ∨ U i < X i ∨ Y i < 15 ∨ V i < Y i)) :
    2*S.card ≤ 4*d + 3*e + 2*a + 2*b := by
  have h : (∑ i ∈ S, (2+4*U i+3*V i)) ≤
      ∑ i ∈ S, (8+16+2*X i+2*Y i+2*A i+2*B i) := by
    apply sum_le_sum
    intro i hi
    obtain ⟨hx,hy,hu,hv,h⟩ := prem i hi
    exact charge hx hy hu hv h
  simp only [sum_add_distrib, ← mul_sum, sum_const, nsmul_eq_mul, Nat.cast_id] at h
  omega

end Erdos.P195.Fiber
