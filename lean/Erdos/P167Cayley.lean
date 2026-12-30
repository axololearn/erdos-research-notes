module
public import Mathlib.Algebra.Group.Basic

/-! Oriented label recovery and recombination for the central
coordinate lift in notes/167/cayley.md. -/
@[expose] public section
namespace Erdos.P167.Cayley

variable {V Γ D : Type} [DecidableEq V] [Group Γ]

def delta (z a : V) : ℕ := if z = a then 1 else 0

def balanced (a b c d e f : V) : Prop :=
  ∀ z, (delta z a + delta z c + delta z e) % 5 =
       (delta z b + delta z d + delta z f) % 5

variable {a b c d e f : V}

private theorem join_two (ef : e ≠ f) (h : balanced a b b d e f) :
    d = e ∧ f = a := by
  have hh := h e
  have de : d = e := by
    by_contra hne
    simp [delta,Ne.symm hne,ef] at hh
    split at hh <;> split at hh <;> contradiction
  subst d
  refine ⟨rfl, ?_⟩
  by_contra hne
  have ht := h a
  simp [delta,Ne.symm hne] at ht
  split at ht <;> split at ht <;> contradiction

theorem cycle_orders (ab : a ≠ b) (cd : c ≠ d) (ef : e ≠ f)
    (h : balanced a b c d e f) :
    (c = b ∧ e = d ∧ f = a) ∨ (e = b ∧ c = f ∧ d = a) := by
  by_cases hcb : c = b
  · subst c
    obtain ⟨de,fa⟩ := join_two ef h
    exact Or.inl ⟨rfl, de.symm, fa⟩
  have heb : e = b := by
    by_contra hne
    have hh := h b
    simp [delta,Ne.symm hne,Ne.symm ab,Ne.symm hcb] at hh
    split at hh <;> split at hh <;> contradiction
  subst e
  have h' : balanced a b b f c d := by
    intro z
    simpa only [Nat.add_right_comm] using h z
  obtain ⟨fc,da⟩ := join_two cd h'
  exact Or.inr ⟨rfl, fc.symm, da⟩

def step (p : V → Γ) (i j : V) := (p i)⁻¹ * p j

/-- Noncommutation is a hypothesis, proved on paper using the
exterior product of two independent differences. -/
theorem directed (p : V → Γ) (ab : a ≠ b) (cd : c ≠ d) (ef : e ≠ f)
    (h : balanced a b c d e f)
    (nc : ∀ i j k, i ≠ j → j ≠ k → k ≠ i →
      step p j k * step p k i ≠ step p k i * step p j k)
    (closed : step p a b * step p c d * step p e f = 1) :
    c = b ∧ e = d ∧ f = a := by
  rcases cycle_orders ab cd ef h with good | ⟨eb,cf,da⟩
  · exact good
  subst e f d
  exfalso
  apply nc a b c ab ef cd
  apply mul_left_cancel (a := step p a b)
  rw [← mul_assoc, ← mul_assoc, closed]
  simp [step, mul_assoc]

omit [DecidableEq V] in
/-- From the two successive steps sharing their parameter one
recovers the translate of all three template points. -/
theorem recover (p : D → V → Γ) (x : D) (u v w : Γ)
    (uv : v = u * step (p x) a b) (vw : w = v * step (p x) b c) :
    ∃ g : Γ, u = g * p x a ∧ v = g * p x b ∧ w = g * p x c := by
  refine ⟨u * (p x a)⁻¹, ?_, ?_, ?_⟩
  · simp [mul_assoc]
  · simp [uv, step, mul_assoc]
  · simp [vw, uv, step, mul_assoc]

omit [DecidableEq V] in
/-- The injectivity of the directed steps suffices for an oriented
edge to have a unique copy. The other orientation exchanges the labels. -/
theorem unique_copy (p : D → V → Γ) (adj : V → V → Prop)
    (inj : ∀ i j k l x y, adj i j → adj k l → step (p x) i j = step (p y) k l →
      i = k ∧ j = l ∧ x = y)
    (x y : D) (g h : Γ) (ab : adj a b) (cd : adj c d)
    (left : g * p x a = h * p y c) (right : g * p x b = h * p y d) :
    a = c ∧ b = d ∧ x = y ∧ g = h := by
  have mult : g * p x a * step (p x) a b = g * p x a * step (p y) c d := by
    calc
      _ = g * p x b := by simp [step,mul_assoc]
      _ = h * p y d := right
      _ = h * p y c * step (p y) c d := by simp [step,mul_assoc]
      _ = _ := by rw [left]
  obtain ⟨ac,bd,xy⟩ := inj a b c d x y ab cd (mul_left_cancel mult)
  refine ⟨ac,bd,xy,?_⟩
  rw [ac,xy] at left
  exact mul_right_cancel left

end Erdos.P167.Cayley
