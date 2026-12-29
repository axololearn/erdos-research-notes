module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section
namespace Erdos.P835.Short
open Finset

def Good (d K x y : ℤ) : Prop :=
  (4*d-4)*K+(d-6)*x ≤ 2*d*y

theorem third {d K x y z u w : ℤ}
    (hd : 6 ≤ d) (hk : 0 ≤ K)
    (hx : 0 ≤ x) (hz : 0 ≤ z)
    (ht : u = 2*K-z+3*w) (hf : w ≤ u)
    (h : Good d K z u ∨ (Good d K x y ∧ Good d K y z)) :
    (d-10)*K ≤ 2*d*u := by
  have h0 : 0 ≤ d-6 := by omega
  rcases h with h | ⟨h1,h2⟩
  · unfold Good at h
    nlinarith only [h,mul_nonneg h0 hz,mul_nonneg h0 hk,hk]
  unfold Good at h1 h2
  have a1 : (2*d-2)*K ≤ d*y := by linarith only [h1,mul_nonneg h0 hx]
  have b := mul_le_mul_of_nonneg_left a1 h0
  have c := mul_le_mul_of_nonneg_left h2 (by omega : 0 ≤ d)
  have e : z ≤ 2*K+2*u := by omega
  have f := mul_le_mul_of_nonneg_left e (sq_nonneg d)
  apply le_of_mul_le_mul_left _ (by omega : 0 < 2*d)
  linarith only [b,c,f,hk,mul_nonneg (by omega : 0 ≤ d) hk]


/-- Conditional error counts on the first, second, and third choices.
A failed run needs a last error and at least one earlier one. -/
theorem counted {α : Type*} (X : Finset α) (q : ℕ)
    (a : α → ℕ) (b : α → α → ℕ) (c bad : α → α → α → ℕ)
    (ha : (∑ x ∈ X, a x) ≤ q)
    (hb : ∀ x ∈ X, (∑ y ∈ X, b x y) ≤ q)
    (hc : ∀ x ∈ X, ∀ y ∈ X, (∑ z ∈ X, c x y z) ≤ q)
    (hf : ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, bad x y z ≤ (a x+b x y)*c x y z) :
    (∑ x ∈ X, ∑ y ∈ X, ∑ z ∈ X, bad x y z) ≤ 2*X.card*q^2 := by
  calc
    _ ≤ ∑ x ∈ X, ∑ y ∈ X, (a x+b x y)*q := by
      refine sum_le_sum (fun x hx => sum_le_sum (fun y hy => ?_))
      apply le_trans (sum_le_sum (hf x hx y hy))
      rw [← mul_sum]
      exact Nat.mul_le_mul_left _ (hc x hx y hy)
    _ ≤ ∑ x ∈ X, (X.card*a x+q)*q := by
      refine sum_le_sum (fun x hx => ?_)
      rw [← sum_mul,sum_add_distrib,sum_const,nsmul_eq_mul,Nat.cast_id]
      exact Nat.mul_le_mul_right _ (Nat.add_le_add_left (hb x hx) _)
    _ = (X.card*(∑ x ∈ X, a x)+X.card*q)*q := by
      rw [← sum_mul,sum_add_distrib,sum_const,nsmul_eq_mul,Nat.cast_id,mul_sum]
    _ ≤ (X.card*q+X.card*q)*q :=
      Nat.mul_le_mul_right _ (Nat.add_le_add_right (Nat.mul_le_mul_left _ ha) _)
    _ = _ := by ring

def err (d K x y : ℤ) := if (4*d-4)*K+(d-6)*x ≤ 2*d*y then (0 : ℕ) else 1

theorem violation {d K x y z u w : ℤ}
    (hd : 6 ≤ d) (hk : 0 ≤ K)
    (hx : 0 ≤ x) (hz : 0 ≤ z)
    (ht : u = 2*K-z+3*w) (hf : w ≤ u) :
    (if (d-10)*K ≤ 2*d*u then (0 : ℕ) else 1) ≤
      (err d K x y + err d K y z) * err d K z u := by
  split
  · exact Nat.zero_le _
  rename_i hj
  have h := not_imp_not.mpr (third (y:=y) hd hk hx hz ht hf) hj
  unfold Good at h
  unfold err
  split_ifs <;> first | decide | tauto


theorem estimate {α : Type*} (X : Finset α) (q : ℕ)
    {d K : ℤ} (hd : 6 ≤ d) (hk : 0 ≤ K)
    (v : ℤ) (m₁ : α → ℤ) (m₂ : α → α → ℤ) (m₃ w : α → α → α → ℤ)
    (h0 : 0 ≤ v) (hz : ∀ x ∈ X, ∀ y ∈ X, 0 ≤ m₂ x y)
    (ht : ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, m₃ x y z = 2*K-m₂ x y+3*w x y z)
    (hf : ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, w x y z ≤ m₃ x y z)
    (ha : (∑ x ∈ X, err d K v (m₁ x)) ≤ q)
    (hb : ∀ x ∈ X, (∑ y ∈ X, err d K (m₁ x) (m₂ x y)) ≤ q)
    (hc : ∀ x ∈ X, ∀ y ∈ X, (∑ z ∈ X, err d K (m₂ x y) (m₃ x y z)) ≤ q) :
    (∑ x ∈ X, ∑ y ∈ X, ∑ z ∈ X,
      if (d-10)*K ≤ 2*d*m₃ x y z then (0 : ℕ) else 1) ≤ 2*X.card*q^2 := by
  refine counted X q (fun x => err d K v (m₁ x))
    (fun x y => err d K (m₁ x) (m₂ x y))
    (fun x y z => err d K (m₂ x y) (m₃ x y z)) (fun x y z => if (d-10)*K ≤ 2*d*m₃ x y z then (0 : ℕ) else 1) ha hb hc ?_
  exact fun x hx y hy z hzz =>
    violation (y:=m₁ x) hd hk h0 (hz x hx y hy) (ht x hx y hy z hzz) (hf x hx y hy z hzz)

end Erdos.P835.Short
