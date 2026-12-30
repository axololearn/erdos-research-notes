module
public import Erdos.P51Cut
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Finite parts of simultaneous carrier selection and the split rough factors. -/
@[expose] public section
namespace Erdos.P51Transfer
open Finset

theorem levels {u : ℝ} (lo : 0.03 ≤ u) (hi : u ≤ 0.04) :
    let a := u + 0.0011
    let b := 0.51 - u
    a + 2*b ≤ 0.9911 ∧ 12*a + 7*b ≤ 3.7832 ∧ 20*a + 19*b ≤ 9.752 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem endpoints {y M m : ℝ} (hy : 256 ≤ y) (h : 0 ≤ M)
    (hm : (y - 1) * 16 * M ≤ 17 * y * m) : 15 * M ≤ 16 * m := by
  apply le_of_mul_le_mul_left _ (show 0 < 17 * y by linarith)
  nlinarith only [hm, mul_nonneg (sub_nonneg.mpr hy) h]

theorem marked {Z P E c : ℝ} (hz : 0 < Z) (hc : 0 < c)
    (hp : c * Z - E ≤ P) (he : 140 * E ≤ c * Z)
    {cost loss : ℝ} (hb : loss ≤ 34 * (cost + E))
    (hs : 68 * cost ≤ c * Z) :
    loss < P := by
  linarith only [mul_pos hc hz, hp, he, hb, hs]

/-- The Cauchy step after grouping by the exceptional modulus. -/
theorem grouped {ι : Type*} (A : Finset ι) (B : Finset ℕ)
    (key : ι → ℕ) (w : ℕ → ℝ) (d : ℕ → ℕ)
    (maps : ∀ x ∈ A, key x ∈ B)
    (cap : ∀ k ∈ B, (A.filter (fun x => key x = k)).card ≤ d k) :
    (∑ x ∈ A, (w (key x))^2)^2 ≤
       (∑ k ∈ B, (w k)^2) * (∑ k ∈ B, ((d k : ℝ) * (w k))^2) := by
  have bound : ∑ x ∈ A, (w (key x))^2 ≤ ∑ k ∈ B, w k * ((d k : ℝ) * w k) := by
    rw [← sum_fiberwise_of_maps_to maps (fun x => (w (key x))^2)]
    refine sum_le_sum fun k hk => ?_
    calc
      _ = ∑ _x ∈ A.filter (fun x => key x = k), (w k)^2 :=
        sum_congr rfl fun _ h => by rw [(mem_filter.mp h).2]
      _ ≤ (d k : ℝ) * (w k)^2 := by
        rw [sum_const, nsmul_eq_mul]
        exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (cap k hk)) (sq_nonneg _)
      _ = _ := by ring
  exact (pow_le_pow_left₀ (sum_nonneg fun _ _ => sq_nonneg _) bound 2).trans
    (sum_mul_sq_le_sq_mul_sq B w (fun k => (d k : ℝ) * w k))

theorem select {ι : Type*} (D : Finset ι) (w f : ι → ℝ)
    (hw : ∀ x ∈ D, 0 ≤ w x) {b : ℝ}
    (h : ∑ x ∈ D, w x * f x < (∑ x ∈ D, w x) * b) :
    ∃ x ∈ D, f x < b := by
  by_contra hn
  apply not_le.mpr h
  rw [sum_mul]
  apply sum_le_sum
  intro x hx
  exact mul_le_mul_of_nonneg_left (le_of_not_gt fun he => hn ⟨x,hx,he⟩) (hw x hx)

theorem transfer {ι : Type*} (I : Finset ι) (P c σ d : ι → ℕ)
    (g b q n : ℕ)
    (hp : ∀ i ∈ I, P i - 1 = g * d i * σ i * c i)
    (hq : q - 1 = b * g ^ I.card * n * ∏ i ∈ I, d i)
    (hn : ∏ i ∈ I, σ i = n) :
    b * ∏ i ∈ I, (P i - 1) = (q - 1) * ∏ i ∈ I, c i := by
  have h : ∏ i ∈ I, (P i - 1) = ∏ i ∈ I, g * d i * σ i * c i := prod_congr rfl hp
  rw [h, prod_mul_distrib, prod_mul_distrib, prod_mul_distrib, prod_const, hn, hq]
  ring

end Erdos.P51Transfer
