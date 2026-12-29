module
public import Erdos.P600Switch

@[expose] public section
namespace Erdos.P600

variable {n : Nat} {G D : Graph n} {o : Vertex n}

/-- Emparejamiento de la vecindad de o, prolongado por la identidad fuera. -/
structure Partners (G : Graph n) (o : Vertex n) (p : Vertex n → Vertex n) : Prop where
  inv : ∀ x, p (p x) = x
  linked : ∀ ⦃x⦄, G o x → G x (p x)
  inside : ∀ x, G o (p x) ↔ G o x
  outside : ∀ ⦃x⦄, ¬ G o x → p x = x

variable {p : Vertex n → Vertex n}

theorem partner_forced (A : Admissible 2 G) (M : Partners G o p)
    {x y : Vertex n} (hx : G o x) (hy : G o y) (xy : G x y) :
    y = p x :=
  unique_common A hx ⟨hy,xy⟩ ⟨(M.inside x).mpr hx,M.linked hx⟩

theorem partners_exist (A : Admissible 2 G) (o : Vertex n) :
    ∃ p, Partners G o p := by
  classical
  let p : Vertex n → Vertex n := fun x =>
    if h : G o x then Classical.choose (A.covered h) else x
  have touch {x} (hx : G o x) : Common G o x (p x) := by
    simp only [p, dite_eq_left hx]
    exact Classical.choose_spec (A.covered hx)
  have out {x} (hx : ¬ G o x) : p x = x := by simp [p,hx]
  refine ⟨p, ?_, fun {_} hx => (touch hx).2, ?_, fun {_} hx => out hx⟩
  · intro x
    by_cases hx : G o x
    · have h := touch hx
      exact unique_common A h.1 (touch h.1) ⟨hx,A.sym h.2⟩
    · rw [out hx, out hx]
  · intro x
    by_cases hx : G o x
    · exact ⟨fun _ => hx, fun _ => (touch hx).1⟩
    · rw [out hx]

abbrev Bits (n : Nat) := Vertex n → Vertex n → Bool

def Touch (G : Graph n) (p : Vertex n → Vertex n) (x u : Vertex n) :=
  G x u ∨ G (p x) u

/-- Las igualdades de bits necesarias para no crear triángulos espurios. -/
structure Hard (G : Graph n) (o : Vertex n) (p : Vertex n → Vertex n)
    (b : Bits n) : Prop where
  root : ∀ x, b x o = false
  paired : ∀ x u, b (p x) u = b x u
  component : ∀ ⦃x u v⦄, G o x → ¬ G o u → ¬ G o v → G u v →
                Touch G p x u → Touch G p x v → b x u = b x v

def select (p : Vertex n → Vertex n) (b : Bits n) : ChoiceTable n :=
  fun u x => if b x u then p x else x

variable {b : Bits n}

theorem touch_of_selected {x u : Vertex n}
    (h : G x u ∨ G (select p b u x) u) : Touch G p x u := by
  rcases h with a | a
  · exact Or.inl a
  unfold select at a
  split at a
  · exact Or.inr a
  · exact Or.inl a

theorem routing_of_bits (A : Admissible 2 G) (M : Partners G o p)
    (B : Hard G o p b) : Routing G o (select p b) := by
  constructor
  · intro x
    simp [select,B.root]
  · intro u x
    cases h : b x u <;> simp [select,h,B.paired,M.inv]
  · intro u x
    cases h : b x u <;> simp [select,h,M.inside]
  · intro x y hx hy xy u
    have eq := partner_forced A M hx hy xy
    subst y
    cases h : b x u
    · simpa [select,h,B.paired] using xy
    · simpa [select,h,B.paired,M.inv] using A.sym xy
  · intro x u v hx hu hv uv xu xv
    have eq := B.component hx hu hv uv (touch_of_selected xu) (touch_of_selected xv)
    simp only [select,eq]

/-- Parejas a insertar en la vecindad de o. -/
structure Targets (G D : Graph n) (o : Vertex n) : Prop extends Simple D where
  matching : ∀ ⦃x y z⦄, D x y → D x z → y = z
  inside : ∀ ⦃x y⦄, D x y → G o x
  fresh : ∀ ⦃x y⦄, D x y → ¬ G x y

/-- Fallo de una cláusula exterior. El vértice u resulta vecino de
los dos extremos elegidos tras intercambiar los centros. -/
def Failed (G : Graph n) (o : Vertex n) (p : Vertex n → Vertex n) (b : Bits n)
    (x y u : Vertex n) : Prop :=
  u ≠ o ∧ ¬G o u ∧ G (select p b u x) u ∧ G (select p b u y) u

def Soft (G D : Graph n) (o : Vertex n) (p : Vertex n → Vertex n) (b : Bits n) :=
  ∀ ⦃x y⦄, D x y → ∀ u v, Failed G o p b x y u → Failed G o p b x y v → u = v

theorem extra_is_failed (A : Admissible 2 G) (T : Targets G D o)
    {x y u : Vertex n} (e : D x y)
    (hw : Common (Switched G o (select p b)) x y u) (ne : u ≠ o) :
    Failed G o p b x y u := by
  have hx := T.inside e
  have hy := T.inside (T.sym e)
  by_cases hu : G o u
  · have xu : G x u := by simpa [Switched,route,hx,hu] using hw.1
    have yu : G y u := by simpa [Switched,route,hy,hu] using hw.2
    have eq := unique_common A hu ⟨hx,A.sym xu⟩ ⟨hy,A.sym yu⟩
    exact False.elim (T.loopless y (eq ▸ e))
  · refine ⟨ne,hu,?_,?_⟩
    · simpa [Switched,route,hx,hu] using hw.1
    · simpa [Switched,route,hy,hu] using hw.2

theorem insert_of_clauses (A : Admissible 2 G) (M : Partners G o p)
    (T : Targets G D o) (B : Hard G o p b) (S : Soft G D o p b) :
    LocalInsert (Switched G o (select p b)) D o := by
  refine ⟨T.toSimple,T.matching,?_,?_,?_⟩
  · intro x y e
    exact (switched_hub A (routing_of_bits A M B) x).mpr (T.inside e)
  · intro x y e h
    have hx := T.inside e
    have hy := T.inside (T.sym e)
    exact T.fresh e (by simpa [Switched,route,hx,hy] using h)
  · intro x y e
    apply two_of_two_types (P := fun u => u = o) (Q := Failed G o p b x y)
    · intro u hu
      by_cases ne : u = o
      · exact Or.inl ne
      · exact Or.inr (extra_is_failed A T e hu ne)
    · intro u v hu hv
      exact hu.trans hv.symm
    · exact S e

theorem gain_from_clauses {m k a : Nat} (A : Admissible 2 G) (M : Partners G o p)
    (T : Targets G D o) (B : Hard G o p b) (S : Soft G D o p b)
    (count : Enough G m) (more : Enough D k) (top : Maximum n 3 a) : m + k ≤ a :=
  gain_from_switch A (routing_of_bits A M B) (insert_of_clauses A M T B S) count more top

end Erdos.P600
