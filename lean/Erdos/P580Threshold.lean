module
public import Erdos.P580Sum

/-! Conditional threshold for weighted terminal incidences. -/
@[expose] public section
namespace Erdos.P580
open Finset

/-- The rank estimates after reducing the unmarked neighbours to their
smallest feasible number. The last alternative is used at load two. -/
def RankBound (k d h w f : ℚ) : Prop :=
  w ≤ f ∨ (h ≤ d-1 ∧
     (w * (h/(d-1) + h/(d-1)*(1-h/(d-1))/2) ≤ f ∨
      ∃ q : ℚ, 0 ≤ q ∧ q ≤ 1 ∧
        q*(k-1) = (1-q)*((d-1)*(1-h/(d-1))-1) ∧
        w*(h/(d-1) + (1-h/(d-1))*q + q^2) ≤ f))

private theorem rank {k d h w f : ℚ} (hk : 62 ≤ k)
    (hm : 29*k ≤ 62*d) (hd : d ≤ k) (hh : 0 ≤ h) (hw : 0 ≤ w)
    (hb : RankBound k d h w f) :
    w * (rate * (1-2*max 0 (1/2-h/(d-1)))) ≤ f := by
  have hp : 0 < d-1 := by linarith
  have eq : 1-2*max 0 (1/2-h/(d-1)) = min 1 (2*(h/(d-1))) := by
    rcases le_total (1/2-h/(d-1)) 0 with l|l
    · rw [max_eq_left l,min_eq_left (by linarith)]
      ring
    · rw [max_eq_right l,min_eq_right (by linarith)]
      ring
  rw [eq]
  rcases hb with hb|⟨h1,h2⟩
  · refine le_trans ?_ hb
    have hu := min_le_left (1:ℚ) (2*(h/(d-1)))
    apply mul_le_of_le_one_right hw
    unfold rate
    linarith
  · have ht : h/(d-1) ≤ 1 := (div_le_iff₀ hp).mpr (by linarith)
    rcases h2 with h2|⟨q,hq,hq',eq',h2⟩
    · exact (mul_le_mul_of_nonneg_left (three (by positivity) ht) hw).trans h2
    · exact (mul_le_mul_of_nonneg_left
        (two hk (by linarith) (by linarith) ht hq hq' eq') hw).trans h2

variable {α ι γ : Type}

private theorem ordinary_bound {k μ σ c : ℚ}
    (hk : 62 ≤ k) (hs : 1 ≤ σ) (hm : 29*k ≤ 62*μ)
    (S : Finset ι) (h : ι → ℚ) (T : Finset γ) (w : γ → ℚ) (f : ι → γ → ℚ)
    (hw : ∀ z ∈ T, 0 ≤ w z) (hx : 2*σ ≤ ∑ z ∈ T, w z)
    (hh : ∀ x ∈ S, 0 ≤ h x) (hd : (S.card:ℚ) ≤ k)
    (hc : (S.card:ℚ) < μ → 2*σ ≤ c)
    (hr : μ ≤ (S.card:ℚ) →
      (∑ x ∈ S, ∑ z ∈ T, f x z) ≤ S.card*c ∧
      ∀ x ∈ S, ∀ z ∈ T, RankBound k S.card (h x) (w z) (f x z)) :
    2*σ*rate*(1-2*loss μ S h) ≤ c := by
  unfold loss
  dsimp only
  split
  next hl =>
    obtain ⟨upper,bounds⟩ := hr hl
    have hp : 0 < (S.card:ℚ)-1 := by linarith
    have hd' : 0 < (S.card:ℚ) := by linarith
    let L (x : ι) := max 0 (1/2-h x / (S.card-1))
    have p : ∀ x ∈ S, 2*σ*rate*(1-2*L x) ≤ ∑ z ∈ T, f x z := by
      intro x hsx
      have ll : L x ≤ 1/2 := max_le (by norm_num)
        (sub_le_self _ (div_nonneg (hh x hsx) hp.le))
      have hlow : 0 ≤ rate*(1-2*L x) :=
        mul_nonneg (by unfold rate; norm_num) (by linarith)
      rw [mul_assoc]
      apply le_trans (mul_le_mul_of_nonneg_right hx hlow)
      rw [sum_mul]
      exact sum_le_sum fun z hz =>
        rank hk (by linarith) hd (hh x hsx) (hw z hz) (bounds x hsx z hz)
    have zz := (sum_le_sum p).trans upper
    rw [← mul_sum,sum_sub_distrib,sum_const,nsmul_eq_mul,← mul_sum] at zz
    change 2*σ*rate*(1-2*((∑ x ∈ S, L x) / S.card)) ≤ c
    field_simp
    linarith only [zz]
  next hn =>
    have hb := hc (lt_of_not_ge hn)
    unfold rate
    linarith

/-- This statement takes only the degree bounds, payment budget, and rank
estimates for the terminal incidences as input. It makes no assertion that
a graph omitting the tree produces these data. -/
theorem threshold {k E μ M ρ σ : ℚ} (O : Finset α) (S : α → Finset ι)
    (h : ι → ℚ) (T : Finset γ) (w : γ → ℚ) (f : α → ι → γ → ℚ) (c : α → ℚ)
    (hk : 31*E ≤ k) (ho : (O.card:ℚ) = k)
    (hs : 1 ≤ σ) (he : 2*σ ≤ E) (hm : 29*k ≤ 62*μ)
    (hr : ρ ≤ M)
    (high : ∀ y ∈ O, 2*(∑ x ∈ S y, max 0 (M/2-h x)) ≤ E*k)
    (ordinary : ∑ y ∈ O, max 0 ((S y).card-ρ) ≤ σ*k)
    (hw : ∀ z ∈ T, 0 ≤ w z) (hx : 2*σ ≤ ∑ z ∈ T, w z)
    (hh : ∀ x, 0 ≤ h x) (hd : ∀ y ∈ O, ((S y).card:ℚ) ≤ k)
    (small : ∀ y ∈ O, ((S y).card:ℚ) < μ → 2*σ ≤ c y)
    (large : ∀ y ∈ O, μ ≤ ((S y).card:ℚ) →
      (∑ x ∈ S y, ∑ z ∈ T, f y x z) ≤ (S y).card*c y ∧
      ∀ x ∈ S y, ∀ z ∈ T, RankBound k (S y).card (h x) (w z) (f y x z))
    (budget : (∑ y ∈ O, c y) ≤ σ*k) : False := by
  apply no_budget O S h hk ho hs he hm hr high ordinary
  rw [mul_sum]
  apply le_trans _ budget
  exact sum_le_sum fun y hy => ordinary_bound (by linarith) hs hm (S y) h T w
    (f y) hw hx (fun x _ => hh x) (hd y hy) (small y hy) (large y hy)

end Erdos.P580
