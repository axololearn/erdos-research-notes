module
public import Erdos.P461Jump
public import Mathlib.Tactic.Positivity

/-! Dense divisors, depth and repeated square losses. -/
@[expose] public section
namespace Erdos.P461Blocks

theorem next {p q a b x T : ℕ}
    (dense : p ≤ q*a) (size : q*x ≤ T) (split : x = a*p*b) :
    p^2*b ≤ T := by
  calc
    p^2*b = p*(p*b) := by ring
    _ ≤ (q*a)*(p*b) := Nat.mul_le_mul_right _ dense
    _ = q*x := by rw [split]; ring
    _ ≤ T := size

theorem depth {m : ℕ} {R : ℕ → ℝ}
    (step : ∀ i < m, 2*R (i+1) ≤ R i) :
    2^m*R m ≤ R 0 := by
  induction m with
  | zero => simp
  | succ n ih =>
    have prev := ih fun i hi => step i (by omega)
    rw [pow_succ, mul_assoc]
    exact (mul_le_mul_of_nonneg_left (step n (by omega)) (by positivity)).trans prev

theorem iterate {E : ℕ → ℝ} {m : ℕ}
    (step : ∀ i < m, (E (i+1))^2 ≤ E i) :
    (E m)^(2^m : ℕ) ≤ E 0 := by
  induction m with
  | zero => simp
  | succ n ih =>
    have prev := ih fun i hi => step i (by omega)
    rw [pow_succ', pow_mul]
    exact (pow_le_pow_left₀ (sq_nonneg _) (step n (by omega)) _).trans prev

end Erdos.P461Blocks
