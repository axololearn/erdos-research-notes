module
public import Erdos.P51Box
public import Mathlib.Algebra.BigOperators.Associated
public import Mathlib.Data.Nat.Choose.Factorization

/-! Prime predecessor incidences and uniform valuation budgets. -/
@[expose] public section
namespace Erdos.P51Caps
open Nat Finset

def loads (P : Finset ℕ) (r : ℕ) := P.filter fun p => r ∣ (p-1)

theorem costs {n : ℕ} (hn : n ≠ 0) (r : ℕ) :
    ∑ p ∈ n.primeFactors, (p-1).factorization r ≤ n.totient.factorization r := by
  have h := P51.valuation hn r
  by_cases hr : r ∈ n.primeFactors
  · have t := Nat.mem_primeFactors.mp hr
    have nz : n.factorization r ≠ 0 := by
      rw [Ne, Nat.factorization_eq_zero_iff]
      exact fun e => e.elim (· t.1) (fun z => z.elim (· t.2.1) hn)
    simp only [hr, ↓reduceIte] at h
    omega
  · simp only [hr, ↓reduceIte] at h
    omega

theorem incidence {n r : ℕ} (hn : n ≠ 0) (hr : r.Prime) {P : Finset ℕ}
    (hP : P ⊆ n.primeFactors) :
    (loads P r).card ≤ n.totient.factorization r := by
  have sub : loads P r ⊆ n.primeFactors := (filter_subset _ _).trans hP
  calc
    _ = ∑ _ ∈ loads P r, 1 := by simp
    _ ≤ ∑ p ∈ loads P r, (p-1).factorization r := by
      apply sum_le_sum
      intro p hp
      have dvd := (mem_filter.mp hp).2
      have pn := ((Nat.mem_primeFactors.mp (sub hp)).1.one_lt)
      have nz : (p-1).factorization r ≠ 0 := by
        rw [Ne, Nat.factorization_eq_zero_iff]
        exact fun e => e.elim (· hr) (fun z => z.elim (· dvd) (by omega))
      omega
    _ ≤ ∑ p ∈ n.primeFactors, (p-1).factorization r :=
      sum_le_sum_of_subset_of_nonneg sub (by intros; omega)
    _ ≤ _ := costs hn r

theorem few {R P : Finset ℕ} {B : ℕ}
    (h : ∀ r ∈ R, (loads P r).card ≤ B) :
    (R.biUnion (loads P)).card ≤ R.card * B := by
  exact card_biUnion_le.trans ((sum_le_sum h).trans (by simp))

theorem fact (K : ℕ) : ∏ i ∈ range K, (i+1) = K.factorial := by
  induction K with
  | zero => simp
  | succ n ih => rw [prod_range_succ, ih, Nat.factorial_succ, Nat.mul_comm]


theorem lower {P : Finset ℕ} {r K : ℕ} (hr : r.Prime)
    (hp : ∀ p ∈ P, p.Prime)
    (h : ∀ p ∈ P, r ∣ (p-1) → p ≤ K) :
    ∑ p ∈ P, (p-1).factorization r ≤ K := by
  let S := loads P r
  have hi : ∀ p ∈ S, 1 < p ∧ p ≤ K := by
    intro p ht
    obtain ⟨hm, hd⟩ := mem_filter.mp ht
    exact ⟨(hp _ hm).one_lt, h _ hm hd⟩
  have e : ∑ p ∈ P, (p-1).factorization r = ∑ p ∈ S, (p-1).factorization r := by
    symm
    apply sum_subset (filter_subset _ _)
    intro p hmem hn
    have bad : ¬ r ∣ p-1 := fun hd => hn (mem_filter.mpr ⟨hmem, hd⟩)
    rw [Nat.factorization_eq_zero_iff]
    exact Or.inr (Or.inl bad)
  calc
    _ = ∑ p ∈ S, (p-1).factorization r := e
    _ = ∑ i ∈ S.image (fun p => p-2), (i+1).factorization r := by
      rw [sum_image]
      · apply sum_congr rfl
        intro p hx
        have := hi p hx
        exact congrArg (fun j => Nat.factorization j r) (show p-1=p-2+1 by omega)
      · intro a ha b hb eq
        have := hi a ha
        have := hi b hb
        dsimp at eq
        omega
    _ ≤ ∑ i ∈ range K, (i+1).factorization r := by
      apply sum_le_sum_of_subset_of_nonneg _ (by intros; omega)
      intro i hx
      obtain ⟨p, ht, rfl⟩ := mem_image.mp hx
      have := hi p ht
      exact mem_range.mpr (by omega)
    _ = K.factorial.factorization r := by
      rw [← fact, Nat.factorization_prod_apply (by intros; omega)]
    _ ≤ K / (r-1) := Nat.factorization_factorial_le_div_pred hr K
    _ ≤ K := Nat.div_le_self _ _


theorem witness {P : Finset ℕ} {r K : ℕ} (hr : r.Prime)
    (hp : ∀ p ∈ P, p.Prime)
    (h : ∀ p ∈ P, r ∣ (p-1) → p ≤ K) :
    (∏ p ∈ P, p).totient.factorization r ≤ K := by
  have nz : (∏ p ∈ P, p) ≠ 0 := prod_ne_zero_iff.mpr fun p h => (hp _ h).ne_zero
  have supp : (∏ p ∈ P, p).primeFactors = P := by
    ext q
    rw [Nat.mem_primeFactors]
    constructor
    · intro ⟨hq,d,_⟩
      obtain ⟨p,ht,hd⟩ := (hq.prime.dvd_finsetProd_iff _).mp d
      have : q = p := (Nat.prime_dvd_prime_iff_eq hq (hp _ ht)).mp hd
      exact this.symm ▸ ht
    · intro hm
      exact ⟨hp q hm, dvd_prod_of_mem (fun i => i) hm, nz⟩
  have eq := Nat.totient_mul_prod_primeFactors (∏ p ∈ P, p)
  rw [supp, Nat.mul_comm] at eq
  have nz' : ∀ p ∈ P, p-1 ≠ 0 :=
    fun p ht => (Nat.sub_pos_of_lt (hp p ht).one_lt).ne'
  rw [mul_left_cancel₀ nz eq, Nat.factorization_prod_apply nz']
  exact lower hr hp h

end Erdos.P51Caps
