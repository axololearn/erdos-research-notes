module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-! The energy inequality for quantized squared Fourier coefficients.
The finite set in the two inequalities excludes the trivial character. -/
@[expose] public section
namespace Erdos.P1192.Quadratic
open Finset

def slope (q : ℝ) (r : ℕ) := ∑ i ∈ range r, q^(i+1)

theorem slope_id (q : ℝ) (r : ℕ) : (q-1)*slope q r = q^(r+1)-q := by
  unfold slope
  induction r with
  | zero => simp
  | succ r ih => rw [sum_range_succ,mul_add,ih,pow_succ q (r+1)]; ring

theorem pointwise {q x : ℝ} (r : ℕ) (hq : 1 < q)
    (hx : x = 0 ∨ x = 1 ∨ q ≤ x) :
    x + slope q r * (x-1+(if x = 0 then 1 else 0)) ≤ x^(r+1) := by
  rcases hx with hz|ho|hv
  · simp [hz]
  · simp [ho]
  · have hn : x ≠ 0 := by linarith
    have hm : slope q r ≤ slope x r := by
      unfold slope
      exact sum_le_sum fun i _ => pow_le_pow_left₀ (by linarith) hv _
    rw [ite_eq_right hn, add_zero]
    nlinarith only [slope_id x r,mul_le_mul_of_nonneg_right hm (show 0 ≤ x-1 by linarith)]

theorem sum_bound {α : Type*} (U : Finset α) (x : α → ℝ) {q : ℝ} (r : ℕ)
    (hq : 1 < q) (hx : ∀ i ∈ U, x i = 0 ∨ x i = 1 ∨ q ≤ x i) :
    (∑ i ∈ U, x i) + slope q r *
      ((∑ i ∈ U, x i) - U.card + (U.filter fun i => x i = 0).card) ≤
        ∑ i ∈ U, (x i)^(r+1) := by
  have h := sum_le_sum fun i hi => pointwise r hq (hx i hi)
  rw [sum_add_distrib,← Finset.mul_sum,sum_add_distrib,sum_sub_distrib,sum_const,
    sum_boole] at h
  simpa using h

theorem singular_bound {α : Type*} (U : Finset α) (x : α → ℝ) {q : ℝ} (r : ℕ)
    (hq : 1 < q) (hx : ∀ i ∈ U, x i = 0 ∨ q ≤ x i) :
    q^r * (∑ i ∈ U, x i) ≤ ∑ i ∈ U, (x i)^(r+1) := by
  rw [Finset.mul_sum]
  apply sum_le_sum
  intro i hi
  rcases hx i hi with he|hle
  · simp [he]
  · rw [pow_succ]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by linarith) hle _) (by linarith)

theorem many_zeros {α : Type*} (U : Finset α) {r : ℕ}
    (x : Fin (r+1) → α → ℝ)
    (h : ∀ a ∈ U, ∃ i, x i a = 0) :
    ∃ i, U.card ≤ (r+1) * (U.filter fun a => x i a = 0).card := by
  have hsum : U.card ≤ ∑ i, (U.filter fun a => x i a = 0).card := by
    simp only [card_filter]
    rw [sum_comm]
    calc
      _ = ∑ _ ∈ U, (1:ℕ) := by simp
      _ ≤ _ := by
        apply sum_le_sum
        intro a ha
        obtain ⟨i,hi⟩ := h a ha
        rw [← card_filter]
        exact card_pos.mpr ⟨i,mem_filter.mpr ⟨mem_univ _,hi⟩⟩
  by_contra! hn
  have hc := sum_lt_sum_of_nonempty univ_nonempty fun i _ => hn i
  rw [← mul_sum,sum_const,card_univ,Fintype.card_fin,smul_eq_mul] at hc
  exact (not_le.mpr hc) (Nat.mul_le_mul_left _ hsum)

theorem tile_bound {α : Type*} (U : Finset α) {r : ℕ}
    (x : Fin (r+1) → α → ℝ) {q n : ℝ}
    (hq : 1 < q) (hx : ∀ i, ∀ a ∈ U, x i a = 0 ∨ x i a = 1 ∨ q ≤ x i a)
    (h : ∀ a ∈ U, ∃ i, x i a = 0)
    (hm : ∀ i, ∑ a ∈ U, x i a = (U.card:ℝ)+1-n) :
    ∃ i, ((r:ℝ)+1)*((U.card:ℝ)+1-n) +
      slope q r * ((U.card:ℝ)-((r:ℝ)+1)*(n-1)) ≤
      ((r:ℝ)+1)*(∑ a ∈ U, (x i a)^(r+1)) := by
  obtain ⟨i,hi⟩ := many_zeros U x h
  refine ⟨i,?_⟩
  have he : (U.card:ℝ) ≤ ((r:ℝ)+1) * ((U.filter fun a => x i a = 0).card:ℝ) := by
    exact_mod_cast hi
  have hp : 0 ≤ slope q r := by
    unfold slope
    exact sum_nonneg fun _ _ => pow_nonneg (by linarith) _
  have hs := sum_bound U (x i) r hq (hx i)
  rw [hm i] at hs
  nlinarith only [mul_le_mul_of_nonneg_left he hp,
    mul_le_mul_of_nonneg_left hs (show 0 ≤ ((r:ℝ)+1) by positivity)]

end Erdos.P1192.Quadratic
