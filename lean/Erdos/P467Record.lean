module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp

/-! Real inequalities after taking logarithms, for record cutoffs. -/
@[expose] public section
namespace Erdos.P467Record

theorem progression {Y Yp p : ℕ} (hp : 0 < p) (h : Y/p ≤ Yp) :
    Y + 1 ≤ (Yp+1) * p := by
  have hd := Nat.div_add_mod Y p
  have hm := Nat.mod_lt Y hp
  have hle := Nat.mul_le_mul_left p h
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm Yp]
  omega

theorem rescale {a s b v w : ℝ}
    (ha : 0 ≤ a) (hs : 0 ≤ s) (hw : 0 < w)
    (hv : v^2 ≤ w^2) (cut : b ≤ a/w^2) :
    a/w^2 * (s*v^2-1) ≤ a*s-b := by
  have h : 0 ≤ a/w^2 := div_nonneg ha (sq_nonneg w)
  have h' : a/w^2 * w^2 = a := div_mul_cancel₀ _ (pow_ne_zero 2 hw.ne')
  linarith [mul_le_mul_of_nonneg_left hv (mul_nonneg h hs), congrArg (s * ·) h']

theorem step {M N k C : ℝ}
    (hk : 1 < k) (hc : 0 ≤ C) (raise : N ≤ M+C/k^2) :
    N+C/k ≤ M+C/(k-1) := by
  have h0 : 0 < k := by linarith
  have h1 : 0 < k-1 := by linarith
  have h : C/k^2+C/k ≤ C/(k-1) := by
    field_simp
    linarith
  linarith

end Erdos.P467Record
