module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Uniqueness on one side of a line-circle intersection and the orbit count. -/
@[expose] public section
namespace Erdos.P982.Rotation

private theorem tangent {A B C x y : ℝ}
    (line : A*x+B*y = C) (circle : x^2+y^2=1) (strict : C*x < A) :
    y*(B*x-A*y) < 0 ∧ (B*x-A*y)^2 = A^2+B^2-C^2 := by
  constructor
  · linarith only [strict, congrArg (fun t => x*t) line, congrArg (fun t => A*t) circle]
  · rw [← line]
    linarith only [congrArg (fun t => (A^2+B^2)*t) circle]

theorem single {A B C x y u v : ℝ}
    (l : A*x+B*y = C) (m : A*u+B*v = C)
    (p : x^2+y^2=1) (q : u^2+v^2=1) (h : C*x < A) (k : C*u < A)
    (s : 0 < y*v) : x = u ∧ y = v := by
  obtain ⟨d,r⟩ := tangent l p h
  obtain ⟨e,t⟩ := tangent m q k
  have a : B*x-A*y=B*u-A*v := by
    have eq : (B*x-A*y-(B*u-A*v))*(B*x-A*y+(B*u-A*v))=0 := by linarith only [r,t]
    rcases mul_eq_zero.mp eq with one | two
    · linarith only [one]
    · have bad : 0 < y*v*(B*x-A*y)^2 := by
        apply mul_pos s
        exact sq_pos_of_ne_zero (fun hz => by rw [hz,mul_zero] at d; exact lt_irrefl _ d)
      have ev : 0 < v*(B*x-A*y) := by linarith only [e, congrArg (fun t => v*t) two]
      linarith only [bad, mul_neg_of_neg_of_pos d ev]
  have det : A^2+B^2 ≠ 0 := by
    have d2 : 0 < (B*x-A*y)^2 :=
      sq_pos_of_ne_zero (fun hz => by rw [hz,mul_zero] at d; exact lt_irrefl _ d)
    linarith only [sq_nonneg C,r,d2]
  constructor
  · apply sub_eq_zero.mp
    apply (mul_eq_zero.mp (show (A^2+B^2)*(x-u)=0 from ?_)).resolve_left det
    linarith only [congrArg (fun w => A*w) (l.trans m.symm), congrArg (fun w => B*w) a]
  · apply sub_eq_zero.mp
    apply (mul_eq_zero.mp (show (A^2+B^2)*(y-v)=0 from ?_)).resolve_left det
    linarith only [congrArg (fun w => B*w) (l.trans m.symm), congrArg (fun w => A*w) a]

theorem count {n t h D S M : ℕ} (size : 5*t+3 ≤ h)
    (removed : M ≤ 4*t) (unique : h ≤ S+t+3) (pairs : n+S ≤ 2*D+M) :
    n/2 ≤ D := by omega

end Erdos.P982.Rotation
