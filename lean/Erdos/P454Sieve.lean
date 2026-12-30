module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith

/-! The finite quadratic form and the two affine comparisons for the bilateral result. -/
@[expose] public section
namespace Erdos.P454Sieve
open Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem inverted (m v : ι → ι → ℝ) (u w : ι → ℝ)
    (hinv : ∀ i j, ∑ d, m i d * v d j = if i = j then 1 else 0)
    (hw : ∀ d, w d = ∑ j, v d j * u j) (i : ι) :
    ∑ d, m i d * w d = u i := by
  simp_rw [hw, mul_sum, ← mul_assoc]
  rw [sum_comm]
  simp_rw [← sum_mul, hinv]
  simp

omit [DecidableEq ι] in
theorem quadratic (m : ι → ι → ℝ) (g w : ι → ℝ) :
    (∑ d, ∑ e, w d * w e * (∑ i, m i d * m i e / g i)) =
      ∑ i, (∑ d, m i d * w d)^2 / g i := by
  simp_rw [mul_sum]
  conv_lhs =>
    arg 2; ext d; rw [sum_comm]
  rw [sum_comm]
  simp_rw [pow_two, div_eq_mul_inv, sum_mul, mul_sum, sum_mul]
  refine sum_congr rfl fun i _ => sum_congr rfl fun d _ => sum_congr rfl fun e _ => ?_
  ring

theorem mainTerm (m v : ι → ι → ℝ) (mu g w : ι → ℝ) (G : ℝ)
    (hinv : ∀ i j, ∑ d, m i d * v d j = if i = j then 1 else 0)
    (hw : ∀ d, w d = ∑ j, v d j * (mu j * g j / G))
    (hg : ∀ i, g i ≠ 0) (hmu : ∀ i, mu i ^ 2 = 1)
    (hG : G = ∑ i, g i) (pos : G ≠ 0) :
    (∑ d, ∑ e, w d * w e * (∑ i, m i d * m i e / g i)) = 1 / G := by
  rw [quadratic]
  calc
    _ = ∑ i, g i / G^2 := by
      refine sum_congr rfl fun i _ => ?_
      rw [inverted m v (fun j => mu j * g j / G) w hinv hw i]
      rw [div_pow, mul_pow, hmu]
      have hi := hg i
      field_simp
    _ = _ := by
      simp_rw [div_eq_mul_inv]
      rw [← sum_mul, ← hG]
      field_simp

theorem separation (x y z a b l m r t E : ℝ) (he : 0 < E)
    (hp : x + z = 2*y)
    (hl : l - a*x - b ≤ t) (hr : r - a*z - b ≤ t)
    (hm : t+E ≤ m - a*y - b) (ht : 2*m ≤ l+r+E) : False := by
  have h := congrArg (fun w : ℝ => a*w) hp
  linarith

theorem anchor (p r x y a b t v D c τ : ℝ)
    (ht : τ = 1 ∨ τ = -1) (hy : y = x+t*v)
    (hl : c ≤ τ*p-a*x-b) (hu : τ*p-a*x-b < c+D)
    (hl' : c ≤ τ*(p+r)-a*y-b) (hu' : τ*(p+r)-a*y-b < c+D) :
    -D < r - τ*a*v*t ∧ r - τ*a*v*t < D := by
  subst y
  rcases ht with h|h <;> subst τ <;> constructor <;> linarith

end Erdos.P454Sieve
