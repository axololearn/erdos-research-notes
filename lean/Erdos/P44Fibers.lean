module
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.Group.Action.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.LinearCombination

/-! Finite and algebraic steps in the completion of partial Costas graphs. -/
@[expose] public section
namespace Erdos.P44Fibers
open Finset

variable {I : Type*} [Fintype I]

theorem constant (f : I → ℤ) (r : ℤ)
    (h : ∑ i, f i = (Fintype.card I : ℤ)*r)
    (hh : ∑ i, (f i)^2 = (Fintype.card I : ℤ)*r^2)
    (i : I) : f i = r := by
  have a : ∑ j, (f j-r)^2 = 0 := by
    simp only [sub_sq,sum_add_distrib,sum_sub_distrib,sum_const,card_univ,nsmul_eq_mul,
      ← sum_mul, ← mul_sum,hh,h]
    ring
  have b := single_le_sum (s:=univ) (f:=fun j => (f j-r)^2)
    (fun j _ => sq_nonneg _) (mem_univ i)
  rw [a] at b
  have c := le_antisymm b (sq_nonneg _)
  exact sub_eq_zero.mp (sq_eq_zero_iff.mp c)

theorem one_component [Nonempty I] (f : I → ℤ) (l : ℤ) (hl : 0 < l)
    (h : ∑ i, f i = (Fintype.card I : ℤ)*l)
    (hh : ∑ i, (f i)^2 = (Fintype.card I : ℤ)*l) :
    l = 1 ∧ ∀ i, f i = 1 := by
  have a : 0 ≤ ∑ j, (f j-l)^2 := sum_nonneg (fun j _ => sq_nonneg _)
  simp only [sub_sq,sum_add_distrib,sum_sub_distrib,sum_const,card_univ,nsmul_eq_mul,
    ← sum_mul,← mul_sum,hh,h] at a
  have e : l = 1 := by
    by_contra! n
    have b : 0 < (Fintype.card I : ℤ) := by exact_mod_cast Fintype.card_pos
    have c : 0 < l-1 := by omega
    linarith only [a,mul_pos (mul_pos b hl) c]
  subst l
  exact ⟨rfl, constant f 1 h (by simpa using hh)⟩

/-- A fixed value in the two rows of a collision curve. The phase t is
taken in a common period, and a,b are initial positions in that period. -/
def shift (L a t : ℤ) := if a+t < L then a+t else a+t-L
def miss (L a t : ℤ) : ℤ := if 2*t < L then
    (if a+t < L then 0 else 1)
  else
    (if a+t < L then 1 else 0)

theorem agreement (L a b t : ℤ) :
    1 ≤ miss L a t + miss L b t +
      (if shift L a t-a = shift L b t-b then 1 else 0) := by
  unfold miss shift
  split_ifs <;> omega

theorem common_sign (L : ℤ) (a b t : I → ℤ) :
    (Fintype.card I:ℤ) ≤ (∑ i, miss L (a i) (t i)) + (∑ i, miss L (b i) (t i)) +
      ∑ i, if shift L (a i) (t i) - a i = shift L (b i) (t i) - b i then 1 else 0 := by
  have h := sum_le_sum (s:=univ) (fun i _ => agreement L (a i) (b i) (t i))
  simpa only [sum_add_distrib,sum_const,card_univ,nsmul_eq_mul,mul_one] using h

variable {K : Type*} [Field K]

theorem obstruction (b c γ : K) (h : γ ≠ 1)
    (a₁ : b + c*γ = 1) (a₂ : b + c*γ^2 = 2)
    (a₄ : b + c*γ^4 = 4) (a₈ : b + c*γ^8 = 8) : (36:K) = 0 := by
  have e : (γ-1)*(γ+2)=0 := by
    linear_combination a₄ - a₂ - (γ^2+γ)*(a₂-a₁)
  have g : γ = -2 := by
    have hp := (mul_eq_zero.mp e).resolve_left (sub_ne_zero.mpr h)
    linear_combination hp
  subst γ
  linear_combination a₈ - a₄ - 40*(a₂-a₁)

theorem exterior (α β x y : K) (ha : α ≠ 0) (he : y*(1-x/α) = β-x) :
    x+y - x*y/α = β ∧ (x*y/α)*α = x*y := by
  constructor
  · rw [mul_one_sub, ← mul_div_assoc, mul_comm y x] at he
    linear_combination he
  · exact div_mul_cancel₀ _ ha

omit [Fintype I] in
theorem rank_sum (Ω : Type*) [Fintype Ω] [DecidableEq Ω]
    (P : I → Ω → Ω) (i : I) :
    ∑ a : Ω × Ω, (if P i a.1 = a.1 ∧ P i a.2 = a.2 then (1:ℤ) else 0) =
       (∑ x, if P i x = x then (1:ℤ) else 0)^2 := by
  rw [sq,sum_mul,Fintype.sum_prod_type]
  apply sum_congr rfl
  intro x _
  rw [mul_sum]
  apply sum_congr rfl
  intro y _
  by_cases hx : P i x = x <;> by_cases hy : P i y = y <;> simp [hx,hy]


variable {G Ω : Type*} [Group G] [Fintype G] [DecidableEq Ω] [MulAction G Ω]

theorem single_orbit (O : Finset Ω) (a : Ω)
    (orb : ∀ x, x ∈ O ↔ ∃ g : G, g • a = x)
    (φ : Ω → Ω) (stable : ∀ x ∈ O, φ x ∈ O) :
    ∑ g : G, ∑ x ∈ O, (if g • x = φ x then (1:ℤ) else 0) = Fintype.card G := by
  have e (x : Ω) (hx : x ∈ O) :
      ∑ g : G, (if g • x = φ x then (1:ℤ) else 0) =
      ∑ g : G, (if g • x = a then (1:ℤ) else 0) := by
    obtain ⟨k,hk⟩ := (orb _).mp (stable x hx)
    symm
    refine Fintype.sum_equiv (Equiv.mulLeft k) _ _ ?_
    intro g
    simp [← hk, mul_smul]
  have f (g : G) :
      (∑ x ∈ O, if g • x = a then (1:ℤ) else 0) = 1 := by
    rw [sum_eq_single_of_mem (g⁻¹ • a) ((orb _).mpr ⟨_,rfl⟩)]
    · simp
    intro x _ hx
    have n : g • x ≠ a := by
      intro h
      apply hx
      rw [← h, inv_smul_smul]
    simp [n]
  rw [sum_comm,sum_congr rfl e,sum_comm]
  simp [f]

end Erdos.P44Fibers
