module
public import Mathlib.Data.Nat.GCD.Basic
public import Mathlib.Data.Finset.Sum
public import Mathlib.Data.Fintype.Card
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Arithmetic and counting in the alternating path argument. -/
@[expose] public section
namespace Erdos.P635.Alternating

theorem shared_step {M Q a b : ℕ} (h : M * a + 2 * Q = M * b)
    (ho : Nat.Coprime M 2) : M ∣ Q := by
  have hd : M ∣ 2 * Q := (Nat.dvd_add_right (dvd_mul_right M a)).mp
    (h.symm ▸ dvd_mul_right M b)
  exact ho.dvd_of_dvd_mul_left hd

theorem small_centers {D P v Q r : ℕ} (hd : 64 ≤ D) (hp : 8*P ≤ D)
    (hv : 8*v ≤ P) (hq : 3*Q ≤ D+1) (hi : r < 2*Q+v) :
    r < D-1-v := by omega

theorem comparable {p q v r : ℕ} (hq : 8*v < q)
    (h₁ : p ≤ r+v) (h₂ : q+v ≤ r) (h₃ : r+v < 2*p) (h₄ : r < 2*q+v) :
    p < 3*q ∧ q < 3*p := by omega

theorem same_dyadic_excluded {A v z : ℕ} (hv : 0 < v) (ha : v < A)
    (ho : Nat.Coprime A 2) (hz : A ∣ z) (hz' : A ∣ z+2*v) : False := by
  have dv := ho.dvd_of_dvd_mul_left ((Nat.dvd_add_right hz).mp hz')
  exact ha.not_ge (Nat.le_of_dvd hv dv)

theorem double_excluded {v A : ℕ} (hv : 1 < v)
    (h₁ : v ∣ A) (h₂ : v ∣ 2*A+1) : False := by
  have h : v ∣ 1 := (Nat.dvd_add_right (dvd_mul_of_dvd_right h₁ 2)).mp h₂
  exact hv.not_ge (Nat.le_of_dvd Nat.one_pos h)

theorem distant_component {D r s u v P : ℕ} (hl : 8 ≤ P)
    (hu : 8*u ≤ P) (hv : 8*v ≤ P) (hr : P < r+v) (hd : 2*D+r ≤ s) :
    2*(D+1)+u < s := by omega

theorem recovery {ι : Type*} (bad good : Finset ι) (fresh : ℕ)
    (pay : ι → ι ⊕ Fin fresh)
    (covers : ∀ i ∈ bad, pay i ∈ good.disjSum (Finset.univ : Finset (Fin fresh)))
    (distinct : Set.InjOn pay ↑bad) (rows slots : ℕ)
    (count : slots + bad.card = rows + good.card) :
    rows ≤ slots + fresh := by
  have h := Finset.card_le_card_of_injOn pay covers distinct
  simp only [Finset.card_disjSum, Finset.card_univ, Fintype.card_fin] at h
  omega


theorem gcd_exponents {d a : ℕ} (hd : 0 < d) :
    Nat.gcd d a * Nat.gcd d (a+1) ≤ d := by
  have hc : Nat.Coprime a (a+1) := Nat.coprime_self_add_right.mpr (Nat.coprime_one_right a)
  have hc' := Nat.Coprime.of_dvd (Nat.gcd_dvd_right d a) (Nat.gcd_dvd_right d (a+1)) hc
  exact Nat.le_of_dvd hd (hc'.mul_dvd_of_dvd_of_dvd
    (Nat.gcd_dvd_left d a) (Nat.gcd_dvd_left d (a+1)))

theorem quadruple_excluded {D A B p q v : ℤ} (hd : 64 ≤ D) (ha : 2 ≤ A)
    (hv : 0 < v) (hq : 0 < q) (hb : 4*A ≤ B) (hp : p < 3*q)
    (hm : (D-1)*v = (A-1)*p) (hn : (D+1)*v = (B-1)*q) : False := by
  have ht : 3*((D+1)*v) > 4*((D-1)*v) := by
    have hs : 3 * ((B-1)*q) > 4*((A-1)*p) := by
      nlinarith [mul_pos (show 0 < A-1 by omega) (show 0 < 3*q-p by omega),
        mul_nonneg (show 0 ≤ B-4*A by omega) (show 0 ≤ q by omega)]
    omega
  have hw := mul_pos (show 0 < D-7 by omega) hv
  have : 3 * ((D+1)*v) < 4*((D-1)*v) := by nlinarith
  omega


/-- Divisibility checks for the example. The two primality tests are in Python. -/
theorem example_path :
    let D : ℕ := 2^49
    let x := D * 3
    let p := 4432676798593
    let q := 4363953127297
    let y := x-3+p
    let z := x+3+q
    let N := y
    let u := 846641268531263
    127*p = D-1 ∧ 129*q = D+1 ∧ 64*N ≤ D^2 ∧ N < p^2 ∧ N < q^2 ∧
    x < z ∧ z < y ∧ N < z+q ∧
    x % (y-x) ≠ 0 ∧ x % (z-x) ≠ 0 ∧ z % (y-z) ≠ 0 ∧
    x-3 = y-p ∧ x+3 = z-q ∧ u % 2 = 1 ∧ u < x-3 ∧
    2 ≤ y-u ∧ y % (y-u) = 0 ∧ p ∣ y-u ∧
    x % 3 = 0 ∧ z % q = 0 := by decide


theorem stripped_distance {D P u v G : ℕ} (hd : 8*P ≤ D) (hp : 0 < P)
    (hu : 8*u ≤ P) (hv : 8*v ≤ P) (h : D ≤ 2*G + u + v) : P < G := by omega

theorem exponent_divisor {a b g : ℕ} (hl : b < 2*a) (hh : a < b)
    (ha : g ∣ a) (hb : g ∣ b) : 3*g ≤ b := by
  have hg : 0 < g := Nat.pos_of_dvd_of_pos ha (by omega)
  have q : g ≤ b-a := Nat.le_of_dvd (by omega) (Nat.dvd_sub hb ha)
  have q' : 2*g ≤ a := by
    by_contra! hx
    have := Nat.eq_of_dvd_of_lt_two_mul (by omega : a ≠ 0) ha hx
    omega
  omega

theorem valuation_cap {a b j k : ℕ} (h : a ≤ b+k) : min a j ≤ min b j + k := by
  omega

end Erdos.P635.Alternating
