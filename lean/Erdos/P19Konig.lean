module
public import Mathlib.Combinatorics.Hall.Finite
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fin.Tuple.Basic

/-! Edge colouring of a bipartite relation, proved from Hall's theorem.
The diagonal entries of a symmetric padding may have multiplicity. -/
@[expose] public section
namespace Erdos.P19Konig
open Finset
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- An integer matrix with constant positive margins contains a permutation. -/
theorem pick (A : V → V → ℕ) (d : ℕ) (hd : 0 < d)
    (rows : ∀ i, ∑ j, A i j = d) (cols : ∀ j, ∑ i, A i j = d) :
    ∃ f : V → V, Function.Injective f ∧ ∀ i, 0 < A i (f i) := by
  let T := fun i => univ.filter fun j => 0 < A i j
  have cond : ∀ X : Finset V, X.card ≤ (X.biUnion T).card := by
    intro X
    let Y := X.biUnion T
    have row (i : V) (hi : i ∈ X) : ∑ j ∈ Y, A i j = d := by
      rw [← rows i]
      apply sum_subset (subset_univ Y)
      intro j _ hn
      by_contra hz
      exact hn (mem_biUnion.mpr ⟨i,hi,mem_filter.mpr ⟨mem_univ _,Nat.pos_of_ne_zero hz⟩⟩)
    apply Nat.le_of_mul_le_mul_right _ hd
    calc
      X.card * d = ∑ _i ∈ X, d := by simp
      _ = ∑ i ∈ X, ∑ j ∈ Y, A i j := sum_congr rfl fun i hi => (row i hi).symm
      _ = ∑ j ∈ Y, ∑ i ∈ X, A i j := sum_comm
      _ ≤ ∑ j ∈ Y, ∑ i, A i j := sum_le_sum fun j _ =>
        sum_le_sum_of_subset_of_nonneg (subset_univ _) (by intros; exact Nat.zero_le _)
      _ = Y.card * d := by simp [cols]
  obtain ⟨f,hf,ht⟩ := (all_card_le_biUnion_card_iff_existsInjective' T).mp cond
  exact ⟨f,hf,fun i => (mem_filter.mp (ht i)).2⟩

/-- Permutations indexed by the available colours cover every positive entry. -/
theorem cover (d : ℕ) (A : V → V → ℕ)
    (rows : ∀ i, ∑ j, A i j = d) (cols : ∀ j, ∑ i, A i j = d) :
    ∃ F : Fin d → V → V, (∀ a, Function.Injective (F a)) ∧
      ∀ i j, 0 < A i j → ∃ a, F a i = j := by
  induction d generalizing A with
  | zero =>
    refine ⟨Fin.elim0,fun a => Fin.elim0 a,?_⟩
    intro i j h
    have le : A i j ≤ ∑ u, A i u := single_le_sum (f:=A i)
      (fun _ _ => Nat.zero_le _) (mem_univ _)
    exact False.elim ((rows i).not_gt (h.trans_le le))
  | succ d ih =>
    obtain ⟨f,hf,pos⟩ := pick A _ (Nat.succ_pos d) rows cols
    let B := fun i j => A i j - if f i = j then 1 else 0
    have decomp (i j : V) : A i j = B i j + (if f i = j then 1 else 0) := by
      unfold B
      apply (Nat.sub_add_cancel _).symm
      split
      · next he => rw [← he]; exact pos i
      · exact Nat.zero_le _
    have hr (i : V) : ∑ j, B i j = d := by
      have he := rows i
      simp_rw [decomp i] at he
      rw [sum_add_distrib] at he
      simpa using he
    have hc (j : V) : ∑ i, B i j = d := by
      obtain ⟨x,rfl⟩ := Finite.surjective_of_injective hf j
      have he := cols (f x)
      simp_rw [fun i => decomp i (f x)] at he
      rw [sum_add_distrib] at he
      simpa [hf.eq_iff] using he
    obtain ⟨F,inj,hit⟩ := ih B hr hc
    refine ⟨Fin.cons f F,?_,?_⟩
    · intro a
      cases a using Fin.cases with
      | zero => simpa using hf
      | succ b => simpa using inj b
    · intro i j hij
      by_cases he : f i = j
      · exact ⟨0,by simpa using he⟩
      · obtain ⟨b,hb⟩ := hit i j (by simpa [B,he] using hij)
        exact ⟨b.succ,by simpa using hb⟩


variable {R C : Type*} [Fintype R] [Fintype C] [DecidableEq R] [DecidableEq C]

def pad (B : R → C → ℕ) (d : ℕ) : R ⊕ C → R ⊕ C → ℕ
  | .inl i, .inl i' => if i = i' then d - ∑ j, B i j else 0
  | .inr j, .inr j' => if j = j' then d - ∑ i, B i j else 0
  | .inl i, .inr j => B i j
  | .inr j, .inl i => B i j

theorem pad_row (B : R → C → ℕ) (d : ℕ)
    (row : ∀ i, ∑ j, B i j ≤ d) (col : ∀ j, ∑ i, B i j ≤ d)
    (v : R ⊕ C) : ∑ u, pad B d v u = d := by
  rw [Fintype.sum_sum_type]
  cases v with
  | inl i => simp [pad, Nat.sub_add_cancel (row i)]
  | inr j => simp [pad, Nat.add_sub_of_le (col j)]

theorem pad_flip (B : R → C → ℕ) (d : ℕ) (u v : R ⊕ C) :
    pad B d u v = pad B d v u := by
  cases u <;> cases v <;> simp [pad] <;> grind

/-- A proper d-edge colouring of any finite bipartite graph of maximum
degree at most d. The type of edges is a subtype, allowing d=0. -/
theorem konig (B : R → C → Prop) [∀ i j, Decidable (B i j)] (d : ℕ)
    (row : ∀ i, (univ.filter (B i)).card ≤ d)
    (col : ∀ j, (univ.filter (fun i => B i j)).card ≤ d) :
    ∃ f : {p : R × C // B p.1 p.2} → Fin d,
      ∀ x y, f x = f y → (x.val.1 = y.val.1 ∨ x.val.2 = y.val.2) → x = y := by
  let G : R → C → ℕ := fun i j => if B i j then 1 else 0
  have hr (i : R) : ∑ j, G i j ≤ d := by
    simpa [G, ← sum_filter] using row i
  have hc (j : C) : ∑ i, G i j ≤ d := by
    simpa [G, ← sum_filter] using col j
  have pc (v : R ⊕ C) : ∑ u, pad G d u v = d := by
    simp_rw [fun u => pad_flip G d u v]
    exact pad_row G d hr hc v
  obtain ⟨F,inj,hit⟩ := cover d _ (pad_row G d hr hc) pc
  have pa (p : {p : R × C // B p.1 p.2}) :
      ∃ a, F a (.inl p.val.1) = .inr p.val.2 := by
    exact hit _ _ (by simp [pad,G,p.property])
  choose f hf using pa
  refine ⟨f,?_⟩
  intro x y hxy hx
  have h1 := hf x
  rw [hxy] at h1
  apply Subtype.ext
  rcases hx with hr' | hc'
  · rw [hr'] at h1
    exact Prod.ext hr' (Sum.inr.inj (h1.symm.trans (hf y)))
  · rw [hc'] at h1
    exact Prod.ext (Sum.inl.inj (inj _ (h1.trans (hf y).symm))) hc'

end Erdos.P19Konig
