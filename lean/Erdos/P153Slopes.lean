module
public import Erdos.P153Labels

@[expose] public section
/-! Separate two sets of ranks by opposite bounds on their secant slopes. -/
namespace Erdos.P153
open Finset

def indexOf (A : Finset ℕ) (x : ℕ) := (low A x).card

def OrderedMarks (A : Finset ℕ) (a : ℕ → ℕ) : Prop :=
  ∀ i < A.card, a i ∈ A ∧ indexOf A (a i) = i

variable {A : Finset ℕ} {a : ℕ → ℕ} {i j n L : ℕ}

theorem index_mono (A : Finset ℕ) (h : i ≤ j) : indexOf A i ≤ indexOf A j :=
  card_le_card (fun _ hx => mem_filter.mpr ⟨(mem_filter.mp hx).1,Nat.lt_of_lt_of_le (mem_filter.mp hx).2 h⟩)

theorem index_strict (hi : i ∈ A) (h : i < j) : indexOf A i < indexOf A j := by
  apply card_lt_card
  have sub : low A i ⊆ low A j :=
    fun _ hx => mem_filter.mpr ⟨(mem_filter.mp hx).1,Nat.lt_trans (mem_filter.mp hx).2 h⟩
  exact (ssubset_iff_of_subset sub).mpr
    ⟨i,mem_filter.mpr ⟨hi,h⟩,fun hh => (Nat.lt_irrefl i) (mem_filter.mp hh).2⟩

theorem index_bound (hi : i ∈ A) : indexOf A i < A.card := by
  apply card_lt_card
  exact (ssubset_iff_of_subset (filter_subset _ _)).mpr
    ⟨i,hi,fun hh => (Nat.lt_irrefl i) (mem_filter.mp hh).2⟩

theorem index_inj (A : Finset ℕ) : Set.InjOn (indexOf A) ↑A := by
  intro x hx y hy he
  rcases Nat.lt_trichotomy x y with u|u|u
  · exact False.elim ((index_strict hx u).ne he)
  · exact u
  · exact False.elim ((index_strict hy u).ne he.symm)

theorem ordered_marks (A : Finset ℕ) : ∃ a, OrderedMarks A a := by
  have eq : A.image (indexOf A) = range A.card := by
    refine eq_of_subset_of_card_le ?_ ?_
    · intro i hi
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hi
      exact mem_range.mpr (index_bound hx)
    · rw [card_image_of_injOn (index_inj A),card_range]
  have aux (i : ℕ) : ∃ x : ℕ, i < A.card → x ∈ A ∧ indexOf A x = i := by
    by_cases hi : i < A.card
    · have m : i ∈ A.image (indexOf A) := eq.symm ▸ mem_range.mpr hi
      obtain ⟨x,hx,he⟩ := mem_image.mp m
      exact ⟨x,fun _ => ⟨hx,he⟩⟩
    · exact ⟨0,fun h => False.elim (hi h)⟩
  exact ⟨fun i => Classical.choose (aux i),fun i => Classical.choose_spec (aux i)⟩

theorem OrderedMarks.strict (h : OrderedMarks A a) (hij : i < j) (hj : j < A.card) :
    a i < a j := by
  by_contra bad
  have v := index_mono A (Nat.le_of_not_lt bad)
  rw [(h j hj).2,(h i (Nat.lt_trans hij hj)).2] at v
  omega

theorem OrderedMarks.initial (h : OrderedMarks A a) (hi : i < (low A L).card) :
    a i < L := by
  have hc := card_le_card (show low A L ⊆ A from filter_subset _ _)
  by_contra bad
  have v := index_mono A (Nat.le_of_not_lt bad)
  rw [(h i (by omega)).2] at v
  exact (Nat.not_le_of_lt hi) v


def UpperRecord (a : ℕ → ℕ) (n i : ℕ) :=
  ∀ j < i, n*j + 8*a i < n*i + 8*a j

theorem record_bound (h : OrderedMarks A a) {X : Finset ℕ}
    (hx : ∀ j ≤ i, UpperRecord a A.card j → j ∈ X) (hi : i < A.card) :
    A.card*(i+1) ≤ A.card*indexOf X (i+1) + 8*a i := by
  induction i using Nat.strong_induction_on with
  | ind i ih =>
    have prevAt (j : ℕ) (hj : j < i) := ih j hj
      (fun k hk => hx k (by omega)) (by omega)
    rw [Nat.mul_succ]
    by_cases r : UpperRecord a A.card i
    · have gain := Nat.mul_le_mul_left A.card
        (show indexOf X i + 1 ≤ indexOf X (i+1) from index_strict (hx i (by omega) r) (by omega))
      rw [Nat.mul_succ] at gain
      cases i with
      | zero => rw [Nat.mul_zero]; omega
      | succ j =>
        have prev := prevAt j (by omega)
        have inc : a j < a (j+1) := h.strict (Nat.lt_succ_self j) hi
        omega
    · unfold UpperRecord at r
      push Not at r
      obtain ⟨j,hj,bad⟩ := r
      have prev := prevAt j hj
      rw [Nat.mul_succ] at prev
      have gain := Nat.mul_le_mul_left A.card (index_mono X (show j+1 ≤ i+1 by omega))
      omega

