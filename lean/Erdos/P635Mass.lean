module
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp

/-! Local arithmetic of the prime-power compensation argument for problem 635. -/
@[expose] public section
namespace Erdos.P635.Mass

theorem last_source_unique {N u v A : ℕ} (h : u < v) (hv : v ≤ N)
    (hu : N < u+A) (h₁ : A ∣ u) (h₂ : A ∣ v) : False := by
  have := Nat.le_of_dvd (show 0 < v-u by omega) (Nat.dvd_sub h₂ h₁)
  omega

theorem distinct_bases {A d e m : ℕ} (hA : 1 < A)
    (hm : 2*A-1 ≤ m)
    (hd : d = e*m) : (A-1)*d ≤ A*(d-e) := by
  have hl : A ≤ m := by omega
  have hl' : A*e ≤ d := by rw [hd, mul_comm A]; exact Nat.mul_le_mul_left e hl
  have hde : e ≤ d := le_trans (Nat.le_mul_of_pos_left e (by omega)) hl'
  rw [Nat.mul_sub, Nat.sub_mul, one_mul]
  omega

theorem marker_bound {F R b : ℕ} (hr : 3*R ≤ 2*F)
    (hb : 4*b < F) (h : b=R ∨ b+R=F) : b=R := by omega

theorem budget_identity (a B : ℚ) (hB : 2*B = 1-a) (h : B < 1) :
    1-2*a-(1-a)*(B/(1-B)) = a*(B-a)/(1-B) := by
  have h0 : 1-B ≠ 0 := by linarith
  field_simp
  calc
    _ = (a-1)*(2*B-1+a) + a*(B-a) := by ring
    _ = _ := by rw [show 2*B-1+a = 0 by linarith]; ring

theorem two_small {a B : ℚ} (h0 : 0 ≤ a) (ha : a ≤ 1/4) (hb : B=(1-a)/2) :
    B^2 ≤ (9/5)*(1-B)*(B-a) := by
  rw [hb]
  nlinarith [mul_nonneg h0 (show 0 ≤ 1/4-a by linarith)]

theorem two_large {a B : ℚ} (ha : 1/4 ≤ a) (hb : B=(1-a)/2) :
    B^2 ≤ (9/10)*a*(1-B) := by
  rw [hb]
  nlinarith [sq_nonneg (a-1/4)]

theorem product_increase {a B : ℚ} (h0 : 0 ≤ a) (ha : a ≤ 1/4) (hb : B=(1-a)/2) :
    a^2/16 ≤ (B-a/2-a/2)*(a/2) - (B-a/4-a/2)*(a/4) := by
  rw [hb]
  nlinarith [mul_nonneg h0 (show 0 ≤ 1/4-a by linarith)]


theorem two_requests {L s v c H a b t q r : ℚ}
    (hs : c+3*H ≤ s) (hv : v ≤ s+c) (hab : a+b+t ≤ L-v)
    (hq : q ≤ a-s+H) (hr : r ≤ b-s+H) :
    q+r+t ≤ L-2*v-H := by linarith

theorem single_request {L s v c H B l q : ℚ} (hb : 2*B = L+s)
    (hv : v+l ≤ B+c) (hq : q ≤ l-s+H) :
    l-2*c-2*H ≤ L-2*v-H-q := by linarith

theorem special_request {L s v c H B l f : ℚ} (hb : 2*B = L+s)
    (hv : v+l ≤ B+c) (hf : f ≤ l) (hp : 2*v+H ≤ L) :
    f+2*v-L+H ≤ s/2+c+H/2 := by linarith

theorem one_costly_step {R u v v' l' : ℚ}
    (h₁ : u-R < v) (h₂ : u-R < v')
    (h : min v v' ≤ l'+1) : u-R-1 < l' := by
  rcases le_total v v' with h'|h'
  · rw [min_eq_left h'] at h
    linarith
  · rw [min_eq_right h'] at h
    linarith

theorem integral_conclusion {m n : ℕ} {L E : ℚ} (hl : 0 < L)
    (he : 3*E < L) (h : L*((m : ℚ)-n) ≤ 2*L/3+E) : m ≤ n := by
  by_contra! hn
  have hq : (n : ℚ) + 1 ≤ m := by exact_mod_cast hn
  nlinarith [mul_le_mul_of_nonneg_left hq hl.le]


theorem pair_cofactor {A b F v : ℕ} (hA : 2 ≤ A) (hb : 3 ≤ b)
    (hf : F ≤ 4*b) (hv : (A-1)*b ≤ F*v+1) : A ≤ 16*v := by
  rw [Nat.sub_mul, one_mul] at hv
  have h : b ≤ A*b := Nat.le_mul_of_pos_left b (by omega)
  have h' : A*b ≤ F*v+1+b := by omega
  by_contra! hn
  nlinarith [Nat.mul_le_mul_right v hf, Nat.mul_le_mul_right b hn.le,
    Nat.mul_le_mul_right b hA, Nat.mul_le_mul_left b (show 16*v+1 ≤ A by omega)]

theorem two_rows_paid {p N b v T : ℕ} (hN : N ≤ 32*p*b*v)
    (hp : 32*T^2*N ≤ p^2) : T^2 * N^2 ≤ p^3*b*v := by
  have h := Nat.mul_le_mul_right N hp
  have h' := Nat.mul_le_mul_left (p^2) hN
  nlinarith

theorem simultaneous_pair_forbidden {A p : ℕ} :
    A*p ∣ (A^2)*p ∧ A*(1+A)*p = A^2*p + A*p := by
  exact ⟨⟨A, by ring⟩, by ring⟩

end Erdos.P635.Mass
