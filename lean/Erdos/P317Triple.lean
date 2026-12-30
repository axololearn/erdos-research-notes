module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Local powers, the three-height estimate and the telescoping step for Erdős 317. -/
@[expose] public section
namespace Erdos.P317Triple

def zero (a : ℕ) : ℕ := if a = 0 then 1 else 0
def pair (a b : ℕ) : ℕ := if a = b then 1 + zero a else 0

/-- Four signs with first sign positive. -/
def hit (a b c : ℕ) : ℕ :=
  zero (a+b+c) + (if a+b=c then 1 else 0) +
    (if a+c=b then 1 else 0) + (if b+c=a then 1 else 0)

def cost (a b c : ℕ) : ℕ :=
  3*zero a + 4*zero b + 3*zero c +
  5*pair a b + 4*pair a c + 5*pair b c + 3*hit a b c

theorem top : ∀ a b c : Fin 2, 14 ≤ cost a b c := by decide
theorem incoming : ∀ b c : Fin 2, 11 ≤ cost 0 b c - 3 := by decide
theorem second : ∀ a b c : Fin 4, 3 ≤ cost a b c := by decide

theorem collect {a b c u v w e f q : ℝ}
    (lower : 14*(a-c/2)+11*(b-a)+3*(c/2-c/3) ≤ q + e)
    (upper : q ≤ 3*a+14*b+33*c-33*u-14*v-3*w + f) :
    33*u+14*v+3*w ≤ 3*b+79*c/2+e+f := by linarith

def U (u v a b s : ℝ) := (u+3*v)*b - 33*v*a + 3*v*s

theorem step {a b c y z u v β e f : ℝ}
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (mix : 4*u+50*v=1) (scale : 7*u/2 +85*v/2=β)
    (p : 3*b+c ≤ 7*z/2+e)
    (t : 33*a+14*b+3*c ≤ 3*y+79*z/2+f) :
    U u v b c z - U u v a b y ≤ β*z-b + u*e+v*f := by
  unfold U
  linarith only [mul_le_mul_of_nonneg_left p hu, mul_le_mul_of_nonneg_left t hv,
    congrArg (fun r => r*b) mix, congrArg (fun r => r*z) scale]

end Erdos.P317Triple
