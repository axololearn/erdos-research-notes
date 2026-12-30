module
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Prod

/-! The common-direction square, and the local stabilizer
used for permutations acting on an arbitrary set. -/
@[expose] public section
namespace Erdos.P810.Products

variable {G : Type} [Group G]

theorem opposite (x y t : G) (ht : t ≠ 1) :
    x ≠ t * x ∧ y ≠ t * y ∧ x⁻¹ * y = (t*x)⁻¹ * (t*y) := by
  refine ⟨?_,?_,?_⟩
  · intro e
    exact ht (mul_right_cancel (e.symm.trans (one_mul x).symm))
  · intro e
    exact ht (mul_right_cancel (e.symm.trans (one_mul y).symm))
  · rw [mul_inv_rev, mul_assoc, inv_mul_cancel_left]

theorem square {E : G → G → Prop} {F : G → G → G}
    (collision : ∀ x y u v, x ≠ u → y ≠ v →
      E x y → E x v → E u y → E u v → F x y ≠ F u v)
    (product : ∀ x y u v, E x y → E u v → x⁻¹ * y = u⁻¹ * v → F x y = F u v)
    {x y t : G} (ht : t ≠ 1)
    (e : E x y) (e' : E x (t*y)) (e'' : E (t*x) y) : ¬ E (t*x) (t*y) := by
  intro diag
  obtain ⟨hx,hy,hp⟩ := opposite x y t ht
  exact collision _ _ _ _ hx hy e e' e'' diag (product _ _ _ _ e diag hp)

variable {U : Type}
open Equiv

theorem lift (o u v : U) (s r p : Perm U)
    (hs : s o = u) (hr : r o = v) (hp : p u = v) :
    let h := r⁻¹ * p * s
    h o = o ∧ p * (s * h⁻¹) * r⁻¹ = 1 := by
  dsimp
  constructor
  · change r⁻¹ (p (s o)) = o
    rw [hs,hp,← hr]
    exact r.symm_apply_apply o
  · simp [mul_assoc]

theorem stabilizer (o : U) (r : U → Perm U)
    (V : Finset U) (H Q : Finset (Perm U))
    (base : ∀ v ∈ V, r v o = v)
    (fix : ∀ h ∈ H, h o = o)
    (closed : ∀ v ∈ V, ∀ h ∈ H, r v * h ∈ Q) :
    V.card * H.card ≤ Q.card := by
  rw [← Finset.card_product]
  apply Finset.card_le_card_of_injOn (fun x : U × Perm U => r x.1 * x.2)
  · intro x hx
    obtain ⟨hv,hh⟩ := Finset.mem_product.mp hx
    exact closed _ hv _ hh
  · intro x hx y hy e
    obtain ⟨hxv,hxh⟩ := Finset.mem_product.mp hx
    obtain ⟨hyv,hyh⟩ := Finset.mem_product.mp hy
    change r x.1 * x.2 = r y.1 * y.2 at e
    have ev := congrArg (fun f : Perm U => f o) e
    change r x.1 (x.2 o) = r y.1 (y.2 o) at ev
    rw [fix _ hxh, fix _ hyh, base _ hxv, base _ hyv] at ev
    rw [ev] at e
    exact Prod.ext ev (mul_left_cancel e)

end Erdos.P810.Products
