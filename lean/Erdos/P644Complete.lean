module
public import Erdos.P644Residues
public import Mathlib.Data.Finset.Powerset

/-! Explicit witnesses for the lower bound on f(k,b). -/
@[expose] public section
namespace Erdos.P644
open Finset
variable {X : Type*}

/-- The at-most-r formulation also includes the empty selection. -/
def localAtMost (H : Finset (Finset X)) (r : ℕ) : Prop :=
  ∀ G ⊆ H, G.card ≤ r → tauLE G 2

theorem from_lists {H : Finset (Finset X)} (r : ℕ)
    (h : ∀ A : Fin r → Finset X, (∀ i, A i ∈ H) →
      ∃ x y : X, ∀ i, x ∈ A i ∨ y ∈ A i) : localAtMost H r := by
  classical
  intro G sub size
  by_cases hG : G.Nonempty
  · have ht : Nonempty ↥G := ⟨⟨hG.choose,hG.choose_spec⟩⟩
    obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card ↥G ≤ Fintype.card (Fin r) by simpa using size)
    let A := fun i => (Function.invFun e i).val
    obtain ⟨x,y,hxy⟩ := h A (fun i => sub (Function.invFun e i).property)
    refine ⟨{x,y}, card_le_two, ?_⟩
    intro B hb
    have hp := hxy (e ⟨B,hb⟩)
    unfold A at hp
    rw [Function.leftInverse_invFun e.injective] at hp
    rcases hp with g|g
    · exact ⟨x, by simp, g⟩
    · exact ⟨y, by simp, g⟩
  · refine ⟨∅, by simp, ?_⟩
    exact fun B hb => (hG ⟨B,hb⟩).elim

/-- The complete k-uniform family on k+m points has transversal number m+1. -/
theorem complete_hit [Fintype X] {k m : ℕ} (hk : 1 ≤ k)
    (card : Fintype.card X = k+m) :
    tauLE (powersetCard k (univ : Finset X)) (m+1) ∧
    ¬ tauLE (powersetCard k (univ : Finset X)) m := by
  classical
  constructor
  · obtain ⟨S, _, _, hS⟩ := exists_subsuperset_card_eq
      (empty_subset (univ : Finset X)) (n := m+1) (by simp) (by rw [card_univ,card]; omega)
    refine ⟨S, hS.le, ?_⟩
    intro A ha
    have hA := (mem_powersetCard.mp ha).2
    rw [← not_disjoint_iff]
    intro d
    have h := card_le_univ (S ∪ A)
    rw [card_union_of_disjoint d] at h
    omega
  · rintro ⟨S, small, hS⟩
    obtain ⟨A, _, sub, sz⟩ := exists_subsuperset_card_eq
      (empty_subset Sᶜ) (n := k) (by simp) (by rw [card_compl,card]; omega)
    obtain ⟨x,hx,hxa⟩ := hS A (mem_powersetCard.mpr ⟨subset_univ _,sz⟩)
    exact (mem_compl.mp (sub hxa)) hx

/-- Existence form of the lower bound, with a finite labelled ground set. -/
def witness (k r t : ℕ) : Prop :=
  ∃ n : ℕ, ∃ H : Finset (Finset (Fin n)), (∀ A ∈ H, A.card = k) ∧
    localAtMost H r ∧ tauLE H t ∧ ¬ tauLE H (t-1)

theorem witness_residue {q u s : ℕ} (hq : 2 ≤ q) (hu : 1 ≤ u)
    (hs : 1 ≤ s) (sm : s < q)
    (test : 2*s*(s+1) < q*(q+1)+q*(q-s)*u) :
    witness (q^2*u+(q-1)*s) (q^2+q+1) ((q+1)*u+s+1) := by
  let n := (q^2+q+1)*u+q*s
  let k := q^2*u+(q-1)*s
  let m := (q+1)*u+s
  have hk : 1 ≤ k := by
    have pos : 0 < q^2*u := Nat.mul_pos (Nat.pow_pos (by omega)) hu
    unfold k
    omega
  have card : Fintype.card (Fin n) = k+m := by
    rw [Fintype.card_fin]
    unfold n k m
    rw [Nat.sub_mul, one_mul]
    have h : s ≤ q*s := by nlinarith
    have : q*s-s+s = q*s := by omega
    nlinarith
  refine ⟨n, powersetCard k univ, (fun _ ha => (mem_powersetCard.mp ha).2),
    from_lists _ ?_, (complete_hit hk card).1, (complete_hit hk card).2⟩
  intro A ha
  exact Plane.residue_transversal hq hu hs sm test (Fintype.card_fin _) (Fintype.card_fin n) A
    (fun i => (mem_powersetCard.mp (ha i)).2)

theorem witness_all_residues {q u s : ℕ} (hq : 2 ≤ q) (hu : 1 ≤ u)
    (size : q-2 ≤ u) (hs : 1 ≤ s) (sm : s < q) :
    witness (q^2*u+(q-1)*s) (q^2+q+1) ((q+1)*u+s+1) := by
  apply witness_residue hq hu hs sm
  have lower : q-2+2 = q := by omega
  have k : q-s ≥ 1 := by omega
  have h₁ := Nat.mul_le_mul (show s ≤ q-1 by omega) (show s+1 ≤ q by omega)
  have h₂ := Nat.mul_le_mul (Nat.mul_le_mul_left q k) size
  have h₃ : (q-1)*q + q = q*q := by
    have : q-1+1=q := by omega
    exact (show (q-1)*q + q = (q-1+1)*q by ring).trans (congrArg (· * q) this)
  nlinarith
end Erdos.P644
