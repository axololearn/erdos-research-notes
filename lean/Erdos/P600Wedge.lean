module
public import Erdos.P600Count

/-! Inserción simultánea desde centros independientes hacia emparejamientos inducidos. -/
@[expose] public section
open Finset
namespace Erdos.P600
open Classical
noncomputable section
variable {n t m k a : ℕ} {G : Graph n} {X : Vertex n → Prop} {M : Marking n}
    {x y z u v : Vertex n}

def Clean (G : Graph n) : Graph n := fun u v => G u v ∧ ∃ w, Common G u v w

theorem clean_valid (A : Simple G)
    (bound : ∀ ⦃u v⦄, G u v → AtMost t (Common G u v)) :
    Admissible (t+1) (Clean G) := by
  constructor
  · constructor
    · rintro u v ⟨e,w,h⟩
      exact ⟨A.sym e,w,h.2,h.1⟩
    · exact fun x h => A.loopless _ h.1
  · rintro u v ⟨e,w,h⟩
    exact ⟨w,⟨h.1,v,e,A.sym h.2⟩,⟨h.2,u,A.sym e,A.sym h.1⟩⟩
  · intro u v e
    exact atMost_map (bound e.1) id (fun _ _ eq => eq) (fun _ h => ⟨h.1.1,h.2.1⟩)

structure Wedges (G : Graph n) (X : Vertex n → Prop) (M : Marking n) : Prop where
  simple : Simple G
  ind : Independent G X
  center : ∀ ⦃x u v⦄, M x u v → X x
  edge : ∀ ⦃x u v⦄, M x u v → G u v ∧ ¬X u
  sym : ∀ ⦃x u v⦄, M x u v → M x v u
  induced : ∀ ⦃x u v w⦄, M x u v → Touching M x w → G u w → v=w
  disj : ∀ ⦃x y u v⦄, M x u v → M y u v → x=y
  fresh : ∀ ⦃x u⦄, Touching M x u → ¬G x u
  zero : ∀ ⦃x u w⦄, Touching M x u → ¬Common G x u w

def Arms (M : Marking n) : Graph n := fun x u => Touching M x u ∨ Touching M u x

abbrev Extend (G : Graph n) (M : Marking n) := Join G (Arms M)

namespace Wedges
variable (C : Wedges G X M)
include C

theorem touch (h : Touching M x u) : X x ∧ ¬X u := by
  obtain ⟨_,h⟩ := h
  exact ⟨C.center h,(C.edge h).2⟩

theorem simple_ext : Simple (Extend G M) := by
  constructor
  · rintro x y (h|h|h)
    · exact Or.inl (C.simple.sym h)
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
  · rintro x (h|h|h)
    · exact C.simple.loopless x h
    · exact (C.touch h).2 (C.touch h).1
    · exact (C.touch h).2 (C.touch h).1

theorem arm_unique (e : M x u v) (h : Common (Extend G M) x u z) : v=z := by
  have hx := C.center e
  have hu := (C.edge e).2
  have a : Touching M x u := ⟨v,e⟩
  rcases h.1 with b|b|b
  · rcases h.2 with c|c|c
    · exact False.elim (C.zero a ⟨b,c⟩)
    · exact False.elim (hu (C.touch c).1)
    · exact False.elim (C.ind hx (C.touch c).1 b)
  · apply C.induced e b
    rcases h.2 with c|c|c
    · exact c
    · exact False.elim (hu (C.touch c).1)
    · exact False.elim ((C.touch b).2 (C.touch c).1)
  · exact False.elim ((C.touch b).2 hx)

theorem extra_left (e : G u v) (h : Common (Extend G M) u v z)
    (a : Arms M u z) : M z u v := by
  rcases a with ⟨w,b⟩|⟨w,b⟩
  · have eq := C.arm_unique b (z:=v) ⟨Or.inl e,C.simple_ext.sym h.2⟩
    exact False.elim (C.fresh (u:=v) ⟨z,eq ▸ C.sym b⟩ e)
  · have eq := C.arm_unique b (z:=v) ⟨C.simple_ext.sym h.2,Or.inl e⟩
    exact eq ▸ b

theorem extra (e : G u v) (h : Common (Extend G M) u v z)
    (hn : ¬Common G u v z) : M z u v := by
  rcases h.1 with a|a
  · rcases h.2 with b|b
    · exact False.elim (hn ⟨a,b⟩)
    · exact C.sym (C.extra_left (C.simple.sym e) ⟨h.2,h.1⟩ b)
  · exact C.extra_left e h a

theorem valid (bound : ∀ ⦃u v⦄, G u v → AtMost t (Common G u v)) :
    Admissible (t+2) (Clean (Extend G M)) := by
  apply clean_valid C.simple_ext
  rintro u v (e|⟨w,e⟩|⟨w,e⟩)
  · apply atMost_extra (bound e)
    intro y z hy hz ny nz
    exact C.disj (C.extra e hy ny) (C.extra e hz nz)
  · apply atMost_add_point (P:=fun _ => False) (Q:=Common (Extend G M) u v)
      (atMost_map (bound (C.edge e).1) id (fun _ _ h => h) (fun _ h => False.elim h)) w
    exact fun _ h => Or.inr (C.arm_unique e h).symm
  · rw [common_swap _ v u]
    apply atMost_add_point (P:=fun _ => False) (Q:=Common (Extend G M) v u)
      (atMost_map (bound (C.edge e).1) id (fun _ _ h => h) (fun _ h => False.elim h)) w
    exact fun _ h => Or.inr (C.arm_unique e h).symm

theorem arm_clean (e : Touching M x u) : Clean (Extend G M) x u := by
  obtain ⟨v,h⟩ := e
  exact ⟨Or.inr (Or.inl ⟨v,h⟩),v,Or.inr (Or.inl ⟨u,C.sym h⟩),Or.inl (C.edge h).1⟩

theorem gain (bound : ∀ ⦃u v⦄, G u v → AtMost t (Common G u v))
    (top : Maximum n (t+2) a) (count : Enough (Clean G) m)
    (more : k ≤ mass (Touching M)) : m+k ≤ a := by
  have valid := C.valid bound
  have pt (u v) : valP (Clean G u v) + valP (Touching M u v) + valP (Touching M v u)
      ≤ valP (Clean (Extend G M) u v) := by
    by_cases a : Touching M u v
    · have b : ¬Touching M v u := fun b => (C.touch a).2 (C.touch b).1
      have c : ¬Clean G u v := fun e => C.fresh a e.1
      simp [valP,a,b,c,C.arm_clean a]
    by_cases b : Touching M v u
    · have c : ¬Clean G u v := fun e => C.fresh b (C.simple.sym e.1)
      simp [valP,a,b,c,valid.sym (C.arm_clean b)]
    by_cases c : Clean G u v
    · obtain ⟨w,hw⟩ := c.2
      have h : Clean (Extend G M) u v :=
        ⟨Or.inl c.1,w,Or.inl hw.1,Or.inl hw.2⟩
      simp [valP,a,b,c,h]
    simp [valP,a,b,c]
  have s := sum_le_sum (s:=univ) fun u _ => sum_le_sum (s:=univ) fun v _ => pt u v
  have rev : (∑ u, ∑ v, valP (Touching M v u)) = mass (Touching M) := sum_comm
  simp only [sum_add_distrib,rev] at s
  apply top.2 _ _ valid
  apply mass_enough.mp
  have e := mass_enough.mpr count
  unfold mass at *
  omega

end Wedges
end
end Erdos.P600
