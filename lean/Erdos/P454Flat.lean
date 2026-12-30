module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Finite moves in the two density arguments for midpoint primes. -/
@[expose] public section
namespace Erdos.P454Flat

/-- Approximate midpoint convexity on the marked locations. -/
def Mid (A : ℤ → Prop) (g : ℤ → ℝ) (e : ℝ) : Prop :=
  ∀ x y z, A x → A y → A z → x + z = 2*y → 2*g y ≤ g x + g z + e

/-- Extrapolate a height difference from X to a reflection, with two errors. -/
theorem escape (A : ℤ → Prop) (g : ℤ → ℝ) (e : ℝ)
    (h : Mid A g e) (x y i : ℤ) (hx : A x) (hy : A y)
    (hl : A (y-i)) (hr : A (y+i))
    (hl' : A (2*(y-i)-x)) (hr' : A (2*(y+i)-x)) :
    ∃ z, A z ∧ 2*(g y - g x) - 2*e ≤ g z - g x := by
  have h₀ := h _ _ _ hl hy hr (by ring)
  have h₁ := h _ _ _ hx hl hl' (by ring)
  have h₂ := h _ _ _ hx hr hr' (by ring)
  rcases le_total (g (y-i)) (g (y+i)) with hp | hp
  · exact ⟨_, hr', by linarith⟩
  · exact ⟨_, hl', by linarith⟩

/-- Integer heights in a common affine strip of width one quarter lie
exactly on a progression when their abscissas do. -/
theorem strip (x y z : ℝ) (a b : ℝ) (l m r : ℤ)
    (hp : x + z = 2*y)
    (hl : a*x + b ≤ l) (hr : a*z + b ≤ r)
    (hm : a*y + b ≤ m)
    (ul : (l : ℝ) < a*x + b + 1/4)
    (ur : (r : ℝ) < a*z + b + 1/4)
    (um : (m : ℝ) < a*y + b + 1/4) :
    l + r = 2*m := by
  have h := congrArg (fun w : ℝ => a*w) hp
  have lo : ((2*m-1 : ℤ) : ℝ) < ((l+r : ℤ) : ℝ) := by
    push_cast
    linarith
  have hi : ((l+r : ℤ) : ℝ) < ((2*m+1 : ℤ) : ℝ) := by
    push_cast
    linarith
  have hh : 2*m-1 < l+r := by exact_mod_cast lo
  have hh' : l+r < 2*m+1 := by exact_mod_cast hi
  omega

/-- The multiplicative test implies the nonstrict additive test within
the indicated span of values, also in the case of equality. -/
theorem good (l m r : ℤ) (hm : 0 < m) (h : l*r < m*m)
    (small : (m-l)*(r-m) < m) : 2*(-m) ≤ -l + -r := by
  by_contra! h'
  have ht : 1 ≤ l+r-2*m := by omega
  nlinarith [mul_le_mul_of_nonneg_left ht hm.le]

theorem forbidden (x y z a b : ℝ) (l m r : ℝ) (t : ℝ)
    (hp : x + z = 2*y)
    (hl : l - a*x - b < t) (hr : r - a*z - b < t)
    (hm : t ≤ m - a*y - b) (ht : 2*m ≤ l+r) : False := by
  have h := congrArg (fun w : ℝ => a*w) hp
  linarith

end Erdos.P454Flat
