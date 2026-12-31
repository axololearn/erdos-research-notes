module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Pointwise dyadic bound and shifted Kraft budget in problem 963. -/
@[expose] public section
namespace Erdos.P963Step

/-- Tangent at j and j+1 on the nonnegative integers. -/
theorem tangent (n j : ℕ) :
    (n+1)*2^j ≤ j*2^j+2^n := by
  rcases le_or_gt j n with hn|hn
  · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
    have aux (s : ℕ) : s+1 ≤ 2^s := by
      induction s with
      | zero => simp
      | succ s ih => rw [pow_succ]; omega
    have h := Nat.mul_le_mul_left (2^j) (aux k)
    rw [pow_add]
    nlinarith only [h]
  · exact le_trans (Nat.mul_le_mul_right _ hn) (Nat.le_add_right _ _)

/-- Clear powers in (d-h-J)_+ ≤ j-1+2^(d-h-J-j). -/
theorem shifted (d h J j : ℕ) (hj : 1 ≤ j) :
    ((d-h-J)+1)*2^(j+h+J) ≤ j*2^(j+h+J)+2^d := by
  by_cases h0 : d < h+J
  · have hz : d-h-J = 0 := by omega
    rw [hz,zero_add]
    exact le_trans (Nat.mul_le_mul_right _ hj) (Nat.le_add_right _ _)
  · have t := Nat.mul_le_mul_right (2^(h+J)) (tangent (d-h-J) j)
    rw [Nat.add_mul (j*2^j), mul_assoc, mul_assoc, ← pow_add, ← pow_add] at t
    rw [show d-h-J+(h+J)=d by omega, ← add_assoc] at t
    exact t

/-- N=2^d, R the number of complete pivots, P the total number.
    The hypothesis budget includes the discounted cost of the short pivots. -/
theorem position (S N R P K : ℝ)
    (budget : 2*(S+P-R) ≤ (K+1)*N)
    (many : N ≤ P) (kraft : 2*(P-R) ≤ N) (cells : 2 ≤ K) :
    S ≤ K*R := by
  nlinarith [mul_nonneg (sub_nonneg.mpr (show 1 ≤ K by linarith))
    (sub_nonneg.mpr (show N ≤ 2*R by linarith))]

/-- Upper envelope W allowing variable density u. -/
theorem envelope (S N R P K u W : ℝ)
    (budget : 2*(S+P-R) ≤ (K+1)*N)
    (many : u*N ≤ P) (kraft : 2*(P-R) ≤ N) (part : R ≤ P)
    (hw : 0 ≤ W) (hn : 0 ≤ N) (left : K ≤ W*(2*u-1)) (right : K+1 ≤ W*(2*u)) :
    S ≤ W*R := by
  rcases le_total 1 W with h|h
  · have t : (2*u-1)*N ≤ 2*R := by linarith
    nlinarith only [budget, many, mul_le_mul_of_nonneg_right left hn,
      mul_le_mul_of_nonneg_left t (sub_nonneg.mpr h)]
  · nlinarith only [budget,many, mul_le_mul_of_nonneg_right right hn,
      mul_le_mul_of_nonneg_left (show R ≤ P by exact part) (sub_nonneg.mpr h),
      mul_le_mul_of_nonneg_left many hw]

end Erdos.P963Step
