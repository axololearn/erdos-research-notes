module
public import Erdos.P64Terminals

/-! Arithmetic of the reduction to rings of ten triangles. -/
@[expose] public section
namespace Erdos.P64
open Finset

/-- The two nonalternating pairings of four different positions
cannot both span four steps each in a 9-cycle. -/
theorem alternating {a b c d : ℕ}
    (ab : a < b) (bc : b < c) (cd : c < d) (dn : d < 9) :
    ¬ (4 ≤ b-a ∧ 4 ≤ d-c) ∧ ¬ (4 ≤ a+9-d ∧ 4 ≤ c-b) ∧
    2 ≤ min ((b-a)+(d-c)) ((c-b)+(a+9-d)) ∧
    min ((b-a)+(d-c)) ((c-b)+(a+9-d)) ≤ 4 := by
  omega

/-- Two excursions of length thirteen with the shorter reconnection. -/
theorem shorter_reconnection {h : ℕ} (l : 2 ≤ h) (u : h ≤ 4) :
    2*(13+13+h) ≤ 2^6 ∧ 2^6 ≤ 3*(13+13+h) := by omega

/-- cost is the sum of charges for the other rings on a single excursion,
plus the charge for the actual visit to the repeated ring. -/
theorem ring_step {e m l r fee cost : ℤ}
    (hl : 1 ≤ l)
    (piece : (r = 5 ∧ m ≤ 2 ∧ fee = 5-2*l) ∨
      (r = 9 ∧ m ≤ 4 ∧ fee = 3-l))
    (ih : 20*(cost-fee+(r-2*m)) ≤ 11*(e+m)-106) :
    20*cost ≤ 11*(e+l)-53 := by
  rcases piece with ⟨rfl,_,rfl⟩ | ⟨rfl,_,rfl⟩ <;> omega

theorem ring_sum {ι : Type*} (S : Finset ι) (cost len : ι → ℤ)
    (repeatVisit : 2 ≤ S.card)
    (step : ∀ i ∈ S, 20*cost i ≤ 11*len i-53) :
    20*(∑ i ∈ S, cost i) ≤ 11*(∑ i ∈ S, len i)-106 := by
  have h := sum_le_sum step
  rw [sum_sub_distrib, ← mul_sum, ← mul_sum, sum_const, nsmul_eq_mul] at h
  omega

/-- A lower estimate per root and an upper estimate per free slot. -/
theorem weighted_deficit {ι κ : Type*} (I : Finset ι) (S : Finset κ) (weight : ι → κ → ℝ)
    {z : ℝ} (positive : 0 < z) (card : (I.card : ℝ) = z^2)
    (root : ∀ i ∈ I, (1:ℝ)/2^146 ≤ ∑ v ∈ S, weight i v)
    (slot : ∀ v ∈ S, ∑ i ∈ I, weight i v ≤ 16*z) :
    z ≤ 2^150 * (S.card : ℝ) := by
  have eq := sum_le_sum root
  rw [sum_comm, sum_const, nsmul_eq_mul, card] at eq
  have h := eq.trans (sum_le_sum slot)
  rw [sum_const, nsmul_eq_mul] at h
  apply le_of_mul_le_mul_right _ positive
  linarith only [h]

theorem ring_transfer {ι : Type*} (I : Finset ι) (w free : ι → ℝ)
    (active : ι → Prop) [DecidablePred active]
    {W b g x : ℝ} (k : ℕ) (capacity : ℕ → ℝ) (C : ℝ)
    (wn : 0 ≤ W) (nonneg : ∀ i ∈ I, 0 ≤ w i)
    (limit : ∀ i ∈ I, w i ≤ W)
    (fl : ∀ i ∈ I, 0 ≤ free i)
    (localBound : ∀ i ∈ I, ¬ active i → w i ≤ 2^150*free i)
    (cost : ∑ i ∈ I, free i ≤ 30*b+(∑ i ∈ I, w i)/(2*2^150))
    (choices : (∑ i ∈ I, if active i then (1:ℝ) else 0) ≤ ∑ d ∈ range k, capacity d)
    (cap : ∀ d ∈ range k, capacity d ≤ C*x)
    (order : g ≤ x+3*(∑ i ∈ I, (w i)^2)+30*b) :
    g ≤ (1+6*W^2*k*C)*x+(30+180*2^150*W)*b := by
  have atoms : ∀ i ∈ I, w i ≤ 2^150*free i + W*(if active i then (1:ℝ) else 0) := by
    intro i hi
    by_cases h : active i
    · rw [ite_eq_left h]
      linarith only [limit i hi, fl i hi]
    · rw [ite_eq_right h, mul_zero, add_zero]
      exact localBound i hi h
  have add := sum_le_sum atoms
  rw [sum_add_distrib, ← mul_sum, ← mul_sum] at add
  have edges := choices.trans (sum_le_sum cap)
  rw [sum_const, card_range, nsmul_eq_mul] at edges
  have all : (∑ i ∈ I, w i) ≤ 60*2^150*b+2*W*k*C*x := by
    linarith only [cost, add, mul_le_mul_of_nonneg_left edges wn]
  have sq : ∀ i ∈ I, (w i)^2 ≤ W*w i := by
    intro i hi
    rw [sq]
    exact mul_le_mul_of_nonneg_right (limit i hi) (nonneg i hi)
  have total := sum_le_sum sq
  rw [← mul_sum] at total
  linarith only [order, total, mul_le_mul_of_nonneg_left all wn]

end Erdos.P64
