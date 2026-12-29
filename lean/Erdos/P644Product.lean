module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring

/-! Product maximization as a simultaneous reservation rule.  The exchange
    argument uses 2q-1 selected lists in dimension q. -/
@[expose] public section
namespace Erdos.P644.Reserve
open Finset
variable {J I : Type*}

theorem gain_product (s : Finset J) (f : J → ℝ) (hf : ∀ j, 0 ≤ f j) :
    1 + ∑ j ∈ s, f j ≤ ∏ j ∈ s, (1 + f j) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [sum_insert ha,prod_insert ha]
    have h := hf a
    have hs : 0 ≤ ∑ j ∈ s, f j := sum_nonneg fun j _ => hf j
    apply le_trans _ (mul_le_mul_of_nonneg_left ih (show 0 ≤ 1+f a by linarith))
    nlinarith

theorem loss_product (s : Finset J) (f : J → ℝ) (hf : ∀ j, 0 ≤ f j) (hb : ∀ j, f j ≤ 1) :
    1 - ∑ j ∈ s, f j ≤ ∏ j ∈ s, (1 - f j) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [sum_insert ha,prod_insert ha]
    have h := hf a
    have hs : 0 ≤ ∑ j ∈ s, f j := sum_nonneg fun j _ => hf j
    apply le_trans _ (mul_le_mul_of_nonneg_left ih (sub_nonneg.mpr (hb a)))
    nlinarith

variable [Fintype J]

theorem gain_half (a w : J → ℝ) (ha : ∀ j, 0 < a j) (hw : ∀ j, 0 ≤ w j)
    (heavy : 1 ≤ ∑ j, w j / a j) : 2 * (∏ j, a j) ≤ ∏ j, (a j + w j) := by
  have h := gain_product univ (fun j => w j / a j) (fun j => div_nonneg (hw j) (ha j).le)
  have h2 : 2 ≤ ∏ j, (1+w j/a j) := by linarith
  have p : 0 < ∏ j, a j := prod_pos (fun j _ => ha j)
  apply le_trans (mul_le_mul_of_nonneg_right h2 p.le)
  rw [←prod_mul_distrib]
  apply le_of_eq
  apply prod_congr rfl
  intro j _
  rw [add_mul, one_mul,div_mul_cancel₀ _ (ha j).ne']

theorem remove_half (b v : J → ℝ) (hb : ∀ j, 0 < b j)
    (hv : ∀ j, 0 ≤ v j) (hvb : ∀ j, v j ≤ b j)
    (weak : 2 * (∏ j, (b j-v j)) ≤ ∏ j, b j) : 1/2 ≤ ∑ j, v j / b j := by
  have h := loss_product univ (fun j => v j / b j) (fun j => div_nonneg (hv j) (hb j).le)
    (fun j => (div_le_one (hb j)).mpr (hvb j))
  have p : 0 < ∏ j, b j := prod_pos (fun j _ => hb j)
  have hc := mul_le_mul_of_nonneg_right h p.le
  rw [←prod_mul_distrib] at hc
  have eq : (∏ j, (1-v j/b j)*b j) = ∏ j, (b j-v j) := by
    apply prod_congr rfl
    intro j _
    rw [sub_mul,one_mul,div_mul_cancel₀ _ (hb j).ne']
  rw [eq] at hc
  apply le_of_mul_le_mul_right _ p
  linarith

/-- In 2q vectors of total mass strictly below b pointwise, one can be
    removed while keeping more than half the shifted product. -/
theorem leave_half [Nonempty J] (A : Finset I) (v : I → J → ℝ)
    (b : J → ℝ) (hv : ∀ i ∈ A, ∀ j, 0 ≤ v i j)
    (room : ∀ j, ∑ i ∈ A, v i j < b j) (many : 2 * Fintype.card J ≤ A.card) :
    ∃ i ∈ A, (∏ j, b j) < 2 * ∏ j, (b j - v i j) := by
  have pos (j : J) : 0 < b j := lt_of_le_of_lt
    (sum_nonneg (fun i hi => hv i hi j)) (room j)
  by_contra! bad
  have half (i : I) (hi : i ∈ A) : 1/2 ≤ ∑ j, v i j / b j :=
    remove_half b (v i) pos (hv i hi) (fun j => le_trans
      (single_le_sum (f := fun a => v a j) (fun a ha => hv a ha j) hi) (room j).le) (bad i hi)
  have row (j : J) (_ : j ∈ univ) : (∑ i ∈ A, v i j / b j) < 1 := by
    simp_rw [div_eq_mul_inv,←sum_mul]
    rw [←div_eq_mul_inv]
    exact (div_lt_one (pos j)).mpr (room j)
  have low := sum_le_sum half
  have high := sum_lt_sum_of_nonempty univ_nonempty row
  rw [sum_comm] at high
  rw [sum_const,nsmul_eq_mul] at low
  rw [sum_const,nsmul_eq_mul,card_univ,mul_one] at high
  have hreal : 2 * (Fintype.card J : ℝ) ≤ (A.card : ℝ) := by exact_mod_cast many
  linarith

end Erdos.P644.Reserve
