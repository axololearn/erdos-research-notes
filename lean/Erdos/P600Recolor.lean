module
public import Erdos.P600Sources

/-!
Removing an independent set of centres uncovers a family of edges.
Each centre receives an induced matching of such edges. Omit all uncovered
edges and allow each edge to be assigned once or twice.
-/
@[expose] public section
namespace Erdos.P600

abbrev Marking (n : Nat) := Vertex n → Vertex n → Vertex n → Prop

variable {n : Nat} {G : Graph n} {X : Vertex n → Prop} {M : Marking n}

def Independent (G : Graph n) (X : Vertex n → Prop) : Prop :=
  ∀ ⦃x y⦄, X x → X y → ¬G x y

def Orphan (G : Graph n) (X : Vertex n → Prop) (u v : Vertex n) : Prop :=
  G u v ∧ ¬X u ∧ ¬X v ∧ ∃ x, X x ∧ Common G u v x

def Assigned (M : Marking n) (u v : Vertex n) := ∃ x, M x u v

def Touching (M : Marking n) (x u : Vertex n) := ∃ v, M x u v

structure Coloring (G : Graph n) (X : Vertex n → Prop) (M : Marking n) : Prop where
  center : ∀ ⦃x u v⦄, M x u v → X x
  edge : ∀ ⦃x u v⦄, M x u v → Orphan G X u v
  sym : ∀ ⦃x u v⦄, M x u v → M x v u
  induced : ∀ ⦃x u v w⦄, M x u v → Touching M x w → G u w → v=w
  twice : ∀ u v, AtMost 2 (fun x => M x u v)

def Exterior (G : Graph n) (X : Vertex n → Prop) (M : Marking n)
    (u v : Vertex n) :=
  G u v ∧ ¬X u ∧ ¬X v ∧ (¬ Orphan G X u v ∨ Assigned M u v)

def Recolor (G : Graph n) (X : Vertex n → Prop) (M : Marking n) : Graph n :=
  fun u v => Exterior G X M u v ∨ Touching M u v ∨ Touching M v u

variable {x y z u v : Vertex n}

theorem Coloring.touch (C : Coloring G X M) (h : Touching M x u) : X x ∧ ¬X u := by
  obtain ⟨_,m⟩ := h
  exact ⟨C.center m,(C.edge m).2.1⟩

theorem Coloring.simple (C : Coloring G X M) (A : Simple G) : Simple (Recolor G X M) := by
  constructor
  · rintro u v (⟨e,hu,hv,h|h⟩|h|h)
    · refine Or.inl ⟨A.sym e,hv,hu,Or.inl ?_⟩
      rintro ⟨_,_,_,x,hx,hvx,hux⟩
      exact h ⟨e,hu,hv,x,hx,hux,hvx⟩
    · obtain ⟨x,hx⟩ := h
      exact Or.inl ⟨A.sym e,hv,hu,Or.inr ⟨x,C.sym hx⟩⟩
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
  · rintro u (h|h|h)
    · exact A.loopless u h.1
    · exact (C.touch h).2 (C.touch h).1
    · exact (C.touch h).2 (C.touch h).1

theorem Coloring.exterior (C : Coloring G X M) (hu : ¬X u) (hv : ¬X v)
    (e : Recolor G X M u v) : G u v := by
  rcases e with a|a|a
  · exact a.1
  · exact False.elim (hu (C.touch a).1)
  · exact False.elim (hv (C.touch a).1)

theorem Coloring.spoke (C : Coloring G X M) (hx : X x) (e : Recolor G X M x v) :
    Touching M x v := by
  rcases e with a|a|a
  · exact False.elim (a.2.1 hx)
  · exact a
  · exact False.elim ((C.touch a).2 hx)

theorem Coloring.base (C : Coloring G X M) (e : M x u v) : Recolor G X M u v :=
  Or.inl ⟨(C.edge e).1,(C.edge e).2.1,(C.edge e).2.2.1,Or.inr ⟨x,e⟩⟩

