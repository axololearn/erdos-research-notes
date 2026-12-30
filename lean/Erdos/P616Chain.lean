module
public import Mathlib.Data.Nat.Basic
/-! Arithmetic for a chain of exclusion sets after the minimum-pair reduction. -/
@[expose] public section
namespace Erdos.P616.Chain

theorem mixed {t k s p a b : ℕ} (band : 3*k < t) (pos : 0 < s)
    (trace : p ≤ s+k)
    (excess : 2*(t+s)+a+b+t ≤ 5*t+k+2+p) :
    min a b ≤ 2*(t-k) := by
  omega

theorem jump {t k f M : ℕ} (band : 3*k < t) (low : t < f)
    (excess : f + 2*(M+(t-k)) ≤ 5*t+k+2) :
    2*M ≤ 2*t+3*k+1 ∧ M ≤ 2*t-k := by
  omega

theorem two_budgets {t k M : ℕ} (band : 3*k < t)
    (cap : M ≤ 2*t-k) (last : t+k < M) :
    ∃ j ≤ k, M ≤ (t-k)+(t-j) ∧ ∀ m : ℕ, t+j < m →
      5*t+k+2 < M + 2*m + (t-k) + (t-j) := by
  refine ⟨min k (2*t-k-M), ?_, ?_, ?_⟩
  · omega
  · omega
  · intro m h
    omega

theorem star {t i a b z : ℕ}
    (left : 2*t+1 ≤ a) (right : 2*t+1 ≤ b)
    (unionBound : a + b + i ≤ 3*t+1 + z) : t+i < z := by
  omega

end Erdos.P616.Chain
