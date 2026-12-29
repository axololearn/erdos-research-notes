module
public import Erdos.P153Rectangles

@[expose] public section
/-! Selection for comparing two orders of the same pairs. -/
namespace Erdos.P153
open Finset
variable {A : Finset ℕ} {a b : ℕ → ℕ} {C U i j : ℕ}

theorem travel_step_le (b : ℕ → ℕ) (n i : ℕ) :
    travel b n (i+1) ≤ travel b n i+n := by
  unfold travel
  rw [sum_range_succ]
  exact Nat.add_le_add_left (Nat.min_le_left _ _) _

theorem travel_mono_marks (hb : Monotone b) (n : ℕ) (ij : i ≤ j) :
    travel b n j + b i ≤ travel b n i + b j := by
  induction j,ij using Nat.le_induction with
  | base => exact Nat.le_refl _
  | succ j hj ih =>
    have inc := hb (show j ≤ j+1 by omega)
    have h : travel b n (j+1) = travel b n j + cost b n j := sum_range_succ _ _
    unfold cost jump sep at h
    omega

def Front (a b : ℕ → ℕ) (n U : ℕ) (X : Finset ℕ) :=
  ∀ i ∈ X, ∀ j ∈ X, i < j → U*a j + b i + n ≤ U*a i + b j

theorem front_select (h : OrderedMarks A a) (hb : Monotone b)
    (U : ℕ) (hj : j < A.card) :
    ∃ X : Finset ℕ, X ⊆ range (j+1) ∧ Front a b A.card U X ∧
      A.card + travel b A.card j ≤ U*a j + (2*A.card)*X.card ∧
      ∀ i ∈ X, 2*A.card + travel b A.card i ≤ U*a i + (2*A.card)*X.card := by
  induction j with
  | zero =>
    refine ⟨{0},?_,?_,?_,?_⟩
    · simp
    · intro i hi j hj ij
      simp at hi hj
      omega
    · simp [travel]; omega
    · intro i hi
      simp at hi
      simp [hi,travel]
  | succ j ih =>
    obtain ⟨X,sub,good,le,tight⟩ := ih (by omega)
    by_cases add : ∀ i ∈ X, U*a (j+1) + b i + A.card ≤ U*a i + b (j+1)
    · have ne : j+1 ∉ X := fun hx => Nat.lt_irrefl _ (mem_range.mp (sub hx))
      have inc := Nat.mul_le_mul_left U
        (show a j ≤ a (j+1) from Nat.le_of_lt (h.strict (by omega) hj))
      have step := travel_step_le b A.card j
      have bound : 2*A.card + travel b A.card (j+1) ≤
          U*a (j+1) + (2*A.card)*(insert (j+1) X).card := by
        rw [card_insert_of_notMem ne,Nat.mul_add,Nat.mul_one]
        omega
      refine ⟨insert (j+1) X,?_,?_,by omega,?_⟩
      · intro i hi
        rcases mem_insert.mp hi with hj|hx
        · exact mem_range.mpr (by omega)
        · exact mem_range.mpr (by have := mem_range.mp (sub hx); omega)
      · intro i hi k hk ik
        rcases mem_insert.mp hk with rfl|mk
        · exact add i ((mem_insert.mp hi).resolve_left (by omega))
        · have := mem_range.mp (sub mk)
          exact good i ((mem_insert.mp hi).resolve_left (by omega)) k mk ik
      · intro i hi
        rcases mem_insert.mp hi with rfl|m
        · exact bound
        · rw [card_insert_of_notMem ne,Nat.mul_add,Nat.mul_one]
          have := tight i m
          omega
    · push Not at add
      obtain ⟨i,hi,bad⟩ := add
      have ij := mem_range.mp (sub hi)
      have hh := tight i hi
      have inc := travel_mono_marks hb A.card (Nat.le_of_lt ij)
      exact ⟨X,fun _ hx => mem_range.mpr (by have := mem_range.mp (sub hx); omega),
        good,by omega,tight⟩


def RearIndex (a b : ℕ → ℕ) (n U i : ℕ) :=
  ∀ j < n, i < j → b j + n*j + U*a i ≤ b i + n*i + U*a j

