module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Incidence bound for the exchange of a singular non-edge and one of its helpers. -/
@[expose] public section
namespace Erdos.P719.Holes
open Finset

theorem swap {a b x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (ha : a * x = 1) (hb : b * y = 1) :
    (a-1)*x + (b-1)*y ≤ (b-1)*x + (a-1)*y := by
  have h := mul_nonneg (sq_nonneg (b-a)) (mul_nonneg hx hy)
  have eq : (b-a)^2*(x*y) = (b-a)*(x-y) := by
    calc
      _ = (b-a) * (x * (b*y) - y * (a*x)) := by ring
      _ = _ := by rw [ha,hb]; ring
  rw [eq] at h
  linarith

variable {α : Type*}

theorem localCharge (A : Finset α) (s t g : α → ℝ)
    (ginv : ∀ e ∈ A, s e * g e = 1)
    (gnn : ∀ e ∈ A, 0 ≤ g e)
    (ht : ∀ e ∈ A, ∑ b ∈ A, (s b-1) ≤ t e + (s e-1)) :
    ((A.card : ℝ)-1) * (∑ e ∈ A, (1 - g e)) ≤ ∑ e ∈ A, t e * g e := by
  have h := sum_le_sum (s := A) fun e he =>
    sum_le_sum (s := A) fun b hb =>
      swap (gnn e he) (gnn b hb) (ginv e he) (ginv b hb)
  simp only [sum_add_distrib, sum_const, nsmul_eq_mul, ← sum_mul, ← mul_sum] at h
  have hg : ∑ e ∈ A, (s e-1) * g e = ∑ e ∈ A, (1 - g e) := by
    refine sum_congr rfl fun e he => ?_
    rw [sub_mul, ginv e he, one_mul]
  have hsum := sum_le_sum (s := A) fun e he => mul_le_mul_of_nonneg_right (ht e he) (gnn e he)
  simp only [add_mul, sum_add_distrib, ← mul_sum] at hsum
  rw [hg] at h hsum
  linarith

theorem globalCharge {β : Type*} (F : Finset β) (E : Finset α) (S : β → Finset α)
    (s t g : α → ℝ) (r : ℕ)
    (size : ∀ f ∈ F, (S f).card = r)
    (double : ∀ w : α → ℝ, ∑ f ∈ F, ∑ e ∈ S f, w e = ∑ e ∈ E, s e * w e)
    (ginv : ∀ e ∈ E, s e * g e = 1)
    (gnn : ∀ e ∈ E, 0 ≤ g e)
    (inE : ∀ f ∈ F, S f ⊆ E)
    (ht : ∀ f ∈ F, ∀ e ∈ S f, ∑ b ∈ S f, (s b-1) ≤ t e + (s e-1)) :
    ((r : ℝ)-1) * (F.card * (r : ℝ) - E.card) ≤ ∑ e ∈ E, t e := by
  have h := sum_le_sum (s := F) fun f hf => by
    have v := localCharge (S f) s t g
      (fun e he => ginv e (inE f hf he)) (fun e he => gnn e (inE f hf he)) (ht f hf)
    rw [size f hf] at v
    exact v
  rw [← mul_sum, double (fun e => t e * g e)] at h
  have count : ∑ f ∈ F, ∑ e ∈ S f, (1 - g e) = F.card * (r : ℝ) - E.card := by
    simp only [sum_sub_distrib, sum_const, nsmul_eq_mul, mul_one]
    rw [double g]
    have hr : ∑ f ∈ F, ((S f).card : ℝ) = ∑ _f ∈ F, (r : ℝ) :=
      sum_congr rfl fun f hf => by rw [size f hf]
    rw [hr, sum_congr (s₁ := E) rfl ginv]
    simp only [sum_const, nsmul_eq_mul, mul_one]
  rw [count] at h
  exact h.trans (sum_le_sum fun e he => by
    rw [mul_left_comm, ginv e he, mul_one])

end Erdos.P719.Holes
