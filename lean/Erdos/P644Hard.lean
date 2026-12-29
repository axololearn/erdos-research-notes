module
public import Erdos.P644Reserve

/-! Independent sets intersecting prescribed lists, by counting with real weights. -/
@[expose] public section
namespace Erdos.P644.Hard
open Finset
variable {X : Type*} [Fintype X] [DecidableEq X]

def valid (N : X → Finset X) (U I : Finset X) :=
  ∀ x ∈ I, x ∉ U ∧ ∀ y ∈ I, y ∉ N x

noncomputable def pool (N : X → Finset X) (U : Finset X) : Finset (Finset X) :=
  by classical exact univ.filter (valid N U)

omit [DecidableEq X] in
theorem member {N : X → Finset X} {U I : Finset X} :
    I ∈ pool N U ↔ valid N U I := by
  classical
  simp [pool]

noncomputable def mass (q : X → ℝ) (I : Finset X) := ∏ x ∈ I, q x / (1-q x)

variable {N : X → Finset X} {q : X → ℝ}

structure Allowed (N : X → Finset X) (q : X → ℝ) : Prop where
  irr : ∀ x, x ∉ N x
  symm : ∀ x y, y ∈ N x → x ∈ N y
  lo : ∀ x, 0 ≤ q x
  hi : ∀ x, q x < 1
  total : ∀ x, (∑ y ∈ N x, q y) ≤ 1/2

omit [Fintype X] [DecidableEq X] in
theorem mass0 (h : Allowed N q) (I : Finset X) : 0 ≤ mass q I :=
  prod_nonneg fun x _ => div_nonneg (h.lo x) (sub_nonneg.mpr (h.hi x).le)

omit [DecidableEq X] in
theorem positive (h : Allowed N q) (U : Finset X) :
    0 < ∑ I ∈ pool N U, mass q I := by
  have he : ∅ ∈ pool N U := member.mpr (by simp [valid])
  have hn : 0 < mass q ∅ := by simp [mass]
  exact hn.trans_le (single_le_sum (f:=mass q) (fun i _ => mass0 h i) he)

