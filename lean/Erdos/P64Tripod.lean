module
public import Erdos.P64

/-! Combining the cost differences of a family of routes. -/
@[expose] public section
namespace Erdos.P64.Tripod

def Step (S : ℤ → Prop) (x : ℤ) :=
  ∃ u v, S u ∧ S v ∧ x = u - v

/-- At most n copies, with the unused copies free to take either identical route. -/
inductive Change (S : ℤ → Prop) : ℕ → ℤ → Prop
| one {x} (h : Step S x) : Change S 1 x
| add {n m x y} (h : Change S n x) (g : Change S m y) : Change S (n+m) (x+y)

variable {S : ℤ → Prop} {p q r a b c u v w : ℤ}

theorem negative {x} (h : Step S x) : Step S (-x) := by
  obtain ⟨i,j,hi,hj,hij⟩ := h
  exact ⟨j,i,hj,hi,by omega⟩

theorem bridge
    (f : Step S (p-q+u+a-v))
    (g : Step S (q-p+v+a-u)) : Change S 2 (2*a) := by
  have h := Change.add (Change.one f) (Change.one g)
  rw [show p-q+u+a-v+(q-p+v+a-u)=2*a by omega] at h
  exact h

theorem three
    (ab : Step S (p-q+u+(a+b)-v))
    (cb : Step S (r-q+w+(c+b)-v))
    (ca : Step S (r-p+w+(c+a)-u)) : Change S 3 (2*a) := by
  have h := Change.add (Change.add (Change.one ab) (Change.one ca)) (Change.one (negative cb))
  convert h using 1
  omega

theorem two
    (ac : Step S (p-q+u+(a+c)-w)) (ca : Step S (q-p+w+(a+c)-u))
    (bc : Step S (p-q+v+(b+c)-w)) (cb : Step S (q-p+w+(b+c)-v))
    (ab : Step S (u+(a+b)-v)) :
    Change S 3 (2*a) ∧ Change S 3 (2*b) ∧ Change S 3 (2*c) := by
  have x := Change.add (Change.one ab) (Change.add (Change.one ca) (Change.one (negative cb)))
  have y := Change.add (Change.one ab) (Change.add (Change.one bc) (Change.one (negative ac)))
  have z := Change.add (Change.add (Change.one ac) (Change.one cb)) (Change.one (negative ab))
  refine ⟨?_,?_,?_⟩
  · convert x using 1
    omega
  · convert y using 1
    omega
  · convert z using 1
    omega

end Erdos.P64.Tripod
