module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Algebra.GCDMonoid.Nat
public import Mathlib.Data.Nat.GCD.Basic
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith

/-! Variation of the shortest direction for the top band of problem 317. -/
@[expose] public section
namespace Erdos.P317Slope

/-- Use absolute values of coordinates, in the order (u,v) then (x,y). -/
theorem payment (s : Finset ℕ) {u v x y r : ℕ}
    (pr : ∀ p ∈ s, Nat.Prime p) (arr : ∀ p ∈ s, p ∣ r)
    (lock : ∀ p ∈ s, p ∣ y → p ∣ x)
    (line : u*y = r*v*x) :
    (∏ p ∈ s, p)^2 ∣ u^2*y := by
  rw [← Finset.prod_pow]
  apply Finset.prod_dvd_of_isRelPrime
  · intro p hp q hq h
    exact Nat.coprime_iff_isRelPrime.mp (Nat.coprime_pow_primes 2 2 (pr p hp) (pr q hq) h)
  intro p hp
  by_cases h : p ∣ u
  · exact dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd h 2) _
  have d : p ∣ r*v := dvd_mul_of_dvd_left (arr p hp) _
  have e : p ∣ y := ((pr p hp).coprime_iff_not_dvd.mpr h).dvd_of_dvd_mul_left
    (line.symm ▸ dvd_mul_of_dvd_left d x)
  have t : p^2 ∣ u*y := by
    rw [line, pow_two]
    exact mul_dvd_mul d (lock p hp e)
  exact dvd_mul_of_dvd_right (((pr p hp).coprime_pow_of_not_dvd h).symm.dvd_of_dvd_mul_left t) _

theorem duration {m n a b c : ℝ} (moves : n-m ≤ c+a+b/2)
    (first : a ≤ m/4+c) (last : b ≤ n/4+c) :
    7*n ≤ 10*m + 20*c := by linarith


/-- The induction inequality for the counting function at a terminal index. -/
theorem mass {t x l d : ℝ} (tpos : 0 < t) (xpos : 0 < x)
    (xle : x ≤ t) (dl : d/l ≤ 1) (pair : t*(d-1) = d/l-1) :
    1 - 1/x + d/l/x ≤ d := by
  have h : d ≤ 1 := by
    apply le_of_not_gt
    intro hn
    linarith [mul_pos tpos (sub_pos.mpr hn)]
  have u := mul_le_mul_of_nonpos_right xle (sub_nonpos.mpr h)
  have v : (d/l-1)/x ≤ d-1 := by
    rw [div_le_iff₀ xpos, mul_comm]
    linarith
  rw [sub_div] at v
  linarith

end Erdos.P317Slope
