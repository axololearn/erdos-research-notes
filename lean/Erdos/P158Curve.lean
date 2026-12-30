module
public import Mathlib.Algebra.Field.Basic
public import Mathlib.Tactic.Ring

@[expose] public section
namespace Erdos.P158Curve
variable {F : Type*} [Field F]

def hit (a b x y : F) := a*x^2 + b*y^2 = (a*x+b*y)^2

/-- Three differences on a parabola starting at the same point. -/
theorem project {t x y a b : F}
    (h : (t+a*x+b*y)^2 - t^2 =
      a*((t+x)^2-t^2) + b*((t+y)^2-t^2)) :
    hit a b x y := by
  unfold hit
  have h' : (a*x+b*y)^2 - (a*x^2+b*y^2) = 0 := by
    calc
      _ = ((t+a*x+b*y)^2 - t^2) -
          (a*((t+x)^2-t^2) + b*((t+y)^2-t^2)) := by ring
      _ = 0 := sub_eq_zero.mpr h
  exact (sub_eq_zero.mp h').symm

theorem three {x y z u a b : F} (h2 : (2:F) ≠ 0) (hx : x ≠ 0)
    (hyz : y ≠ z) (hyu : y ≠ u) (hzu : z ≠ u)
    (hy : hit a b x y) (hz : hit a b x z) (hu : hit a b x u) :
    (a = 0 ∧ b = 0) ∨ (a = 1 ∧ b = 0) ∨ (a = 0 ∧ b = 1) := by
  unfold hit at hy hz hu
  have step (r : F) (hr : a*x^2 + b*r^2 = (a*x+b*r)^2) (ne : y ≠ r) :
      b*(1-b)*(y+r) = 2*x*a*b := by
    apply sub_eq_zero.mp
    apply (mul_eq_zero.mp (show (y-r)*(b*(1-b)*(y+r) - 2*x*a*b) = 0 from ?_)).resolve_left
    · exact sub_ne_zero.mpr ne
    calc
      _ = (a*x^2+b*y^2-(a*x+b*y)^2) -
          (a*x^2+b*r^2-(a*x+b*r)^2) := by ring
      _ = 0 := by rw [hy, hr]; ring
  have s := step z hz hyz
  have w := step u hu hyu
  have hb : b*(1-b) = 0 := by
    have t : b*(1-b)*(z-u) = 0 := by
      rw [show z-u = (y+z)-(y+u) by ring, mul_sub, s, w, sub_self]
    exact (mul_eq_zero.mp t).resolve_right (sub_ne_zero.mpr hzu)
  rw [hb, zero_mul] at s
  have hab : a*b = 0 := by
    rw [mul_assoc (2*x)] at s
    exact (mul_eq_zero.mp s.symm).resolve_left (mul_ne_zero h2 hx)
  rcases mul_eq_zero.mp hb with b0|b1
  · have ha : a*(1-a) * x^2 = 0 := by
      rw [b0, zero_mul, zero_mul, add_zero, add_zero] at hy
      calc
        _ = a*x^2-(a*x)^2 := by ring
        _ = 0 := sub_eq_zero.mpr hy
    rcases mul_eq_zero.mp ((mul_eq_zero.mp ha).resolve_right (pow_ne_zero 2 hx)) with h0|h1
    · exact Or.inl ⟨h0,b0⟩
    exact Or.inr (Or.inl ⟨(sub_eq_zero.mp h1).symm,b0⟩)
  · have b1' := (sub_eq_zero.mp b1).symm
    rw [b1', mul_one] at hab
    exact Or.inr (Or.inr ⟨hab,b1'⟩)

end Erdos.P158Curve
