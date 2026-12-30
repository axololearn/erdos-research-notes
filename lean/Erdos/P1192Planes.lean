module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

/-! Projection counts for chords with one end in a distinguished subset. -/
@[expose] public section
namespace Erdos.P1192.Planes
open Finset

variable {Ω L : Type*} [Fintype Ω] [Fintype L]

theorem centered (p n c : ℝ) :
    p*(n*(c-1))-n*(c*p-1) = -(n*(p-1)) := by ring

theorem pair_moment (p : ℝ) (f g : Ω → ℝ)
    (hf : p * ∑ x, f x = (Fintype.card Ω : ℝ))
    (hg : p * ∑ x, g x = (Fintype.card Ω : ℝ)) :
    ∑ x, (p*f x-1)*(p*g x-1) =
       p^2 * (∑ x, f x * g x) - (Fintype.card Ω : ℝ) := by
  simp only [sub_mul, mul_sub, one_mul, mul_one, sum_sub_distrib,
    sum_const, card_univ, nsmul_eq_mul]
  simp_rw [show ∀ i, p*f i*(p*g i)=p^2*(f i*g i) from fun i => by ring, ← mul_sum]
  linarith

theorem variance [DecidableEq L] (v : L → Ω → ℝ) (n : L → ℝ) (s : ℝ)
    (h : ∀ i j, (∑ x, v i x * v j x) = if i=j then s else 0) :
    ∑ x, (∑ i, n i * v i x)^2 = s * ∑ i, (n i)^2 := by
  simp only [sq, sum_mul_sum]
  rw [sum_comm, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  simp_rw [show ∀ j x, n i * v i x * (n j * v j x) =
       n i * n j * (v i x * v j x) from fun j x => by ring,
       ← mul_sum, h]
  simp [mul_ite]
  ring

theorem lower (X : Ω → ℝ) (S : Finset Ω) (t : ℝ)
    (hs : ∀ x ∈ S, X x = -t) :
    (S.card : ℝ) * t^2 ≤ ∑ x, X x^2 := by
  calc
    _ = ∑ x ∈ S, X x^2 := by
      rw [sum_congr rfl (show ∀ x ∈ S, X x^2 = t^2 from fun x hx => by rw [hs x hx, neg_sq])]
      simp
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (subset_univ _) fun x _ _ => sq_nonneg _

theorem final_bound (m p δ H : ℝ) (hp : 2 ≤ p) (hm : 0 < m)
    (hv : δ * (m*(p-1))^2 ≤ (p-1) * (H * (m*p))) (hH : 0 ≤ H) :
    δ*m ≤ 2*H := by
  have hq : 0 < m*(p-1)^2 := by
    have : 0 < p-1 := by linarith
    positivity
  apply le_of_mul_le_mul_right _ hq
  nlinarith [mul_nonneg (mul_nonneg (mul_nonneg hH hm.le)
    (show 0 ≤ p-1 by linarith)) (show 0 ≤ p-2 by linarith)]


theorem rectangle {M U : Type*} [Fintype M] [Fintype U]
    (g : M → ℝ) (w : U → ℝ) (T : M → U → ℝ) :
    (∑ u, w u * ∑ m, g m * T m u)^4 ≤
      (∑ u, w u ^ 2)^2 * ((∑ m, g m ^ 2)^2 *
        ∑ i, ∑ j, (∑ u, T i u * T j u)^2) := by
  have h := sum_mul_sq_le_sq_mul_sq univ w (fun u => ∑ m, g m * T m u)
  have ht : (∑ u, (∑ m, g m * T m u)^2) =
      ∑ i, ∑ j, (g i * g j) * ∑ u, T i u * T j u := by
    simp only [sq, sum_mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun i _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun j _ => ?_
    rw [mul_sum]
    exact sum_congr rfl fun _ _ => by ring
  have hh := sum_mul_sq_le_sq_mul_sq (univ : Finset (M × M))
    (fun z => g z.1 * g z.2) (fun z => ∑ u, T z.1 u * T z.2 u)
  simp only [Fintype.sum_prod_type, mul_pow] at hh
  conv_lhs => rw [show 4=2*2 by decide, pow_mul]
  refine (pow_le_pow_left₀ (sq_nonneg _) h 2).trans ?_
  rw [mul_pow, ht]
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  rw [sq (∑ m, g m ^ 2), sum_mul_sum]
  exact hh

end Erdos.P1192.Planes
