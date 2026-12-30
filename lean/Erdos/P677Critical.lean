module
public import Mathlib.Data.Nat.Squarefree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Derivative
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring

/-! Combining the two critical divisors, then separating the exponents.
The estimate for a coprime sum is an input, not an axiom or imported proof. -/
@[expose] public section
namespace Erdos.P677Critical
open Finset

def rad (n : ℕ) := n.primeFactors.prod id

theorem factor {a w : ℕ} (ha : a^2 ∣ w) : rad w * a ∣ w := by
  by_cases hw : w = 0
  · rw [hw]
    exact dvd_zero _
  obtain ⟨t,rfl⟩ := ha
  have ha' : a ≠ 0 := fun e => hw (by simp [e])
  have ht : t ≠ 0 := fun e => hw (by simp [e])
  have eq : (a^2*t).primeFactors = (a*t).primeFactors := by
    rw [Nat.primeFactors_mul (pow_ne_zero _ ha') ht,
      Nat.primeFactors_pow _ (show 2 ≠ 0 by decide),Nat.primeFactors_mul ha' ht]
  unfold rad
  rw [eq,show a^2*t = a*t*a by ring]
  exact mul_dvd_mul (Nat.prod_primeFactors_dvd _) (dvd_refl a)

theorem doubleFactor {a b w : ℕ} (ha : a^2 ∣ w) (hb : b^2 ∣ w) :
    rad w * Nat.lcm a b ∣ w := by
  rw [← Nat.lcm_mul_left]
  exact Nat.lcm_dvd (factor ha) (factor hb)

theorem project {w z s : ℕ} (hw : w ≠ 0) (hs : s ≠ 0) (hz : z ∣ w^s) :
    rad z ∣ rad w := by
  unfold rad
  apply Finset.prod_dvd_prod_of_subset
  simpa [Nat.primeFactors_pow w hs] using Nat.primeFactors_mono hz (pow_ne_zero s hw)

theorem estimate {a b w : ℕ} (ha : a^2 ∣ w) (hb : b^2 ∣ w) (hw : 0 < w) :
    rad w * (a*b) ≤ w * Nat.gcd a b := by
  have h := Nat.mul_le_mul_right (Nat.gcd a b)
    (Nat.le_of_dvd hw (doubleFactor ha hb))
  rw [mul_assoc,mul_comm _ (Nat.gcd a b),Nat.gcd_mul_lcm] at h
  exact h

theorem exponent {k d : ℝ} (hk : 3 ≤ k) (hd : 1 ≤ d) :
    0 < 1/(2*k*d) ∧ 1/(2*k*d) < 1/2 := by
  have h : 2 < 2*k*d := by nlinarith
  exact ⟨by positivity, one_div_lt_one_div_of_lt (by norm_num) h⟩

theorem compare {k d t c r g j : ℝ} (hk : 3 ≤ k) (hd : 1 ≤ d)
    (hg : 0 ≤ g) (hl : d*t-g ≤ c)
    (he : (1 - 1/(2*k*d))*c < r) (hu : r ≤ j+(d-1/k)*t) :
    t < 2*k*(g+j) := by
  have h₁ := exponent hk hd
  have h₂ : (1-1/(2*k*d))*(d*t-g) ≤ (1-1/(2*k*d))*c :=
    mul_le_mul_of_nonneg_left hl (by linarith [h₁.2])
  have h₃ : d*t-t/(2*k)-g ≤ (1-1/(2*k*d))*(d*t-g) := by
    have e : (1-1/(2*k*d))*(d*t-g) = d*t-t/(2*k)-g + 1/(2*k*d)*g := by
      have : 0 < k := by linarith
      have : 0 < d := by linarith
      field_simp
      ring
    rw [e]
    exact le_add_of_nonneg_right (mul_nonneg h₁.1.le hg)
  have ht : t/(2*k) < g+j := by
    have heq : (1/k)*t = 2*(t/(2*k)) := by
      have : 0 < k := by linarith
      field_simp
    rw [sub_mul,heq] at hu
    linarith
  rw [mul_comm]
  exact (div_lt_iff₀ (by linarith : 0 < 2*k)).mp ht

section Critical
open Polynomial
variable {K : Type*} [Field K] {P B V J : K[X]}

theorem twoRoots {u v : K} (hne : u ≠ v) (hp : derivative P ≠ 0)
    (hu : eval u (derivative P) = 0) (hv : eval v (derivative P) = 0)
    (bu : eval u V ≠ 0) (bv : eval v V ≠ 0)
    (hb : B ∣ derivative P) (hbv : B ∣ V) :
    B.natDegree + 3 ≤ P.natDegree := by
  obtain ⟨A,hA⟩ := hb
  obtain ⟨D,hD⟩ := hbv
  have hc : ∀ t : K, eval t (derivative P) = 0 → eval t V ≠ 0 → eval t A = 0 := by
    intro t ht he
    rw [hA,eval_mul] at ht
    rw [hD,eval_mul] at he
    exact (mul_eq_zero.mp ht).resolve_left (fun h => he (by rw [h,zero_mul]))
  have ha : X - C u ∣ A := dvd_iff_isRoot.mpr (hc u hu bu)
  have ha' : X - C v ∣ A := dvd_iff_isRoot.mpr (hc v hv bv)
  have cop : IsCoprime (X - C u) (X - C v) :=
    isCoprime_X_sub_C_of_isUnit_sub (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne))
  have nh : A ≠ 0 := fun e => hp (by rw [hA,e,mul_zero])
  have nb : B ≠ 0 := fun e => hp (by rw [hA,e,zero_mul])
  have hdeg := natDegree_le_of_dvd (cop.mul_dvd ha ha') nh
  rw [natDegree_mul (X_sub_C_ne_zero _) (X_sub_C_ne_zero _),
    natDegree_X_sub_C,natDegree_X_sub_C] at hdeg
  have hd := natDegree_derivative_le P
  rw [hA,natDegree_mul nb nh] at hd
  omega

theorem doubleRoot {c : K} (hd : eval c (derivative P) = 0)
    (hj : eval (eval c P) J = 0) : (X - C c)^2 ∣ J.comp P := by
  have hval : X - C c ∣ J.comp P := dvd_iff_isRoot.mpr (by
    rw [IsRoot.def,eval_comp,hj])
  have hder : eval c (derivative (J.comp P)) = 0 := by
    rw [derivative_comp,eval_mul,hd,zero_mul]
  obtain ⟨A,ha⟩ := hval
  rw [ha,derivative_mul,derivative_X_sub_C,one_mul,eval_add,eval_mul,
    eval_sub,eval_X,eval_C,sub_self,zero_mul,add_zero] at hder
  rw [ha,pow_two]
  exact mul_dvd_mul (dvd_refl _) (dvd_iff_isRoot.mpr hder)

theorem criticalProduct (s : Finset K) (hd : ∀ c ∈ s, eval c (derivative P) = 0)
    (hj : ∀ c ∈ s, eval (eval c P) J = 0) :
    (∏ c ∈ s, (X - C c))^2 ∣ J.comp P := by
  rw [← Finset.prod_pow]
  apply Finset.prod_dvd_of_coprime
  · intro x _ y _ hne
    exact (isCoprime_X_sub_C_of_isUnit_sub
      (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne))).pow
  · intro c h
    exact doubleRoot (hd c h) (hj c h)

end Critical
end Erdos.P677Critical
