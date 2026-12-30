module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Finite maxima and rate closure after the estimates of the half sieve. -/
@[expose] public section
namespace Erdos.P467Spread

theorem steps (z : ℕ → ℝ) {n : ℕ} {d : ℝ}
    (fall : ∀ i < n, d < z i - z (i+1)) (hn : 0 < n) :
    n*d < z 0 - z n := by
  induction n with
  | zero => omega
  | succ n ih =>
    have h := fall n (by omega)
    rw [Nat.cast_succ]
    by_cases he : n = 0
    · subst n
      simpa using h
    · have k := ih (fun i hi => fall i (by omega)) (by omega)
      linarith

theorem choice (z : ℕ → ℝ) {n : ℕ} {d : ℝ}
    (hn : 0 < n) (osc : z 0 - z n ≤ n*d) :
    ∃ i < n, z i - z (i+1) ≤ d := by
  by_contra! h
  exact (steps z h hn).not_ge osc

theorem pair {x x' y' a b C e f : ℝ}
    (front : x ≤ a + e) (back : y' ≤ b + e)
    (balance : C - f ≤ x' + y') (level : a + b ≤ C + f) :
    x - x' ≤ 2*e + 2*f := by linarith


theorem scale {C A b d e x : ℝ} (hc : 0 ≤ C) (hb : 0 ≤ b)
    (rec : x^8 ≤ C*(d+e)*b^7)
    (prev : d ≤ 2*A*b) (cost : e ≤ b) (bound : C*(2*A+1) ≤ A^8) :
    x^8 ≤ (A*b)^8 := by
  have h : d + e ≤ (2*A+1)*b := by linarith
  calc
    x ^ 8 ≤ C*(d+e)*b^7 := rec
    _ ≤ C*((2*A+1)*b)*b^7 :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h hc) (pow_nonneg hb 7)
    _ = C*(2*A+1)*b^8 := by ring
    _ ≤ A^8*b^8 := mul_le_mul_of_nonneg_right bound (pow_nonneg hb 8)
    _ = (A*b)^8 := by ring

end Erdos.P467Spread
