module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! Quadratic array: reduction, integer carry, deletion cost and flux. -/
@[expose] public section
namespace Erdos.P44Carry

def poly {R : Type*} [CommRing R] (a b d x : R) := a*x^2+b*x+d

theorem reduction {R : Type*} [CommRing R] (a b d x w h B : R) :
    poly a b d (x+h) + poly a b d (w-1-h) - poly a b d x - poly a b d w - B =
    2*a*(h*x+h^2+h-(h+1)*w) + (a-b-B) := by
  unfold poly
  ring

theorem carry (B h x w X W T : ℤ) :
    (B*(x+h)+(X+T))+(B*(w-h-1)+(W+B-T))=(B*x+X)+(B*w+W) ∧
    (x+h)+(w-h-1) ≠ x+w := by
  exact ⟨by ring, by omega⟩

/-- s,t count the deleted positions in each pair. This is the sum
over the four spanning trees, valid even for repeated positions. -/
theorem cover (s t : ℕ) (hs : s ≤ 2) (ht : t ≤ 2) (h : 0 < s+t) :
    4 + 3*s*t ≤ 4*(s+t) := by
  rcases (show s = 0 ∨ s = 1 ∨ s = 2 by omega) with rfl | rfl | rfl <;> omega

theorem threshold (u : ℝ) (h : 4 + 3*u^2 ≤ 8*u) : 2 ≤ 3*u := by
  by_contra! hn
  have hu : 0 < 2-u := by linarith
  have hv : 0 < 2-3*u := by linarith
  linarith only [h, mul_pos hu hv]

theorem ratio (d β : ℝ) (h1 : 1 ≤ β) (h2 : β ≤ 2) (hd : 0 ≤ d)
    (h : 3*d ≤ 1+β) : 2*d^2 ≤ β := by
  have h3 : 0 ≤ 2*β-1 := by linarith
  have h4 : 0 ≤ 1+β+3*d := by linarith
  linarith only [mul_nonneg h3 (sub_nonneg.mpr h2), mul_nonneg (sub_nonneg.mpr h) h4]

def flow (i d j : ℤ) : ℤ := (if i ≤ j then 1 else 0) - (if d ≤ j then 1 else 0)

theorem delta (i d j : ℤ) :
    flow i d j - flow i d (j-1) =
    (if i=j then 1 else 0) - (if d=j then 1 else 0) := by
  unfold flow
  split_ifs <;> omega

theorem balance (I : Finset ℤ) (d : ℤ → ℤ) (j : ℤ) :
    (∑ i ∈ I, flow i (d i) j) - (∑ i ∈ I, flow i (d i) (j-1)) =
    (∑ i ∈ I, if i=j then (1:ℤ) else 0) - (∑ i ∈ I, if d i=j then (1:ℤ) else 0) := by
  simp only [← Finset.sum_sub_distrib, delta]

end Erdos.P44Carry
