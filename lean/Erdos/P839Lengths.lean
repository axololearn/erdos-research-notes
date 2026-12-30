module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Union
public import Mathlib.Tactic.Ring

/-! Counting rejected candidates in the restricted-length problem. -/
@[expose] public section
namespace Erdos.P839.Lengths
open Finset

def block (m : ℕ) (a : ℕ → ℕ) (k i : ℕ) : ℕ :=
  ∑ j ∈ range k, (1 + m * a (i+j))

theorem start {m : ℕ} (hm : 0 < m) {a : ℕ → ℕ} (ha : StrictMono a)
    {k i X : ℕ} (hk : 0 < k) (cap : block m a k i ≤ X) :
    i ∈ range (X / (k*m) + 1) := by
  apply mem_range.mpr
  apply Nat.lt_succ_of_le
  apply (Nat.le_div_iff_mul_le (Nat.mul_pos hk hm)).mpr
  calc
    i * (k * m) = ∑ _j ∈ range k, (m*i) := by
      rw [sum_const, card_range, nsmul_eq_mul, Nat.cast_id]
      ring
    _ ≤ block m a k i := by
      apply sum_le_sum
      intro j _
      have he : i+j ≤ a (i+j) := ha.id_le _
      have := Nat.mul_le_mul_left m (show i ≤ a (i+j) by omega)
      omega
    _ ≤ X := cap

theorem count {m : ℕ} (hm : 0 < m) {a : ℕ → ℕ} (ha : StrictMono a)
    (X : ℕ) (F R : Finset ℕ)
    (reject : ∀ y ∈ R, y ≤ X ∧ ∃ k ∈ F, 0 < k ∧ ∃ i, block m a k i = y) :
    R.card ≤ ∑ k ∈ F, (X / (k*m) + 1) := by
  let cover (k : ℕ) := (range (X/(k*m)+1)).image (block m a k)
  have sub : R ⊆ F.biUnion cover := by
    intro y hy
    obtain ⟨hX, k, hk, hp, i, he⟩ := reject y hy
    exact mem_biUnion.mpr ⟨k,hk,mem_image.mpr ⟨i,start hm ha hp (he ▸ hX),he⟩⟩
  refine (card_le_card sub).trans (card_biUnion_le.trans ?_)
  apply sum_le_sum
  intro k _
  exact card_image_le.trans (le_of_eq (card_range _))

end Erdos.P839.Lengths
