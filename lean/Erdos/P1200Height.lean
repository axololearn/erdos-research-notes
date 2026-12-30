module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Data.Nat.GCD.Basic

/-! Coprime cofactors in the ordinary factor estimate for rational centres. -/
@[expose] public section
namespace Erdos.P1200.Height
open Finset

theorem separate {q j k e f : ℕ} (hj : j.Coprime q) (hk : k.Coprime q)
    (hp : 0 < j) (he : e ∣ q) (hf : f ∣ q) (eq : j*e = k*f) : j = k ∧ e = f := by
  have h1 : j ∣ k :=
    (hj.of_dvd_right hf).dvd_of_dvd_mul_right (eq ▸ dvd_mul_right j e)
  have h2 : k ∣ j :=
    (hk.of_dvd_right he).dvd_of_dvd_mul_right (eq.symm ▸ dvd_mul_right k f)
  have h := Nat.dvd_antisymm h1 h2
  subst k
  exact ⟨rfl, Nat.mul_left_cancel hp eq⟩

theorem harmonic (J E I : Finset ℕ) (q : ℕ)
    (hj : ∀ j ∈ J, j.Coprime q) (hp : ∀ j ∈ J, 0 < j)
    (he : ∀ e ∈ E, e ∣ q) (cover : ∀ j ∈ J, ∀ e ∈ E, j*e ∈ I) :
    (∑ j ∈ J, (j:ℝ)⁻¹) * (∑ e ∈ E, (e:ℝ)⁻¹) ≤ ∑ n ∈ I, (n:ℝ)⁻¹ := by
  let C := fun x : ℕ × ℕ => x.1 * x.2
  have inj : Set.InjOn C ↑(J ×ˢ E) := by
    intro x hx y hy h
    obtain ⟨hjx, hex⟩ := mem_product.mp hx
    obtain ⟨hjy, hey⟩ := mem_product.mp hy
    obtain ⟨h₁,h₂⟩ := separate (hj _ hjx) (hj _ hjy) (hp _ hjx)
      (he _ hex) (he _ hey) h
    exact Prod.ext h₁ h₂
  have sub : image C (J ×ˢ E) ⊆ I := by
    intro n hn
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hn
    obtain ⟨h₁,h₂⟩ := mem_product.mp hx
    exact cover _ h₁ _ h₂
  have le : ∑ n ∈ image C (J ×ˢ E), (n:ℝ)⁻¹ ≤ ∑ n ∈ I, (n:ℝ)⁻¹ :=
    sum_le_sum_of_subset_of_nonneg sub fun n _ _ => inv_nonneg.mpr (Nat.cast_nonneg n)
  rw [sum_image inj, sum_product] at le
  simpa only [C, Nat.cast_mul, mul_inv, ← mul_sum, ← sum_mul] using le

end Erdos.P1200.Height
