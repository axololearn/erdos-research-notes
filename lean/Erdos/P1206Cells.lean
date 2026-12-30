module
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! Elementary arithmetic and group identities for the four dilations. -/
@[expose] public section
namespace Erdos.P1206Cells

def a (L u : ℤ) := L^3 - 4*u*L^2 - 24*u^3
def b (L u : ℤ) := L^3 - 2*u*L^2 + 12*u^2*L
def c (L u : ℤ) := L^3 + 2*u*L^2 + 12*u^2*L
def d (L u : ℤ) := L^3 + 4*u*L^2 + 24*u^3

theorem euler (L u n : ℤ) :
    (a L u * n)^3 + (d L u * n)^3 = (b L u * n)^3 + (c L u * n)^3 := by
  unfold a b c d
  ring

theorem order {L u : ℤ} (hu : 0 < u) (h : 8*u ≤ L) :
    0 < a L u ∧ a L u < b L u ∧ b L u < c L u ∧ c L u < d L u := by
  have hp : 0 < L := by linarith
  have h1 := mul_le_mul_of_nonneg_right h (sq_nonneg L)
  have h2 := mul_le_mul_of_nonneg_right h (show 0 ≤ u*L from (mul_pos hu hp).le)
  have h3 := mul_le_mul_of_nonneg_right h (sq_nonneg u)
  have h4 := mul_pos hu (mul_pos hu hu)
  unfold a b c d
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

variable {G : Type*} [Group G]

theorem four (p q r s x y z w : G) :
    (p * x * r)⁻¹ * (p * y * s) = (q * z * r)⁻¹ * (q * w * s) ↔
    z * x⁻¹ = w * y⁻¹ := by
  simp only [mul_inv_rev, mul_assoc, inv_mul_cancel_left, mul_right_inj]
  simp only [← mul_assoc, mul_left_inj]
  rw [eq_mul_inv_iff_mul_eq, mul_assoc, ← inv_mul_eq_iff_eq_mul, inv_inv]

theorem correct (x y a b : G) :
    x * (x⁻¹ * a * b * y⁻¹) * y = a * b := by
  simp [mul_assoc]

theorem transfer {I Q : Type*} [Group Q] (S : Subgroup (I → G))
    (i : I) (f : G →* Q)
    (kill : ∀ z ∈ S, (∀ j, j ≠ i → z j = 1) → f (z i) = 1)
    (p q r s x y z w : I → G)
    (h00 : (fun j => p j * x j * r j) ∈ S)
    (h01 : (fun j => p j * y j * s j) ∈ S)
    (h10 : (fun j => q j * z j * r j) ∈ S)
    (h11 : (fun j => q j * w j * s j) ∈ S)
    (h : ∀ j, j ≠ i → z j * (x j)⁻¹ = w j * (y j)⁻¹) :
    f (z i) * (f (x i))⁻¹ = f (w i) * (f (y i))⁻¹ := by
  have aux := S.mul_mem (S.inv_mem (S.mul_mem (S.inv_mem h00) h01))
    (S.mul_mem (S.inv_mem h10) h11)
  have he := kill _ aux (by
    intro j hj
    simp only [Pi.mul_apply, Pi.inv_apply]
    exact inv_mul_eq_one.mpr ((four _ _ _ _ _ _ _ _).mpr (h j hj)))
  simp only [Pi.mul_apply, Pi.inv_apply, map_mul, map_inv] at he
  exact (four _ _ _ _ _ _ _ _).mp (inv_mul_eq_one.mp he)
end Erdos.P1206Cells
