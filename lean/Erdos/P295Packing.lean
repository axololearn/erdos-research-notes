module
public import Mathlib.Data.Rat.BigOperators
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

/-! Counting pairs of unit fractions and the ternary packing argument. -/
@[expose] public section
namespace Erdos.P295Packing
open Finset

theorem determinant {p a b c d : ℤ} (h₁ : p ∣ a + b) (h₂ : p ∣ c + d) :
    p ∣ a*d - b*c := by
  have h := dvd_sub (dvd_mul_of_dvd_left h₁ d) (dvd_mul_of_dvd_left h₂ b)
  convert h using 1
  ring

theorem pair_equation {p q a b k g t : ℕ}
    (h : a + b = p * k) (h' : q = t * (a*b)) (hg : g = t*k) :
    p * (g*a) * (g*b) = q * (g*a+g*b) := by
  rw [← mul_add, h,h',hg]
  ring

/-- For uniform independent centres, a position which is zero in the output
has expected cost 2t(1-t)+4ab, with a+b=t. -/
theorem zero_cost (a b : ℚ) :
    2*(a+b)*(1-(a+b)) + 4*a*b ≤ 2*(a+b)-(a+b)^2 := by
  nlinarith [sq_nonneg (a-b)]

/-- Elementary inequality behind splitting the second moments into the two
groups, using only a rational minorant for sqrt(2). -/
theorem variance_charge (u v l a b : ℚ)
    (hu : 0 < u) (hv : 0 < v)
    (ha : l^2 ≤ u*a) (hb : l^2 ≤ v*b) :
    (3+2*(14142/10000 : ℚ))*l^2 ≤ (u+v)*(a+2*b) := by
  let r : ℚ := 14142/10000
  have sq : 0 ≤ (v-r*u)^2 := sq_nonneg _
  have s : r^2 ≤ 2 := by norm_num [r]
  have hl : (2*r*u*v) * l^2 ≤ (2*u^2 + v^2) * l^2 := by
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
    nlinarith [mul_le_mul_of_nonneg_right s (sq_nonneg u)]
  have h1 := mul_le_mul_of_nonneg_left ha (show 0 ≤ v^2 by positivity)
  have h2 := mul_le_mul_of_nonneg_left hb (show 0 ≤ u^2 by positivity)
  have h3 : 2*r*l^2 ≤ v*a + 2*u*b := by
    apply le_of_mul_le_mul_left _ (mul_pos hu hv)
    linarith only [h1,h2,hl]
  change (3+2*r)*l^2 ≤ _
  linarith only [ha,hb,h3]

theorem overlap {x M : ℚ}
    (hk : x ≤ 509/50000)
    (hm : 0 < M)
    (h : (40120/1000000)*(M-1) ≤ (4*x-(3+2*(14142/10000))*x^2)*M) :
    M ≤ 10030 := by
  have t : 4*x-(3+2*(14142/10000))*x^2 < 40116/1000000 := by
    have a : (0:ℚ) ≤ 4-(3+2*(14142/10000))*(509/50000+x) := by linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr hk) a]
  linarith [mul_lt_mul_of_pos_right t hm]

theorem volume {I A : Type*} (C : Finset I) (U : Finset A)
    (hit : I → A → ℕ) (ball q : ℕ)
    (left : ∀ i ∈ C, ball ≤ ∑ x ∈ U, hit i x)
    (right : ∀ x ∈ U, ∑ i ∈ C, hit i x ≤ q) :
    C.card * ball ≤ U.card * q := by
  calc
    _ = ∑ _i ∈ C, ball := by simp
    _ ≤ ∑ i ∈ C, ∑ x ∈ U, hit i x := sum_le_sum left
    _ = ∑ x ∈ U, ∑ i ∈ C, hit i x := sum_comm
    _ ≤ ∑ _x ∈ U, q := sum_le_sum right
    _ = _ := by simp

end Erdos.P295Packing
