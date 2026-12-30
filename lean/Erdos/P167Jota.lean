module
public import Erdos.P167

/-! Composing local state certificates by a maximal family of exterior requests. -/
@[expose] public section
namespace Erdos.P167.Jota
open Finset

variable {ι T α : Type} [DecidableEq α] [DecidableEq T]

/-- I indexes blocks and U exterior triangles entirely in their union.
An unhit triangle may be added simultaneously in all blocks, including
those where its request is empty. -/
theorem compose (I : Finset ι) (U : Finset T) (ask : ι → T → Finset α)
    (good : ι → Finset α → Prop) (buy : ι → Finset α → Finset α)
    (three : ∀ t ∈ U, ∑ i ∈ I, #(ask i t) = 3)
    (start : ∀ i ∈ I, good i ∅)
    (keep : ∀ i ∈ I, ∀ S, good i S → S ⊆ buy i S)
    (cost : ∀ i ∈ I, ∀ S, good i S → #(buy i S) ≤ 7 + 4 * #S)
    (step : ∀ i ∈ I, ∀ S, good i S → ∀ t ∈ U,
      Disjoint (ask i t) (buy i S) → good i (ask i t ∪ S)) :
    ∃ X ⊆ U, (∀ i ∈ I, good i (X.biUnion (ask i))) ∧
      (∀ i ∈ I, ∀ a ∈ X, ∀ b ∈ X, a ≠ b → Disjoint (ask i a) (ask i b)) ∧
      (∀ t ∈ U, ∃ i ∈ I, ¬Disjoint (ask i t) (buy i (X.biUnion (ask i)))) ∧
      (∑ i ∈ I, #(buy i (X.biUnion (ask i)))) ≤ 7 * #I + 12 * #X := by
  classical
  let ok (X : Finset T) :=
    (∀ i ∈ I, good i (X.biUnion (ask i))) ∧
    (∀ i ∈ I, ∀ a ∈ X, ∀ b ∈ X, a ≠ b → Disjoint (ask i a) (ask i b)) ∧
    (∑ i ∈ I, #(X.biUnion (ask i))) = 3 * #X
  have base : (U.powerset.filter ok).Nonempty := by
    refine ⟨∅, mem_filter.mpr ⟨mem_powerset.mpr (empty_subset _), ?_⟩⟩
    simpa [ok] using start
  obtain ⟨X, hx, best⟩ := exists_max_image _ card base
  obtain ⟨hxu, hgood, hdisj, hsum⟩ := mem_filter.mp hx
  have sub := mem_powerset.mp hxu
  refine ⟨X, sub, hgood, hdisj, ?_, ?_⟩
  · intro t ht
    by_contra none
    have miss (i) (hi : i ∈ I) : Disjoint (ask i t) (buy i (X.biUnion (ask i))) :=
      by_contra fun no => none ⟨i, hi, no⟩
    have free (i) (hi : i ∈ I) : Disjoint (ask i t) (X.biUnion (ask i)) :=
      (miss i hi).mono_right (keep i hi _ (hgood i hi))
    have skip (i) (hi : i ∈ I) (b) (hb : b ∈ X) : Disjoint (ask i t) (ask i b) :=
      (free i hi).mono_right fun _ h => mem_biUnion.mpr ⟨b, hb, h⟩
    have fresh : t ∉ X := by
      intro h
      have zero : (∑ i ∈ I, #(ask i t)) = 0 := by
        refine sum_eq_zero fun i hi => card_eq_zero.mpr ?_
        exact disjoint_self.mp (skip i hi t h)
      have := three t ht
      omega
    have better := best (insert t X)
    have hit : insert t X ∈ U.powerset.filter ok := by
      refine mem_filter.mpr ⟨mem_powerset.mpr (insert_subset ht sub), ?_, ?_, ?_⟩
      · intro i hi
        rw [biUnion_insert]
        exact step i hi _ (hgood i hi) t ht (miss i hi)
      · intro i hi a ha b hb ne
        rcases mem_insert.mp ha with rfl | ha <;> rcases mem_insert.mp hb with eq | hb
        · exact (ne eq.symm).elim
        · exact skip i hi b hb
        · subst b
          exact (skip i hi a ha).symm
        · exact hdisj i hi a ha b hb ne
      · rw [card_insert_of_notMem fresh]
        calc
          _ = ∑ i ∈ I, (#(ask i t) + #(X.biUnion (ask i))) := by
                refine sum_congr rfl fun i hi => ?_
                rw [biUnion_insert, card_union_of_disjoint (free i hi)]
          _ = _ := by rw [sum_add_distrib, three t ht, hsum]; omega
    have h := better hit
    rw [card_insert_of_notMem fresh] at h
    omega
  · refine (sum_le_sum fun i hi => cost i hi _ (hgood i hi)).trans ?_
    rw [sum_add_distrib, sum_const, ← mul_sum, hsum]
    change #I * 7 + _ ≤ _
    omega

theorem estimate {q r x τ ν k : ℕ}
    (pack : 5 * q + x + k ≤ ν)
    (localCost : τ ≤ 7 * q + 12 * x + r)
    (cut : 2 * τ ≤ 21 * q + r) :
    12 * τ + 24 * k + q ≤ 24 * ν + 7 * r := by omega

end Erdos.P167.Jota
