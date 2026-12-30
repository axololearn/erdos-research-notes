module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Exact doubling chains, interpolation and symmetric jumps. -/
@[expose] public section
namespace Erdos.P454Marks

def wing (A B t : ℤ) := A + t*B + 4*t - 2

theorem center (A B : ℤ) : (A-B) + wing A B 1 - 2*A = 2 := by
  unfold wing
  ring

theorem doubling (A B t : ℤ) :
    A + wing A B (2*t) - 2*wing A B t = 2 := by
  unfold wing
  ring

theorem residue (A B t p : ℤ) (hA : p ∣ A - 2) (hB : p ∣ B)
    (ht : ¬ p ∣ 4*t) : ¬ p ∣ wing A B t := by
  intro h
  apply ht
  obtain ⟨u,hu⟩ := hA
  obtain ⟨v,hv⟩ := hB
  obtain ⟨w,hw⟩ := h
  refine ⟨w-u-t*v, ?_⟩
  rw [mul_sub, mul_sub, ← hw, ← hu, show p*(t*v) = t*B by rw [hv]; ring]
  unfold wing
  ring

theorem interior (a : ℕ → ℝ) (c b L : ℝ) (l m r : ℕ)
    (hl : l < m) (hr : m < r) (hL : 0 < L)
    (h₁ : a l = c*l + b)
    (h₂ : a r = c*r + b)
    (hm : c*m + b + L/10 ≤ a m)
    (hu : ∀ j : ℕ, l ≤ j → j ≤ r → a j ≤ c*j + b + 3*L/20) :
    ∃ i, 0 < i ∧ i ≤ m ∧ a (m-i) + a (m+i) - 2*a m < 0 := by
  rcases le_total (m-l) (r-m) with h|h
  · refine ⟨m-l, by omega, by omega, ?_⟩
    rw [show m - (m-l) = l by omega]
    have he := hu (m+(m-l)) (by omega) (by omega)
    rw [Nat.cast_add, Nat.cast_sub hl.le] at he
    linarith
  · refine ⟨r-m, by omega, by omega, ?_⟩
    rw [show m + (r-m) = r by omega]
    have he := hu (m-(r-m)) (by omega) (by omega)
    rw [Nat.cast_sub (show r-m ≤ m by omega), Nat.cast_sub hr.le] at he
    linarith

theorem aligned (x y z c d i L : ℝ) (hi : 0 ≤ i) (h : c ≤ d)
    (hx : y - c*i + L/10 ≤ x) (hz : y + d*i + L/10 ≤ z) :
    L/5 ≤ x + z - 2*y := by
  nlinarith [mul_le_mul_of_nonneg_right h hi]

end Erdos.P454Marks

namespace Erdos.P454Marks

theorem band (e : ℕ → ℝ) (m : ℕ) (D C : ℝ)
    (hn : ∀ j, 0 ≤ e j) (hm : e m ≤ D)
    (hl : ∀ j, m < j → D < e j)
    (step : ∃ s : ℕ, 0 < s ∧ s < m ∧ e (m-s) + e (m+s) ≤ 2*e m+C) :
    ∃ j, m < j ∧ D < e j ∧ e j ≤ 2*D+C := by
  obtain ⟨s,hs,_,he⟩ := step
  exact ⟨m+s, by omega, hl _ (by omega), by linarith [hn (m-s)]⟩

theorem distinct_costs (p : ℕ) (a b : ℕ) (ha : a < p) (hb : b < p)
    (hne : a ≠ b) : a % p ≠ b % p := by
  simpa only [Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] using hne

end Erdos.P454Marks
