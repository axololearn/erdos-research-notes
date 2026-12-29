module
public import Erdos.P600General

/-!
If all newly arriving witnesses of an interior edge come from the same
edge with at most two original witnesses, one of those was already the hub.
This condition is automatic at r=3 for a two-choice switch on each edge.
-/
@[expose] public section
namespace Erdos.P600

variable {n r m k a : Nat} {G D : Graph n} {o x y z : Vertex n} {s : ChoiceTable n}

structure TwoSources (G : Graph n) (o : Vertex n) (s : ChoiceTable n) : Prop where
  source : ∀ ⦃x y⦄, G o x → G o y → G x y →
    ∃ v w, G o v ∧ G o w ∧ G v w ∧
      ∀ u, (s u x = x ∧ s u y = y) ∨ (s u x = v ∧ s u y = w)

theorem TwoSources.internal (A : Admissible 3 G) (R : Routing G o s)
    (S : TwoSources G o s) : InternalBound (Switched G o s) o 3 := by
  intro x y sx sy e
  have hx := (hub_gen A.toSimple R x).mp sx
  have hy := (hub_gen A.toSimple R y).mp sy
  have xy : G x y := by simpa [Switched,route,hx,hy] using e
  obtain ⟨v,w,hv,hw,vw,alt⟩ := S.source hx hy xy
  have send (u) (h : Common (Switched G o s) x y u) (bad : ¬Common G x y u) :
      Common G v w u ∧ u ≠ o := by
    have ne : u ≠ o := by
      intro eq
      subst u
      exact bad ⟨A.sym hx,A.sym hy⟩
    by_cases hu : G o u
    · exact False.elim (bad (by simpa [Common,Switched,route,hx,hy,hu] using h))
    rcases alt u with ⟨a,b⟩|⟨a,b⟩
    · exact False.elim (bad (by simpa [Common,Switched,route,hx,hy,hu,a,b] using h))
    · exact ⟨by simpa [Common,Switched,route,hx,hy,hu,a,b] using h,ne⟩
  apply atMost_extra (r:=2) (A.bound xy)
  intro u t hu ht nu nt
  have pair : AtMost 2 (Common G v w) := A.bound vw
  have one := pair o ⟨A.sym hv,A.sym hw⟩
  exact Classical.byContradiction fun h => one t (send t ht nt) u ⟨send u hu nu,h⟩

theorem gain_from_two_sources (A : Admissible 3 G) (R : Routing G o s)
    (S : TwoSources G o s) (F : Far (Switched G o s) D o 3)
    (count : Enough G m) (more : Enough D k) (top : Maximum n 4 a) : m + k ≤ a :=
  gain_general (by decide) A R (S.internal A R) F count more top

/-- A simultaneous involution is enough, with a different decision at each
exterior vertex, provided the resulting routing is coherent. -/
theorem two_sources_of_involution (R : Routing G o s)
    (p : Vertex n → Vertex n) (choice : ∀ u, (∀ x, s u x = x) ∨ (∀ x, s u x = p x)) :
    TwoSources G o s := by
  constructor
  intro x y hx hy xy
  by_cases active : ∃ u, ∀ x, s u x = p x
  · obtain ⟨u,hu⟩ := active
    refine ⟨s u x,s u y,(R.stays u x).mpr hx,(R.stays u y).mpr hy,R.auto hx hy xy u,?_⟩
    intro v
    rcases choice v with h|h
    · exact Or.inl ⟨h x,h y⟩
    · exact Or.inr ⟨(h x).trans (hu x).symm,(h y).trans (hu y).symm⟩
  · refine ⟨x,y,hx,hy,xy,?_⟩
    intro v
    have h := (choice v).resolve_right (fun h => active ⟨v,h⟩)
    exact Or.inl ⟨h x,h y⟩

end Erdos.P600
