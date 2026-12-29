module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Positivity
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

@[expose] public section
namespace Erdos.P835.Line

def B₂ (y : ℝ) := 35+280*y-63*y^2
def B₁ (y : ℝ) := 6-249*y+466*y^2-27*y^3
def B₀ (y : ℝ) := 14*(1+y)*y*(1-3*y)

set_option maxHeartbeats 2000000 in
theorem certificate (y : ℝ) (h₁ : 1/100 ≤ y) (h₂ : y ≤ 1337/10000) :
    0 ≤ 4*B₀ y*B₂ y-(B₁ y)^2 := by
  let x := y-1/100
  let z := 1337/10000-y
  have hx : 0 ≤ x := sub_nonneg.mpr h₁
  have hz : 0 ≤ z := sub_nonneg.mpr h₂
  have eq : (1237 : ℝ)^6 * (4*B₀ y*B₂ y-(B₁ y)^2) =
        8085621714071000000000000*z^6
      + 529427990018899620000000000*x*z^5
      + 1757002712470930498500000000*x^2*z^4
      + 2237733765635420325260000000*x^3*z^3
      + 1281243374832125721174650000*x^4*z^2
      + 279704197109818813142468200*x^5*z
      + 531631912079304261364439*x^6 := by
    unfold x z B₀ B₁ B₂
    ring
  apply nonneg_of_mul_nonneg_right _ (show (0:ℝ)<1237^6 by positivity)
  rw [eq]
  positivity

theorem quadratic (y z : ℝ) (hy : 0 ≤ y) (hb : y ≤ 1337/10000) (hz : 0 ≤ z) :
    0 ≤ B₂ y*z^2+B₁ y*z+B₀ y := by
  have h₂ : 0 < B₂ y := by
    unfold B₂
    nlinarith
  by_cases h : 1/100 ≤ y
  · apply nonneg_of_mul_nonneg_right _ (show 0<4*B₂ y by positivity)
    have hq := certificate y h hb
    nlinarith only [hq,sq_nonneg (2*B₂ y*z+B₁ y)]
  · have h₁ : 0 ≤ B₁ y := by
      unfold B₁
      have hl : 0 ≤ y^2*(466-27*y) := mul_nonneg (sq_nonneg y) (by linarith)
      linarith
    have h₀ : 0 ≤ B₀ y := by
      unfold B₀
      have : 0 ≤ 1-3*y := by linarith
      positivity
    positivity


noncomputable def L (y : ℝ) := y*(1-3*y)/(1+y)
noncomputable def A (y : ℝ) := 7*(1+y)^2/(12*(1-y)*(2-9*y))
noncomputable def Q (y τ z : ℝ) :=
  if z ≤ 0 then (1+τ)*z*(1-z)/(2+9*z)
  else z*(1-τ-2*y-(1+τ)*z)/(2-9*z)

set_option maxHeartbeats 2000000 in
theorem line (y z : ℝ) (hy : 0 ≤ y) (hb : y ≤ 1337/10000)
    (hl : -y ≤ z) (hu : z ≤ 1/6) : A y * (z-L y) ≤ Q y (1/6) z := by
  have hu₁ : 0 < 1+y := by linarith
  have hu₂ : 0 < 1-y := by linarith
  have hu₃ : 0 < 2-9*y := by linarith
  have hu₄ : 0 < 2+9*z := by linarith
  have hu₅ : 0 < 2-9*z := by linarith
  have h9 : (2:ℝ)-y*9 ≠ 0 := by linarith
  rw [← sub_nonneg]
  unfold Q
  split
  · rename_i hz
    apply nonneg_of_mul_nonneg_right _ (show 0 < 12*(1-y)*(2-9*y)*(2+9*z) by positivity)
    have e : 12*(1-y)*(2-9*y)*(2+9*z)*
        ((1+(1:ℝ)/6)*z*(1-z)/(2+9*z)-A y*(z-L y)) =
        (z+y)*(14*(1+y)*(1-3*y)+(-z)*(14*(1-y)*(2-9*y)+63*(1+y)^2)) := by
      unfold A L
      field_simp [h9]
      ring
    rw [e]
    have h₁ : 0 ≤ z+y := by linarith
    have h₂ : 0 ≤ 1-3*y := by linarith
    have h₃ : 0 ≤ -z := by linarith
    positivity
  · rename_i hz
    apply nonneg_of_mul_nonneg_right _ (show 0 < 12*(1-y)*(2-9*y)*(2-9*z) by positivity)
    convert quadratic y z hy hb (by linarith) using 1
    unfold A L B₀ B₁ B₂
    field_simp [h9]
    ring

noncomputable def w (t : ℝ) := t*(1+t)/(2-9*t)

