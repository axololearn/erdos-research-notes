module
public import Erdos.P644Lists

/-! Weighted threshold tests may be replaced by fixed query sets.
    The same cardinality bound holds for many (overlapping) sets. -/
@[expose] public section
namespace Erdos.P644.Queries
open Finset

variable {X J : Type*} [DecidableEq X] {m k t h : ℕ}

theorem scan (S : Finset X) :
    ∃ P : Test X S.card, (∀ u : X → Prop, (∀ x ∈ S, ¬u x) → fresh u P) ∧
      ∀ T : Finset X, count (fun v => decide (v ∈ T)) P = (S ∩ T).card := by
  induction S using Finset.induction_on with
  | empty =>
    refine ⟨.stop,fun _ _ => trivial, fun T => ?_⟩
    simp [count]
  | @insert x S hx ih =>
    rw [card_insert_of_notMem hx]
    obtain ⟨P,hP,ev⟩ := ih
    refine ⟨.ask x P P, ?_, ?_⟩
    · intro u hu
      have hf : fresh (fun y => y=x ∨ u y) P := by
        apply hP
        intro y hy
        rintro (rfl | g)
        · exact hx hy
        · exact hu _ (mem_insert_of_mem hy) g
      exact ⟨hu x (mem_insert_self x S),hf,hf⟩
    · intro T
      rw [count,ev]
      by_cases h : x ∈ T
      · have eq : insert x S ∩ T = insert x (S ∩ T) := by
          ext z
          simp only [mem_inter,mem_insert]
          grind
        simp [eq,h,hx]
      · have eq : insert x S ∩ T = S ∩ T := by
          ext z
          simp only [mem_inter,mem_insert]
          grind
        simp [eq,h]

variable [Fintype X] [Fintype J]

theorem pools {H : Finset (Finset X)} (localH : localAtMost H 7)
    (S : J → Finset X) (sizes : ∀ j, (S j).card = m)
    (cover : ∀ T, hit H T → h ≤ ∑ j, if t ≤ (S j ∩ T).card then 1 else 0) :
    h * 7^m ≤ 7 * Fintype.card J * tail m t := by
  have get (j : J) : ∃ P : Test X m, fresh (fun _ => False) P ∧
      ∀ T : Finset X, count (fun v => decide (v ∈ T)) P = (S j ∩ T).card := by
    rw [←sizes j]
    obtain ⟨P,hP,ev⟩ := scan (S j)
    exact ⟨P,hP _ (fun _ _ h => h),ev⟩
  choose P ok eval using get
  apply list_bound localH ok
  intro T ht
  unfold successes
  simp_rw [eval]
  exact cover _ ht

omit [DecidableEq X] in
theorem max_set {m : ℕ} (size : m ≤ Fintype.card X) (w : X → ℕ) :
    ∃ S : Finset X, S.card = m ∧ ∀ B : Finset X, B.card ≤ m →
      ∑ x ∈ B, w x ≤ ∑ x ∈ S, w x := by
  have fill (B : Finset X) (bh : B.card ≤ m) :
      ∃ C ∈ powersetCard m (univ : Finset X), B ⊆ C := by
    obtain ⟨C,bc,sub,cs⟩ := exists_subsuperset_card_eq (subset_univ B) bh (by simpa)
    exact ⟨C,mem_powersetCard.mpr ⟨sub,cs⟩,bc⟩
  obtain ⟨C,hC,_⟩ := fill ∅ (by simp)
  obtain ⟨S,hS,maxS⟩ := exists_max_image _ (fun A : Finset X => ∑ x ∈ A, w x) ⟨C,hC⟩
  refine ⟨S,(mem_powersetCard.mp hS).2,fun B hb => ?_⟩
  obtain ⟨U,hU,sub⟩ := fill B hb
  exact (sum_le_sum_of_subset sub).trans (maxS U hU)

theorem failed_test {H : Finset (Finset X)} (small : ∀ A ∈ H, A.card ≤ k)
    (lower : ¬ tauLE H (t-1)) (w : X → ℕ) (b : ℕ)
    (accept : ∀ A ∈ H, b ≤ ∑ x ∈ A, w x) (S : Finset X)
    (maxS : ∀ B : Finset X, B.card ≤ k+t-1 → ∑ x ∈ B, w x ≤ ∑ x ∈ S, w x)
    {T : Finset X} (fail : (∑ x ∈ Tᶜ, w x) < b) :
    t ≤ (S ∩ T).card := by
  by_contra! few
  let D := S ∩ T
  have hd : D.card ≤ t-1 := by unfold D; omega
  have miss : ¬ hit H D := fun a => lower ⟨D,hd,a⟩
  unfold hit at miss
  push Not at miss
  obtain ⟨A,ha,avoid⟩ := miss
  have dis : Disjoint D A := disjoint_left.mpr fun x hx => avoid x hx
  have md := maxS (D ∪ A) (by rw [card_union_of_disjoint dis]; have := small A ha; omega)
  rw [sum_union dis] at md
  have dd : D ⊆ S := inter_subset_left
  have sub : S \ D ⊆ Tᶜ := by
    intro x hx
    obtain ⟨xs,xd⟩ := mem_sdiff.mp hx
    exact mem_compl.mpr fun h => xd (mem_inter.mpr ⟨xs,h⟩)
  have less : (∑ x ∈ S \ D, w x) ≤ ∑ x ∈ Tᶜ, w x := sum_le_sum_of_subset sub
  have eq := sum_sdiff (f := w) dd
  have ge := accept A ha
  omega

/-- For integral nonnegative weights the density bound follows without
    assuming the existence of a query list. Every edge passes each test.
    Each set containing no edge must fail at least h of the tests. -/
theorem threshold_bound {H : Finset (Finset X)} (localH : localAtMost H 7)
    (small : ∀ A ∈ H, A.card ≤ k) (lower : ¬ tauLE H (t-1))
    (size : k+t-1 ≤ Fintype.card X) (w : J → X → ℕ) (b : J → ℕ)
    (accept : ∀ j, ∀ A ∈ H, b j ≤ ∑ x ∈ A, w j x)
    (reject : ∀ U : Finset X, (∀ A ∈ H, ¬ A ⊆ U) →
      h ≤ ∑ j, if (∑ x ∈ U, w j x) < b j then 1 else 0) :
    h * 7^(k+t-1) ≤ 7 * Fintype.card J * tail (k+t-1) t := by
  choose S cardS top using fun j => max_set size (w j)
  apply pools localH S cardS
  intro T ht
  have none : ∀ A ∈ H, ¬ A ⊆ Tᶜ := by
    intro A ha sub
    obtain ⟨x,hx,xa⟩ := ht A ha
    exact mem_compl.mp (sub xa) hx
  apply (reject Tᶜ none).trans
  apply sum_le_sum
  intro j _
  by_cases bad : (∑ x ∈ Tᶜ, w j x) < b j
  · have good := failed_test small lower (w j) (b j) (accept j) (S j) (top j) bad
    simp [bad,good]
  · simp [bad]

end Erdos.P644.Queries
