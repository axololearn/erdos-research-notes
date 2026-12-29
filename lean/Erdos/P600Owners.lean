module
public import Erdos.P600Clauses

@[expose] public section
namespace Erdos.P600

variable {n : Nat} {G D : Graph n} {o : Vertex n} {p : Vertex n → Vertex n}

def Active (D : Graph n) (x : Vertex n) : Prop := ∃ y, D x y

/-- Las dos posiciones de cada pareja no se usan en dos objetivos. -/
def Exclusive (D : Graph n) (p : Vertex n → Vertex n) : Prop :=
  ∀ ⦃x⦄, Active D x → ¬ Active D (p x)

/-- Una cláusula se puede confiar a una de sus dos componentes. La tabla
f recuerda la única cláusula asignada a cada componente activa. -/
structure Owners (G D : Graph n) (o : Vertex n) (p : Vertex n → Vertex n)
    (f : ChoiceTable n) : Prop where
  stable : ∀ ⦃x u v⦄, Active D x → ¬G o u → ¬G o v → G u v →
      Touch G p x u → Touch G p x v → f x u = f x v
  allButOne : ∀ ⦃x y⦄, D x y → ∃ w, ∀ u, u ≠ o → ¬G o u →
      Touch G p x u → Touch G p y u → f x u = u ∨ f y u = u ∨ u = w

variable {f : ChoiceTable n}

open Classical in
noncomputable def ownerBits (G D : Graph n) (o : Vertex n)
    (p : Vertex n → Vertex n) (f : ChoiceTable n) : Bits n :=
  fun x u => if u = o then false else
    decide ((Active D x ∧ G x (f x u)) ∨ (Active D (p x) ∧ G (p x) (f (p x) u)))

theorem touch_partner (M : Partners G o p) {x u : Vertex n}
    (h : Touch G p x u) : Touch G p (p x) u := by
  unfold Touch at *
  rw [M.inv]
  exact h.symm

theorem owner_hard (A : Admissible 2 G) (M : Partners G o p) (O : Owners G D o p f) :
    Hard G o p (ownerBits G D o p f) := by
  classical
  constructor
  · intro x
    simp [ownerBits]
  · intro x u
    simp [ownerBits, M.inv, or_comm]
  · intro x u v hx hu hv uv tu tv
    have nu : u ≠ o := by
      intro e
      subst u
      exact hv uv
    have nv : v ≠ o := by
      intro e
      subst v
      exact hu (A.sym uv)
    by_cases left : Active D x
    · have leq := O.stable left hu hv uv tu tv
      by_cases right : Active D (p x)
      · have req := O.stable right hu hv uv (touch_partner M tu) (touch_partner M tv)
        simp [ownerBits,nu,nv,leq,req]
      · simp [ownerBits,nu,nv,leq,right]
    · by_cases right : Active D (p x)
      · have req := O.stable right hu hv uv (touch_partner M tu) (touch_partner M tv)
        simp [ownerBits,nu,nv,req,left]
      · simp [ownerBits,nu,nv,left,right]

theorem owner_avoids (A : Admissible 2 G) (M : Partners G o p) (E : Exclusive D p)
    {x u : Vertex n} (hx : G o x) (ax : Active D x) (ne : u ≠ o) (own : f x u = u) :
    ¬ G (select p (ownerBits G D o p f) u x) u := by
  classical
  have inactive := E ax
  by_cases h : G x u
  · intro gu
    have mate : G (p x) u := by
      simpa [select,ownerBits,ne,ax,own,h] using gu
    exact ne (unique_common A (M.linked hx) ⟨h,mate⟩
      ⟨A.sym hx, A.sym ((M.inside x).mpr hx)⟩)
  · simp [select,ownerBits,ne,own,h,inactive]

theorem owner_soft (A : Admissible 2 G) (M : Partners G o p) (T : Targets G D o)
    (E : Exclusive D p) (O : Owners G D o p f) :
    Soft G D o p (ownerBits G D o p f) := by
  intro x y e
  obtain ⟨w,hw⟩ := O.allButOne e
  have force : ∀ u, Failed G o p (ownerBits G D o p f) x y u → u = w := by
    intro u h
    rcases h with ⟨ne,out,xu,yu⟩
    rcases hw u ne out (touch_of_selected (Or.inr xu)) (touch_of_selected (Or.inr yu))
      with ox | oy | eq
    · exact False.elim (owner_avoids A M E (T.inside e) ⟨y,e⟩ ne ox xu)
    · exact False.elim (owner_avoids A M E (T.inside (T.sym e)) ⟨x,T.sym e⟩ ne oy yu)
    · exact eq
  intro u v hu hv
  exact (force u hu).trans (force v hv).symm

theorem gain_from_owners {m k a : Nat} (A : Admissible 2 G) (M : Partners G o p)
    (T : Targets G D o) (E : Exclusive D p) (O : Owners G D o p f)
    (count : Enough G m) (more : Enough D k) (top : Maximum n 3 a) : m + k ≤ a :=
  gain_from_clauses A M T (owner_hard A M O) (owner_soft A M T E O) count more top

end Erdos.P600
