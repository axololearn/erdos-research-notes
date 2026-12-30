module
public import Mathlib.NumberTheory.ArithmeticFunction.Moebius
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Tactic.Linarith

/-! Inversion over multiples and the exact mass equations of the one-position model. -/
@[expose] public section
namespace Erdos.P461
open Finset ArithmeticFunction
open scoped ArithmeticFunction.Moebius ArithmeticFunction.zeta
noncomputable section

def inv (N : ℕ) (F : ℕ → ℝ) (m : ℕ) : ℝ :=
  ∑ v ∈ Icc 1 N, if m ∣ v then (μ (v/m) : ℝ) * F v else 0

theorem column {d v N : ℕ} (hd : 0 < d) (hv : v ∈ Icc 1 N) :
    (∑ m ∈ Icc 1 N with d ∣ m ∧ m ∣ v, (μ (v/m) : ℝ)) =
      if v = d then 1 else 0 := by
  obtain ⟨vp,vn⟩ := mem_Icc.mp hv
  have nz : v ≠ 0 := by omega
  by_cases h : d ∣ v
  · have hdv : v/d ≠ 0 := by
      intro e
      have := Nat.div_mul_cancel h
      rw [e,zero_mul] at this
      omega
    calc
      _ = ∑ k ∈ (v/d).divisors, (μ k : ℝ) := by
        apply sum_bij (fun m _ => v/m)
        · intro m hm
          obtain ⟨_,dm,mv⟩ := mem_filter.mp hm
          refine Nat.mem_divisors.mpr ⟨(Nat.dvd_div_iff_mul_dvd h).mpr ?_,hdv⟩
          exact (show d * (v/m) ∣ m * (v/m) from Nat.mul_dvd_mul_right dm _).trans
            (by rw [Nat.mul_div_cancel' mv])
        · intro m hm k hk eq
          rw [← Nat.div_div_self (mem_filter.mp hm).2.2 nz, eq,
            Nat.div_div_self (mem_filter.mp hk).2.2 nz]
        · intro k hk
          have kv : k ∣ v := (Nat.mem_divisors.mp hk).1.trans (Nat.div_dvd_of_dvd h)
          have dk : d ∣ v/k := (Nat.dvd_div_iff_mul_dvd kv).mpr
            (by rw [Nat.mul_comm]; exact (Nat.dvd_div_iff_mul_dvd h).mp (Nat.mem_divisors.mp hk).1)
          refine ⟨v/k, mem_filter.mpr ⟨mem_Icc.mpr ⟨?_, (Nat.div_le_self v k).trans vn⟩,
            dk,Nat.div_dvd_of_dvd kv⟩, Nat.div_div_self kv nz⟩
          exact Nat.div_pos (Nat.le_of_dvd vp kv) (Nat.pos_of_dvd_of_pos kv vp)
        · intro m hm
          rfl
      _ = _ := by
        simp_rw [← ArithmeticFunction.intCoe_apply, ← ArithmeticFunction.coe_mul_zeta_apply,
          ArithmeticFunction.coe_moebius_mul_coe_zeta, ArithmeticFunction.one_apply,
          Nat.div_eq_iff_eq_mul_left hd h, one_mul]
  · rw [ite_eq_right (show v ≠ d by rintro rfl; exact h (dvd_refl _))]
    apply sum_eq_zero
    intro m hm
    exact (h ((mem_filter.mp hm).2.1.trans (mem_filter.mp hm).2.2)).elim

theorem over_multiples {d N : ℕ} (F : ℕ → ℝ) (hd : 0 < d) (le : d ≤ N) :
    (∑ m ∈ Icc 1 N with d ∣ m, inv N F m) = F d := by
  unfold inv
  rw [sum_comm]
  calc
    _ = ∑ v ∈ Icc 1 N, (if v = d then (1:ℝ) else 0) * F v := by
      refine sum_congr rfl ?_
      intro v hv
      rw [← column hd hv, sum_mul, ← filter_filter]
      exact (sum_filter _ _).symm
    _ = _ := by simp [ite_mul, mem_Icc.mpr ⟨hd,le⟩]

end

theorem mixture {d N : ℕ} (P : ℕ → ℝ) (θ : ℝ) (hd : 0 < d) (le : d ≤ N) :
    θ * P d + (∑ m ∈ Icc 1 N with d ∣ m,
      inv N (fun v => 1/(v:ℝ)-θ*P v) m) = 1/(d:ℝ) := by
  rw [over_multiples _ hd le]
  exact add_sub_cancel _ _


theorem to_factors {m N : ℕ} (F : ℕ → ℝ) (hm : 0 < m) :
    inv N F m =
      ∑ k ∈ Icc 1 (N/m), (μ k : ℝ) * F (m*k) := by
  unfold inv
  rw [← sum_filter]
  symm
  refine sum_bij (fun k _ => m*k) ?_ ?_ ?_ ?_
  · intro k hk
    obtain ⟨hp,he⟩ := mem_Icc.mp hk
    exact mem_filter.mpr ⟨mem_Icc.mpr ⟨Nat.mul_pos hm hp, by
      rw [Nat.mul_comm]; exact (Nat.le_div_iff_mul_le hm).mp he⟩, dvd_mul_right _ _⟩
  · intro i _ k _ eq
    exact Nat.eq_of_mul_eq_mul_left hm eq
  · intro v hv
    obtain ⟨hs,dv⟩ := mem_filter.mp hv
    obtain ⟨hp,he⟩ := mem_Icc.mp hs
    refine ⟨v/m, mem_Icc.mpr ⟨Nat.div_pos (Nat.le_of_dvd hp dv) hm,
      Nat.div_le_div_right he⟩, ?_⟩
    exact Nat.mul_div_cancel' dv
  · intro k _
    simp [Nat.mul_div_cancel_left _ hm]

theorem sign_bound {r b : ℝ} (h : -1 < r ∧ r < 1) (hb : 0 < b) :
    0 < b * (1-r) ∧ b * (1-r) < 2*b := by
  exact ⟨mul_pos hb (by linarith), by
    rw [mul_comm (2:ℝ)]
    exact mul_lt_mul_of_pos_left (by linarith) hb⟩

theorem headroom {z u : ℝ} (hz : 0 < z)
    (h : z < 7/6 ∧ u ≤ 3/4 ∨ z*u ≤ 1/2) : z*u < 1 := by
  rcases h with h | h
  · have t := mul_le_mul_of_nonneg_left h.2 hz.le
    linarith [h.1]
  · linarith


theorem factorial_test (z k : ℕ) :
    z.descFactorial k ≤ z.descFactorial (k+1) + (if z = k then k.factorial else 0) := by
  rw [Nat.descFactorial_succ]
  rcases lt_trichotomy z k with h | h | h
  · rw [Nat.descFactorial_eq_zero_iff_lt.mpr h]
    exact Nat.zero_le _
  · subst z
    simp [Nat.descFactorial_self]
  · have t := Nat.mul_le_mul_right (z.descFactorial k) (show 1 ≤ z-k by omega)
    rw [one_mul] at t
    exact t.trans (Nat.le_add_right _ _)

theorem normalization {N : ℕ} (P : ℕ → ℝ) (θ : ℝ) (hp : P 1 = 1)
    (hN : 0 < N) : θ + (∑ m ∈ Icc 1 N, inv N (fun v => 1/(v:ℝ)-θ*P v) m) = 1 := by
  simpa [hp] using mixture (d := 1) P θ (by decide) hN

end Erdos.P461
