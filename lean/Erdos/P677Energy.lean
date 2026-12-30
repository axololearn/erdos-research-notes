module
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Simultaneous energy bounds in the excess grid from the two integer contact inequalities. -/
@[expose] public section
noncomputable section
namespace Erdos.P677Energy
open Finset
variable {ι : Type*}

theorem side (s : Finset ι) (z : ι → ℝ) (small : Prop) (hs : s.Nonempty)
    {T : ℝ} (ht : 2 ≤ T) (hz : small → ∀ i ∈ s, z i ≤ 1)
    (bound : ∀ r : ι → ℕ, (∑ i ∈ s, (r i:ℝ)^2) ≤ s.card*T^2 →
       (small → ∀ i ∈ s, (r i:ℝ) ≤ T^2) →
       (∑ i ∈ s, (r i:ℝ)*z i) ≤ 2*s.card) :
    (∑ i ∈ s, (max (z i) 0)^2)*T^2 ≤ 16*s.card := by
  let d (i : ι) := max (z i) 0
  have hd (i : ι) : 0 ≤ d i := le_max_right _ _
  have hc : (0:ℝ) < s.card := by exact_mod_cast card_pos.mpr hs
  have ht' : 0 < T := by linarith
  let σ := Real.sqrt ((∑ i ∈ s, (d i)^2)/s.card)
  have hs0 : 0 ≤ σ := Real.sqrt_nonneg _
  have eq : (∑ i ∈ s, (d i)^2) = σ^2*s.card := by
    unfold σ
    rw [Real.sq_sqrt (by positivity), div_mul_cancel₀ _ hc.ne']
  change (∑ i ∈ s, (d i)^2) * T^2 ≤ _
  rw [eq]
  suffices goal : σ*T ≤ 4 by
    have hh := (sq_le_sq₀ (mul_nonneg hs0 ht'.le) (by norm_num : (0:ℝ) ≤ 4)).mpr goal
    linarith only [mul_le_mul_of_nonneg_right hh hc.le]
  by_contra! big
  have hp : 0 < σ := pos_of_mul_pos_left (show 0 < σ*T by linarith) ht'.le
  let r (i : ι) := ⌊T*d i/σ⌋₊
  have up (i : ι) : (r i:ℝ)*σ ≤ T*d i :=
    (le_div_iff₀ hp).mp (Nat.floor_le (div_nonneg (mul_nonneg ht'.le (hd i)) hp.le))
  have budget : (∑ i ∈ s, (r i:ℝ)^2) ≤ s.card*T^2 := by
    apply le_of_mul_le_mul_right _ (sq_pos_of_pos hp)
    calc
      _ = ∑ i ∈ s, ((r i:ℝ)*σ)^2 := by simp_rw [mul_pow, sum_mul]
      _ ≤ ∑ i ∈ s, (T*d i)^2 := sum_le_sum fun i _ =>
        (sq_le_sq₀ (by positivity) (mul_nonneg ht'.le (hd i))).mpr (up i)
      _ = _ := by simp_rw [mul_pow, ← mul_sum, eq]; ring
  have cap : small → ∀ i ∈ s, (r i:ℝ) ≤ T^2 := by
    intro sm i hi
    have hu : d i ≤ 1 := max_le (hz sm i hi) (by norm_num)
    apply le_of_mul_le_mul_right _ hp
    have e := mul_le_mul_of_nonneg_left hu ht'.le
    linarith [up i,mul_lt_mul_of_pos_left big ht']
  have low : ∀ i, (2*σ*((r i:ℝ)*z i)) ≥ (2*T-1)*(d i)^2-σ^2 := by
    intro i
    have hl : T*d i < ((r i:ℝ)+1)*σ :=
      (div_lt_iff₀ hp).mp (Nat.lt_floor_add_one _)
    have hv : (r i:ℝ)*z i = r i*d i := by
      rcases le_total 0 (z i) with h|h
      · simp [d,max_eq_left h]
      · simp [r,d,max_eq_right h]
    rw [hv]
    linarith only [mul_le_mul_of_nonneg_right hl.le (hd i),sq_nonneg (d i-σ)]
  have all := sum_le_sum (s:=s) (fun i _ => low i)
  rw [sum_sub_distrib, ← mul_sum, ← mul_sum, eq, sum_const, nsmul_eq_mul] at all
  have hb := mul_le_mul_of_nonneg_left (bound r budget cap) (show 0 ≤ 2*σ by positivity)
  have hm : 2 < (T-1)*σ := by linarith [mul_le_mul_of_nonneg_right ht hp.le]
  linarith only [all,hb,mul_lt_mul_of_pos_right hm (mul_pos hp hc)]

theorem normalized (s : Finset ι) (z : ι → ℝ) (hs : s.Nonempty)
    {T : ℝ} (ht : 2 ≤ T) (hz : ∀ i ∈ s, -1 ≤ z i)
    (upper : ∀ r : ι → ℕ, (∑ i ∈ s, (r i:ℝ)^2) ≤ s.card*T^2 →
        (∑ i ∈ s, (r i:ℝ)*z i) ≤ 2*s.card)
    (lower : ∀ r : ι → ℕ, (∑ i ∈ s, (r i:ℝ)^2) ≤ s.card*T^2 →
        (∀ i ∈ s, (r i:ℝ) ≤ T^2) →
        (∑ i ∈ s, (r i:ℝ)*(-z i)) ≤ 2*s.card) :
    (∑ i ∈ s, (z i)^2)*T^2 ≤ 32*s.card := by
  have p := side s z False hs ht (by simp) (fun r h _ => upper r h)
  have n := side s (fun i => -z i) True hs ht
    (fun _ i hi => by linarith [hz i hi]) (fun r h e => lower r h (e trivial))
  have e : ∀ i, z i ^2 = (max (z i) 0)^2 + (max (-z i) 0)^2 := by
    intro i
    rcases le_total (z i) 0 with h|h
    · simp [max_eq_right h, max_eq_left (neg_nonneg.mpr h)]
    · simp [max_eq_left h, max_eq_right (neg_nonpos.mpr h)]
  simp_rw [e,sum_add_distrib]
  linarith

theorem energy (s : Finset ι) (w : ι → ℝ) {k X T : ℝ} (hk : 0 < k) (hx : 0 < X)
    (ht : 2 ≤ T) (hc : (s.card:ℝ) = k^2) (eq : X = 128*k^2*T^2)
    (hw : ∀ i ∈ s, 0 ≤ w i)
    (upper : ∀ r : ι → ℕ, (∑ i ∈ s, (r i:ℝ)^2) ≤ k^2*T^2 →
        (∑ i ∈ s, (r i:ℝ)*(w i-X/k)) ≤ 2*k*X)
    (lower : ∀ r : ι → ℕ, (∑ i ∈ s, (r i:ℝ)^2) ≤ k^2*T^2 →
        (∀ i ∈ s, (r i:ℝ) ≤ T^2) →
        (∑ i ∈ s, (r i:ℝ)*(X/k-w i)) ≤ 2*k*X) :
    (∑ i ∈ s, (w i-X/k)^2) ≤ 4096*k^2*X := by
  have hs : s.Nonempty := card_pos.mp (by
    have hp : (0:ℝ) < s.card := by rw [hc]; positivity
    exact_mod_cast hp)
  let z (i : ι) := (k/X)*(w i-X/k)
  have hp : 0 < k/X := by positivity
  have e : 2*(s.card:ℝ) = (k/X)*(2*k*X) := by rw [hc]; field_simp
  have h := normalized s z hs ht
    (by
      intro i hi
      have hm := mul_le_mul_of_nonneg_left (hw i hi) hp.le
      have hu : (k/X)*(X/k) = 1 := by field_simp
      unfold z
      linarith)
    (by
      intro r hr
      rw [hc] at hr
      rw [e]
      refine le_trans ?_ (mul_le_mul_of_nonneg_left (upper r hr) hp.le)
      rw [mul_sum]
      apply le_of_eq
      exact sum_congr rfl fun i _ => by unfold z; ring)
    (by
      intro r hr hm
      rw [hc] at hr
      rw [e]
      refine le_trans ?_ (mul_le_mul_of_nonneg_left (lower r hr hm) hp.le)
      rw [mul_sum]
      apply le_of_eq
      exact sum_congr rfl fun i _ => by unfold z; ring)
  have e' : (k/X)^2*T^2*(128*X) = 1 := by
    rw [div_pow]
    field_simp
    linarith
  rw [hc] at h
  unfold z at h
  simp_rw [mul_pow, ← mul_sum] at h
  rw [← one_mul (∑ i ∈ s, (w i-X/k)^2), ← e']
  linarith only [mul_le_mul_of_nonneg_right h (by positivity : 0 ≤ 128*X)]

/-- If the same rational number has two integral denominators then their gcd suffices. -/
theorem denominator {a b : ℤ} {x y t : ℚ}
    (hx : (a:ℚ)*t = x) (hy : (b:ℚ)*t = y)
    {c d : ℤ} (hc : x = c) (hd : y = d) :
    ∃ z : ℤ, (a.gcd b:ℚ)*t = z := by
  refine ⟨a.gcdA b*c+a.gcdB b*d,?_⟩
  have e := congrArg (fun z : ℤ => (z:ℚ)) (Int.gcd_eq_gcd_ab a b)
  push_cast at e ⊢
  rw [e]
  rw [← hc,← hd,← hx,← hy]
  ring


theorem box_upper {k T B L R D N J : ℝ} (hk : 0 < k) (ht : 2 ≤ T)
    (hb : 40*k*T^2 ≤ B) (hd : D ≤ 3*k*T) (hn : N ≤ k^2*T) (hn' : 0 ≤ N)
    (hg : k^2/2 ≤ L-N) (hr : R ≤ k^2*T^2) (he : R=J+N) :
    (B+4*D+5*k)*R < B*L+(B+4*D)*J := by
  have ht' : 0 < T := by linarith
  have h₁ := mul_le_mul hb hg (by positivity) (by linarith [show 0 < 40*k*T^2 by positivity])
  have h₂ := mul_le_mul hd hn hn' (by positivity)
  have h₃ := mul_le_mul_of_nonneg_left hr hk.le
  rw [he] at h₃ ⊢
  linarith only [h₁,h₂,h₃,show 0 < k^3*T^2 by positivity]

theorem box_lower {k T B R N : ℝ} (hk : 0 < k) (ht : 2 ≤ T)
    (hb : 40*k*T^2 ≤ B) (hr : R ≤ k^2*T) (hg : k^2/2 ≤ N-R) :
    (B+6*k*T)*R < B*N-8*k^3*T^2 := by
  have ht' : 0 < T := by linarith
  have h₁ := mul_le_mul hb hg (by positivity) (by linarith [show 0 < 40*k*T^2 by positivity])
  have h₂ := mul_le_mul_of_nonneg_left hr (by positivity : 0 ≤ k*T)
  linarith only [h₁,h₂,show 0 < k^3*T^2 by positivity]

end Erdos.P677Energy
