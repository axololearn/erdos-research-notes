module
public import Erdos.P461Blocks

/-! Finite identities at a divisor state. -/
@[expose] public section
namespace Erdos.P461Flow
open Finset

theorem leakage {ι κ : Type*} (I : Finset ι) (K : Finset κ)
    (rate count : κ → ℝ) (inflow : ι → κ → ℝ) (g : ι → ℝ)
    (a c h H b : ℝ)
    (base : ∑ _i ∈ I, c = a)
    (total : ∑ k ∈ K, rate k = H)
    (gap : ∑ i ∈ I, c*g i = b)
    (out : ∀ k ∈ K, rate k * count k = ∑ i ∈ I, inflow i k)
    (incoming : ∀ i ∈ I, ∑ k ∈ K, inflow i k = c*(h-g i)) :
    ∑ k ∈ K, rate k * (count k - a) = (h-H)*a-b := by
  simp only [mul_sub, sum_sub_distrib, ← sum_mul, total]
  rw [sum_congr rfl out, sum_comm, sum_congr rfl incoming]
  simp only [mul_sub, sum_sub_distrib, gap, ← sum_mul, base]
  ring

theorem variation {ι : Type*} (S : Finset ι)
    (v w grad : ι → ℝ) (c d e : ℝ)
    (h : ∀ i ∈ S, w i ≤ v i) (hi : ∀ i ∈ S, grad i ≤ c)
    (convex : ∑ i ∈ S, grad i * (w i-v i) + e ≤ d) :
    e ≤ d+c*((∑ i ∈ S, v i) - ∑ i ∈ S, w i) := by
  have bound : ∑ i ∈ S, c*(w i-v i) ≤ ∑ i ∈ S, grad i * (w i-v i) := by
    apply sum_le_sum
    intro i hi'
    exact mul_le_mul_of_nonpos_right (hi i hi') (sub_nonpos.mpr (h i hi'))
  rw [← mul_sum, sum_sub_distrib] at bound
  linarith

theorem tilt {r c u v : ℝ} (hr : 0 ≤ r) (hc : 0 < c)
    (hv : r * u = c*v) : c * |v - r| = r*|u - c| := by
  rw [← abs_of_pos hc, ← abs_mul, abs_of_pos hc, ← abs_of_nonneg hr, ← abs_mul,
    abs_of_nonneg hr, mul_sub, mul_sub, hv, mul_comm c r]

end Erdos.P461Flow
