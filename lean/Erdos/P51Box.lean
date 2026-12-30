module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Comparing prime valuations across a totient fibre for Erdős 51. -/
@[expose] public section
namespace Erdos.P51
open Finset Nat

theorem valuation {n : ℕ} (hn : n ≠ 0) (p : ℕ) :
    n.totient.factorization p + (if p ∈ n.primeFactors then 1 else 0) =
      n.factorization p + ∑ u ∈ n.primeFactors, (u-1).factorization p := by
  have hA : ∀ u ∈ n.primeFactors, u ≠ 0 := fun u hu =>
    (Nat.mem_primeFactors.mp hu).1.ne_zero
  have hB : ∀ u ∈ n.primeFactors, u - 1 ≠ 0 := fun u hu =>
    (Nat.sub_pos_of_lt (Nat.mem_primeFactors.mp hu).1.one_lt).ne'
  have h := congrArg (fun a : ℕ => a.factorization p) (Nat.totient_mul_prod_primeFactors n)
  rw [Nat.factorization_mul (mt Nat.totient_eq_zero.mp hn) (prod_ne_zero_iff.mpr hA),
      Nat.factorization_mul hn (prod_ne_zero_iff.mpr hB), add_apply, add_apply,
      Nat.factorization_prod_apply hA, Nat.factorization_prod_apply hB] at h
  have e : (∑ u ∈ n.primeFactors, u.factorization p) =
      (if p ∈ n.primeFactors then 1 else 0 : ℕ) := by
    calc
      _ = ∑ u ∈ n.primeFactors, if p = u then (1:ℕ) else 0 := by
        apply sum_congr rfl
        intro u hu
        rw [(Nat.mem_primeFactors.mp hu).1.factorization, Finsupp.single_apply]
      _ = _ := by simp
  rwa [e] at h

theorem cut (P Q : Finset ℕ) (f : ℕ → ℕ) :
    (∑ x ∈ P \ Q, f x) + (∑ x ∈ P ∩ Q, f x) = ∑ x ∈ P, f x := by
  have e : P \ Q = P \ (P ∩ Q) := by ext x; simp
  rw [e]
  exact sum_sdiff inter_subset_left


/-- All powers in the alternative preimage, including that of 2, are allowed. -/
theorem missing {n m p : ℕ} (hn : n ≠ 0) (hm : m ≠ 0)
    (eq : n.totient = m.totient) (hp : p ∈ n.primeFactors) (gone : p ∉ m.primeFactors) :
    n.factorization p - 1 + (∑ u ∈ n.primeFactors \ m.primeFactors, (u-1).factorization p) =
      ∑ q ∈ m.primeFactors \ n.primeFactors, (q-1).factorization p := by
  have h := valuation hn p
  have g := valuation hm p
  have hp' := Nat.mem_primeFactors.mp hp
  have hpos : n.factorization p ≠ 0 := by
    rw [Ne, Nat.factorization_eq_zero_iff]
    exact fun h => h.elim (· hp'.1) (fun e => e.elim (· hp'.2.1) hn)
  have zero : m.factorization p = 0 := Nat.factorization_eq_zero_of_not_dvd
    (fun hpm => gone (Nat.mem_primeFactors.mpr ⟨hp'.1,hpm,hm⟩))
  rw [eq, ite_eq_left hp, ← cut _ m.primeFactors] at h
  rw [ite_eq_right gone, zero, ← cut _ n.primeFactors, inter_comm m.primeFactors] at g
  omega


theorem cost {n m : ℕ} (hn : n ≠ 0) (hm : m ≠ 0)
    (eq : n.totient = m.totient) (hodd : ¬ 2 ∣ n)
    (price : ∀ p ∈ n.primeFactors, (p - 1).factorization 2 = 1) :
    (∑ q ∈ m.primeFactors \ n.primeFactors, (q-1).factorization 2)
      ≤ (n.primeFactors \ m.primeFactors).card := by
  have h := valuation hn 2
  have g := valuation hm 2
  have absent : 2 ∉ n.primeFactors := fun h2 => hodd (Nat.mem_primeFactors.mp h2).2.1
  have pay : (if 2 ∈ m.primeFactors then 1 else 0) ≤ m.factorization 2 := by
    split
    · next h2 =>
      obtain ⟨hP,hM,_⟩ := Nat.mem_primeFactors.mp h2
      apply Nat.one_le_iff_ne_zero.mpr
      rw [Ne, Nat.factorization_eq_zero_iff]
      exact fun e => e.elim (· hP) (fun t => t.elim (· hM) hm)
    · exact Nat.zero_le _
  have d : (∑ p ∈ n.primeFactors \ m.primeFactors, (p-1).factorization 2) =
      (n.primeFactors \ m.primeFactors).card := by
    rw [sum_congr rfl (g := fun _ => 1) (fun p hp => price p (mem_sdiff.mp hp).1)]
    simp
  rw [eq, ite_eq_right absent, Nat.factorization_eq_zero_of_not_dvd hodd,
      ← cut _ m.primeFactors, d] at h
  rw [← cut _ n.primeFactors, inter_comm m.primeFactors] at g
  omega


/-- Loss when coarse valuation vectors are used, including a zero vector. -/
theorem rounding {α : Type*} (S : Finset α) (u : α → ℕ) (D : ℕ) (hd : 0 < D) :
    (∑ x ∈ S, u x) ≤ D * (∑ x ∈ S, u x / D) + S.card * (D - 1) ∧
    D * (∑ x ∈ S, u x / D) ≤ (∑ x ∈ S, u x) := by
  rw [mul_sum, ← smul_eq_mul, ← sum_const, ← sum_add_distrib]
  constructor
  · apply sum_le_sum
    intro x _
    have h := Nat.mod_add_div (u x) D
    have g := Nat.mod_lt (u x) hd
    omega
  · exact sum_le_sum fun x _ => Nat.mul_div_le _ _


theorem bits (j : ℕ) : 1 + ∑ i ∈ range j, 2^i = (2:ℝ)^j := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [sum_range_succ, ← add_assoc, ih, pow_succ, mul_two]

/-- Group a list by the cost j-i of its first entry and remaining budget i.
    L includes the empty list. U may be the largest root. -/
theorem lists (L N : ℕ → ℝ) (U : ℝ) (hU : 1 ≤ U)
    (hL : ∀ i, 0 ≤ L i)
    (count : ∀ j, L j ≤ 1 + ∑ i ∈ range j, N (j-i) * L i)
    (classes : ∀ h, 0 < h → N h ≤ U^h) (j : ℕ) :
    L j ≤ (2*U)^j := by
  induction j using Nat.strong_induction_on with
  | ind j ih =>
    calc
      L j ≤ _ := count j
      _ ≤ U^j + ∑ i ∈ range j, 2^i * U^j := by
        refine add_le_add (one_le_pow₀ hU) (sum_le_sum ?_)
        intro i hi
        have lt := mem_range.mp hi
        refine (mul_le_mul (classes (j-i) (by omega)) (ih i lt) (hL i) (pow_nonneg (zero_le_one.trans hU) _)).trans ?_
        rw [mul_pow, mul_left_comm, ← pow_add, Nat.sub_add_cancel lt.le]
      _ = _ := by
        rw [← sum_mul, mul_pow, ← bits j, add_mul, one_mul]

end Erdos.P51
