module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Column bounds for the dense odd interval criterion. -/
@[expose] public section
namespace Erdos.P963
open Finset

def Debit (v : ℕ) (h b r : ℕ → ℕ) (c B D : ℕ) : Prop :=
  ∀ s ∈ range v, v * D ≤ v*c*h s + v*B*b s + r s

theorem total {v H : ℕ} {h b r : ℕ → ℕ} {c B D : ℕ}
    (hh : ∑ s ∈ range v, h s ≤ H) (hb : ∑ s ∈ range v, b s ≤ H)
    (hd : Debit v h b r c B D) :
    v * (v*D) ≤ v*c*H + v*B*H + ∑ s ∈ range v, r s := by
  calc
    v * (v*D) = ∑ _s ∈ range v, v * D := by simp
    _ ≤ ∑ s ∈ range v, (v*c*h s + v*B*b s + r s) := sum_le_sum hd
    _ = v*c*(∑ s ∈ range v, h s) + v*B*(∑ s ∈ range v, b s) +
        ∑ s ∈ range v, r s := by simp only [sum_add_distrib, mul_sum]
    _ ≤ _ := Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_left _ hh)
      (Nat.mul_le_mul_left _ hb)) (le_refl _)

theorem radius {v H : ℕ} {h b r : ℕ → ℕ} (vp : 0 < v)
    (hh : ∑ s ∈ range v, h s ≤ H) (hb : ∑ s ∈ range v, b s ≤ H)
    (hr : ∑ s ∈ range v, r s ≤ v * H)
    (strict : 0 < H → ∑ s ∈ range v, r s < v * H)
    (d0 : Debit v h b r 10 4 44)
    (d1 : 2*v ≤ H → Debit v h b r 13 6 75)
    (d2 : 7*v ≤ 2*H → Debit v h b r 18 8 108) : 4*v < H := by
  have h2 : 2*v ≤ H := by
    by_contra! he
    nlinarith [total hh hb d0, Nat.mul_lt_mul_of_pos_left he vp]
  have h7 : 7*v ≤ 2*H := by
    by_contra! he
    nlinarith [total hh hb (d1 h2), Nat.mul_lt_mul_of_pos_left he vp]
  have hpos : 0 < H := by omega
  by_contra! h
  nlinarith [total hh hb (d2 h7), strict hpos, Nat.mul_le_mul_left v h]

end Erdos.P963