theorem weight (t : ℝ) (hp : 0 ≤ t) (hb : t ≤ 1/6) : 0 ≤ w t ∧ w t ≤ 7/18 := by
  have hd : 0 < 2-9*t := by linarith
  unfold w
  constructor
  · positivity
  rw [div_le_iff₀ hd]
  nlinarith

theorem variation (y z τ : ℝ) :
    Q y (1/6) z - Q y τ z = (τ-1/6)*w |z| := by
  unfold Q w
  split
  · rename_i h
    rw [abs_of_nonpos h]
    ring
  · rename_i h
    rw [abs_of_pos (not_le.mp h)]
    ring

theorem lower (y z a τ : ℝ) (ha : 0 ≤ a) (ht : τ-1/6 ≤ 3*a/14)
    (hy : 0 ≤ y) (hb : y ≤ 1337/10000)
    (hl : -y ≤ z) (hu : z ≤ 1/6) :
    A y * (z-L y) - a/12 ≤ Q y τ z := by
  obtain ⟨hw,hw'⟩ := weight |z| (abs_nonneg _) (abs_le.mpr ⟨by linarith,hu⟩)
  have he := mul_le_mul ht hw' hw (show 0 ≤ 3*a/14 by positivity)
  linarith only [variation y z τ,line y z hy hb hl hu,he]

theorem slope (y : ℝ) (hy : 0 ≤ y) (hb : y ≤ 1337/10000) : 7/24 ≤ A y := by
  have h₁ : 0 < 1-y := by linarith
  have h₂ : 0 < 2-9*y := by linarith
  unfold A
  rw [le_div_iff₀ (by positivity)]
  nlinarith

open Finset

theorem total {ι : Type*} (S : Finset ι) (z : ι → ℝ)
    (hn : S.Nonempty) (y a τ : ℝ) (ha : 0 < a) (ht : τ-1/6 ≤ 3*a/14)
    (hy : 0 ≤ y) (hb : y ≤ 1337/10000)
    (hl : ∀ i ∈ S, -y ≤ z i) (hu : ∀ i ∈ S, z i ≤ 1/6)
    (hμ : S.card * (L y + a) ≤ ∑ i ∈ S, z i) :
    0 < ∑ i ∈ S, Q y τ (z i) := by
  apply lt_of_lt_of_le _ (sum_le_sum (fun i hi => lower y (z i) a τ ha.le ht hy hb
    (hl i hi) (hu i hi)))
  rw [sum_sub_distrib,← mul_sum,sum_sub_distrib,sum_const,sum_const,nsmul_eq_mul,nsmul_eq_mul]
  have hp := slope y hy hb
  have hcard : 0 < (S.card:ℝ) := Nat.cast_pos.mpr (card_pos.mpr hn)
  have hpa : 0 < (S.card:ℝ)*a := by positivity
  have hq := mul_le_mul_of_nonneg_left hμ (show 0 ≤ A y by linarith)
  linarith only [mul_le_mul_of_nonneg_right hp hpa.le,hq,hpa]


theorem upper (y μ : ℝ) (hy : 0 ≤ y) (hz : y ≤ 1)
    (hm : -1/6 ≤ μ) (hl : L y < μ)
    (h₁ : 0 ≤ 1/4 - (5/6)*y - 2*(1-y)*μ)
    (h₂ : 0 ≤ 1/6 - y/2 + y^2 - (5/3)*μ) :
    y < 1337/10000 := by
  have hy' : y ≤ 1/2 := by
    nlinarith only [h₁,mul_nonneg (show 0 ≤ 1-y by linarith) (show 0 ≤ μ+1/6 by linarith)]
  have he : (1+y)*L y = y*(1-3*y) := by
    unfold L
    rw [mul_div_cancel₀ _ (by linarith)]
  have hya : y < 1/6 := by
    by_contra! hh
    have e : 0 < 1/4-(5/6)*y-2*(1-y)*L y := by
      nlinarith only [h₁, mul_pos (show 0 < 1-y by linarith) (sub_pos.mpr hl)]
    have hp : 3-25*y+36*y^2 < 0 := by nlinarith
    have hc : 0 < (1-2*y)*(3-25*y+36*y^2) := by
      have hu := mul_pos (show 0 < 12*(1+y) by linarith) e
      linarith only [hu,congrArg (fun t : ℝ => (1-y)*t) he]
    exact (not_lt.mpr (mul_nonpos_of_nonneg_of_nonpos (by linarith) hp.le)) hc
  by_contra! hh
  have hp : 0 < 1/6-y/2+y^2-(5/3)*L y := by linarith
  have hx : 0 < 1/6-2*y+(11/2)*y^2+y^3 := by
    have hu := mul_pos (show 0 < 1+y by linarith) hp
    linarith only [hu,he]
  have hn := mul_nonpos_of_nonneg_of_nonpos
    (show 0 ≤ y-1337/10000 by linarith) (show y-1/6 ≤ 0 by linarith)
  have hw := mul_nonpos_of_nonpos_of_nonneg hn
    (show 0 ≤ y+1337/10000+1/6+11/2 by linarith)
  linarith only [hx,hw,hh,hya]

