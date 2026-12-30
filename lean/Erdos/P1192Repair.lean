module
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Nat.Choose.Bounds
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Exact counting obstruction for prescribed additive targets. -/
@[expose] public section
namespace Erdos.P1192.Repair
open Finset
variable {G : Type*} [AddCommMonoid G] [DecidableEq G]

def sums (r : ℕ) (A : Finset G) : Finset G :=
  univ.image fun z : Fin r → ↥A => ∑ i, (z i : G)

theorem sums_card (r : ℕ) (A : Finset G) : (sums r A).card ≤ A.card ^ r := by
  unfold sums
  exact card_image_le.trans (by simp)

theorem sums_mono (r : ℕ) {A B : Finset G} (h : A ⊆ B) : sums r A ⊆ sums r B := by
  intro x hx
  obtain ⟨z,_,rfl⟩ := mem_image.mp hx
  exact mem_image.mpr ⟨fun i => ⟨z i, h (z i).property⟩,mem_univ _,rfl⟩

variable [Fintype G]

theorem hard (r m D : ℕ) (hd : D ≤ Fintype.card G)
    (h : (Fintype.card G).choose D * (D ^ r).choose m < (Fintype.card G).choose m) :
    ∃ T : Finset G, T.card = m ∧ ∀ A : Finset G, T ⊆ sums r A → D < A.card := by
  let U := powersetCard D (univ : Finset G)
  let V := fun A : Finset G => powersetCard m (sums r A)
  have hc : (U.biUnion V).card < (powersetCard m (univ : Finset G)).card := by
    calc
      _ ≤ ∑ A ∈ U, (V A).card := card_biUnion_le
      _ ≤ ∑ _ ∈ U, (D ^ r).choose m := by
        apply sum_le_sum
        intro A hA
        unfold V
        rw [card_powersetCard]
        apply Nat.choose_le_choose
        exact (sums_card r A).trans (by rw [(mem_powersetCard.mp hA).2])
      _ = (Fintype.card G).choose D * (D ^ r).choose m := by simp [U]
      _ < _ := by simpa using h
  obtain ⟨T,hT,ht⟩ := not_subset.mp
    (show ¬ powersetCard m (univ : Finset G) ⊆ U.biUnion V from
      fun hs => (not_le.mpr hc) (card_le_card hs))
  refine ⟨T,(mem_powersetCard.mp hT).2,fun A hA => ?_⟩
  by_contra! hc
  obtain ⟨B,hAB,hB,hcB⟩ := exists_subsuperset_card_eq (subset_univ A) hc (by simpa)
  exact ht (mem_biUnion.mpr ⟨B,mem_powersetCard.mpr ⟨hB,hcB⟩,
    mem_powersetCard.mpr ⟨hA.trans (sums_mono r hAB),(mem_powersetCard.mp hT).2⟩⟩)

theorem ratio (N d m : ℕ) (hd : d ≤ N) :
    d.choose m * N ^ m ≤ N.choose m * d ^ m := by
  induction m with
  | zero => simp
  | succ m ih =>
    have step : (d - m) * N ≤ (N - m) * d := by
      by_cases hm : m ≤ d
      · rw [Nat.sub_mul,Nat.sub_mul,Nat.mul_comm d N]
        exact Nat.sub_le_sub_left (Nat.mul_le_mul_left m hd) _
      · simp [Nat.sub_eq_zero_of_le (Nat.le_of_not_ge hm)]
    apply Nat.le_of_mul_le_mul_right _ (Nat.succ_pos m)
    calc
      _ = d.choose (m + 1) * (m + 1) * N ^ m * N := by rw [pow_succ, Nat.succ_eq_add_one]; ring
      _ = d.choose m * N ^ m * ((d - m) * N) := by rw [Nat.choose_succ_right_eq]; ring
      _ ≤ N.choose m * d ^ m * ((N - m) * d) := Nat.mul_le_mul ih step
      _ = N.choose (m + 1) * (m + 1) * d ^ m * d := by rw [Nat.choose_succ_right_eq]; ring
      _ = _ := by rw [pow_succ, Nat.succ_eq_add_one]; ring


/-- If a family of sets A of size D has too few possible outputs, some
m targets need strictly more than D summands in their common basis. -/
theorem hard_of_powers (r m D : ℕ) (hd : D ≤ Fintype.card G)
    (hm : m ≤ Fintype.card G) (hr : D ^ r ≤ Fintype.card G)
    (h : Fintype.card G ^ D * (D ^ r) ^ m < Fintype.card G ^ m) :
    ∃ T : Finset G, T.card = m ∧ ∀ A : Finset G, T ⊆ sums r A → D < A.card := by
  apply hard r m D hd
  let N := Fintype.card G
  apply lt_of_mul_lt_mul_right _ (Nat.zero_le (N ^ m))
  calc
    N.choose D * (D ^ r).choose m * N ^ m
        = N.choose D * ((D ^ r).choose m * N ^ m) := by ring
    _ ≤ N ^ D * (N.choose m * (D ^ r) ^ m) :=
      Nat.mul_le_mul (Nat.choose_le_pow N D) (ratio N (D ^ r) m hr)
    _ = N.choose m * (N ^ D * (D ^ r) ^ m) := by ring
    _ < N.choose m * N ^ m := Nat.mul_lt_mul_of_pos_left h (Nat.choose_pos hm)

def energy (r : ℕ) (A : Finset G) : ℕ :=
  ((univ : Finset ((Fin r → ↥A) × (Fin r → ↥A))).filter fun p =>
    (∑ i, (p.1 i : G)) = ∑ i, (p.2 i : G)).card

omit [Fintype G] in
theorem diagonal (r : ℕ) (A : Finset G) : A.card ^ r ≤ energy r A := by
  let f := fun x : Fin r → ↥A => (x,x)
  calc
    _ = (univ.image f).card := by
       rw [card_image_of_injective]
       · simp
       · intro a b h
         exact congrArg Prod.fst h
    _ ≤ _ := by
       unfold energy
       apply card_le_card
       intro x hx
       obtain ⟨y, _, rfl⟩ := mem_image.mp hx
       exact mem_filter.mpr ⟨mem_univ _,rfl⟩

theorem hard_with_energy (r m D : ℕ) (hd : D ≤ Fintype.card G)
    (hm : m ≤ Fintype.card G) (hr : D ^ r ≤ Fintype.card G)
    (h : Fintype.card G ^ D * (D ^ r) ^ m < Fintype.card G ^ m) :
    ∃ T : Finset G, T.card = m ∧ ∀ A : Finset G, T ⊆ sums r A →
      D < A.card ∧ (D+1)^r ≤ energy r A := by
  obtain ⟨T,hT,hA⟩ := hard_of_powers r m D hd hm hr h
  refine ⟨T,hT,fun A hs => ⟨hA A hs,?_⟩⟩
  exact (Nat.pow_le_pow_left (hA A hs) r).trans (diagonal r A)

end Erdos.P1192.Repair
