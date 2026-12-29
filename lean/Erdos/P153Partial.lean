module
public import Erdos.P153Short

@[expose] public section
/-! A cover may miss a small proportion of all incidences. Choose a
linear-sized family with uniformly few omissions and repair its cover. -/
namespace Erdos.P153
open Finset

def lost (A B : Finset ℕ) (h : ℕ) :=
  A.filter fun a => a + h ∉ B

def misses (A H B : Finset ℕ) :=
  ∑ h ∈ H, (lost A B h).card

private theorem good_half {H : Finset ℕ} {n t : ℕ} (f : ℕ → ℕ) (hn : 0 < n)
    (h : 2*t*(∑ i ∈ H, f i) ≤ n*H.card) :
    H.card ≤ 2*(H.filter fun i => t*f i ≤ n).card := by
  let bad := H.filter fun i => ¬ t*f i ≤ n
  have he : n*bad.card ≤ t*(∑ i ∈ H, f i) := by
    calc
      _ = ∑ _ ∈ bad, n := by simp [mul_comm]
      _ ≤ ∑ i ∈ bad, t*f i := by
        refine sum_le_sum fun i hi => ?_
        have := (mem_filter.mp hi).2
        omega
      _ = t*(∑ i ∈ bad, f i) := (mul_sum _ _ _).symm
      _ ≤ _ := Nat.mul_le_mul_left _ (sum_le_sum_of_subset (filter_subset _ _))
  have small : 2*bad.card ≤ H.card := by
    apply Nat.le_of_mul_le_mul_left _ hn
    rw [Nat.mul_left_comm]
    rw [mul_assoc] at h
    exact le_trans (Nat.mul_le_mul_left 2 he) h
  have eq : (H.filter fun i => t*f i ≤ n).card + bad.card = H.card :=
    card_filter_add_card_filter_not _
  omega

theorem repair_cover {A H B : Finset ℕ} {c d : ℕ} (hn : 0 < A.card)
    (hc : 0 < c) (hh : 2*(c*A.card) ≤ H.card)
    (hm : 2*(4*d*c)*misses A H B ≤ A.card*H.card) :
    ∃ H' B' : Finset ℕ, H' ⊆ H ∧ H'.card = c*A.card ∧ B ⊆ B' ∧
      CoversShifts A H' B' ∧ 4*d * B'.card ≤ 4*d*B.card + A.card^2 := by
  let eligible := H.filter fun h => 4*d*c*(lost A B h).card ≤ A.card
  have he : H.card ≤ 2*eligible.card := good_half (fun h => (lost A B h).card) hn hm
  obtain ⟨H',hs⟩ := powersetCard_nonempty.mpr (show c*A.card ≤ eligible.card by omega)
  obtain ⟨sub,eq⟩ := mem_powersetCard.mp hs
  let extra := fun h => (lost A B h).image fun a => a+h
  let U := H'.biUnion extra
  refine ⟨H', B ∪ U, Subset.trans sub (filter_subset _ _), eq, subset_union_left, ?_, ?_⟩
  · intro a ha h hh'
    apply mem_union.mpr
    by_cases covered : a+h ∈ B
    · exact Or.inl covered
    · exact Or.inr (mem_biUnion.mpr ⟨h,hh',mem_image.mpr ⟨a,mem_filter.mpr ⟨ha,covered⟩,rfl⟩⟩)
  · have hu : 4*d*U.card ≤ A.card^2 := by
      apply Nat.le_of_mul_le_mul_left _ hc
      calc
        _ = 4*d*c*U.card := by ring
        _ ≤ 4*d*c*(∑ h ∈ H', (extra h).card) := Nat.mul_le_mul_left _ card_biUnion_le
        _ ≤ ∑ _ ∈ H', A.card := by
          rw [mul_sum]
          refine sum_le_sum fun h h' => ?_
          have e : (extra h).card ≤ (lost A B h).card := card_image_le
          exact le_trans (Nat.mul_le_mul_left _ e) (mem_filter.mp (sub h')).2
        _ = _ := by rw [sum_const, nsmul_eq_mul, Nat.cast_id, eq]; ring
    apply le_trans (Nat.mul_le_mul_left _ (card_union_le B U))
    rw [mul_add]
    exact Nat.add_le_add_left hu _

def countFactor (K d : ℕ) := 3+16*(K+1)*d^2

/-- The full finite quantitative assertion for partial covers. -/
theorem partial_cover_cost {A H B : Finset ℕ} {D K d c : ℕ}
    (ha : NatSidon A) (hb : Based A D)
    (e : d = factor153 K) (ce : c = countFactor K d)
    (hn : 2*d*d ≤ A.card)
    (hh : 2*(c*A.card) ≤ H.card)
    (hv : 4*d * (B.card-A.card^2) ≤ A.card^2)
    (hm : 2*(4*d*c)*misses A H B ≤ A.card*H.card) :
    Paid A D K := by
  have hp : 0 < A.card := card_pos.mpr ⟨0,hb.1⟩
  have hc : 0 < c := by rw [ce,countFactor]; omega
  obtain ⟨H',B',_,he,_,cov,vol⟩ := repair_cover hp hc hh hm
  apply translated_cost ha hb cov e hn
  · rw [he,ce,countFactor]
    have eq : (3+16*(K+1)*d^2)*A.card =
        2*(A.card+(4*(K+1)*d)*(2*d*A.card))+A.card := by ring
    rw [eq]
    omega
  · rw [Nat.mul_sub_left_distrib] at hv ⊢
    simp only [show 4*d=2*(2*d) by ring, mul_assoc 2 (2*d)] at hv vol
    omega

end Erdos.P153
