module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.NormNum

/-! Arithmetic of the modular test and its extension to a block of high bits. -/
@[expose] public section
namespace Erdos.P261

def test (q K W S c : ℤ) := q*K*W - q*S + c

/-- In (2) the position a has weight u=2^a, and u v=2^l.
Switching that bit in either direction preserves the test if v divides K-a. -/
theorem flip (q K W S c a u v b : ℤ) (old : u*v ∣ test q K W S c)
    (free : v ∣ K-a) :
    u*v ∣ test q K (W + b*u) (S + b*u*a) c := by
  obtain ⟨k,hk⟩ := old
  obtain ⟨j,hj⟩ := free
  refine ⟨k + q*b*j, ?_⟩
  unfold test at *
  rw [show K = a + v*j by linarith] at hk ⊢
  rw [mul_add (u*v) k, ← hk]
  ring

/-- Formula (4). d=2^h and v=2^t. The high bits supply Y and their
contribution to S is d A. -/
theorem lift (q K W S c d v z Y A b : ℤ)
    (compat : v ∣ d) (old : test q K W S c = d*b)
    (block : v ∣ b + q*W*z + q*(K*Y-A)) :
    d*v ∣ test q (K+d*z) (W+d*Y) (S+d*A) c := by
  obtain ⟨j,hj⟩ := compat
  obtain ⟨m,hm⟩ := block
  refine ⟨m + q*j*z*Y, ?_⟩
  rw [mul_add (d*v) m, mul_assoc d v m, ← hm]
  unfold test at *
  rw [hj] at old ⊢
  linarith only [old]

theorem balance (n m S D p : ℤ) (h : (n+m)*D = p-2+S) :
    p-n-m-2=(n+m)*(D-1)-S := by linarith

/-- Stopped first moment and survival in the open interval (0,M).
One step of the induction can correspond to a whole block of bits. -/
theorem survival (p M s:ℝ) (r : ℕ) (hit stay mass:ℕ→ℝ) (hp : p≤1)
    (h0 : hit 0=0) (m0 : mass 0=1/2) (mass_end : 0≤mass r)
    (hs : stay 0 ≤1)
    (charge : ∀j, M*(hit (j+1)-hit j)+ mass (j+1) ≤ mass j)
    (drop : ∀ j, stay (j+1) ≤ (1-p)*stay j)
    (event : s ≤ hit r+stay r) (hm : 0<M) :
    M*s ≤ 1/2 + M*(1-p)^r := by
  have h : ∀ j, M*hit j + mass j ≤ 1/2 ∧ stay j ≤ (1-p)^j := by
    intro j
    induction j with
    | zero => simp [h0,m0,hs]
    | succ j ih =>
      constructor
      · linarith only [charge j,ih.1]
      · rw [pow_succ']
        exact (drop j).trans (mul_le_mul_of_nonneg_left ih.2 (by linarith))
  linarith only [(h r).1,mass_end,mul_le_mul_of_nonneg_left ((h r).2) hm.le,
    mul_le_mul_of_nonneg_left event hm.le]

end Erdos.P261
