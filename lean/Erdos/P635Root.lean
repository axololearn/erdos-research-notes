module
public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Tactic.Linarith

/-! Common approximation and capacity with two users in 635. -/
@[expose] public section
namespace Erdos.P635.Root

theorem separated_approx {a b N e s : ℕ}
    (ha : a ≤ N+e) (ha' : N ≤ a+e)
    (hb : b ≤ N+e) (hb' : N ≤ b+e) (hs : 2*e < s)
    (da : s ∣ a) (db : s ∣ b) : a = b := by
  by_cases h : a < b
  · have := Nat.le_of_dvd (show 0 < b-a by omega) (Nat.dvd_sub db da)
    omega
  by_contra h'
  have := Nat.le_of_dvd (show 0 < a-b by omega) (Nat.dvd_sub da db)
  omega

theorem cross_products {a b c d n e s : ℕ}
    (ha : a ≤ (n+e)*b) (ha' : n*b ≤ a+e*b)
    (hc : c ≤ (n+e)*d) (hc' : n*d ≤ c+e*d)
    (hs : 2*(e*b*d) < s) (da : s ∣ a) (dc : s ∣ c) : a*d = c*b := by
  apply separated_approx (N := n*b*d) (e := e*b*d) (s := s)
  · simpa only [Nat.add_mul] using Nat.mul_le_mul_right d ha
  · simpa only [Nat.add_mul] using Nat.mul_le_mul_right d ha'
  · simpa only [Nat.add_mul, Nat.mul_assoc, Nat.mul_comm d b] using Nat.mul_le_mul_right b hc
  · simpa only [Nat.add_mul, Nat.mul_assoc, Nat.mul_comm d b] using Nat.mul_le_mul_right b hc'
  · exact hs
  · exact dvd_mul_of_dvd_left da _
  · exact dvd_mul_of_dvd_left dc _

theorem four_requests {B K : ℚ} (h : 4*K ≤ B) :
    4*(B+K) ≤ 5*B := by linarith

theorem medium_account {C B J G : ℚ}
    (hj : J = max (B-C) 0) (hg : G = max (C-B) 0) :
    C+J = B+G := by
  rcases le_total B C with h | h
  · rw [hj,hg,max_eq_right (by linarith),max_eq_left (by linarith)]
    linarith
  · rw [hj,hg,max_eq_left (by linarith),max_eq_right (by linarith)]
    linarith

theorem split_double {L D T u v : ℚ} (hu : L/2-8*D-T ≤ u)
    (hv : 28*D-2*T ≤ v) (h : 3*T ≤ 19*D) :
    L/2+D ≤ u+v := by linarith

theorem mixed_double {L D T x y G c : ℚ}
    (hd : 10000*D ≤ L) (ht : 100*T ≤ L) (hl : 0 ≤ L)
    (hx : x ≤ L/4+5*D/2) (hy : y ≤ L/2+D)
    (hg : L-16*D-2*T ≤ G) (hc : c ≤ 8*L/100) :
    x+y ≤ G-c := by linarith

end Erdos.P635.Root
