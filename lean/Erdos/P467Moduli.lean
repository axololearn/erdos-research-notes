module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith

/-! Separation of the two finite sets of sieve moduli. -/
@[expose] public section
namespace Erdos.P467Moduli
open Finset

theorem unique {d e a b : ℕ} (h : d * e = a * b) (hd : 0 < d)
    (hdb : d.Coprime b) (hae : a.Coprime e) : d = a ∧ e = b := by
  have h1 : d ∣ a := hdb.dvd_of_dvd_mul_right (by rw [← h]; exact dvd_mul_right d e)
  have h2 : a ∣ d := hae.dvd_of_dvd_mul_right (by rw [h]; exact dvd_mul_right a b)
  obtain rfl := Nat.dvd_antisymm h1 h2
  exact ⟨rfl, Nat.eq_of_mul_eq_mul_left hd h⟩

theorem cost (V : Finset (ℕ × ℕ)) (S : Finset ℕ)
    (h : ∀ x ∈ V, 0 < x.1)
    (sep : ∀ x ∈ V, ∀ y ∈ V, Nat.Coprime x.1 y.2)
    (inc : ∀ x ∈ V, x.1 * x.2 ∈ S)
    (w : ℕ → ℝ) (hw : ∀ i, 0 ≤ w i) :
    ∑ x ∈ V, w (x.1 * x.2) ≤ ∑ i ∈ S, w i := by
  let m : ℕ × ℕ → ℕ := fun x => x.1 * x.2
  have inj : Set.InjOn m (V : Set (ℕ × ℕ)) := by
    intro x hx y hy he
    obtain ⟨hu,hv⟩ := unique he (h x hx) (sep x hx y hy) (sep y hy x hx)
    exact Prod.ext hu hv
  change ∑ x ∈ V, w (m x) ≤ _
  rw [← sum_image inj]
  refine sum_le_sum_of_subset_of_nonneg ?_ (fun i _ _ => hw i)
  intro j hj
  obtain ⟨x,hx,rfl⟩ := mem_image.mp hj
  exact inc x hx

theorem scales {θ ν : ℝ} (s : 0 < ν) (room : 2*θ < 1/2-5*ν) :
    2*θ < 1/2-5*ν ∧ (1/2-5*ν)+ν < 1/2-2*ν ∧
    2*(1/2-ν)+ν/4+2*ν/100 < 1-ν := by
  exact ⟨room, by linarith, by linarith⟩

end Erdos.P467Moduli
