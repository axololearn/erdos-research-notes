module
public import Mathlib.Data.Nat.Basic
public import Mathlib.Tactic.Linarith

/-! Cost of the four diagonals and a shared choice of the second omission. -/
@[expose] public section
namespace Erdos.P616.Double

theorem diagonal {k p q d a b : ℕ}
    (size : k = 2*p+q+1)
    (first : k ≤ p+a) (second : k ≤ p+b)
    (disjoint : a+b ≤ d) (short : d ≤ k+q) : False := by
  omega

theorem array {t s D c₁ c₂ c₃ j p w q k : ℕ}
    (pos : 1 ≤ s) (scale : 3000*(D+s) ≤ t)
    (order₁ : c₁ ≤ c₂) (order₂ : c₂ ≤ c₃)
    (budget : c₁+c₂+c₃ ≤ 226*D+188*s)
    (base : j+30*D+8*s ≤ c₁)
    (pdef : p = c₁+c₂+2*s+3*D) (wdef : w = c₁+c₃+2*s+3*D)
    (qdef : q = c₂+j+10*D+2*s+3*D)
    (kdef : k = 2*p+q+1) :
    4*p+4*w < t/2 ∧ k+2*w+2*p < t/2 ∧
    t + 4*p+4*w+4*k < 4*(t/2)+2 := by
  omega

theorem share {a b g h x y y' j p : ℕ}
    (test : a+x ≤ g+p+y) (other : b+x ≤ h+p+y')
    (meet : y+y' ≤ x+j) (small : x ≤ 2*p) :
    2*(a+x) ≤ 2*g+4*p+j ∨ 2*(b+x) ≤ 2*h+4*p+j := by
  omega

theorem close {t s D c₁ c₂ c₃ j₁ j₂ p : ℕ}
    (pos : 1 ≤ s) (scale : 3000*(D+s) ≤ t)
    (order₁ : c₁ ≤ c₂) (order₂ : c₂ ≤ c₃)
    (budget : c₁+c₂+c₃ ≤ 226*D+188*s)
    (base₁ : j₁+30*D+8*s ≤ c₁) (base₂ : j₂+30*D+8*s ≤ c₂)
    (pdef : p = c₁+c₂+2*s+3*D) :
    8*p+j₁+2*((j₁+j₂)+(c₁+j₁)+120*(D+s)+4*D+(3*s+D)) < 2*(t/3) := by
  omega

theorem root (D s v : ℕ) :
    16*(359*D+418*s)*(9400*(D+s)+3*v) ≤
      100*(740*D+800*s+v)^2 := by
  nlinarith [Nat.zero_le (D*s), Nat.zero_le (D*v), Nat.zero_le (s*v)]

theorem margin {D s v p : ℕ} (pos : 1 ≤ s)
    (cap : p ≤ 154*D+128*s) :
    3*(4*(40*D+47*s+5*p+1)+740*D+800*s+v) < 4*(3000*(D+s)+v) := by
  omega

end Erdos.P616.Double
