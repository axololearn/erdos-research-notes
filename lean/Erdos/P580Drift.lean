module
public import Erdos.P580Threshold
public import Mathlib.Data.Finset.Max

/-! Row transfer with unequal lists in notes/580/desbalance.md. -/
@[expose] public section
namespace Erdos.P580
open Finset
variable {α : Type}

/-- A,B are respectively the inclusive and strict prefix probabilities.
L is a common upper bound on the strict probabilities. -/
theorem prefix_transfer (U J K : Finset α) (A B : α → ℚ) {L : ℚ}
    (nonempty : U.Nonempty) (js : J ⊆ U) (ks : K ⊆ U)
    (prob : ∀ x ∈ U, 0 ≤ B x ∧ B x ≤ L)
    (swap : ∀ x ∈ U, ∀ y ∈ U, B x ≤ A y)
    (pivot : (∑ x ∈ U, (A x - B x)) ≤ 1) :
    (∑ x ∈ J, A x) - (∑ x ∈ K, B x) ≤
      1 + L * ((#J - #K : ℕ) : ℚ) := by
  obtain ⟨z,hz,top⟩ := exists_max_image U B nonempty
  obtain ⟨low,hi⟩ := prob z hz
  have a : (∑ x ∈ J, (A x - B z)) ≤ (∑ x ∈ U, (A x - B z)) := by
    apply sum_le_sum_of_subset_of_nonneg js
    exact fun x hx _ => sub_nonneg.mpr (swap z hz x hx)
  have b : (∑ x ∈ K, (B z - B x)) ≤ (∑ x ∈ U, (B z - B x)) := by
    apply sum_le_sum_of_subset_of_nonneg ks
    exact fun x hx _ => sub_nonneg.mpr (top x hx)
  simp only [sum_sub_distrib, sum_const, nsmul_eq_mul] at a b pivot
  have c : (#J : ℚ) ≤ (#K : ℚ) + ((#J - #K : ℕ) : ℚ) := by
    exact_mod_cast (show #J ≤ #K + (#J - #K) by omega)
  linarith only [pivot,a,b,mul_le_mul_of_nonneg_right c low,
    mul_le_mul_of_nonneg_right hi (show 0 ≤ ((#J - #K : ℕ) : ℚ) by positivity)]

theorem paired_all {q a b u : ℕ} {g e : ℚ}
    (centres : b+1 ≤ a) (few : u+1 ≤ b) (small : a ≤ q)
    (pos : 0 ≤ e)
    (density : (q:ℚ)-1 + ((q:ℚ)-2)*e < g+1) :
    (a:ℚ)-2 + u*e < g := by
  have ha : (a:ℚ) ≤ q := by exact_mod_cast small
  have hu : (u:ℚ)+2 ≤ q := by exact_mod_cast (show u+2 ≤ q by omega)
  linarith [mul_le_mul_of_nonneg_right hu pos]

end Erdos.P580
