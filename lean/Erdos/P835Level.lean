module
public import Mathlib.Data.Nat.Choose.Factorization

/-! Binomial obstruction for the last nonzero difference. -/
@[expose] public section
namespace Erdos.P835.Level
open Finset

theorem carry (N P Q : ℕ) (hp : P ∣ N+1) (hpq : P ∣ Q) (hq : 0 < Q)
    (hc : Q ≤ P % Q + N % Q) : Q ∣ N + 1 := by
  have h := Nat.mod_lt N hq
  have b : P % Q ≤ P := Nat.mod_le _ _
  have e : N % Q + 1 + Q * (N / Q) = N + 1 := by
    have := Nat.mod_add_div N Q
    omega
  rw [← e] at hp ⊢
  have hp' : P ∣ N % Q + 1 := (Nat.dvd_add_left (dvd_mul_of_dvd_left hpq _)).mp hp
  have eq : N % Q + 1 = Q := by
    by_contra hne
    have hh : P ∣ Q - (N % Q + 1) := Nat.dvd_sub hpq hp'
    have := Nat.le_of_dvd (by omega : 0 < Q - (N % Q + 1)) hh
    omega
  rw [eq]
  exact dvd_add (dvd_refl _) (dvd_mul_right _ _)

theorem unit_binom (N q : ℕ) (hq : q.Prime) :
    let s := (N+1).factorization q
    ¬q ∣ Nat.choose (N + q^s) (q^s) := by
  intro s hdiv
  have h1 := hq.factorization_pos_of_dvd
    (Nat.choose_pos (Nat.le_add_left (q^s) N)).ne' hdiv
  rw [Nat.factorization_choose' hq (Nat.lt_succ_self _)] at h1
  obtain ⟨j,hj⟩ := Finset.card_pos.mp h1
  have hc := (Finset.mem_filter.mp hj).2
  have pos : 0 < q^j := Nat.pow_pos hq.pos
  by_cases h : j ≤ s
  · rw [Nat.mod_eq_zero_of_dvd (pow_dvd_pow q h)] at hc
    have := Nat.mod_lt N pos
    omega
  have hc' := carry N (q^s) (q^j) (Nat.ordProj_dvd _ _)
      (pow_dvd_pow q (by omega)) pos hc
  exact Nat.pow_succ_factorization_not_dvd (Nat.succ_ne_zero N) hq
      (dvd_trans (pow_dvd_pow q (show s+1 ≤ j by omega)) hc')

theorem full_level (q h d a : ℕ) (hq : q.Prime) (hd : d + 1 = q^a)
    (small : h+d+1 < q^(a+1))
    (zero : ∀ i : ℕ, 0 < i → i ≤ h → q ∣ Nat.choose (h+d+i) i) : h = 0 := by
  let s := (h+d+1).factorization q
  have hs : h < q^s := by
    by_contra! impossible
    exact unit_binom (h + d) q hq (zero (q^s) (Nat.pow_pos hq.pos) impossible)
  have hdv : q^s ∣ h+d+1 := Nat.ordProj_dvd _ _
  have hsa : s ≤ a := by
    by_contra! impossible
    exact (Nat.not_dvd_of_pos_of_lt (by omega) small)
      (dvd_trans (pow_dvd_pow q (show a+1 ≤ s from impossible)) hdv)
  have hda : q^s ∣ d+1 := hd.symm ▸ (pow_dvd_pow q hsa)
  have hdv' : q^s ∣ h := (Nat.dvd_add_left hda).mp (by rwa [← Nat.add_assoc])
  by_contra ne
  exact (Nat.not_dvd_of_pos_of_lt (Nat.pos_of_ne_zero ne) hs) hdv'

end Erdos.P835.Level