theorem rear_select (h : OrderedMarks A a) (hb : Monotone b) (U : ℕ)
    (i : ℕ) (hi : i < A.card) :
    ∃ Y Z : Finset ℕ,
      (∀ u ∈ Y, i ≤ u ∧ u < A.card ∧ RearIndex a b A.card U u) ∧
      (∀ u ∈ Z, i ≤ u ∧ u+1 < A.card) ∧
      A.card ≤ i + Y.card + Z.card ∧
      U*(∑ z ∈ Z, stepLen a z) + b i + A.card*i ≤
          b (A.card-1) + A.card*(A.card-1) := by
  by_cases stop : i = A.card-1
  · refine ⟨{i},∅,?_,by simp,by simp; omega,by simp [stop]⟩
    intro u m
    rw [mem_singleton.mp m]
    exact ⟨by omega,hi,fun j hj ij => by omega⟩
  by_cases accept : RearIndex a b A.card U i
  · obtain ⟨Y,Z,p,q,k,le⟩ := rear_select h hb U (i+1) (by omega)
    have ne : i ∉ Y := by
      intro m
      have := p _ m
      omega
    refine ⟨insert i Y,Z,?_,?_,?_,?_⟩
    · intro u m
      rcases mem_insert.mp m with rfl|mem
      · exact ⟨by omega,by omega,accept⟩
      · have hh := p _ mem
        exact ⟨by omega,hh.2⟩
    · intro u m
      have := q _ m
      omega
    · rw [card_insert_of_notMem ne]
      omega
    · have ab := hb (show i ≤ i+1 by omega)
      rw [Nat.mul_succ] at le
      omega
  · unfold RearIndex at accept
    push Not at accept
    obtain ⟨j,hj,ij,bad⟩ := accept
    obtain ⟨Y,Z,p,q,k,le⟩ := rear_select h hb U j hj
    have dis : Disjoint (strip i j) Z := by
      refine disjoint_left.mpr ?_
      intro u m m'
      have := mem_strip.mp m
      have := q _ m'
      omega
    refine ⟨Y,(strip i j) ∪ Z,?_,?_,?_,?_⟩
    · intro u m
      have hh := p _ m
      exact ⟨by omega,hh.2⟩
    · intro u m
      rcases mem_union.mp m with m|m
      · have := mem_strip.mp m
        omega
      · have := q _ m
        omega
    · rw [card_union_of_disjoint dis,card_strip]
      omega
    · rw [sum_union dis,steps_strip h ij hj,Nat.mul_add,Nat.mul_sub]
      have au := Nat.mul_le_mul_left U (Nat.le_of_lt (h.strict ij hj))
      omega
termination_by A.card-i
decreasing_by all_goals omega


theorem rear_large (h : OrderedMarks A a) (ha : NatSidon A) (hn : 0 < A.card)
    (hb : Monotone b) (hc : 0 < C) (endB : b (A.card-1) ≤ C*(A.card*A.card)) :
    ∃ Y : Finset ℕ, Y ⊆ range A.card ∧ A.card ≤ 2*Y.card ∧
      ∀ i ∈ Y, RearIndex a b A.card (16*C) i := by
  obtain ⟨Y,Z,p,q,k,le⟩ := rear_select h hb (16*C) 0 hn
  have inc : ∀ z ∈ Z, a z < a (z+1) := fun z hz => h.strict (by omega) (q _ hz).2
  have inj : Set.InjOn (stepLen a) ↑Z := by
    intro x hx y hy he
    have xx := (q _ hx).2
    have yy := (q _ hy).2
    have ux := inc _ hx
    have uy := inc _ hy
    unfold stepLen at he
    have pair := ha _ (h (x+1) xx).1 _ (h y (by omega)).1
      _ (h (y+1) yy).1 _ (h x (by omega)).1 (by omega)
    have eq : a y = a x := by omega
    have hh := congrArg (indexOf A) eq
    rw [(h y (by omega)).2,(h x (by omega)).2] at hh
    exact hh.symm
  have pos := positive_card (Z.image (stepLen a)) (by
    intro w hw
    obtain ⟨z,hz,rfl⟩ := mem_image.mp hw
    exact Nat.sub_pos_of_lt (inc z hz))
  rw [card_image_of_injOn inj,sum_image inj] at pos
  have x := Nat.mul_le_mul_left A.card (Nat.sub_le A.card 1)
  have e := Nat.le_mul_of_pos_left (A.card*A.card) hc
  have budget : 8*(∑ z ∈ Z, stepLen a z) ≤ A.card*A.card := by
    apply Nat.le_of_mul_le_mul_left _ hc
    rw [Nat.mul_assoc 16] at le
    rw [Nat.mul_left_comm C]
    omega
  have cost : 2*Z.card ≤ A.card := by
    by_contra bad
    have large := Nat.mul_lt_mul_of_pos_left (Nat.lt_of_not_ge bad) hn
    have more := Nat.mul_lt_mul_of_pos_right (Nat.lt_of_not_ge bad)
      (show 0 < 2*Z.card by omega)
    rw [Nat.mul_assoc,Nat.mul_left_comm Z.card] at more
    omega
  exact ⟨Y,fun x hx => mem_range.mpr (p x hx).2.1,by omega,fun i hi => (p i hi).2.2⟩

end Erdos.P153
