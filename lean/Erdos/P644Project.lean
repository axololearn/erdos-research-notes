module
public import Erdos.P644Hard

/-! Passing a weighted independent selection to a family of projected rows. -/
@[expose] public section
namespace Erdos.P644.Hard
open Finset
variable {X V : Type*} [DecidableEq X] [DecidableEq V]
  {A : X → Finset V} {Z : Finset V} {N : X → Finset X}

def covers (A : X → Finset V) (J : Finset X) (T : Finset V) : Prop :=
  ∀ i ∈ J, ∃ x ∈ T, x ∈ A i

def trace (A : X → Finset V) (Z : Finset V) (i : X) := A i \ Z

def separates (A : X → Finset V) (Z : Finset V) (I : Finset X) : Prop :=
  ∀ i ∈ I, ∀ j ∈ I, ∀ z ∈ Z, z ∈ A i → z ∈ A j → i = j

omit [DecidableEq X] in
theorem transfer {I J : Finset X} (sep : separates A Z I) (sub : J ⊆ I)
    (row : ∀ i, (trace A Z i).Nonempty)
    {T : Finset V} (hit : covers A J T) :
    ∃ R : Finset V, R.card ≤ T.card ∧ covers (trace A Z) J R := by
  classical
  have point (x : V) : ∃ y, ∀ i ∈ J, x ∈ A i → y ∈ trace A Z i := by
    by_cases xz : x ∈ Z
    · by_cases ex : ∃ j ∈ J, x ∈ A j
      · obtain ⟨j,hj,xj⟩ := ex
        obtain ⟨y,hy⟩ := row j
        refine ⟨y,fun i hi xi => ?_⟩
        rw [sep i (sub hi) j (sub hj) x xz xi xj]
        exact hy
      · exact ⟨x,fun i hi xi => (ex ⟨i,hi,xi⟩).elim⟩
    exact ⟨x,fun _ _ xi => mem_sdiff.mpr ⟨xi,xz⟩⟩
  let f (x : V) := (point x).choose
  refine ⟨T.image f,card_image_le,fun i hi => ?_⟩
  obtain ⟨x,hx,xi⟩ := hit _ hi
  exact ⟨f x,mem_image_of_mem f hx,(point x).choose_spec _ hi xi⟩

omit [DecidableEq X] [DecidableEq V] in
theorem disjoint_traces {I : Finset X}
    (rels : ∀ i j, i ≠ j → ∀ z ∈ Z, z ∈ A i → z ∈ A j → j ∈ N i)
    (free : valid N ∅ I) : separates A Z I := by
  intro i hi j hj z hz zi zj
  by_contra ne
  exact (free i hi).2 j hj (rels i j ne z hz zi zj)

variable [Fintype X]

def avoiding (A : X → Finset V) (S : Finset V) : Finset X :=
  univ.filter fun i => Disjoint (A i) S

theorem projection {q : X → ℝ} (h : Allowed N q)
    (rels : ∀ i j, i ≠ j → ∀ z ∈ Z, z ∈ A i → z ∈ A j → j ∈ N i)
    (row : ∀ i, (trace A Z i).Nonempty)
    (D : Finset (Finset V))
    (small : (∑ S ∈ D.image (avoiding A), ∏ x ∈ S, (1-q x/2)) < 1) :
    ∃ I : Finset X, separates A Z I ∧
      (∀ J ⊆ I, ∀ T, covers A J T → ∃ R, R.card ≤ T.card ∧ covers (trace A Z) J R) ∧
      ∀ S ∈ D, ∃ i ∈ I, Disjoint (A i) S := by
  obtain ⟨I,free,touch⟩ := lists h _ small
  have se := disjoint_traces rels free
  refine ⟨I,se,fun J sub _ hit => transfer se sub row hit, fun S hs => ?_⟩
  obtain ⟨i,hi,wi⟩ := touch _ (mem_image_of_mem (avoiding A) hs)
  exact ⟨i,wi,(mem_filter.mp hi).2⟩

end Erdos.P644.Hard
