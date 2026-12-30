module
public import Mathlib.Data.Int.Basic
public import Mathlib.Tactic.Linarith

/-! Two arithmetic restrictions in the dyadic circulant case. -/
@[expose] public section
namespace Erdos.P85Parity

theorem odd_steps {o d : ℤ} (hs : d^2 = 2*o) (hm : 4 ∣ o) :
    ∃ a : ℤ, o = 8*a^2 := by
  have h : 4 ∣ d := by
    have v := congrArg (fun x : ℤ => x % 8) hs
    have z : 2*o % 8 = 0 := by omega
    change d^2 % 8 = 2*o % 8 at v
    rw [z] at v
    have vd : d^2 % 8 = (d%8)^2 % 8 := by
      simpa only [pow_two] using Int.mul_emod d d 8
    rw [vd] at v
    have r : d%8 = 0 ∨ d%8 = 1 ∨ d%8 = 2 ∨ d%8 = 3 ∨ d%8 = 4 ∨ d%8 = 5 ∨
        d%8 = 6 ∨ d%8 = 7 := by omega
    rcases r with j|j|j|j|j|j|j|j <;> rw [j] at v <;> norm_num at v <;> omega
  obtain ⟨a,ha⟩ := h
  use a
  rw [ha] at hs
  linarith

theorem first_square {o d : ℤ} (hs : d^2 = 2*o) (hm : 4 ∣ o)
    (nonneg : 0 ≤ o) (bound : o ≤ 6) : o = 0 := by
  obtain ⟨a,ha⟩ := odd_steps hs hm
  omega

end Erdos.P85Parity
