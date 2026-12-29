module
public import Mathlib.Data.Nat.Basic

/- Small colour classes and the two matching thresholds. -/
@[expose] public section
namespace Erdos.P19Triples

/-- At least one of the two thresholds is crossed at every previous step. -/
theorem close (t h k m r a b c : ℕ) (size : t ≤ 35)
    (take4 : t = 4*h + m) (stop4 : m ≤ 30)
    (take3 : m = 3*k + r) (stop3 : r ≤ 17)
    (classes : a + 2*b + 3*c ≤ r) (seven : a ≤ 7)
    (four : 4 ≤ a → b ≤ 3) (six : 6 ≤ a → b ≤ 7-a) :
    h+k+a+b+c ≤ 15 := by
  omega

theorem residual (d e f : ℕ) (h : d+e+f ≤ 19) :
    16 + 3 ≥ d+e+f ∧ 14 ≤ 31 - 1 - (d+e+f-3) := by omega

theorem low (x y : ℕ) (sum : 6*x+7*y=93) (elems : x+y=15)
    (slots : 6*x ≤ 31) : False := by omega

theorem pairList (a b d e used : ℕ)
    (p : d + 2*a = 14) (q : e + 2*b = 14) (size : used ≤ a+b) :
    2+d+e ≤ 2*(15-used) := by omega

theorem through (n d b : ℕ) (seven : d ≥ 7) (a : d*2+1 ≤ n) (u : 2*b+2 ≤ n ∨ b ≤ 7) :
    b + d ≤ n - 2 ∨ n = 15 ∧ b+d=14 := by omega

theorem both_stars (a b p q r : ℕ) (da : 1+a+p ≤ 6)
    (db : 1+b+q ≤ 6) (cover : r ≤ p+q) :
    2+a+b+r ≤ 12 := by omega

/-- Disjoint triples can be removed in groups of three up to the final
small instance, and every final class has at most three members. -/
theorem reserve (t a b c r k : ℕ) (remove : t = 3*k+r) (stop : r ≤ 17)
    (classes : a + 2*b + 3*c = r) (seven : a ≤ 7)
    (four : 4 ≤ a → b ≤ 3) (six : 6 ≤ a → b ≤ 7-a) :
    (t ≤ 24 → k+a+b+c ≤ 12) ∧ (t ≤ 27 → k+a+b+c ≤ 13) ∧
    (t ≤ 30 → k+a+b+c ≤ 14) ∧ (t ≤ 32 → k+a+b+c ≤ 15) := by
  omega

theorem big_component (t m M D : ℕ) (edges : M + 3*t = 105)
    (many : 30 ≤ t) (large : 6 ≤ D) (star : 3*D ≤ 2*m)
    (component : m ≤ M) (rest : m = M ∨ m+3 ≤ M) :
    D ≤ 10 ∧ (9 ≤ m ∧ m ≤ 12 ∨ m=15) ∧ t ≤ 32 ∧
    (10 ≤ m → t ≤ 31) ∧ (m=15 → t=30) := by omega

theorem hall_cost (D s : ℕ) (h : D=8 ∨ D=10) (hs : 3 + D/2 ≤ s)
    (hd : s ≤ D) (cover : s ≤ 9) :
    (9+D/2-s)*(2*s-9)*2 > s*(s-1) := by
  have : (D=8 ∧ (s=7 ∨ s=8)) ∨ (D=10 ∧ (s=8 ∨ s=9)) := by omega
  rcases this with ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl | rfl⟩ <;> decide

theorem star_colours (v : ℕ) (h : v ≤ 3) : v*(v-1)+6 ≥ 4*v := by
  have : v=0 ∨ v=1 ∨ v=2 ∨ v=3 := by omega
  rcases this with rfl | rfl | rfl | rfl <;> decide

end Erdos.P19Triples
