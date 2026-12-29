module
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Finset.Max
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! A family that cannot be hit by m elements has a disjoint subfamily
covering more than m elements. Group its members by size. -/
@[expose] public section
namespace Erdos.P64
open Finset

variable {V : Type*} [DecidableEq V]

def Pack (A : Finset (Finset V)) (ok : Finset V → Prop) : Prop :=
  (∀ x ∈ A, ok x) ∧ ∀ x ∈ A, ∀ y ∈ A, x ≠ y → Disjoint x y

theorem covered {A : Finset (Finset V)} {ok : Finset V → Prop}
    (h : Pack A ok) : #(A.biUnion id) = ∑ x ∈ A, #x := by
  apply card_biUnion
  intro a ha b hb ne
  exact h.2 a ha b hb ne

theorem many {U : Finset V} {m : ℕ} {ok : Finset V → Prop}
    (avoid : ∀ R ⊆ U, #R ≤ m →
      ∃ C ⊆ U, C.Nonempty ∧ ok C ∧ Disjoint C R) :
    ∃ A : Finset (Finset V), A ⊆ U.powerset ∧ Pack A ok ∧ m < #(A.biUnion id) := by
  classical
  let choices := U.powerset.powerset.filter (fun A => Pack A ok)
  have emp : ∅ ∈ choices := by exact mem_filter.mpr ⟨mem_powerset.mpr (empty_subset _), by simp [Pack]⟩
  obtain ⟨A,ha,best⟩ := exists_max_image choices card ⟨_,emp⟩
  obtain ⟨sub,h⟩ := mem_filter.mp ha
  have sa := mem_powerset.mp sub
  refine ⟨A,sa,h,?_⟩
  by_contra! small
  have below : A.biUnion id ⊆ U := by
    intro x hx
    obtain ⟨C,hc,xc⟩ := mem_biUnion.mp hx
    exact mem_powerset.mp (sa hc) xc
  obtain ⟨C,cu,ne,hc,dis⟩ := avoid _ below small
  have dc := (disjoint_biUnion_right _ _ _).mp dis
  have fresh : C ∉ A := by
    intro hca
    obtain ⟨v,hv⟩ := ne
    exact disjoint_left.mp (dc C hca) hv hv
  have mem : insert C A ∈ choices := by
    apply mem_filter.mpr
    refine ⟨mem_powerset.mpr (insert_subset (mem_powerset.mpr cu) sa), ?_⟩
    constructor
    · intro x hx
      rcases mem_insert.mp hx with rfl|hx
      · exact hc
      · exact h.1 _ hx
    intro x hx y hy d
    rcases mem_insert.mp hx with rfl|hxx <;> rcases mem_insert.mp hy with rfl|hyy
    · exact (d rfl).elim
    · exact dc _ hyy
    · exact (dc _ hxx).symm
    · exact h.2 x hxx y hyy d
  have grow := best _ mem
  rw [card_insert_of_notMem fresh] at grow
  omega

theorem same_size {U : Finset V} {lengths : Finset ℕ} {m : ℕ} {ok : Finset V → Prop}
    (avoid : ∀ R ⊆ U, #R ≤ m →
      ∃ C ⊆ U, C.Nonempty ∧ (ok C ∧ #C ∈ lengths) ∧ Disjoint C R) :
    ∃ p ∈ lengths, ∃ A : Finset (Finset V), A ⊆ U.powerset ∧
      Pack A (fun C => ok C ∧ #C = p) ∧ m < #lengths * #(A.biUnion id) := by
  obtain ⟨A,sub,h,big⟩ := many (ok := fun C => ok C ∧ #C ∈ lengths) avoid
  have le : lengths.Nonempty := by
    obtain ⟨C,_,_,o,_⟩ := avoid ∅ (empty_subset U) (by simp)
    exact ⟨_,o.2⟩
  let B := fun p : ℕ => A.filter (fun C => #C = p)
  have good (p : ℕ) : Pack (B p) (fun C => ok C ∧ #C = p) := by
    refine ⟨?_,?_⟩
    · intro x hx
      exact ⟨(h.1 x (mem_filter.mp hx).1).1,(mem_filter.mp hx).2⟩
    intro x hx y hy d
    exact h.2 _ (mem_filter.mp hx).1 _ (mem_filter.mp hy).1 d
  obtain ⟨p,hp,best⟩ := exists_max_image lengths (fun i => #((B i).biUnion id)) le
  refine ⟨p,hp,B p,Subset.trans (filter_subset _ _) sub,good p,?_⟩
  have eq : ∑ i ∈ lengths, #((B i).biUnion id) = #(A.biUnion id) := by
    rw [covered h]
    calc
      _ = ∑ i ∈ lengths, ∑ C ∈ B i, #C := sum_congr rfl fun i _ => covered (good i)
      _ = ∑ C ∈ A, #C := sum_fiberwise_of_maps_to (g := card)
        (fun C hC => (h.1 C hC).2) card
  rw [← eq] at big
  exact lt_of_lt_of_le big (by
    simpa using lengths.sum_le_card_nsmul _ _ best)

end Erdos.P64
