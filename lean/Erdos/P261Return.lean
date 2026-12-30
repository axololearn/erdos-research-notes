module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Rational phase and exclusion of one endpoint in the return argument. -/
@[expose] public section
namespace Erdos.P261.Return

def phase (h c x t f a b : ℝ) := h - c*x - t*b - a*f

def err (a t x b B M f : ℝ) := -t*(x-B*b) - a*(M-B*f)

/-- t = D + i H, b is the current phase. -/
theorem split (h c x t f a b B M : ℝ) :
    B*(h-c*x)-t*x-a*M = B*phase h c x t f a b + err a t x b B M f := by
  unfold phase err
  ring

theorem right_open {B c h e p u : ℝ} (bp : 0 < B) (big : u < e)
    (mass : h = B*p+e) (cap : h ≤ c*B+u) : p < c := by
  by_contra! g
  linarith only [big,mass,cap,mul_le_mul_of_nonneg_left g bp.le]

theorem left_open {B h e p : ℝ} (bp : 0 < B) (small : e < 0)
    (mass : h = B*p+e) (floor : 0 ≤ h) : 0 < p := by
  by_contra! g
  linarith only [small,mass,floor,mul_nonpos_of_nonneg_of_nonpos bp.le g]

theorem unique {x y : ℤ} {c h t f a b : ℝ} (cp : 0 < c)
    (window :
      (0 ≤ phase h c x t f a b ∧ phase h c x t f a b < c ∧
       0 ≤ phase h c y t f a b ∧ phase h c y t f a b < c) ∨
      (0 < phase h c x t f a b ∧ phase h c x t f a b ≤ c ∧
       0 < phase h c y t f a b ∧ phase h c y t f a b ≤ c)) :
    x = y := by
  unfold phase at window
  rcases lt_trichotomy x y with l|r|g
  · have z : (x : ℝ)+1 ≤ y := by exact_mod_cast show x+1 ≤ y by omega
    rcases window with ⟨u,v,w,r⟩ | ⟨u,v,w,r⟩ <;>
      linarith only [u,v,w,r,mul_le_mul_of_nonneg_left z cp.le]
  · exact r
  · have z : (y : ℝ)+1 ≤ x := by exact_mod_cast show y+1 ≤ x by omega
    rcases window with ⟨u,v,w,r⟩ | ⟨u,v,w,r⟩ <;>
      linarith only [u,v,w,r,mul_le_mul_of_nonneg_left z cp.le]

theorem alternate {a t x b B M f l : ℝ} (pos : 0 < a)
    (nl : 0 ≤ l) (nz : x-B*b ≠ 0)
    (h : a*|M-B*f-l*(x-B*b)| < t*|x-B*b|) :
    0 < (x-B*b) ∧ err a t x b B M f < 0 ∨
    (x-B*b) < 0 ∧ 0 < err a t x b B M f := by
  unfold err
  rcases nz.lt_or_gt with n|n
  · right
    refine ⟨n, ?_⟩
    rw [abs_of_neg n] at h
    linarith only [h, mul_le_mul_of_nonneg_left (le_abs_self (M-B*f-l*(x-B*b))) pos.le,
      mul_nonpos_of_nonneg_of_nonpos (mul_nonneg pos.le nl) n.le]
  · left
    refine ⟨n, ?_⟩
    rw [abs_of_pos n] at h
    linarith only [h, mul_le_mul_of_nonneg_left (neg_le_abs (M-B*f-l*(x-B*b))) pos.le,
      mul_nonneg (mul_nonneg pos.le nl) n.le]

end Erdos.P261.Return
