module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
/-! Two finite steps for extremes of independent lists, and products for sampling
without replacement. -/
@[expose] public section
namespace Erdos.P25Profiles
open Finset

theorem shrink (b : ℕ → ℝ) (r : ℝ) (hr : 0 ≤ r) (j : ℕ)
    (ratio : ∀ k ≥ j, b (k+1) ≤ r * b k) (d : ℕ) :
    b (j+d) ≤ r^d * b j := by
  induction d with
  | zero => simp
  | succ d ih =>
    refine (ratio (j+d) (Nat.le_add_right j d)).trans ?_
    rw [pow_succ, mul_comm (r^d), mul_assoc]
    exact mul_le_mul_of_nonneg_left ih hr

theorem band (b : ℕ → ℝ) (r : ℝ) (hr : 0 ≤ r) (j d : ℕ)
    (ratio : ∀ k ≥ j, b (k+1) ≤ r * b k)
    (lo : 1 ≤ b (j+d)) (hi : b (j+d+1) ≤ 1) :
    1 ≤ r^d * b j ∧ b (j+d+1+d) ≤ r^d := by
  refine ⟨lo.trans (shrink b r hr j ratio d), ?_⟩
  have h := shrink b r hr (j+d+1) (fun k h => ratio k (by omega)) d
  exact h.trans (mul_le_of_le_one_right (pow_nonneg hr _) hi)

theorem avoid (p a : ℝ) (hp : 0 < p) (ha : 0 ≤ a) (k : ℕ)
    (hk : (k : ℝ) ≤ p-a) :
    ∏ j ∈ range k, ((p-a-j)/(p-j)) ≤ (1-a/p)^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.cast_succ] at hk
    have h : 0 < p-k := by linarith
    have hn : 0 ≤ (p-a-k)/(p-k) := div_nonneg (by linarith) h.le
    have h1 : (p-a-k)/(p-k) ≤ 1-a/p := by
      rw [div_le_iff₀ h, sub_mul, div_mul_eq_mul_div,
        le_sub_comm, div_le_iff₀ hp]
      nlinarith [mul_nonneg ha (Nat.cast_nonneg (α:=ℝ) k)]
    rw [prod_range_succ,pow_succ]
    have t : 0 ≤ 1-a/p := hn.trans h1
    exact mul_le_mul (ih (by linarith)) h1 hn (pow_nonneg t _)

variable {I Ω : Type*} [Fintype Ω]

theorem compare (Y : Ω → I → ℝ) (m : I → ℝ) (w : Ω → ℝ) (s : Finset I)
    (h : ∀ t ⊆ s, ∑ x, w x * ∏ i ∈ t, Y x i ≤ ∏ i ∈ t, m i)
    (a c : ℝ) (ha : 0 ≤ a) (hc : 0 ≤ c) :
    ∑ x, w x * ∏ i ∈ s, (a + c * Y x i) ≤ ∏ i ∈ s, (a + c * m i) := by
  classical
  simp only [add_comm a, prod_add, mul_sum]
  rw [sum_comm]
  refine sum_le_sum ?_
  intro t ht
  simp only [prod_mul_distrib, prod_const]
  have k := mul_le_mul_of_nonneg_left (h t (mem_powerset.mp ht)) (pow_nonneg hc (t.card))
  have q := mul_le_mul_of_nonneg_right k (pow_nonneg ha ((s \ t).card))
  rw [mul_sum, sum_mul] at q
  exact le_trans (le_of_eq (sum_congr rfl (fun _ _ => by ring))) q
end Erdos.P25Profiles