theorem Coloring.spoke_unique (C : Coloring G X M)
    (e : M x u v) (hw : Common (Recolor G X M) x u z) : v=z := by
  have hz := C.spoke (C.center e) hw.1
  exact C.induced e hz (C.exterior (C.edge e).2.1 (C.touch hz).2 hw.2)

theorem Coloring.old (M : Marking n) (A : Admissible 2 G)
    (hu : ¬X u) (hv : ¬X v) (hz : ¬X z)
    (e : G u v) (h : Common G u v z) : Common (Recolor G X M) u v z := by
  constructor
  · refine Or.inl ⟨h.1,hu,hz,Or.inl ?_⟩
    rintro ⟨_,_,_,x,hx,hw⟩
    exact hv ((unique_common A h.1 hw ⟨e,A.sym h.2⟩) ▸ hx)
  · refine Or.inl ⟨h.2,hv,hz,Or.inl ?_⟩
    rintro ⟨_,_,_,x,hx,hw⟩
    exact hu ((unique_common A h.2 hw ⟨A.sym e,A.sym h.1⟩) ▸ hx)

theorem Coloring.exterior_bound (C : Coloring G X M) (A : Admissible 2 G)
    (h : Exterior G X M u v) : AtMost 2 (Common (Recolor G X M) u v) := by
  have S := C.simple A.toSimple
  have mark (z) (w : Common (Recolor G X M) u v z) (hz : X z) : M z u v := by
    obtain ⟨a,ha⟩ := C.spoke hz (S.sym w.1)
    have b := C.spoke hz (S.sym w.2)
    exact C.induced ha b h.1 ▸ ha
  have ext (z) (w : Common (Recolor G X M) u v z) (hz : ¬X z) : Common G u v z :=
    ⟨C.exterior h.2.1 hz w.1,C.exterior h.2.2.1 hz w.2⟩
  by_cases k : Orphan G X u v
  · apply atMost_map (C.twice u v) id (fun _ _ eq => eq)
    intro z w
    refine mark z w (Classical.byContradiction ?_)
    intro hz
    obtain ⟨x,hx,hw⟩ := k.2.2.2
    exact hz ((unique_common A h.1 hw (ext z w hz)) ▸ hx)
  · apply atMost_succ
    apply atMost_map (r:=1) (A.bound h.1) id (fun _ _ eq => eq)
    intro z w
    exact ext z w (fun hz => k (C.edge (mark z w hz)))

theorem Coloring.spoke_bound (C : Coloring G X M)
    (h : Touching M x u) : AtMost 2 (Common (Recolor G X M) x u) := by
  obtain ⟨v,e⟩ := h
  apply atMost_succ
  intro z hz w hw
  exact hw.2 ((C.spoke_unique e hw.1).symm.trans (C.spoke_unique e hz))

theorem Coloring.valid (C : Coloring G X M) (A : Admissible 2 G) :
    Admissible 3 (Recolor G X M) := by
  refine ⟨C.simple A.toSimple,?_,?_⟩
  · rintro u v (⟨e,hu,hv,k|k⟩|⟨z,m⟩|⟨z,m⟩)
    · obtain ⟨z,hz⟩ := A.covered e
      exact ⟨z,Coloring.old M A hu hv (fun h => k ⟨e,hu,hv,z,h,hz⟩) e hz⟩
    · obtain ⟨x,hx⟩ := k
      exact ⟨x,Or.inr (Or.inr ⟨v,hx⟩),Or.inr (Or.inr ⟨u,C.sym hx⟩)⟩
    · exact ⟨z,Or.inr (Or.inl ⟨v,C.sym m⟩),C.base m⟩
    · exact ⟨z,C.base m,Or.inr (Or.inl ⟨u,C.sym m⟩)⟩
  · rintro u v (e|e|e)
    · exact C.exterior_bound A e
    · exact C.spoke_bound e
    · rw [common_swap _ v u]
      exact C.spoke_bound e

end Erdos.P600
