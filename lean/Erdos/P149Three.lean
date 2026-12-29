module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp

/-! Weight, order, and Hall estimates for three extra edges. -/
@[expose] public section
namespace Erdos.P149Three

variable {V : Type*} {S : Finset V}

theorem tangent (p r : ℝ) (hp : 0 < p) : 2*r ≤ p+r^2*(1/p) := by
  field_simp
  nlinarith only [sq_nonneg (p-r)]

theorem weight (p : V → ℝ) (r : ℝ) (hp : ∀ x ∈ S, 0 < p x) :
    (S.card : ℝ)*(2*r) ≤ (∑ x ∈ S, p x) + r^2*(∑ x ∈ S, 1/p x) := by
  have h := Finset.sum_le_sum (s:=S) (fun x hx => tangent (p x) r (hp x hx))
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, ← Finset.mul_sum] at h
  exact h

/-- The contradiction in the two-triangle case. The sets of neighbours in each
triangle contribute b and c. The internal nondegree in the remainder is a. -/
theorem two (p a b c : V → ℝ) (r : ℝ) (hr : 0 < r) (m : (S.card : ℝ) = 2*r+1)
    (hp : ∀ x ∈ S, 0 < p x)
    (form : ∀ x ∈ S, p x = a x + b x + c x - 3)
    (ha : ∀ x ∈ S, a x ≤ r)
    (hb : (∑ x ∈ S, b x) ≤ (S.card : ℝ)+r)
    (hc : (∑ x ∈ S, c x) ≤ (S.card : ℝ)+r)
    (ha' : (∑ x ∈ S, a x/p x) < (S.card : ℝ))
    (hb' : (∑ x ∈ S, b x/p x) ≤ 3 ∨
           (∑ x ∈ S, b x/p x) ≤ (∑ x ∈ S, 1/p x)+1)
    (hc' : (∑ x ∈ S, c x/p x) ≤ 3 ∨
           (∑ x ∈ S, c x/p x) ≤ (∑ x ∈ S, 1/p x)+1) : False := by
  have hsum := Finset.sum_le_sum ha
  rw [Finset.sum_const, nsmul_eq_mul] at hsum
  have hf := Finset.sum_congr (rfl : S=S) form
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib,
      Finset.sum_const, nsmul_eq_mul] at hf
  have W : 2 < ∑ x ∈ S, 1/p x := by
    by_contra! bad
    have h := weight p r hp
    have h' := mul_le_mul_of_nonneg_left bad (sq_nonneg r)
    rw [m] at h hsum hf hb hc
    linarith only [hr, h', hsum, hf, hb, hc, h]
  have pt : ∀ x ∈ S, (1:ℝ) = a x/p x+b x/p x+c x/p x-3*(1/p x) := by
    intro x hx
    have h := hp x hx
    field_simp
    linarith only [form x hx]
  have hw := Finset.sum_congr (rfl : S=S) pt
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib,
      ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul, mul_one] at hw
  rcases hb' with h₁ | h₁ <;> rcases hc' with h₂ | h₂ <;>
    linarith only [ha', h₁, h₂, hw, W]

/-- Excess allowed for the universal clique after deleting three triangles. -/
theorem slack (p x : V → ℝ) (r : ℝ)
    (card : (S.card : ℝ) = r) (hr : 0 < r)
    (hp : ∀ i ∈ S, 0 < p i)
    (hx : ∀ i ∈ S, p i = r+1-x i)
    (hw : (∑ i ∈ S, 1/p i) < 1) :
    (∑ i ∈ S, x i) < r := by
  have g := weight p r hp
  have f := Finset.sum_congr (rfl : S=S) hx
  rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, card] at f
  rw [card] at g
  linarith only [g, f, mul_lt_mul_of_pos_left hw (pow_pos hr 2)]

theorem holes (r s : ℕ) (lo : 1 < s) (hi : s < r)
    (price : s * (r-s) ≤ r-1) : s+1 = r := by
  by_contra hne
  obtain ⟨i, h⟩ := Nat.exists_eq_add_of_le (show 2 ≤ s by omega)
  obtain ⟨j, g⟩ := Nat.exists_eq_add_of_le (show s+2 ≤ r by omega)
  rw [show r-s = 2+j by omega, show r-1 = s+1+j by omega, h] at price
  nlinarith only [price, Nat.zero_le (i*j)]


/-- When the exceptional triangles are all based on a single triangle,
count the total price of deleting one of two neighbours at each exterior point. -/
theorem triangle_price (p : V → ℝ) (positive : ∀ x ∈ S, 28 ≤ p x)
    (size : S.card = 3) :
    ∑ x ∈ S, (2 * (1 / p x) + (p x-1) * (1/p x) / 2) < 2 := by
  have u := Finset.sum_le_sum (s:=S)
    (f:=fun x => 2 * (1 / p x) + (p x-1) * (1/p x) / 2)
    (g:=fun _ => (31/56:ℝ)) (by
       intro x hx
       have ht := positive x hx
       have hv : 0 < p x := by linarith
       field_simp
       linarith)
  rw [Finset.sum_const, nsmul_eq_mul, size] at u
  linarith

theorem pair (r t i j k : ℕ) (size : 6 ≤ r) (hi : i ≤ j) (hj : j ≤ k)
    (sum : t = i+j+k) (cheap : 2*t+1 ≤ 3*r) :
    i+j < r ∧ (r-1 ≤ i+j → k < r-1 ∧ t > r) := by omega

theorem reserve (r a t : ℕ) (steps : a=2 ∨ a=3) (total : a*t ≤ a*r+3) :
    t ≤ r+1 := by
  rcases steps with rfl | rfl <;> omega

theorem pentagon (h : ℝ) (large : 40 ≤ h) (s e f : ℝ)
    (hx : 0 ≤ e) (hy : 0 ≤ f) (heq : s = h-2)
    (budget : s/h + 2/(h+2) + e/h^2 + f/(h+2)^2 < 1) :
    e < 4 ∧ f < 5 := by
  have hh : 0 < h := by linarith
  have ht : 0 < h+2 := by linarith
  subst s
  field_simp at budget
  constructor
  · by_contra! hn
    nlinarith only [hh, budget, mul_le_mul_of_nonneg_right hn (sq_nonneg (h+2)),
      mul_nonneg hy (sq_nonneg h)]
  · by_contra! hn
    nlinarith only [budget, mul_le_mul_of_nonneg_right hn (sq_nonneg h),
      mul_nonneg hx (sq_nonneg (h+2)), mul_le_mul_of_nonneg_right large hh.le, large]

end Erdos.P149Three
