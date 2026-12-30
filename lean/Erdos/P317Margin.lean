module
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Data.Finset.Card
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Basic.Real.Basic

/-! Two distinct large unit fractions per lower odd digit, and their cost. -/
@[expose] public section
namespace Erdos.P317Margin
open Finset

theorem pair {p : ℕ} [Fact p.Prime] (hp : 11 ≤ p) (v : ZMod p) :
    ∃ i j : ℕ, p ≤ 3*i ∧ i < p ∧ p ≤ 3*j ∧ j < p ∧ i ≠ j ∧
      (i : ZMod p)⁻¹ + (j : ZMod p)⁻¹ = v := by
  let S := Ico ((p+2)/3) p
  let U := S.image fun i : ℕ => (i : ZMod p)⁻¹
  let V := U.image fun x => v-x
  have cu : U.card = p-(p+2)/3 := by
    unfold U S
    rw [card_image_of_injOn, Nat.card_Ico]
    intro i hi j hj h
    have he : (i : ZMod p) = j := inv_injective h
    have he' := congrArg ZMod.val he
    rw [ZMod.val_natCast_of_lt (mem_Ico.mp hi).2,
        ZMod.val_natCast_of_lt (mem_Ico.mp hj).2] at he'
    exact he'
  have cv : V.card = U.card := card_image_of_injOn sub_right_injective.injOn
  have ub := card_le_univ (U ∪ V)
  rw [ZMod.card] at ub
  have cnt := card_union_add_card_inter U V
  have two : (2 : ZMod p) ≠ 0 := by
    have he : ((2:ℕ) : ZMod p) ≠ 0 := by
      rw [Ne, ZMod.natCast_eq_zero_iff]
      exact Nat.not_dvd_of_pos_of_lt (by decide) (by omega)
    simpa using he
  have good : ∃ x ∈ U ∩ V, 2*x ≠ v := by
    by_contra! h
    have hs : (U ∩ V).card ≤ 1 := card_le_one.mpr fun x hx y hy =>
      mul_left_cancel₀ two ((h x hx).trans (h y hy).symm)
    omega
  obtain ⟨x, hx, hne⟩ := good
  obtain ⟨hu,hv⟩ := mem_inter.mp hx
  obtain ⟨i,hi,hei⟩ := mem_image.mp hu
  obtain ⟨y,hy,hey⟩ := mem_image.mp hv
  obtain ⟨j,hj,hej⟩ := mem_image.mp hy
  have hei' := mem_Ico.mp hi
  have hej' := mem_Ico.mp hj
  have e : x+y = v := eq_sub_iff_add_eq.mp hey.symm
  refine ⟨i,j,by omega,by omega,by omega,by omega,?_,?_⟩
  · intro he
    subst j
    have hyx := hej.symm.trans hei
    apply hne
    rw [two_mul]
    rwa [hyx] at e
  · rw [hei, hej, e]

theorem one_cost {p n q s i : ℕ} (hn : 0 < n) (hb : p ≤ 3*i)
    (hs : n < 2 * (q * s) * p) :
    0 < q*s*i ∧ (1:ℝ) / (q*s*i:ℕ) ≤ 6 / n := by
  have c : n < 6 * (q*s*i) := by
    calc
      n < 2 * (q*s) * p := hs
      _ ≤ 2 * (q*s) * (3*i) := Nat.mul_le_mul_left _ hb
      _ = 6 * (q*s*i) := by ring
  have pos : 0 < q*s*i := by omega
  refine ⟨pos, ?_⟩
  apply (div_le_div_iff₀ (by exact_mod_cast pos) (by exact_mod_cast hn)).mpr
  rw [one_mul]
  exact_mod_cast c.le

theorem pair_cost {p n q s : ℕ} [Fact p.Prime] (hp : 11 ≤ p)
    (hn : 0 < n) (hs : n < 2 * (q * s) * p) (hm : q*s*p ≤ n) (v : ZMod p) :
    ∃ i j : ℕ, 0 < i ∧ i < p ∧ 0 < j ∧ j < p ∧ i ≠ j ∧
      q*s*i ≤ n ∧ q*s*j ≤ n ∧ (i : ZMod p)⁻¹ + (j : ZMod p)⁻¹ = v ∧
      (1:ℝ) / (q*s*i:ℕ) + 1 / (q*s*j:ℕ) ≤ 12 / n := by
  obtain ⟨i,j,hi,hI,hj,hJ,hne,eq⟩ := pair hp v
  refine ⟨i,j,by omega,hI,by omega,hJ,hne,
    (Nat.mul_le_mul_left _ hI.le).trans hm, (Nat.mul_le_mul_left _ hJ.le).trans hm, eq, ?_⟩
  have h := add_le_add (one_cost hn hi hs).2 (one_cost hn hj hs).2
  rw [← add_div,show (6:ℝ)+6=12 by norm_num] at h
  exact h

end Erdos.P317Margin
