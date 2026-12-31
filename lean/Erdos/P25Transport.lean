module
public import Erdos.P25Spectrum
public import Mathlib.Data.Nat.Factorization.Basic

/-! Exact gcd obstruction on a finite common period. -/
@[expose] public section
namespace Erdos.P25Transport
open Finset
noncomputable section

def tile (w : ℕ → ℝ) (q e : ℕ) : ℝ := if q ∣ e+1 then q * w q else 0

def marked (D : Finset ℕ) (M : ℕ) := (range M).filter fun e => ∃ q ∈ D, q ∣ e+1

theorem count {M q : ℕ} (h : q ∣ M) : ((M / q : ℕ) : ℝ) * q = M := by
  exact_mod_cast Nat.div_mul_cancel h

theorem single (w : ℕ → ℝ) {M q : ℕ} (h : q ∣ M) :
    ∑ e ∈ range M, tile w q e = M * w q := by
  unfold tile
  rw [← sum_filter, sum_const, nsmul_eq_mul, Nat.card_multiples, ← mul_assoc, count h]

theorem joint (w : ℕ → ℝ) {M q r : ℕ} (hq : q ∣ M) (hr : r ∣ M) :
    ∑ e ∈ range M, tile w q e * tile w r e =
      M * (w q * w r * (Nat.gcd q r : ℝ)) := by
  have hh : ∀ e : ℕ, tile w q e * tile w r e =
         if Nat.lcm q r ∣ e+1 then (q : ℝ) * w q * (r * w r) else 0 := by
    intro e
    simp only [tile, Nat.lcm_dvd_iff]
    by_cases a : q ∣ e+1 <;> by_cases b : r ∣ e+1 <;> simp [a,b]
  have id : (Nat.gcd q r : ℝ) * Nat.lcm q r = (q : ℝ) * r :=
    by exact_mod_cast Nat.gcd_mul_lcm q r
  simp_rw [hh]
  rw [← sum_filter, sum_const, nsmul_eq_mul, Nat.card_multiples]
  have he := count (Nat.lcm_dvd hq hr)
  calc
    _ = ((M / Nat.lcm q r : ℕ) : ℝ) * ((q : ℝ) * r) * (w q * w r) := by ring
    _ = _ := by rw [← id, ← he]; ring

theorem first (w : ℕ → ℝ) (D : Finset ℕ) {M : ℕ} (h : ∀ q ∈ D, q ∣ M) :
    ∑ e ∈ range M, ∑ q ∈ D, tile w q e = M * ∑ q ∈ D, w q := by
  rw [sum_comm, mul_sum]
  exact sum_congr rfl fun q hq => single w (h q hq)

theorem second (w : ℕ → ℝ) (D : Finset ℕ) {M : ℕ} (h : ∀ q ∈ D, q ∣ M) :
    ∑ e ∈ range M, (∑ q ∈ D, tile w q e)^2 =
      M * ∑ q ∈ D, ∑ r ∈ D, w q * w r * (Nat.gcd q r : ℝ) := by
  simp only [sq, sum_mul, mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro q hq
  rw [sum_comm]
  apply sum_congr rfl
  intro r hr
  rw [← joint w (h q hq) (h r hr)]
  exact sum_congr rfl fun _ _ => mul_comm _ _

theorem onSupport (w : ℕ → ℝ) {D E : Finset ℕ} (h : D ⊆ E) (M : ℕ)
    (f : ℝ → ℝ) (hf : f 0 = 0) :
    ∑ e ∈ marked E M, f (∑ q ∈ D, tile w q e) =
      ∑ e ∈ range M, f (∑ q ∈ D, tile w q e) := by
  apply sum_subset (filter_subset _ _)
  intro e he hm
  have no : ¬ ∃ q ∈ E, q ∣ e+1 := fun hx => hm (mem_filter.mpr ⟨he, hx⟩)
  have hz : ∑ q ∈ D, tile w q e = 0 := by
    apply sum_eq_zero
    intro q hq
    exact ite_eq_right (fun hd => no ⟨q, h hq, hd⟩)
  rw [hz,hf]

theorem energy (w : ℕ → ℝ) {D E : Finset ℕ} (h : D ⊆ E)
    {M : ℕ} (hm : 0 < M) (hc : ∀ q ∈ D, q ∣ M) :
    M * (∑ q ∈ D, w q)^2 ≤
     (marked E M).card * ∑ q ∈ D, ∑ r ∈ D, w q * w r * (Nat.gcd q r : ℝ) := by
  have cs := sum_mul_sq_le_sq_mul_sq (marked E M) (fun _ => (1:ℝ))
    (fun e => ∑ q ∈ D, tile w q e)
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at cs
  have a := onSupport w h M (fun t => t) rfl
  have b := onSupport w h M (fun t => t^2) (by norm_num)
  rw [a, b, first w D hc, second w D hc] at cs
  apply le_of_mul_le_mul_left _ (show (0:ℝ) < M by positivity)
  convert cs using 1 <;> ring

end
end Erdos.P25Transport
