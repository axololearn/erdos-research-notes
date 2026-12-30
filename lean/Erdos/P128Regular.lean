module
public import Erdos.P128Local

/-! Scalar consequences of crossing two neighbourhoods and three spectral moments. -/
@[expose] public section
namespace Erdos.P128.Regular
open Finset

theorem drift {d g : ℝ} (ha : 4 / 25 ≤ d-g)
    (hc : (d+g)^2 ≤ (42/25)*g) :
    3/16 ≤ d ∧ 2752/100000 + (d-3/16)/4 ≤ g := by
  have ht : (43/100)*d - (43/200)^2 ≤ (5/4)*g := by
    linarith only [hc, sq_nonneg (d+g-43/200)]
  have hd : 3/16 ≤ d := by linarith only [ht,ha]
  exact ⟨hd, by linarith only [hd, ht]⟩

noncomputable def u : ℝ := 31/5000

theorem cap {d g n : ℝ} (ha : 4 / 25 ≤ d-g)
    (hc : (d+g)^2 ≤ (42/25)*g)
    (hm : (n*d-1)*((d-g)*(u+g)^2)+2*d*(d-u)^2 ≤ (d-2*u)*d+n*d*u^2) :
    n < 769 := by
  obtain ⟨hd,hg⟩ := drift ha hc
  by_contra! hn
  let A := (d-g)*(u+g)^2
  have hA : 4/25*(u+2752/100000)^2+(2/1000)*(d-3/16) ≤ A := by
    unfold A u
    linarith only [mul_le_mul_of_nonneg_right ha (sq_nonneg (31/5000+g)),
      sq_nonneg (g-2752/100000), hd, hg]
  have he : u^2 ≤ A := by unfold u at *; linarith only [hA, hd]
  have hn' : 769*(A-u^2) ≤ (d-2*u)-2*(d-u)^2+16/3*A := by
    apply le_of_mul_le_mul_left _ (show 0 < d by linarith only [hd])
    change (n*d-1)*A+2*d*(d-u)^2 ≤ _ at hm
    linarith only [hm, mul_nonneg (sub_nonneg.mpr hn)
      (mul_nonneg (show 0 ≤ d by linarith only [hd]) (sub_nonneg.mpr he)),
      mul_nonneg (sub_nonneg.mpr hd) (show 0 ≤ A from le_trans (sq_nonneg _) he)]
  unfold u at hn' hA
  linarith only [hd, hn', hA, sq_nonneg (d-3/16)]

theorem moments {d g m : ℝ} (ha : 4 / 25 ≤ d-g)
    (hc : (d+g)^2 ≤ (42/25)*g)
    {ι : Type*} [Fintype ι] (x : ι → ℝ)
    (he : ∀ i, -d ≤ x i)
    (hm : ((Fintype.card ι : ℝ)+m+1)*d-1 ≤ m)
    (h1 : ∑ i, x i = m*g-d)
    (h2 : ∑ i, (x i)^2 = d-d^2-m*g^2)
    (h3 : ∑ i, (x i)^3 = m*g^3-d^3) :
    (Fintype.card ι : ℝ)+m+1 < 769 := by
  apply cap ha hc
  have he' : 0 ≤ ∑ i, ((x i)^3+(d-2*u)*(x i)^2+
      (u^2-2*d*u)*x i+d*u^2) := by
    apply sum_nonneg
    intro i _
    linarith only [mul_nonneg (show 0 ≤ d+x i by linarith only [he i])
      (sq_nonneg (x i-u))]
  simp only [sum_add_distrib, ← mul_sum, h1, h2, h3, sum_const, card_univ,
    nsmul_eq_mul] at he'
  linarith only [he', mul_le_mul_of_nonneg_right hm
    (mul_nonneg (show 0 ≤ d-g by linarith only [ha]) (sq_nonneg (u+g)))]

end Erdos.P128.Regular
