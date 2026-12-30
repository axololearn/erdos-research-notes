module
public import Mathlib.Tactic.Linarith

/-! Integer control rows for the uniqueness obstruction of problem 963. -/
@[expose] public section
namespace Erdos.P963Guard
def band (l h x : ℤ) := l ≤ x ∧ x ≤ h

def triple (l h a b c : ℤ) :=
  band l h (2*a+b) ∧ band l h (2*a+c) ∧ band l h (2*b+a) ∧
  band l h (2*b+c) ∧ band l h (2*c+a) ∧ band l h (2*c+b)

theorem kernel {a b c : ℤ} (h : triple (-1) 1 a b c) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  unfold triple band at h
  omega

theorem center {a b c : ℤ} (h : triple 0 2 a b c) :
    0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ a+b+c ≤ 1 := by
  unfold triple band at h
  omega

theorem cycle {z : ℕ → ℤ} (sz : ∀ i, band (-1) 1 (z i))
    (ss : ∀ i, band (-1) 1 (2*z i + z (i+1)))
    (k : ℕ) (odd : ∀ i, z (i + 2*k + 1) = z i) : ∀ i, z i = 0 := by
  intro i
  by_contra hi
  have step (j : ℕ) (ne : z j ≠ 0) : z (j+1) = -z j := by
    have hj := sz j
    have hk := sz (j+1)
    have hl := ss j
    unfold band at hj hk hl
    omega
  have pair (s : ℕ) : z (i + 2*s) = z i := by
    induction s with
    | zero => simp
    | succ s ih =>
      have hf := step (i + 2*s) (by omega)
      have hg := step (i + 2*s + 1) (by omega)
      rw [show i + 2*(s+1) = i + 2*s + 1 + 1 by omega, hg, hf, neg_neg, ih]
  have := pair k
  have hs := step (i + 2*k) (by omega)
  have := odd i
  omega

theorem vanish {u : ℤ} (h : band (-1) 1 (2*u)) : u = 0 := by
  unfold band at h
  omega

theorem bit {a b c z z' : ℤ}
    (h : triple 0 2 a b c)
    (ha : band 0 2 (2*a+z)) (hb : band 0 2 (2*b+z))
    (hc : band 0 2 (2*c+z)) (hz : band 0 2 (2*a+2*z+z'))
    (ho : 0 ≤ z') : 0 ≤ z ∧ z+a+b+c ≤ 1 := by
  have := center h
  unfold band at ha hb hc hz
  omega

theorem other {a b c z u : ℤ} (h : triple 0 2 a b c)
    (hz : 0 ≤ z ∧ z+a+b+c ≤ 1)
    (ha : band 0 2 (2*a+2*u+z))
    (hb : band 0 2 (2*b+2*u+z))
    (hc : band 0 2 (2*c+2*u+z)) : 0 ≤ u ∧ u+a+b+c ≤ 1 := by
  have := center h
  unfold band at ha hb hc
  omega

theorem budget {z₀ Z U : ℤ}
    (hz : 0 ≤ z₀ ∧ z₀ ≤ 1) (hs : band 0 2 (2*Z + 2*U + z₀)) :
    Z+U+z₀ ≤ 1 := by
  unfold band at hs
  omega

end Erdos.P963Guard
