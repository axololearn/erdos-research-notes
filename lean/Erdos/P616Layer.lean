module
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith

/-! Excess in a sunflower, propagation along triples, and the one-position inequality. -/
@[expose] public section
namespace Erdos.P616.Layer

/-- The fourth row omits the triple intersection whenever it fits. -/
theorem alternative {a b d e k : ℕ} (pos : 1 ≤ d) (price : 2*a ≤ e)
    (fourth : a+b ≤ k+d → b+e+min k (k+d-(a+b)) ≤ k+2) :
    e ≤ 2 ∨ k+d+1 ≤ a+b := by omega

/-- Orient vertices of this abstract graph as ordered pairs of full rows.
One transition keeps the same pair or passes to a pair in a full triple.
Price is the overlap in a pair, and a is the overlap in the triple. -/
theorem propagate {α : Type*} (step : α → α → Prop) (price : α → ℕ)
    (k d : ℕ) (pos : 1 ≤ d) (margin : 2 ≤ k+d)
    (triple : ∀ x y, step x y → price x = price y ∨
      ∃ a e : ℕ, a ≤ price y ∧ price x ≤ e ∧ 2*a ≤ e ∧
        (a ≤ k+d → e+min k (k+d-a) ≤ k+2))
    (connected : ∀ x y, ∃ f : ℕ → α, ∃ n : ℕ, f 0 = x ∧ f n = y ∧
       ∀ i < n, step (f i) (f (i+1)))
    {x : α} (first : 3 ≤ price x) (y : α) : 3 ≤ price y := by
  obtain ⟨f,n,start,finish,path⟩ := connected x y
  have claim : ∀ i ≤ n, 3 ≤ price (f i) := by
    intro i
    induction i with
    | zero => intro; rwa [start]
    | succ i ih =>
      intro hi
      have prev := ih (by omega)
      rcases triple _ _ (path i hi) with eq | ⟨a,e,pa,pe,pr,h⟩
      · omega
      have := alternative (b := 0) (k := k) pos pr (by simpa using h)
      omega
  rw [← finish]
  exact claim n le_rfl

/-- E and F achieve the minimum, G is full. -/
theorem stop {t k d h i j p q : ℕ} (split : t = 3*k+d) (pos : 1 ≤ d)
    (minimum : 2*(t+k+h) ≤ 2*t+3*k+1)
    (defects : i+j ≤ h) (left : k+d+1 ≤ i+p) (right : k+d+1 ≤ j+q)
    (fourth : 2*k+h ≤ t → p+q ≤ k+2) : False := by omega

theorem strict {z : ℝ} (hz : 0 ≤ z) (hne : z ≠ 1) :
    3*(3+2*z^3+z^6)^2 < 4*(2+z^4)^3 := by
  have pos : 0 < (z-1)^2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
  have eq : 4*(2+z^4)^3 - 3*(3+2*z^3+z^6)^2 =
      (z-1)^2 * (5+10*z+3*z^2+2*z^3+z^4+12*z^5+2*z^8+z^10+
        6*z^2*(z-1)^2*(z+2)+z^6*(z-1)^2*(2*z+5)) := by ring
  apply sub_pos.mp
  rw [eq]
  positivity

theorem quadratic {x y : ℝ} (nz : x ≠ 0 ∨ y ≠ 0) :
    (9/4:ℝ)*(3*x^2/4+y^2/2) < 3*(x^2+x*y+y^2) := by
  have pos : 0 < 9*x^2 + 6*(4*x+5*y)^2 := by
    rcases nz with h|h
    · exact add_pos_of_pos_of_nonneg (by positivity) (by positivity)
    · by_cases hx : x = 0
      · rw [hx,mul_zero,zero_add]; positivity
      · exact add_pos_of_pos_of_nonneg (by positivity) (by positivity)
  nlinarith

end Erdos.P616.Layer
