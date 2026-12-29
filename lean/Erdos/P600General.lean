module
public import Erdos.P600Transport

@[expose] public section
namespace Erdos.P600

variable {n r m k a : Nat} {G H D : Graph n} {o x y z : Vertex n} {s : ChoiceTable n}

def InternalBound (G : Graph n) (o : Vertex n) (r : Nat) : Prop :=
  ∀ ⦃x y⦄, G o x → G o y → G x y → AtMost r (Common G x y)

structure Far (G D : Graph n) (o : Vertex n) (r : Nat) : Prop extends Targets G D o where
  apart : ∀ ⦃x y z⦄, D x y → G o z → ¬ Common G x y z
  bound : ∀ ⦃x y⦄, D x y → AtMost r (Common G x y)

theorem hub_gen (A : Simple G) (R : Routing G o s) (x : Vertex n) :
    Switched G o s o x ↔ G o x := by
  have no := A.loopless o
  by_cases hx : G o x <;> simp [Switched, route, hx, no, R.root]

theorem common_swap (G : Graph n) (x y : Vertex n) : Common G y x = Common G x y := by
  funext u
  exact propext And.comm

theorem Far.unchanged (A : Simple G) (F : Far G D o r) (d : D x y) :
    Common (Join G D) x y = Common G x y := by
  funext u
  apply propext
  constructor
  · rintro ⟨xu|xu,yu|yu⟩
    · exact ⟨xu,yu⟩
    · exact False.elim (A.loopless x ((F.matching yu (F.sym d)) ▸ xu))
    · exact False.elim (A.loopless y ((F.matching xu d) ▸ yu))
    · exact False.elim (F.loopless y ((F.matching (F.sym xu) (F.sym yu)) ▸ d))
  · exact fun h => ⟨Or.inl h.1,Or.inl h.2⟩

theorem Far.old_inside (A : Simple G) (F : Far G D o r)
    (hx : G o x) (hy : G o y) (e : G x y) : Common (Join G D) x y = Common G x y := by
  funext u
  apply propext
  constructor
  · rintro ⟨xu|xu,yu|yu⟩
    · exact ⟨xu,yu⟩
    · exact False.elim (F.apart yu hx ⟨A.sym e,A.sym xu⟩)
    · exact False.elim (F.apart xu hy ⟨e,A.sym yu⟩)
    · exact False.elim (A.loopless y ((F.matching (F.sym xu) (F.sym yu)) ▸ e))
  · exact fun h => ⟨Or.inl h.1,Or.inl h.2⟩

theorem Far.old_outside (F : Far G D o r)
    (hy : ¬ G o y) (b : AtMost (r-1) (Common G x y)) (hr : 1 ≤ r) :
    AtMost r (Common (Join G D) x y) := by
  have unique (z) (hz : Common (Join G D) x y z) (miss : ¬Common G x y z) : D x z := by
    have yz : G y z := hz.2.resolve_right (fun e => hy (F.inside e))
    exact hz.1.resolve_left fun xz => miss ⟨xz,yz⟩
  have up : AtMost (r-1+1) (Common (Join G D) x y) :=
    atMost_extra b (fun u v hu hv nu nv => F.matching (unique u hu nu) (unique v hv nv))
  rwa [show r-1+1=r by omega] at up

theorem switched_covers (A : Admissible r G) (R : Routing G o s)
    (xy : Switched G o s x y) : ∃ z, Common (Switched G o s) x y z := by
  have S := sw_sym A.toSimple o s
  by_cases hy : G o y
  · by_cases hx : G o x
    · exact ⟨o,S.sym ((hub_gen A.toSimple R x).mpr hx),S.sym ((hub_gen A.toSimple R y).mpr hy)⟩
    · rw [common_swap _ y x]
      exact (local_transport A R hx (S.sym xy)).1
  · exact (local_transport A R hy xy).1

theorem general_switch_insert (hr : 2 ≤ r) (A : Admissible r G) (R : Routing G o s)
    (B : InternalBound (Switched G o s) o r) (F : Far (Switched G o s) D o r) :
    Admissible (r+1) (Join (Switched G o s) D) := by
  have S := sw_sym A.toSimple o s
  refine ⟨⟨?_,?_⟩,?_,?_⟩
  · intro x y h
    exact h.imp (fun e => S.sym e) (fun e => F.sym e)
  · intro x h
    exact h.elim (S.loopless _) (F.loopless _)
  · rintro x y (e|e)
    · obtain ⟨z,hz⟩ := switched_covers A R e
      exact ⟨z,Or.inl hz.1,Or.inl hz.2⟩
    · exact ⟨o,Or.inl (S.sym (F.inside e)),Or.inl (S.sym (F.inside (F.sym e)))⟩
  rintro x y (e|e)
  · by_cases hy : Switched G o s o y
    · by_cases hx : Switched G o s o x
      · rw [F.old_inside S hx hy e]
        exact B hx hy e
      · rw [common_swap _ y x]
        exact F.old_outside hx (local_transport A R
          (fun h => hx ((hub_gen A.toSimple R _).mpr h)) (S.sym e)).2 (by omega)
    · exact F.old_outside hy (local_transport A R
        (fun h => hy ((hub_gen A.toSimple R _).mpr h)) e).2 (by omega)
  · rw [F.unchanged S e]
    exact F.bound e

theorem gain_general (hr : 2 ≤ r) (A : Admissible r G) (R : Routing G o s)
    (B : InternalBound (Switched G o s) o r) (F : Far (Switched G o s) D o r)
    (count : Enough G m) (more : Enough D k) (top : Maximum n (r+1) a) : m + k ≤ a :=
  top.2 _ _ (general_switch_insert hr A R B F) (enough_join (enough_switched R count) more F.fresh)

end Erdos.P600
