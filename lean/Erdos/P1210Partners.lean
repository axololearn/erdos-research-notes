module
public import Erdos.P1210Price

/-! Finite estimates for simultaneous residue comparisons. -/
@[expose] public section
namespace Erdos.P1210Partners
open Finset

/-- The two contributions used on and off a union of classes. -/
theorem point {f g G Z : ℝ} (hf : f = 0 ∨ f = 1)
    (hout : f = 0 → G = 0) (hin : f = 1 → 1 ≤ Z) :
    |f - g| ≤ |G - g| + |Z * (1 - g)| := by
  rcases hf with h | h
  · rw [hout h, h]
    exact le_add_of_nonneg_right (abs_nonneg _)
  · rw [h, abs_mul]
    refine le_add_of_nonneg_of_le (abs_nonneg _) ?_
    simpa using mul_le_mul_of_nonneg_right
      ((hin h).trans (le_abs_self Z)) (abs_nonneg (1 - g))

/-- Two sets of equal size differ in at most half the ambient size on one side. -/
theorem half {ι : Type*} [DecidableEq ι] (A B U : Finset ι) (ab : A.card = B.card)
    (ha : A ⊆ U) (hb : B ⊆ U) :
    2 * (B \ A).card ≤ U.card := by
  have a := card_le_card (show B \ A ⊆ B by exact sdiff_subset)
  have b := card_le_card (show B \ A ⊆ U \ A by exact sdiff_subset_sdiff hb (Subset.refl _))
  rw [card_sdiff_of_subset ha] at b
  have h := card_le_card ha
  omega

/-- Adjustment for the mean logarithm of the conductor. -/
theorem adjust {ι : Type*} (S : Finset ι)
    (a t : ι → ℝ) (ht : ∀ i ∈ S, 0 ≤ t i) (ha : ∀ i ∈ S, 0 ≤ a i)
    (hl : ∀ i ∈ S, t i ≤ 1 / 2) :
    ∑ i ∈ S, a i / (1-t i) ≤
      (∑ i ∈ S, a i) + 2 * ∑ i ∈ S, t i * a i := by
  rw [mul_sum, ← sum_add_distrib]
  apply sum_le_sum
  intro i hi
  have hx := hl i hi
  rw [div_le_iff₀ (by linarith : 0 < 1 - t i)]
  have h := mul_nonneg (ha i hi) (mul_nonneg
    (ht i hi) (show 0 ≤ 1-2*t i by linarith))
  linarith

end Erdos.P1210Partners
