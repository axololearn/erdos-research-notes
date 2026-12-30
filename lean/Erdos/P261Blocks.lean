module
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! Certifying a digit block by two weighted integers. -/
@[expose] public section
namespace Erdos.P261.Blocks

inductive Run : ℤ → ℤ → ℕ → ℤ → Prop
| nil (k x : ℤ) : Run k x 0 x
| step {k x y b : ℤ} {m : ℕ} (bit : b = 0 ∨ b = 1)
    (later : Run (k+1) (2*x - (k+1)*b) m y) : Run k x (1+m) y

theorem join {k x y z : ℤ} {m n : ℕ}
    (a : Run k x m y) (b : Run (k+m) y n z) : Run k x (m+n) z := by
  induction a with
  | nil k x => simpa using b
  | @step k x y d m h r ih =>
    rw [Nat.add_assoc]
    apply Run.step h
    apply ih
    rw [show k+1+(m:ℤ) = k+((1+m:ℕ):ℤ) by push_cast; ring]
    exact b

inductive Block : ℕ → ℤ → ℤ → Prop
| digit {d : ℤ} (h : d = 0 ∨ d = 1) : Block 1 d d
| cat {m n : ℕ} {u v w z : ℤ} (a : Block m u v) (b : Block n w z) :
    Block (m+n) (2^n*u+w) (2^n*v + m*w + z)

theorem certify {m : ℕ} {u v : ℤ} (h : Block m u v) (k x : ℤ) :
    Run k x m (2^m*x-k*u-v) := by
  induction h generalizing k x with
  | @digit d h =>
    rw [show (2:ℤ)^1*x-k*d-d = 2*x-(k+1)*d by ring]
    exact Run.step h (Run.nil _ _)
  | @cat m n u v w z a b ih jh =>
    have r := join (ih k x) (jh (k+m) _)
    rw [show (2:ℤ)^(m+n)*x-k*(2^n*u+w)-(2^n*v+m*w+z) =
        2^n*(2^m*x-k*u-v)-(k+m)*w-z by rw [pow_add]; ring]
    exact r

theorem valid {k x y : ℤ} {m : ℕ} (h : Run k x m y)
    (hk : 0 ≤ k) (hy : 0 ≤ y ∧ y ≤ k+m+2) : 0 ≤ x ∧ x ≤ k+2 := by
  induction h with
  | nil k x => simpa using hy
  | @step k x y d m h r ih =>
    specialize ih (by omega) (by omega)
    rcases h with rfl | rfl <;> simp at ih <;> omega

theorem sample : Run 2 2 6 0 := by
  have o : Block 1 0 0 := .digit (.inl rfl)
  have i : Block 1 1 1 := .digit (.inr rfl)
  have b : Block 6 37 54 := .cat (.cat i (.cat o o)) (.cat i (.cat o i))
  exact certify b 2 2

end Erdos.P261.Blocks
