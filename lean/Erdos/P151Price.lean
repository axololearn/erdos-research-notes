module
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Cost bounds and transfer of a support profile to order 53. -/
@[expose] public section
namespace Erdos.P151.Price
open Finset
def price (r : ℕ) : ℕ :=
  if r = 31 then 95 else if r = 32 then 104 else if r = 33 then 118
  else if r = 34 then 129 else 140

theorem inc {r t : ℕ} (h : 31 ≤ r) (k : r+t ≤ 35) :
    price r + 9*t ≤ price (r+t) := by
  unfold price
  split_ifs <;> omega

theorem translate (r : Fin 4 → ℕ) (m B : ℕ)
    (lo : ∀ i, 31 ≤ r i) (hi : ∀ i, r i + m ≤ 35)
    (available : ∑ i, price (r i + m) ≤ B + 14*m) :
    (∑ i, price (r i)) + 22*m ≤ B := by
  have k : ∑ i, (price (r i)+9*m) ≤ ∑ i, price (r i+m) :=
    sum_le_sum fun i _ => inc (lo i) (hi i)
  rw [sum_add_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at k
  omega

theorem insertions {z e X δ C W H t inactive : ℕ}
    (degrees : 2*e + X + δ = 11*z+C)
    (charge : 8*z ≤ 2*δ+X+inactive+t)
    (slots : 2*C + H ≤ 16*W) :
    4*e+X+H ≤ 14*z+16*W+inactive+t := by omega

theorem pair {a b c d : ℕ}
    (l : c ≤ a) (r : c ≤ b) (tot : d+a+b ≤ 9+c)
    (dl : d+a ≤ 8) (dr : d+b ≤ 8) :
    2*d + (2*a-1-c) + (2*b-1-c) ≤ 16 := by omega

theorem triple {a b c x y z d : ℕ}
    (l : x ≤ a) (m : y ≤ b) (r : z ≤ c)
    (tot : 2*(d+a+b+c) ≤ 16+x+y+z) :
    4*d+(4*a-2*x)+(4*b-2*y)+(4*c-2*z) ≤ 32 := by omega

def up (b : ℕ) : ℕ :=
  [0,2,5,8,13,17,22,27][b]?.getD 0
def threshold (b : ℕ) : ℕ :=
  [1,3,6,9,14,18,23,28,31,39,47,53][b]?.getD 0

theorem caps : ∀ b : Fin 12, ∀ q : Fin 13,
    4 ≤ q.val → q.val ≤ b.val+1 → (b.val = 11 → 5 ≤ q.val) →
    up (b.val+1-q.val) + (q.val-1)*(b.val+1-q.val) + 2 < threshold b.val + q.val := by
  decide +kernel

theorem star_small : ∀ b : Fin 11, 8 ≤ b.val →
    up (b.val-4) + 1 + (4*b.val - 16) ≤ threshold b.val := by
  decide +kernel

end Erdos.P151.Price
