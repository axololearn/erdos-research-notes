module
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Tactic.Linarith

/-! Local separation, recovery by pairs and the remaining budgets for 635. -/
@[expose] public section
namespace Erdos.P635.Reserved
open Finset

theorem prime_reservation {x z w p : ℕ} (hx : x = z + w)
    (hw : 0 < w) (hd : p ∣ w) (hb : x < z+2*p) : x = z+p := by
  obtain ⟨k,hk⟩ := hd
  by_cases h : 2 ≤ k
  · have := Nat.mul_le_mul_left p h
    omega
  have h' : k = 0 ∨ k = 1 := by omega
  rcases h' with rfl | rfl <;> simp_all

theorem separation {x y u v B : ℕ}
    (h : x + 2*B < y)
    (hu : u ≤ x+B) (hv : y ≤ v+B) : u < v := by omega

theorem low_target {x y d : ℕ}
    (h : x < y) (hd : d ∣ x) (he : d ∣ y) : d ≤ y-x :=
  Nat.le_of_dvd (by omega) (Nat.dvd_sub he hd)

theorem recover_pairs {A Z U : Finset ℕ} {s m : ℕ}
    (ord : 2*s ≤ A.card+1) (hm : 0 < m)
    (new : 2*m ≤ Z.card) (dis : Disjoint A Z)
    (sub : A ∪ Z ⊆ U) : 2*s+m ≤ U.card := by
  have h := card_le_card sub
  rw [card_union_of_disjoint dis] at h
  omega

theorem remaining {L T cost w : ℚ} (hL : 50*T ≤ L)
    (hc : cost ≤ 8*L/50) (hw : L/5 - 2*T ≤ w) : cost ≤ w := by linarith

theorem pair_margin {L C T d u v : ℚ}
    (hL : 300*T ≤ L) (hc : C ≤ 16*L/100)
    (hd : L/2 ≤ d) (hw : 4*d/3-2*T ≤ u+v) : d ≤ u+v-C := by linarith

theorem terminal_margin {L C T d u : ℚ}
    (ht : 10*T ≤ L) (hl : 0 ≤ L)
    (hc : C ≤ 8*L/100) (hd : 98*L/100 ≤ d)
    (hu : 2*d-L-2*T ≤ u) : 2*L/3 ≤ u-C := by linarith

end Erdos.P635.Reserved
