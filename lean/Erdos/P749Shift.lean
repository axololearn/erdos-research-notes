module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Finset.Prod
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

/-! Finite coverage deduction from a family of nearly orthogonal shifts. -/
@[expose] public section
namespace Erdos.P749Shift
open Finset

variable {ι κ : Type*}

theorem gram (S : Finset ι) (T : Finset κ) (h : ι → κ → ℝ) :
    ∑ x ∈ T, (∑ i ∈ S, h i x)^2 =
        ∑ i ∈ S, ∑ j ∈ S, ∑ x ∈ T, h i x * h j x := by
  simp_rw [sq, sum_mul, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_comm

theorem norm_bound (S : Finset ι) (T : Finset κ) (h : ι → κ → ℝ)
    {B E : ℝ} (he : 0 ≤ E)
    (hd : ∀ i ∈ S, ∑ x ∈ T, (h i x)^2 ≤ B)
    (ho : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → ∑ x ∈ T, h i x * h j x ≤ E) :
    ∑ x ∈ T, (∑ i ∈ S, h i x)^2 ≤ (S.card:ℝ) * (B + S.card*E) := by
  classical
  rw [gram, ← nsmul_eq_mul, ← sum_const]
  apply sum_le_sum
  intro i hi
  have ha : ∑ j ∈ S, ∑ x ∈ T, h i x * h j x ≤
      ∑ j ∈ S, ((if i=j then B else 0) + E) := by
    apply sum_le_sum
    intro j hj
    by_cases e : i=j
    · subst j
      simpa [sq] using (hd i hi).trans (le_add_of_nonneg_right he)
    · simpa [e] using ho i hi j hj e
  simpa [sum_add_distrib, hi] using ha

theorem missing (S : Finset ι) (T U : Finset κ) (h : ι → κ → ℝ)
    (sub : U ⊆ T) {B E c : ℝ} (he : 0 ≤ E)
    (hd : ∀ i ∈ S, ∑ x ∈ T, (h i x)^2 ≤ B)
    (ho : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → ∑ x ∈ T, h i x * h j x ≤ E)
    (hm : ∀ x ∈ U, ∀ i ∈ S, h i x ≤ -c) (hc : 0 ≤ c) :
    (U.card:ℝ) * (S.card*c)^2 ≤ (S.card:ℝ) * (B+S.card*E) := by
  refine le_trans ?_ (norm_bound S T h he hd ho)
  have hb : ∑ x ∈ U, (∑ i ∈ S, h i x)^2 ≤ ∑ x ∈ T, (∑ i ∈ S, h i x)^2 :=
    sum_le_sum_of_subset_of_nonneg sub fun _ _ _ => sq_nonneg _
  refine le_trans ?_ hb
  rw [← nsmul_eq_mul, ← sum_const]
  apply sum_le_sum
  intro x hx
  have hv : ∑ i ∈ S, h i x ≤ -(S.card*c) := by
    have t : ∑ i ∈ S, h i x ≤ ∑ _i ∈ S, -c := sum_le_sum (hm x hx)
    simpa using t
  have hp : 0 ≤ (S.card:ℝ) * c := by positivity
  nlinarith [mul_nonneg (show 0 ≤ -(∑ i ∈ S, h i x) - S.card*c by linarith)
    (show 0 ≤ -(∑ i ∈ S, h i x) + S.card*c by linarith)]


theorem unbias (T : Finset ι) (g : ι → ℝ) (m : ℝ)
    (hm : ∑ i ∈ T, g i = (T.card:ℝ)*m) :
    ∑ i ∈ T, (g i-m)^2 ≤ ∑ i ∈ T, (g i)^2 := by
  simp_rw [sub_sq, sum_add_distrib, sum_sub_distrib, ← sum_mul, ← mul_sum, hm,
    sum_const, nsmul_eq_mul]
  nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) T.card) (sq_nonneg m)]

theorem kernel (T : Finset ι) (w : ι → ℝ) (G : ι → ι → ℝ) {B E : ℝ}
    (hw : ∀ i ∈ T, 0 ≤ w i) (h : ∑ i ∈ T, w i ≤ B) (he : 0 ≤ E)
    (hg : ∀ i ∈ T, ∑ j ∈ T, w j * G i j ≤ E) :
    ∑ i ∈ T, ∑ j ∈ T, w i * w j * G i j ≤ B * E := by
  calc
    _ ≤ ∑ i ∈ T, w i * E := by
      apply sum_le_sum
      intro i hi
      simp_rw [mul_assoc, ← mul_sum]
      exact mul_le_mul_of_nonneg_left (hg i hi) (hw i hi)
    _ ≤ _ := by rw [← sum_mul]; exact mul_le_mul_of_nonneg_right h he

theorem simultaneous (D : Finset ι) (T : Finset κ)
    (bad : ι → Finset κ) (small : ∑ i ∈ D, (bad i).card < T.card) :
    ∃ t ∈ T, ∀ i ∈ D, t ∉ bad i := by
  classical
  by_contra! h
  have hsub : T ⊆ D.biUnion bad := by
    intro t ht
    obtain ⟨i,hi,hb⟩ := h t ht
    exact mem_biUnion.mpr ⟨i,hi,hb⟩
  exact small.not_ge ((card_le_card hsub).trans card_biUnion_le)

end Erdos.P749Shift
