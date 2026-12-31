module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Int.GCD
public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Finite arithmetic steps in the double and perfect power arguments for 635. -/
@[expose] public section
namespace Erdos.P635.Powers

theorem force_multiplier {a b p : ℕ} (hp : p.Prime) (ha0 : 0 < a) (ha : a < b)
    (hb : b < p^2) (hd : b ∣ a*p^2) : b = b.gcd a * p := by
  have hg := Nat.gcd_pos_of_pos_left a (show 0 < b by omega)
  have h1 := Nat.mul_div_cancel' (Nat.gcd_dvd_left b a)
  have h2 := Nat.mul_div_cancel' (Nat.gcd_dvd_right b a)
  have hd' : b / b.gcd a ∣ p^2 := by
    apply (Nat.coprime_div_gcd_div_gcd hg).dvd_of_dvd_mul_left
    apply Nat.dvd_of_mul_dvd_mul_left hg
    rwa [h1, ← Nat.mul_assoc, h2]
  obtain ⟨k,hk,he⟩ := (Nat.dvd_prime_pow hp).mp hd'
  rw [he] at h1
  rcases (show k = 0 ∨ k = 1 ∨ k = 2 by omega) with hk' | hk' | hk'
  · rw [hk',pow_zero,mul_one] at h1
    have ha' : b ∣ a := by rw [←h1]; exact Nat.gcd_dvd_right b a
    have := Nat.le_of_dvd ha0 ha'
    omega
  · rw [hk',pow_one] at h1
    exact h1.symm
  · rw [hk'] at h1
    have := Nat.le_of_dvd (show 0 < b by omega)
      (show p^2 ∣ b from ⟨b.gcd a, by rw [Nat.mul_comm]; exact h1.symm⟩)
    omega

theorem forced_ratio {a f h : ℕ} (ha : h ∣ a) (hf : h ∣ f)
    (h1 : a < f) (h2 : f < 2*a) (h3 : f < 4*h) :
    a = 2*h ∧ f = 3*h := by
  obtain ⟨i,rfl⟩ := ha
  obtain ⟨j,rfl⟩ := hf
  have hi : i < j := Nat.lt_of_mul_lt_mul_left h1
  have hj : j < 4 := Nat.lt_of_mul_lt_mul_left
    (show h*j < h*4 by rwa [Nat.mul_comm 4] at h3)
  have hj' : j < 2*i := Nat.lt_of_mul_lt_mul_left (show h*j < h*(2*i) by
    rw [← Nat.mul_assoc, Nat.mul_comm h 2, Nat.mul_assoc]; exact h2)
  have : i = 2 := by omega
  have : j = 3 := by omega
  subst i; subst j
  omega

theorem cube_square_common {x e g : ℤ} (h1 : g ∣ x^2-1)
    (h2 : g ∣ x^3+e) : g ∣ x+e := by
  have h := Int.dvd_sub h2 (dvd_mul_of_dvd_right h1 x)
  rwa [show x^3 + e - x*(x^2-1) = x+e by ring] at h

theorem factors {x e : ℤ} (hs : e = 1 ∨ e = -1) :
    x^3+e = (x+e)*(x^2-e*x+1) ∧ x^2-1 = (x+e)*(x-e) := by
  rcases hs with rfl | rfl <;> constructor <;> ring

theorem rigid_identity {A c q F G u v : ℤ}
    (hu : F = (A-1)*q+u) (hv : G = (A-c)*q+v) :
    (A-c)*F-(A-1)*G = (A-c)*u-(A-1)*v := by
  rw [hu,hv]; ring

theorem same_coefficient {A c q F G u v r : ℤ}
    (hu : F = (A-1)*q+u) (hv : G = (A-c)*q+v)
    (su : u = 1 ∨ u = -1) (sv : v = 1 ∨ v = -1)
    (hc : 0 < c) (ha : c < A) (hf : r ∣ F) (hg : r ∣ G)
    (hr : 2*A < r) : c = 1 := by
  have h := Int.dvd_sub (dvd_mul_of_dvd_right hf (A-c)) (dvd_mul_of_dvd_right hg (A-1))
  rw [rigid_identity hu hv] at h
  have he := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h (by
    rcases su with rfl | rfl <;> rcases sv with rfl | rfl <;>
      simp only [mul_one,mul_neg] <;> omega)
  rcases su with rfl | rfl <;> rcases sv with rfl | rfl <;>
    simp only [mul_one,mul_neg] at he <;> omega

theorem last_multiple_identity {A E b F p s t : ℤ}
    (h : (E-1)*b + t = A*p) (hf : F = (A-1)*p+s) :
    (A-1)*(E*b)-A*F = (A-1)*(b-t)-A*s := by
  rw [hf]
  have h' := congrArg (fun z : ℤ => (A-1)*z) h
  linarith

theorem total_slack {d L extra : ℚ} (hd : 30000*d ≤ L) (hl : 0 < L)
    (he : extra ≤ L/100) :
    (1/8+1/3+1/2)*L + (75+56+23+8+24)*d + extra < 98*L/100 := by
  linarith

end Erdos.P635.Powers
