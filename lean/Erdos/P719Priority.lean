module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Tournament caps, unique extension and priority charges. -/

@[expose] public section
namespace Erdos.P719.Priority

/-- Sign bits on xy,xz,yz,xw,yw,zw. Check the three cyclic orders modulo
reversal. In the first two, the common antipodal pairs are xy and xz. -/
def mark (xy xz yz xw yw zw : Bool) : Prop :=
  (xz ^^ yz) ≠ (xw ^^ yw) ∧
  (xy ^^ !yz) ≠ (xw ^^ zw) ∧
  (xy ^^ yw) ≠ (xz ^^ zw)

theorem cap {xy xa ya xb yb xc yc ab ac bc : Bool}
    (h₁ : mark xy xa ya xb yb ab)
    (h₂ : mark xy xa ya xc yc ac)
    (h₃ : mark xy xb yb xc yc bc) : False := by
  have h : ∀ p q r : Bool, p ≠ q → p ≠ r → q ≠ r → False := by decide
  exact h _ _ _ h₁.1 h₂.1 h₃.1

theorem unique (xy xz yz xw : Bool) :
    ∃! choice : Bool × Bool, mark xy xz yz xw choice.1 choice.2 := by
  refine ⟨(!((xz ^^ yz) ^^ xw), !((xy ^^ !yz) ^^ xw)), ?_, ?_⟩
  · cases xy <;> cases xz <;> cases yz <;> cases xw <;> simp [mark]
  · have forced : ∀ a b c d : Bool, (a ^^ b) ≠ (c ^^ d) → d = !((a ^^ b) ^^ c) := by
      decide
    intro p h
    exact Prod.ext (forced _ _ _ _ h.1) (forced _ _ _ _ h.2.1)

open Finset

theorem four {ι : Type*} (B : Finset ι) (d W : ι → ℝ) (a e m : ℝ)
    (base : (B.card : ℝ) = 4*m - a)
    (degrees : ∑ i ∈ B, d i = 2*e)
    (lower : ∀ i ∈ B, 2/7 - 2/43 * d i ≤ W i)
    (cost : 2*a + 28/43 * e ≤ m) :
    m ≤ ∑ i ∈ B, W i := by
  have h := sum_le_sum lower
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul, ← mul_sum, base, degrees] at h
  linarith

theorem five {ι : Type*} (B : Finset ι) (d W : ι → ℝ) (a e m : ℝ)
    (base : (B.card : ℝ) = 5*m - a)
    (degrees : ∑ i ∈ B, d i = 2*e)
    (lower : ∀ i ∈ B, 1/4 - 1/32 * d i ≤ W i)
    (cost : 4*a + e ≤ 4*m) :
    m ≤ ∑ i ∈ B, W i := by
  have h := sum_le_sum lower
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul, ← mul_sum, base, degrees] at h
  linarith
end Erdos.P719.Priority
