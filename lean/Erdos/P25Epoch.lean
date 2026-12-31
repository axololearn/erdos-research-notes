module
public import Erdos.P25Select

/-! Selection among equal colors, composition of kernels, and collision charge. -/
@[expose] public section
namespace Erdos.P25Epoch
open Finset

theorem margin {z : ℝ} (hz : 0 < z) : 1-2*z < (1-z)^2 := by
  nlinarith only [sq_pos_of_pos hz]

theorem coloring {a m r w : ℝ} (a0 : 0 < a) (m0 : 0 < m)
    (h : a * m ≤ r) (cap : w*r ≤ 1) :
    w ≤ 1/(a*m) := by
  rw [le_div_iff₀ (mul_pos a0 m0)]
  rcases le_total 0 w with hw|hw
  · exact (mul_le_mul_of_nonneg_left h hw).trans cap
  · exact (mul_nonpos_of_nonpos_of_nonneg hw (mul_pos a0 m0).le).trans zero_le_one

/-- The next bound is uniform in the outgoing color.
The current kernel need not factor into its two marginals. -/
theorem backward {I J : Type*} (s : Finset I) (t : Finset J)
    (kernel : I → J → ℝ) (next : J → ℝ) (refMass : I → ℝ)
    {cost rest : ℝ} (r : 0 ≤ rest) (hnext : ∀ j ∈ t, next j ≤ rest)
    (hpos : ∀ i ∈ s, ∀ j ∈ t, 0 ≤ kernel i j)
    (hk : ∀ i ∈ s, ∑ j ∈ t, kernel i j ≤ cost * refMass i) :
    ∑ i ∈ s, ∑ j ∈ t, kernel i j * next j ≤ (cost * ∑ i ∈ s, refMass i) * rest := by
  rw [mul_sum, sum_mul]
  apply sum_le_sum
  intro i hi
  apply le_trans _ (mul_le_mul_of_nonneg_right (hk i hi) r)
  rw [sum_mul]
  exact sum_le_sum (fun j hj => mul_le_mul_of_nonneg_left (hnext j hj) (hpos i hi j hj))

theorem lift {q d u : ℕ} (hd : 0 < d) (small : d ≤ q) :
    ∃ n, q ≤ n ∧ n < 2*q ∧ n % d = u % d := by
  refine ⟨q+(u+d-q%d)%d, by omega, ?_, ?_⟩
  · have := Nat.mod_lt (u+d-q%d) hd
    omega
  · have ht := Nat.mod_lt q hd
    rw [Nat.add_mod, Nat.mod_mod, Nat.add_mod_mod, Nat.add_sub_of_le (show q%d ≤ u+d by omega)]
    simp

theorem zero {q n v d : ℕ} (dq : d ∣ q) (dn : d ∣ n) (eq : v%q = n%q) :
    d ∣ v := by
  rw [Nat.dvd_iff_mod_eq_zero, ← Nat.mod_mod_of_dvd v dq, eq,
      Nat.mod_mod_of_dvd n dq, Nat.mod_eq_zero_of_dvd dn]

theorem charge (Q N : Finset ℕ) (n : ℕ → ℕ) (w : ℕ → ℝ) (C : ℝ) (K : ℕ)
    (c0 : 0 ≤ C) (maps : ∀ q ∈ Q, n q ∈ N)
    (pos : ∀ q ∈ Q, 0 < q) (bounds : ∀ q ∈ Q, q ≤ n q ∧ n q < 2*q)
    (few : ∀ b ∈ N, (Q.filter fun q => n q = b).card ≤ K)
    (wt : ∀ q ∈ Q, w q ≤ C / q) :
    ∑ q ∈ Q, w q ≤ (2*C*K) * ∑ b ∈ N, 1/(b:ℝ) := by
  have hq : ∀ q ∈ Q, w q ≤ (2*C) * (1/(n q:ℝ)) := by
    intro q h
    apply le_trans (wt q h)
    have qp : (0:ℝ) < q := by exact_mod_cast pos q h
    have v := bounds q h
    have np : (0:ℝ) < n q := by exact_mod_cast lt_of_lt_of_le (pos q h) v.1
    have val : (n q : ℝ) ≤ 2*q := by exact_mod_cast v.2.le
    field_simp
    nlinarith [mul_le_mul_of_nonneg_left val c0]
  apply le_trans (sum_le_sum hq)
  rw [← sum_fiberwise_of_maps_to maps (fun q => 2*C*(1/(n q:ℝ))), mul_sum]
  apply sum_le_sum
  intro b hb
  calc
    _ = ∑ _q ∈ Q.filter (fun q => n q = b), 2*C*(1/(b:ℝ)) := by
      exact sum_congr rfl (fun q h => by rw [(mem_filter.mp h).2])
    _ ≤ _ := by
      rw [sum_const, nsmul_eq_mul, mul_right_comm (2*C) (K:ℝ), mul_comm _ (K:ℝ)]
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast few b hb) (by positivity)

end Erdos.P25Epoch
