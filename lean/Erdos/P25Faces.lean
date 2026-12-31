module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
/-! Finite-difference formula for the weight of the support outside a witness. -/
@[expose] public section
namespace Erdos.P25Faces
open Finset

variable {I : Type*} [DecidableEq I]

theorem splitInsert (a : I) (s : Finset I) (ha : a ∉ s)
    (f : Finset I → ℝ) :
    ∑ t ∈ (insert a s).powerset, f t =
        (∑ t ∈ s.powerset, f t) + ∑ t ∈ s.powerset, f (insert a t) := by
  rw [powerset_insert, sum_union, sum_image]
  · intro x hx y hy eq
    have h : a ∉ x := fun h => ha (mem_powerset.mp hx h)
    have g : a ∉ y := fun g => ha (mem_powerset.mp hy g)
    simpa only [erase_insert h, erase_insert g] using congrArg (fun z : Finset I => z.erase a) eq
  · refine disjoint_left.mpr ?_
    intro t ht hy
    obtain ⟨u, _, rfl⟩ := mem_image.mp hy
    exact ha (mem_powerset.mp ht (mem_insert_self _ _))

noncomputable def diff (w : I → ℝ) (p : ℝ → ℝ) (s : Finset I) (x : ℝ) :=
    ∑ t ∈ s.powerset, (-1:ℝ)^(s.card-t.card) * p (x - ∑ i ∈ t, w i)

theorem step (w : I → ℝ) (p : ℝ → ℝ) (s : Finset I) (a : I) (h : a ∉ s) (x : ℝ) :
    diff w p (insert a s) x = diff w p s (x - w a) - diff w p s x := by
  unfold diff
  rw [splitInsert a s h, ← sum_add_distrib, ← sum_sub_distrib]
  refine sum_congr rfl ?_
  intro t ht
  have hs := mem_powerset.mp ht
  have ha : a ∉ t := fun ha => h (hs ha)
  have hc := card_le_card hs
  rw [card_insert_of_notMem h, card_insert_of_notMem ha, sum_insert ha,
      show s.card+1-t.card=s.card-t.card+1 by omega,
      show s.card+1-(t.card+1)=s.card-t.card by omega, pow_succ,
      show x - (w a + ∑ i ∈ t, w i) = x - w a - ∑ i ∈ t, w i by ring]
  ring

theorem shift (w : I → ℝ) (p : ℝ → ℝ) (s : Finset I) (x : ℝ) :
    ∑ t ∈ s.powerset, diff w p t x = p (x - ∑ i ∈ s, w i) := by
  induction s using Finset.induction_on generalizing x with
  | empty => simp [diff]
  | @insert a s h ih =>
    rw [splitInsert a s h, ← sum_add_distrib, sum_insert h,
        show x - (w a + ∑ i ∈ s, w i) = x - w a - ∑ i ∈ s, w i by ring,
        ← ih (x-w a)]
    apply sum_congr rfl
    intro t ht
    rw [step w p t a (fun h' => h (mem_powerset.mp ht h'))]
    ring

theorem outside (w : I → ℝ) (p : ℝ → ℝ) (T J : Finset I) :
    ∑ R ∈ (T ∩ J).powerset, diff w p R (∑ i ∈ T, w i) =
              p (∑ i ∈ T \ J, w i) := by
  rw [shift]
  have h : T ∩ J ⊆ T := inter_subset_left
  have e : T \ (T ∩ J) = T \ J := by ext; simp
  have t := sum_sdiff h (f:=w)
  rw [e] at t
  rw [← t, add_sub_cancel_right]

variable {J : Type*} [Fintype J] [Fintype I]

/-- Bessel's inequality for a selection of rows of a real matrix with
columns orthogonal of common square norm L. -/
theorem completeRows (rows : Finset J) (A : J → I → ℝ) (L : ℝ)
    (orth : ∀ i k, ∑ j, A j i * A j k = if i = k then L else 0) (v : I → ℝ) :
    ∑ j ∈ rows, (∑ i, A j i * v i)^2 ≤ L * ∑ i, (v i)^2 := by
  refine le_trans (sum_le_sum_of_subset_of_nonneg (subset_univ rows)
       (fun i _ _ => sq_nonneg (∑ k, A i k * v k))) ?_
  simp only [sq, sum_mul, mul_sum]
  rw [sum_comm]
  apply le_of_eq
  apply sum_congr rfl
  intro i _
  rw [sum_comm]
  have h (j : J) (k : I) :
      A j k * v k * (A j i * v i) = A j i * A j k * (v i * v k) := by ring
  simp only [h, ← sum_mul, orth, ite_mul, zero_mul, sum_ite_eq, mem_univ, ite_true]

end Erdos.P25Faces
