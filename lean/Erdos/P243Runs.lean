module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.NormNum

/-! Finite estimates for the two tests at the start of a constant run. -/
@[expose] public section
namespace Erdos.P243Runs

theorem second_test {u v : ℤ} (hn : u ≠ v)
    (h : 4*(u-v)^2 < 9*v+2*(u-v)) (x : ℤ) :
    x^2 ≠ v*(5*v+4*u) := by
  intro eq
  let t := 9*v+2*(u-v)
  have ht : 4*(u-v)^2 < t := h
  have hp : 0 < 4*(u-v)^2 := by
    have : 0 < (u-v)^2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hn)
    omega
  have e : t^2-(3*x)^2 = 4*(u-v)^2 := by unfold t; linarith only [eq]
  have l : -t < 3*x := by
    by_contra! h'
    nlinarith only [hp, ht, h', e]
  have r : 3*x < t := by
    by_contra! h'
    nlinarith only [hp, ht, h', e]
  have ll : 0 ≤ t+3*x-1 := by omega
  have rr : 0 ≤ t-3*x-1 := by omega
  linarith only [mul_nonneg ll rr, e, ht, hp]

theorem log_gap (k : ℕ) (U V Z : ℝ) (h : 1 ≤ k) (hv : 0 ≤ V)
    (hz : 0 ≤ Z) (hs : (k:ℝ) * U + V ≤ Z)
    (hr : k < 5 → Z ≤ (201/100:ℝ)^k * V) :
    5*(U-V) ≤ Z := by
  by_cases sk : k < 5
  · specialize hr sk
    rcases (show k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 by omega) with rfl|rfl|rfl|rfl <;>
      norm_num at hs hr <;> linarith
  have hk : 5 ≤ (k:ℝ) := by exact_mod_cast (show 5 ≤ k by omega)
  by_cases pos : 0 ≤ U
  · linarith only [mul_nonneg (sub_nonneg.mpr hk) pos, hs, hv]
  linarith

theorem second_squares {F : Type*} [Field F] (u v x y : F)
    (h1 : x^2 = v*v) (h2 : y*(y+v) = (u+v)*x) :
    (2*y+v)^2 = v*(5*v+4*u) ∨ (2*y+v)^2 = -v*(3*v+4*u) := by
  have h : (x-v)*(x+v) = 0 := by
    calc
      _ = x^2-v*v := by ring
      _ = 0 := sub_eq_zero.mpr h1
  rcases mul_eq_zero.mp h with p|m
  · rw [sub_eq_zero.mp p] at h2
    left
    calc
      _ = 4*(y*(y+v))+v^2 := by ring
      _ = _ := by rw [h2]; ring
  · rw [eq_neg_of_add_eq_zero_left m] at h2
    right
    calc
      _ = 4*(y*(y+v))+v^2 := by ring
      _ = _ := by rw [h2]; ring


theorem leaf_bound (q : ℕ → ℝ) (hi : q 0 = 1)
    (hr : ∀ i, q (i+1) = q i - (q i)^2/2)
    (n : ℕ) : 0 < q n ∧ q n ≤ 1 ∧ ((n:ℝ)+2)*q n ≤ 2 := by
  induction n with
  | zero => norm_num [hi]
  | succ i ih =>
    obtain ⟨hx, hu, hm⟩ := ih
    have he := hr i
    have hy : 0 < q (i+1) := by nlinarith
    have aux : (2+q i)*q (i+1) ≤ 2*q i := by
      rw [he]
      linarith only [mul_nonneg (sq_nonneg (q i)) hx.le]
    refine ⟨hy, by nlinarith, ?_⟩
    push_cast
    apply le_of_mul_le_mul_left _ hx
    linarith only [mul_le_mul_of_nonneg_right hm hy.le, aux]

end Erdos.P243Runs
