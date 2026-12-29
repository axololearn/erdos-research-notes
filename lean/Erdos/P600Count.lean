module
public import Erdos.P600Recolor
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
@[expose] public section
open Finset
namespace Erdos.P600

open Classical
noncomputable section

variable {n m a k : Nat} {G : Graph n} {X : Vertex n → Prop} {M : Marking n}

def valP (P : Prop) : ℕ := if P then 1 else 0

def mass (G : Graph n) := ∑ x, ∑ y, valP (G x y)
def mult (M : Marking n) (u v : Vertex n) := ∑ x, valP (M x u v)

def arcs (G : Graph n) : Finset (Pair n) :=
  (univ ×ˢ univ).filter (Arc G)

theorem mass_arcs (G : Graph n) : mass G = (arcs G).card := by
  unfold arcs
  rw [card_eq_sum_ones,sum_filter,sum_product]
  rfl

theorem mass_enough : 2*m ≤ mass G ↔ Enough G m := by
  rw [mass_arcs]
  constructor
  · intro h
    let e := equivFin (arcs G)
    refine ⟨fun i => (e.symm (Fin.castLE h i)).val, ?_, ?_⟩
    · intro i j eq
      have he := e.symm.injective (Subtype.ext eq)
      exact Fin.ext (congrArg (@Fin.val (arcs G).card) he)
    · intro i
      exact (mem_filter.mp (e.symm (Fin.castLE h i)).property).2
  · rintro ⟨f,hf,he⟩
    have mem (i) : f i ∈ arcs G := mem_filter.mpr ⟨mem_product.mpr
        ⟨mem_univ _,mem_univ _⟩,he i⟩
    have b := Fintype.card_le_of_injective
      (fun i => (⟨f i,mem i⟩ : ↥(arcs G))) (fun i j eq => hf i j (congrArg Subtype.val eq))
    simpa using b

theorem Coloring.total (C : Coloring G X M) :
    mass (Recolor G X M) =
      ∑ u, ∑ v, (valP (Exterior G X M u v) + 2*mult M u v) := by
  have val (u v) : valP (Recolor G X M u v) =
      valP (Exterior G X M u v) + valP (Touching M u v) + valP (Touching M v u) := by
    by_cases a : Touching M u v
    · have b : ¬Touching M v u := fun b => (C.touch a).2 (C.touch b).1
      have f : ¬Exterior G X M u v := fun e => e.2.1 (C.touch a).1
      simp [Recolor,valP,a,b,f]
    by_cases b : Touching M v u
    · have f : ¬Exterior G X M u v := fun e => e.2.2.1 (C.touch b).1
      simp [Recolor,valP,a,b,f]
    simp [Recolor,valP,a,b]
  have touch (x u) : valP (Touching M x u) = ∑ v, valP (M x u v) := by
    by_cases h : Touching M x u
    · obtain ⟨v,mv⟩ := h
      have t : Touching M x u := ⟨v,mv⟩
      rw [sum_eq_single v]
      · simp [valP,t,mv]
      · intro w _ ne
        have no : ¬M x u w := fun mw => ne
          (C.induced mw ⟨u,C.sym mv⟩ (C.edge mv).1)
        simp [valP,no]
      · simp
    · have no (v) : ¬M x u v := fun m => h ⟨v,m⟩
      simp [valP,h,no]
  have count : (∑ x, ∑ u, valP (Touching M x u)) = ∑ u, ∑ v, mult M u v := by
    simp_rw [touch]
    rw [sum_comm]
    exact sum_congr rfl fun u _ => sum_comm
  have rev : (∑ u, ∑ v, valP (Touching M v u)) = ∑ u, ∑ v, mult M u v :=
    sum_comm.trans count
  unfold mass
  simp only [val,sum_add_distrib,← mul_sum,count,rev]
  omega

def originalMark (G : Graph n) (X : Vertex n → Prop) : Marking n := fun x u v =>
  X x ∧ G u v ∧ Common G u v x

theorem original_color (A : Admissible 2 G) (I : Independent G X) :
    Coloring G X (originalMark G X) := by
  constructor
  · exact fun {_ _ _} m => m.1
  · rintro x u v ⟨hx,e,h⟩
    exact ⟨e,fun hu => I hu hx h.1,fun hv => I hv hx h.2,x,hx,h⟩
  · rintro x u v ⟨hx,e,h⟩
    exact ⟨hx,A.sym e,h.2,h.1⟩
  · rintro x u v w ⟨_,e,h⟩ ⟨z,_,_,k⟩ uw
    exact unique_common A h.1 ⟨e,A.sym h.2⟩ ⟨uw,A.sym k.1⟩
  · intro u v
    apply atMost_succ
    intro x h y k
    exact k.2 (unique_common A h.2.1 k.1.2.2 h.2.2)

theorem original_graph (A : Admissible 2 G) :
    Recolor G X (originalMark G X) = G := by
  funext u v
  apply propext
  constructor
  · rintro (h|⟨_,_,_,m⟩|⟨_,_,_,m⟩)
    · exact h.1
    · exact A.sym m.1
    · exact m.1
  intro e
  obtain ⟨z,hz⟩ := A.covered e
  by_cases hu : X u
  · exact Or.inr (Or.inl ⟨z,hu,hz.2,A.sym e,A.sym hz.1⟩)
  by_cases hv : X v
  · exact Or.inr (Or.inr ⟨z,hv,hz.1,e,A.sym hz.2⟩)
  refine Or.inl ⟨e,hu,hv,?_⟩
  by_cases h : Orphan G X u v
  · obtain ⟨x,hx,m⟩ := h.2.2.2
    exact Or.inr ⟨x,hx,e,m⟩
  · exact Or.inl h

end
end Erdos.P600
