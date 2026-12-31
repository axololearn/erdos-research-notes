module
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Arithmetic in the intermediate band and the fifth power case of 635. -/
@[expose] public section
namespace Erdos.P635.Band

theorem avoid_square {b u v : ℕ} (hl : u < v) (hu : v < u+b) :
    ¬ (b^2 ∣ u*b ∧ b^2 ∣ v*b) := by
  rintro ⟨h1,h2⟩
  have hb : 0 < b := by omega
  rw [pow_two, Nat.mul_comm u] at h1
  rw [pow_two, Nat.mul_comm v] at h2
  have h := Nat.dvd_sub (Nat.dvd_of_mul_dvd_mul_left hb h2)
    (Nat.dvd_of_mul_dvd_mul_left hb h1)
  have h' := Nat.le_of_dvd (show 0 < v-u by omega) h
  omega

theorem fourth_collapse {A F m p u : ℤ} (hm : 0 ≤ m)
    (hd : A ∣ F) (hp : m*p = A-1) (hu : F ∣ p^4-u)
    (hs : (m^4*u).natAbs + 1 < A.natAbs) :
    m = 1 ∧ u = 1 := by
  have hp' : m*p ≡ -1 [ZMOD A] := by
    apply Int.modEq_iff_dvd.mpr
    rw [hp,show (-1:ℤ)-(A-1) = -A by ring]
    exact ⟨-1, by ring⟩
  have hu' : u ≡ p^4 [ZMOD A] := Int.ModEq.of_dvd hd (Int.modEq_iff_dvd.mpr hu)
  have h := (hu'.mul_left (m^4))
  rw [← mul_pow] at h
  have h' := Int.modEq_iff_dvd.mp (h.trans (hp'.pow 4))
  rw [show (-1:ℤ)^4 = 1 by decide] at h'
  have h'' := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h' (by omega)
  have hv : m^4*u = 1 := by omega
  have hm1 := Int.eq_one_of_dvd_one hm (show m ∣ 1 from
    ⟨m^3*u, by rw [← hv]; ring⟩)
  rw [hm1,one_pow,one_mul] at hv
  exact ⟨hm1,hv⟩

theorem fourth_obstruction {A k : ℤ} (ha : 0 < A) (he : A = 8*k) :
    ¬ 8*A ∣ (A-1)^4-1 := by
  have h : (A-1)^4-1 = A*(8*(64*k^3-32*k^2+6*k)-4) := by rw [he]; ring
  rw [h,mul_comm 8 A]
  intro hd
  obtain ⟨t,ht⟩ := Int.dvd_of_mul_dvd_mul_left (show A ≠ 0 by omega) hd
  omega

theorem fifth_exclusion {A F m p u k : ℤ} (ha : 0 < A) (hk : A = 8*k)
    (hm : 0 ≤ m) (hd : 8*A ∣ F) (hp : m*p = A-1) (hu : F ∣ p^4-u)
    (hs : (m^4*u).natAbs + 1 < A.natAbs) : False := by
  obtain ⟨rfl,rfl⟩ := fourth_collapse hm (dvd_trans (dvd_mul_left A 8) hd) hp hu hs
  rw [one_mul] at hp
  rw [hp] at hu
  exact fourth_obstruction ha hk (dvd_trans hd hu)

theorem combined_charges {a g r c : ℚ} (hr : r ≤ a)
    (hg : g + r ≤ a) (hc : c ≤ 2*g+3*r) : c ≤ 3*a := by linarith

theorem mixed_low {l t p : ℚ} (hl : 0 < l) (ht : 0.808*l < t)
    (hp : p ≤ 0.1*l) : p+t-0.5*l+0.001*l < 4*t-2*l-0.76*l-0.01*l := by linarith

theorem mixed_high {l t : ℚ} (hl : 0 < l) (ht : 0.808*l < t) :
    t < 4*t-2*l-0.38*l-0.01*l := by linarith

theorem pure_low {l t p : ℚ} (hl : 0 < l) (ht : 0.808*l < t)
    (hp : p ≤ 0.1*l) : 3*p+t-0.5*l+0.001*l < 2*t-l-0.001*l := by linarith

end Erdos.P635.Band
