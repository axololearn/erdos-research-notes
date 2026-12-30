module
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Tactic.Linarith

/-! Transport of two disjoint integral masses through a square-free incidence matrix. -/

@[expose] public section
namespace Erdos.P85Cuts
open Finset

variable {V : Type*} [Fintype V]

def send (a : V → V → ℕ) (p : V → ℕ) (x : V) := ∑ v, a x v * p v

theorem cancellation (a : V → V → ℕ) (p m : V → ℕ)
    (apart : ∀ v, p v * m v = 0)
    (one : ∀ u v, u ≠ v → ∑ x, a x u * a x v ≤ 1) :
    ∑ x, min (send a p x) (send a m x) ≤ (∑ u, p u) * ∑ v, m v := by
  calc
    _ ≤ ∑ x, send a p x * send a m x := by
      apply sum_le_sum
      intro i _
      by_cases h : send a m i = 0
      · simp [h]
      exact (min_le_left _ _).trans (Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero h))
    _ = ∑ u, ∑ v, (∑ x, a x u * a x v) * (p u * m v) := by
      conv => rhs; rw [sum_comm]
      unfold send
      simp only [sum_mul, mul_sum]
      rw [sum_comm]
      apply sum_congr rfl
      intro u _
      rw [sum_comm]
      apply sum_congr rfl
      intro v _
      apply sum_congr rfl
      intro x _
      ac_rfl
    _ ≤ _ := by
      rw [sum_mul]
      apply sum_le_sum
      intro u _
      rw [mul_sum]
      apply sum_le_sum
      intro v _
      by_cases huv : u = v
      · subst v
        simp [apart]
      simpa only [one_mul] using Nat.mul_le_mul_right (p u * m v) (one u v huv)

theorem gap {q b h : ℕ} (hq : 8 ≤ q) (hb : 0 < b)
    (lo : 2*h ≤ b) (hi : b ≤ 2*h*h) (cancel : q*h ≤ b + h*h) :
    2*(q-2) ≤ b ∧ (b = 2*(q-2) → h = q-2) := by
  have hh : 3 ≤ h := by
    by_contra! e
    have hh : h = 0 ∨ h = 1 ∨ h = 2 := by omega
    rcases hh with e|e|e <;> subst h <;> nlinarith
  by_cases hc : h < q-2
  · have gt : 2*(q-2) < b := by
      have h2 : q-2+2=q := by omega
      have h3 : (h-2)+2=h := by omega
      have h4 : (q-2-h)+h=q-2 := by omega
      have h5 : 0 < (h-2)*(q-2-h) := Nat.mul_pos (by omega) (by omega)
      nlinarith
    omega
  omega

end Erdos.P85Cuts

namespace Erdos.P85Cuts
open Finset
variable {V : Type*} [Fintype V]

theorem gap_of_transport (a : V → V → ℕ) (p m : V → ℕ) {q b : ℕ}
    (hq : 8 ≤ q) (hb : 0 < b)
    (apart : ∀ v, p v * m v = 0)
    (one : ∀ u v, u ≠ v → ∑ x, a x u * a x v ≤ 1)
    (mass : ∑ v, p v = ∑ v, m v)
    (degree : ∀ v, ∑ x, a x v = q)
    (energy : b = ∑ v, (p v * p v + m v * m v))
    (flow : b = ∑ x, (send a p x - send a m x)) :
    2*(q-2) ≤ b ∧ (b = 2*(q-2) → ∑ v, p v = q-2) := by
  have sv (g : V → ℕ) :
      ∑ v, g v ≤ ∑ v, g v * g v ∧
      ∑ v, g v * g v ≤ (∑ v, g v) * ∑ v, g v := by
    constructor
    · apply sum_le_sum
      intro v _
      by_cases h : g v = 0
      · simp [h]
      exact Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero h)
    · rw [sum_mul]
      apply sum_le_sum
      intro v hv
      exact Nat.mul_le_mul_left _ (single_le_sum (f := g) (fun i _ => Nat.zero_le _) hv)
  have pm := sv p
  have mm := sv m
  rw [← mass] at mm
  rw [sum_add_distrib] at energy
  apply gap hq hb
  · omega
  · nlinarith [pm.2, mm.2]
  · have c := cancellation a p m apart one
    rw [← mass] at c
    have heq : b + ∑ x, min (send a p x) (send a m x) = q * ∑ v, p v := by
      rw [flow, ← sum_add_distrib]
      trans ∑ x, send a p x
      · exact sum_congr rfl (fun i _ => by omega)
      unfold send
      rw [sum_comm, mul_sum]
      apply sum_congr rfl
      intro v _
      rw [← sum_mul, degree]
    omega

end Erdos.P85Cuts
