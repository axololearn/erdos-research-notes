module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Local deletion, block estimates and the trace argument for pinned ties. -/

@[expose] public section
namespace Erdos.P982Rank

theorem quota {n d k : ℕ} (hk : k < n) (hd : d < n)
    (h : k + (n-1-d) < n-1) :
    k+1 ≤ d ∧ n ≤ n-1-k+d := by omega

theorem directions {n m l : ℕ} (hn : 3 ≤ n) (hm : n ≤ m)
    (hl : l ≤ (n-1)/2+1) : n/2 ≤ m-l ∧ 2*(n/2) ≤ m := by omega

theorem pairs {a b c : ℝ} :
    3 * (a*b + a*c + b*c) ≤ (a+b+c)^2 := by
  nlinarith [sq_nonneg (a-b), sq_nonneg (a-c), sq_nonneg (b-c)]

theorem weighted {a b c u : ℝ} (hu : 1 ≤ u) :
    (4*u-1)*(u*a*(b+c) + b*c) ≤ u^2 * (a+b+c)^2 := by
  have hn := mul_nonneg (show 0 ≤ 4*u-1 by linarith) (sq_nonneg (b-c))
  linarith only [show 4 * (u^2 * (a+b+c)^2 - (4*u-1)*(u*a*(b+c) + b*c)) =
      (2*u*a - (2*u-1)*(b+c))^2 + (4*u-1)*(b-c)^2 by ring,
      sq_nonneg (2*u*a - (2*u-1)*(b+c)), hn]

theorem budget {u : ℝ} (hu : 1 ≤ u) :
    (4*u+2)*u ≤ (4*u-1)*(u+1) := by nlinarith

theorem trace_estimate {n t h r : ℝ} (hn : 0 < n) (hh : 0 < h)
    (ha : t ≤ 2*n) (hm : h*r ≤ 16*n)
    (ht : (2*n)^2 ≤ (2*n-t)*(2*n+r)) :
    t*(h+8) ≤ 16*n := by
  have h1 := mul_le_mul_of_nonneg_left ht hh.le
  have h2 := mul_le_mul_of_nonneg_left hm (show 0 ≤ 2*n-t by linarith)
  have h3 : 2*n*(t*(h+8)) ≤ 2*n*(16*n) := by linarith only [h1,h2]
  exact le_of_mul_le_mul_left h3 (by linarith)

theorem absolute_bound {n t : ℕ} (h : t*(n/2+8) ≤ 16*n) : t < 32 := by
  by_contra! h'
  have h1 := Nat.mul_le_mul_right (n/2+8) h'
  omega

end Erdos.P982Rank
