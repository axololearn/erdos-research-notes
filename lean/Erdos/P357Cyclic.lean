module
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Data.Finset.Card

/-! Slopes and local determinants for problem 357. -/
@[expose] public section
namespace Erdos.P357Cyclic

theorem slopes {a b h g s u v : ℤ}
    (f : b * (a*g+s) < a * (b*g+u))
    (l : h * (a*g+s) < a * (h*g+v))
    (d : (h-a)*((b*g+u)-(a*g+s)) < (b-a)*((h*g+v)-(a*g+s))) :
    0 < a*u-b*s ∧ 0 < a*v-h*s ∧ 0 < (b-a)*(v-s)-(h-a)*(u-s) := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem direction {G : Type*} [CommMonoid G] {L : ℕ} {z r : G} {a b u s : ℕ}
    (zu : z ^ a = r ^ s) (zv : z ^ b = r ^ u)
    (period : ∀ i j : ℕ, r ^ i = r ^ j → j ≤ i → i < j + L → i = j)
    (lo : b*s < a*u) (hi : a*u < b*s+L) : False := by
  have eq : r ^ (a*u) = r ^ (b*s) := by
    rw [Nat.mul_comm a u, Nat.mul_comm b s, pow_mul, pow_mul, ← zv, ← zu,
        ← pow_mul, ← pow_mul, Nat.mul_comm a b]
  exact (ne_of_gt lo) (period _ _ eq lo.le hi)

variable {F : Type*} [CommRing F]

def det (a b c d e f : F) : F :=
  (b-a)*(f-d) - (c-a)*(e-d)

theorem at_vertex (a b c d e f : F) :
    det a b c d e f = d*(c-b) + a*(e-f) + b*f-c*e := by
  unfold det
  ring

theorem cancel_at_vertex (a b c d e f u v w : F) :
    u * det a b c d e f - d * det a b c u v w =
      u*a*(e-f) - d*a*(v-w) + u*(b*f-c*e) - d*(b*w-c*v) := by
  unfold det
  ring

theorem eliminate (A B Y w a b s u D E : F)
    (h₀ : Y = A) (h₁ : Y + a*B + w*s = A*D)
    (h₂ : Y + b*B + w*u = A*E) :
    A * (a*E - b*D + b - a) = w * (a*u - b*s) := by
  linear_combination (a-b)*h₀ + b*h₁ - a*h₂

theorem ruzsa {A w P Q U V : F} [IsDomain F] (ha : A ≠ 0)
    (hb : A*P = w*U) (hh : A*Q = w*V) : U*Q - V*P = 0 := by
  apply mul_left_cancel₀ ha
  rw [mul_zero]
  linear_combination U*hh - V*hb

end Erdos.P357Cyclic
