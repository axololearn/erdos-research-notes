module
public import Erdos.P600Packing

/-!
A set of exterior vertices may be flipped simultaneously for a chosen
set of partners. In particular the new targets may use both ends of a pair.
-/
@[expose] public section
namespace Erdos.P600

variable {n m k a : Nat} {G D : Graph n} {o : Vertex n}
    {p : Vertex n → Vertex n} {C R : Vertex n → Prop}

structure Cut (G : Graph n) (o : Vertex n) (p : Vertex n → Vertex n)
    (C R : Vertex n → Prop) : Prop where
  outside : ¬ C o
  paired : ∀ x, R (p x) ↔ R x
  closed : ∀ ⦃x u v⦄, G o x → R x → ¬G o u → ¬G o v → G u v →
              Touch G p x u → Touch G p x v → (C u ↔ C v)

/-- A target has one end in R. Inside the cut its R end must see no
witness through its partner. Outside it must see none directly. -/
structure Separated (G D : Graph n) (o : Vertex n) (p : Vertex n → Vertex n)
    (C R : Vertex n → Prop) : Prop where
  split : ∀ ⦃x y⦄, D x y → (R x ↔ ¬R y)
  inside : ∀ ⦃x y u⦄, D x y → R x → C u → ¬ G o u → ¬ Common G (p x) y u
  outside : ∀ ⦃x y u⦄, D x y → R x → ¬ C u → u ≠ o → ¬ G o u → ¬ Common G x y u

open Classical in
noncomputable def cutBits (C R : Vertex n → Prop) : Bits n :=
  fun x u => decide (R x ∧ C u)

theorem Cut.hard (K : Cut G o p C R) : Hard G o p (cutBits C R) := by
  classical
  constructor
  · intro x
    simp [cutBits,K.outside]
  · intro x u
    simp [cutBits,K.paired]
  · intro x u v hx hu hv e tu tv
    by_cases h : R x
    · simp [cutBits,h,K.closed hx h hu hv e tu tv]
    · simp [cutBits,h]

theorem Separated.reject (S : Separated G D o p C R)
    {x y u : Vertex n} (e : D x y) (h : R x) :
    ¬ Failed G o p (cutBits C R) x y u := by
  classical
  rintro ⟨ne,out,hu,hv⟩
  have h' := (S.split e).mp h
  have v : G y u := by simpa [select,cutBits,h'] using hv
  by_cases c : C u
  · exact S.inside e h c out ⟨by simpa [select,cutBits,c,h] using hu,v⟩
  · exact S.outside e h c ne out ⟨by simpa [select,cutBits,c] using hu,v⟩

theorem Separated.noFailure (S : Separated G D o p C R) (T : Targets G D o)
    {x y u : Vertex n} (e : D x y) : ¬Failed G o p (cutBits C R) x y u := by
  by_cases h : R x
  · exact S.reject e h
  rintro ⟨ne,out,hx,hy⟩
  exact S.reject (T.sym e) ((S.split (T.sym e)).mpr h) ⟨ne,out,hy,hx⟩

theorem cut_unique (A : Admissible 2 G) (M : Partners G o p) (T : Targets G D o)
    (K : Cut G o p C R) (S : Separated G D o p C R)
    {x y u : Vertex n} (e : D x y)
    (w : Common (Join (Switched G o (select p (cutBits C R))) D) x y u) : u = o := by
  have B := K.hard
  have soft : Soft G D o p (cutBits C R) :=
    fun {_ _} h _ _ bad _ => False.elim (S.noFailure T h bad)
  have I := insert_of_clauses A M T B soft
  rw [new_edge_same (switched_admissible A (routing_of_bits A M B)) I e] at w
  exact Classical.byContradiction fun ne =>
    S.noFailure T e (extra_is_failed A T e w ne)

theorem gain_from_cut (A : Admissible 2 G) (M : Partners G o p) (T : Targets G D o)
    (K : Cut G o p C R) (S : Separated G D o p C R)
    (count : Enough G m) (more : Enough D k) (top : Maximum n 3 a) : m + k ≤ a :=
  gain_from_clauses A M T K.hard
    (fun {_ _} e _ _ bad _ => False.elim (S.noFailure T e bad)) count more top

end Erdos.P600