theorem toggle (h : Allowed N q) {x : X} {U : Finset X} (fresh : x ∉ U) :
    (∑ I ∈ pool N U with x ∈ I, mass q I) =
    q x * ∑ I ∈ pool N U with Disjoint I (N x), mass q I := by
  classical
  let C := (pool N U).filter fun I => Disjoint I (N x)
  have sub : C.filter (fun I => x ∈ I) = (pool N U).filter (fun I => x ∈ I) := by
    ext I
    simp only [C,mem_filter,member]
    constructor
    · exact fun hh => ⟨hh.1.1,hh.2⟩
    · intro hh
      exact ⟨⟨hh.1,disjoint_left.mpr fun y hy => (hh.1 x hh.2).2 y hy⟩,hh.2⟩
  have bij : (∑ I ∈ C with x ∈ I, mass q I) =
      (q x / (1-q x)) * ∑ I ∈ C with x ∉ I, mass q I := by
    rw [mul_sum]
    refine sum_bij' (fun I _ => I.erase x) (fun I _ => insert x I) ?_ ?_ ?_ ?_ ?_
    · intro I hI
      obtain ⟨hC,hx⟩ := mem_filter.mp hI
      obtain ⟨v,d⟩ := mem_filter.mp hC
      have vv := member.mp v
      refine mem_filter.mpr ⟨mem_filter.mpr ⟨member.mpr ?_,?_⟩,notMem_erase _ _⟩
      · intro a ha
        obtain ⟨u,vv'⟩ := vv a (mem_of_mem_erase ha)
        exact ⟨u,fun b hb => vv' b (mem_of_mem_erase hb)⟩
      · exact disjoint_left.mpr fun _ ha => disjoint_left.mp d (mem_of_mem_erase ha)
    · intro I hI
      obtain ⟨hC,hx⟩ := mem_filter.mp hI
      obtain ⟨v,d⟩ := mem_filter.mp hC
      have vv := member.mp v
      have d' : Disjoint (insert x I) (N x) := by
        apply disjoint_left.mpr
        intro a ha
        rcases mem_insert.mp ha with rfl|h'
        · exact h.irr _
        · exact disjoint_left.mp d h'
      refine mem_filter.mpr ⟨mem_filter.mpr ⟨member.mpr ?_,d'⟩,mem_insert_self _ _⟩
      intro a ha
      rcases mem_insert.mp ha with rfl|h'
      · exact ⟨fresh,fun b hb => disjoint_left.mp d' hb⟩
      refine ⟨(vv a h').1,fun b hb => ?_⟩
      rcases mem_insert.mp hb with rfl|h''
      · exact fun hn => disjoint_left.mp d h' (h.symm _ _ hn)
      · exact (vv a h').2 b h''
    · exact fun I hI => insert_erase (mem_filter.mp hI).2
    · exact fun I hI => erase_insert (mem_filter.mp hI).2
    · intro I hI
      exact (mul_prod_erase _ (fun t => q t / (1-q t)) (mem_filter.mp hI).2).symm
  rw [←sub]
  have hx := h.hi x
  have hz : 0 < 1 - q x := by linarith
  rw [div_mul_eq_mul_div] at bij
  have eq := (eq_div_iff hz.ne').mp bij
  change _ = q x * ∑ I ∈ C, mass q I
  rw [←sum_filter_add_sum_filter_not C (fun I => x ∈ I)]
  linarith only [eq]


theorem upper (h : Allowed N q) (x : X) (U : Finset X) :
    (∑ I ∈ pool N U with x ∈ I, mass q I) ≤ q x * ∑ I ∈ pool N U, mass q I := by
  by_cases hx : x ∈ U
  · have emp : (pool N U).filter (fun I => x ∈ I) = ∅ := by
      ext I
      simp only [mem_filter,member,notMem_empty,iff_false]
      exact fun hI => (hI.1 x hI.2).1 hx
    rw [emp,sum_empty]
    exact mul_nonneg (h.lo x) (positive h _).le
  rw [toggle h hx]
  exact mul_le_mul_of_nonneg_left (sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
    (fun I _ _ => mass0 h I)) (h.lo x)

omit [Fintype X] [DecidableEq X] in
theorem union_bound {Y : Type*} (S : Finset X) (T : Finset Y) (f : Y → ℝ)
    (hf : ∀ y, 0 ≤ f y) (P : X → Y → Prop) [∀ x, DecidablePred (P x)]
    (P' : Y → Prop) [DecidablePred P']
    (cov : ∀ y ∈ T, P' y → ∃ x ∈ S, P x y) :
    (∑ y ∈ T with P' y, f y) ≤ ∑ x ∈ S, ∑ y ∈ T with P x y, f y := by
  simp_rw [sum_filter]
  rw [sum_comm (s:=S)]
  apply sum_le_sum
  intro y hy
  have nn (x) (_ : x ∈ S) : 0 ≤ if P x y then f y else 0 := by
    split <;> simp [hf]
  by_cases happ : P' y
  · obtain ⟨x,hx,works⟩ := cov y hy happ
    have e := single_le_sum nn hx
    simpa only [happ,works,ite_true] using e
  · simp only [happ,ite_false]
    exact sum_nonneg nn

theorem lower (h : Allowed N q) {x : X} {U : Finset X} (fresh : x ∉ U) :
    q x / 2 * (∑ I ∈ pool N U, mass q I) ≤
      ∑ I ∈ pool N U with x ∈ I, mass q I := by
  classical
  have miss := union_bound (N x) (pool N U) (mass q) (mass0 h)
    (fun y I => y ∈ I) (fun I => ¬ Disjoint I (N x)) (by
      intro I hI hn
      obtain ⟨v,hi,hv⟩ := not_disjoint_iff.mp hn
      exact ⟨v,hv,hi⟩)
  have bound := miss.trans (sum_le_sum (fun y _ => upper h y U))
  rw [←sum_mul] at bound
  have le := bound.trans (mul_le_mul_of_nonneg_right (h.total x) (positive h U).le)
  have add := sum_filter_add_sum_filter_not (pool N U) (fun I => Disjoint I (N x)) (mass q)
  rw [toggle h fresh,div_mul_eq_mul_div,mul_div_assoc]
  have aux : (∑ I ∈ pool N U, mass q I) / 2 ≤
      ∑ I ∈ pool N U with Disjoint I (N x), mass q I := by linarith
  exact mul_le_mul_of_nonneg_left aux (h.lo x)



theorem thin (h : Allowed N q) (S : Finset X) :
    (∑ I ∈ pool N S, mass q I) ≤
      (∏ x ∈ S, (1-q x/2)) * ∑ I ∈ pool N ∅, mass q I := by
  induction S using Finset.induction_on with
  | empty => simp
  | @insert x S hx ih =>
    have feq : pool N (insert x S) = (pool N S).filter (fun I => x ∉ I) := by
      ext I
      simp only [member,mem_filter,valid,mem_insert]
      grind
    have add := sum_filter_add_sum_filter_not (pool N S) (fun I => x ∈ I) (mass q)
    have lo := lower h hx
    have nn : 0 ≤ 1-q x/2 := by linarith [h.hi x]
    rw [feq,prod_insert hx,mul_assoc]
    exact le_trans (by linarith only [lo,add]) (mul_le_mul_of_nonneg_left ih nn)

theorem lists (h : Allowed N q) (C : Finset (Finset X))
    (small : (∑ S ∈ C, ∏ x ∈ S, (1-q x/2)) < 1) :
    ∃ I : Finset X, valid N ∅ I ∧ ∀ S ∈ C, ∃ v ∈ S, v ∈ I := by
  classical
  by_contra! fail
  have union := union_bound C (pool N ∅) (mass q) (mass0 h)
    (fun S I => I ∈ pool N S) (fun _ => True) (by
      intro I hv _
      have ok := member.mp hv
      obtain ⟨S,hS,avoid⟩ := fail I ok
      refine ⟨S,hS,member.mpr fun x hx => ?_⟩
      exact ⟨fun xs => avoid x xs hx,(ok x hx).2⟩)
  have eq (S : Finset X) : ((pool N ∅).filter (fun I => I ∈ pool N S)) = pool N S := by
    ext I
    simp only [mem_filter,member,valid,notMem_empty,not_false_eq_true,true_and]
    exact and_iff_right_of_imp (fun hs x hx => (hs x hx).2)
  simp_rw [eq] at union
  have unc : (pool N ∅).filter (fun _ => True) = pool N ∅ := by simp
  rw [unc] at union
  have endb := union.trans (sum_le_sum (fun S _ => thin h S))
  rw [←sum_mul] at endb
  exact (not_lt_of_ge endb) (by simpa using mul_lt_mul_of_pos_right small (positive h ∅))


end Erdos.P644.Hard