theorem small_slopes (h : OrderedMarks A a) (L : ℕ) :
    ∃ X : Finset ℕ, X ⊆ range A.card ∧
      A.card*(low A L).card ≤ A.card*X.card + 8*L ∧
      ∀ i ∈ X, ∀ j ∈ X, i < j → 8*(a j-a i) ≤ A.card*(j-i) := by
  classical
  let r := (low A L).card
  let X := (range r).filter (UpperRecord a A.card)
  have hr : r ≤ A.card := card_le_card (filter_subset _ _)
  refine ⟨X,fun _ hx => mem_range.mpr (Nat.lt_of_lt_of_le
    (mem_range.mp (mem_filter.mp hx).1) hr),?_,?_⟩
  · by_cases hz : r = 0
    · change A.card*r ≤ _
      rw [hz,Nat.mul_zero]
      omega
    have h1 : r-1 < r := by omega
    have m := h.initial (L:=L) h1
    have hh := record_bound h (X:=X) (i:=r-1)
      (fun j hj rec => mem_filter.mpr ⟨mem_range.mpr (by omega),rec⟩) (by omega)
    rw [Nat.sub_add_cancel (show 1 ≤ r by omega)] at hh
    have le := Nat.mul_le_mul_left A.card
      (show indexOf X r ≤ X.card from card_le_card (filter_subset _ _))
    change A.card*r ≤ _
    omega
  · intro i _ j hj ij
    have hi := (mem_filter.mp hj).2 i ij
    rw [Nat.mul_sub A.card]
    omega


def stepLen (a : ℕ → ℕ) (i : ℕ) := a (i+1) - a i

theorem steps_range (h : OrderedMarks A a) (hi : i < A.card) :
    (∑ k ∈ range i, stepLen a k) + a 0 = a i := by
  induction i with
  | zero => simp
  | succ i ih =>
    have inc : a i < a (i+1) := h.strict (by omega) hi
    have e := ih (by omega)
    rw [sum_range_succ,stepLen]
    omega

theorem steps_strip (h : OrderedMarks A a) (ij : i < j) (hj : j < A.card) :
    ∑ k ∈ strip i j, stepLen a k = a j - a i := by
  have hi := steps_range h (Nat.lt_trans ij hj)
  have hh := steps_range h hj
  have eq := sum_sdiff (f:=stepLen a) (show range i ⊆ range j from
    range_mono (Nat.le_of_lt ij))
  unfold strip
  omega

def GoodIndex (a : ℕ → ℕ) (n i : ℕ) :=
  ∀ j < n, i < j → n*(j-i) ≤ 4*(a j-a i)

theorem steep_block (h : OrderedMarks A a) (i : ℕ) (hi : i ≤ A.card) :
    ∃ Y Z : Finset ℕ,
      (∀ u ∈ Y, i ≤ u ∧ u < A.card ∧ GoodIndex a A.card u) ∧
      (∀ u ∈ Z, i ≤ u ∧ u+1 < A.card) ∧
      A.card ≤ i + Y.card + Z.card ∧
      4*(∑ z ∈ Z, stepLen a z) ≤ A.card*Z.card := by
  by_cases stop : i = A.card
  · exact ⟨∅,∅,by simp,by simp,by simp [stop],by simp⟩
  by_cases accept : GoodIndex a A.card i
  · obtain ⟨Y,Z,p,q,k,le⟩ := steep_block h (i+1) (by omega)
    have ne : i ∉ Y := by
      intro m
      have := p _ m
      omega
    refine ⟨insert i Y,Z,?_,?_,?_,le⟩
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
  · unfold GoodIndex at accept
    push Not at accept
    obtain ⟨j,hj,ij,bad⟩ := accept
    obtain ⟨Y,Z,p,q,k,le⟩ := steep_block h j (by omega)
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
    · rw [sum_union dis,steps_strip h ij hj,card_union_of_disjoint dis,card_strip,
          Nat.mul_add A.card]
      omega
termination_by A.card-i
decreasing_by all_goals omega


theorem positive_card (B : Finset ℕ) (hb : ∀ x ∈ B, 0 < x) :
    B.card * B.card ≤ 2*(∑ b ∈ B, b) := by
  by_cases h : B.Nonempty
  · let m := B.max' h
    have hm : m ∈ B := B.max'_mem h
    have upper : B ⊆ strip 1 (m+1) := fun x hx =>
      mem_strip.mpr ⟨hb x hx,Nat.lt_succ_of_le (B.le_max' x hx)⟩
    have cm := card_le_card upper
    rw [card_strip,Nat.add_sub_cancel] at cm
    have less := card_erase_lt_of_mem hm
    have sub := positive_card (B.erase m) (fun x hx => hb x (mem_erase.mp hx).2)
    have eq : B.card = (B.erase m).card+1 := (card_erase_add_one hm).symm
    have sm := add_sum_erase B (fun x => x) hm
    change m + ∑ b ∈ B.erase m, b = ∑ b ∈ B, b at sm
    rw [eq,Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one]
    omega
  · simp [not_nonempty_iff_eq_empty.mp h]
termination_by B.card

theorem large_slopes (h : OrderedMarks A a) (ha : NatSidon A) :
    ∃ Y : Finset ℕ, Y ⊆ range A.card ∧ A.card ≤ 2*Y.card ∧
      ∀ i ∈ Y, ∀ j ∈ Y, i < j → A.card*(j-i) ≤ 4*(a j-a i) := by
  obtain ⟨Y,Z,p,q,k,le⟩ := steep_block h 0 (by omega)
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
    intro b hb
    obtain ⟨z,hz,rfl⟩ := mem_image.mp hb
    exact Nat.sub_pos_of_lt (inc z hz))
  rw [card_image_of_injOn inj,sum_image inj] at pos
  have cost : 2*Z.card ≤ A.card := by
    by_cases np : 0 < Z.card
    · apply Nat.le_of_mul_le_mul_right _ np
      rw [Nat.mul_assoc]
      omega
    · omega
  exact ⟨Y,fun x hx => mem_range.mpr (p x hx).2.1,by omega,
    fun i hi j hj ij => (p i hi).2.2 j (p j hj).2.1 ij⟩

end Erdos.P153