theorem offset (y a : ℝ) (ha : 0 < a) (hb : a ≤ 1/9)
    (hy : 0 ≤ y) (hu : y ≤ 1337/10000) :
    a ≤ 2*a*(1-y)/((1+y+a)*(1+y)) := by
  rw [le_div_iff₀ (by positivity)]
  have h : (1+y+a)*(1+y) ≤ 2*(1-y) := by
    have ht := mul_le_mul
      (show 1+y+a ≤ (1:ℝ)+1337/10000+1/9 by linarith)
      (show 1+y ≤ (1:ℝ)+1337/10000 by linarith) (by positivity) (by norm_num)
    linarith
  linarith only [mul_le_mul_of_nonneg_left h ha.le]


theorem link {ι : Type*} (S : Finset ι) (z : ι → ℝ)
    (hn : S.Nonempty) (y a τ : ℝ) (ha : 0 < a) (hab : a ≤ 1/9)
    (ht : τ-1/6 ≤ 3*a/14) (hz : y ≤ 1)
    (hl : ∀ i ∈ S, -y ≤ z i) (hu : ∀ i ∈ S, z i ≤ 1/6)
    (μ : ℝ) (hμ : ∑ i ∈ S, z i = S.card * μ)
    (hm : -1/6 ≤ μ) (h0 : L y + 2*a*(1-y)/((1+y+a)*(1+y)) ≤ μ)
    (h₁ : 0 ≤ 1/4 - (5/6)*y - 2*(1-y)*μ)
    (h₂ : 0 ≤ 1/6 - y/2 + y^2 - (5/3)*μ) :
    0 < ∑ i ∈ S, Q y τ (z i) := by
  by_cases h : y < 0
  · apply sum_pos _ hn
    intro i hi
    have hp : 0 < z i := by linarith [hl i hi]
    have hb : 0 < 2-9*z i := by linarith [hu i hi]
    have he : 0 < 1-τ-2*y-(1+τ)*z i := by
      have htt : τ ≤ 1/5 := by linarith
      have hw := mul_le_mul (show 1+τ ≤ (1:ℝ)+1/5 by linarith)
        (hu i hi) hp.le (by norm_num)
      linarith
    rw [Q, ite_eq_right (not_le.mpr hp)]
    positivity
  have hy := le_of_not_gt h
  by_cases he : y = 1
  · rw [he] at h₁
    norm_num at h₁
  have hf : 0 < 1-y := sub_pos.mpr (lt_of_le_of_ne hz he)
  have hll : L y < μ := by
    have hp : 0 < 2*a*(1-y)/((1+y+a)*(1+y)) := by positivity
    linarith
  have hb := (upper y μ hy hz hm hll h₁ h₂).le
  apply total S z hn y a τ ha ht hy hb hl hu
  rw [hμ]
  exact mul_le_mul_of_nonneg_left (by linarith [offset y a ha hab hy hb]) (Nat.cast_nonneg _)


noncomputable def major (y z : ℝ) :=
  if z ≤ 0 then (0:ℝ) else 1-(y+z)/(1+z)

theorem charge (y z τ : ℝ) :
    Q y τ z = w |z| * (2*major y z-(1+τ)) := by
  unfold Q major w
  split
  · rename_i h
    rw [abs_of_nonpos h]
    ring
  · rename_i h
    rw [abs_of_pos (not_le.mp h)]
    have hu : 0 < 1+z := by linarith
    rw [show 2*(1-(y+z)/(1+z))-(1+τ) =
      (1-τ-2*y-(1+τ)*z)/(1+z) by field_simp; ring]
    rw [div_mul_div_comm]
    field_simp

theorem core {ι : Type*} (S : Finset ι) (y z : ι → ℝ)
    (t τ : ℝ) (hp : 0 ≤ t) (hb : t ≤ 1/6)
    (he : ∀ i ∈ S, |z i| = t)
    (hm : 0 < t → 2*(∑ i ∈ S, major (y i) (z i)) ≤ S.card * (1+τ)) :
    (∑ i ∈ S, Q (y i) τ (z i)) ≤ 0 := by
  have eq : (∑ i ∈ S, Q (y i) τ (z i)) =
      w t * (2*(∑ i ∈ S, major (y i) (z i))- S.card * (1+τ)) := by
    rw [mul_sum,← nsmul_eq_mul,← sum_const,← sum_sub_distrib,mul_sum]
    apply sum_congr rfl
    intro i hi
    rw [charge,he i hi]
  rw [eq]
  rcases hp.eq_or_lt with h|h
  · rw [← h]
    simp [w]
  exact mul_nonpos_of_nonneg_of_nonpos (weight t hp hb).1 (sub_nonpos.mpr (hm h))

end Erdos.P835.Line
