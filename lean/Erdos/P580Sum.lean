module
public import Erdos.P580Charges

/-! Summation of local charges at the threshold k ≥ 31 E. -/
@[expose] public section
namespace Erdos.P580
open Finset

variable {ι α : Type}

/-- Mean loss compared with the reference value 1/2.
Small ordinary degrees are handled outside the incidence sum. -/
def loss (μ : ℚ) (S : Finset ι) (h : ι → ℚ) : ℚ :=
  let d := (S.card : ℚ)
  if μ ≤ d then (∑ x ∈ S, max 0 (1/2 - h x / (d-1))) / d else 0

private theorem one_loss {d μ M ρ h : ℚ} (hu : 1 < μ)
    (hd : μ ≤ d) (hr : ρ ≤ M) :
    2*(μ-1)*max 0 (1/2 - h / (d-1)) ≤ 2*max 0 (M/2-h) + max 0 (d-ρ) := by
  have hd' : 0 < d-1 := by linarith
  apply le_trans (mul_le_mul_of_nonneg_right
    (show 2*(μ-1) ≤ 2*(d-1) by linarith) (le_max_left _ _))
  rcases le_total (1/2-h/(d-1)) 0 with l|l
  · rw [max_eq_left l, mul_zero]
    positivity
  · rw [max_eq_right l]
    have hh : 2*(d-1)*(1/2-h/(d-1)) = d-1-2*h := by
      field_simp
    rw [hh]
    linarith only [hr,le_max_right (0:ℚ) (M/2-h),le_max_right (0:ℚ) (d-ρ)]

theorem vertex_loss {k E μ M ρ : ℚ} (hu : 1 < μ)
    (hr : ρ ≤ M) (S : Finset ι) (h : ι → ℚ)
    (hc : 2*(∑ x ∈ S, max 0 (M/2-h x)) ≤ E*k) :
    2*μ*(μ-1)*loss μ S h ≤ E*k + μ*max 0 (S.card-ρ) := by
  unfold loss
  dsimp only
  split
  next hd =>
    let d := (S.card:ℚ)
    have hp : 0 < d := by unfold d; linarith
    let z := max 0 (d-ρ)
    let L := ∑ x ∈ S, max 0 (1/2 - h x / (d-1))
    have hy : 2*(μ-1)*L ≤ E*k + d*z := by
      have hf := sum_le_sum (s := S) (fun x _ =>
        one_loss (h := h x) hu hd hr)
      rw [← mul_sum,sum_add_distrib,← mul_sum,sum_const,nsmul_eq_mul] at hf
      exact hf.trans (add_le_add_left hc _)
    have he : 0 ≤ E*k := le_trans (by positivity) hc
    have hl : μ*(E*k) ≤ d*(E*k) := mul_le_mul_of_nonneg_right hd he
    change 2*μ*(μ-1)*(L / d) ≤ E*k + μ*z
    rw [← mul_div_assoc, div_le_iff₀ hp]
    linarith only [hl,mul_le_mul_of_nonneg_left hy (show 0 ≤ μ by linarith)]
  next =>
    have he : 0 ≤ E*k := le_trans (by positivity) hc
    rw [mul_zero]
    positivity

private theorem constant {k μ : ℚ} (hk : 62 ≤ k)
    (hm : 29*k ≤ 62*μ) :
    k^2 + μ*k/2 ≤ 2*μ*(μ-1)*(4743/1624) := by
  have hm' : 28*k ≤ 62*(μ-1) := by linarith
  have hm0 : 0 ≤ μ := by linarith
  linarith only [mul_le_mul_of_nonneg_left hm' hm0,
    mul_le_mul_of_nonneg_left hm (show 0 ≤ k by linarith)]

/-- Summed ordinary and high degree bounds, together with the
permutation budget after the local estimates, are incompatible. -/
theorem no_budget {k E μ M ρ σ : ℚ} (O : Finset α) (S : α → Finset ι)
    (h : ι → ℚ) (hk : 31*E ≤ k) (ho : (O.card:ℚ) = k)
    (hs : 1 ≤ σ) (he : 2*σ ≤ E) (hm : 29*k ≤ 62*μ)
    (hr : ρ ≤ M)
    (high : ∀ y ∈ O, 2*(∑ x ∈ S y, max 0 (M/2-h x)) ≤ E*k)
    (ordinary : ∑ y ∈ O, max 0 ((S y).card-ρ) ≤ σ*k)
    (budget : 2*σ*rate*(∑ y ∈ O, (1-2*loss μ (S y) h)) ≤ σ*k) :
    False := by
  have hk' : 62 ≤ k := by linarith
  have hu : 1 < μ := by linarith
  have hu' : 0 < μ := by linarith
  have he' : 0 ≤ E := by linarith
  have hp : 0 < 2*μ*(μ-1) := by
    exact mul_pos (by positivity) (by linarith)
  have htot := sum_le_sum (s := O) (fun y hy => vertex_loss hu hr _ h (high y hy))
  rw [← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul,ho,← mul_sum] at htot
  have hl : (∑ y ∈ O, loss μ (S y) h) ≤ (4743/1624)*E := by
    apply le_of_mul_le_mul_left _ hp
    linarith only [htot,mul_le_mul_of_nonneg_left ordinary hu'.le,
      mul_le_mul_of_nonneg_left (constant hk' hm) he',
      mul_le_mul_of_nonneg_left he (show 0 ≤ μ*k by positivity)]
  rw [sum_sub_distrib,← mul_sum,sum_const,nsmul_eq_mul,ho] at budget
  unfold rate at budget
  have hs' : 0 < σ := by linarith
  linarith only [budget,mul_le_mul_of_nonneg_left hl hs'.le,
    mul_le_mul_of_nonneg_left hk hs'.le, mul_pos hs' (show 0 < E by linarith)]

end Erdos.P580
