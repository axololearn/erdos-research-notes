module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Bounds on the transformation of a slope interval in #667. -/
@[expose] public section
namespace Erdos.P667.Digits

/-- Control of the distortion without differentiating the quotient. -/
theorem distortion {x y z Z v V : ℝ} (hx : 0 < x) (hxy : 4*x ≤ y)
    (hz : 0 < z) (hZ : Z ≤ 2*x) (hzZ : z ≤ Z)
    (hv : y ≤ v) (hs : V - v ≤ Z - z) :
    y * (Z-z) ≤ 8*x^2 * (v/z - V/Z) := by
  have hzp := lt_of_lt_of_le hz hzZ
  have cone : y/2 * (Z-z) ≤ v*Z - V*z := by
    have h1 := mul_le_mul_of_nonneg_right (show y/2 ≤ v-z by linarith)
      (sub_nonneg.mpr hzZ)
    have h2 := mul_le_mul_of_nonneg_right hs hz.le
    linarith
  have den : z * Z ≤ 4*x^2 := by
    nlinarith [mul_le_mul hzZ hZ hzp.le hzp.le]
  rw [div_sub_div _ _ hz.ne' hzp.ne', ← mul_div_assoc]
  apply (le_div_iff₀ (mul_pos hz hzp)).mpr
  have hn : 0 ≤ y * (Z-z) :=
    mul_nonneg (by linarith) (sub_nonneg.mpr hzZ)
  calc
    _ ≤ y * (Z-z) * (4*x^2) := mul_le_mul_of_nonneg_left den hn
    _ ≤ _ := by linarith [mul_le_mul_of_nonneg_left cone (sq_nonneg x)]

variable {x y z v w a b : ℝ}

/-- Integer digits viewed after coercion to reals. -/
def Target (a b z v w : ℝ) : Prop :=
  14*w ≤ 10*(a*z+b*v-1) ∧ 10*(a*z+b*v-1) ≤ 16*w

def Control (x a b : ℝ) : Prop :=
  0 ≤ b ∧ b ≤ a ∧ 3 ≤ 8*a*x ∧ (a+b)*x ≤ 3

theorem choose (hx : 0 < x) (hy : x ≤ y)
    (hz : x ≤ z) (hz2 : z ≤ 2*x) (hv : y ≤ v) (hv2 : v ≤ 2*y)
    (hw : 0 < w) (hw2 : 2*w ≤ 1)
    (hb : 0 ≤ b) (hb2 : 8*b*y ≤ 1)
    (h : Target a b z v w) : Control x a b := by
  rcases h with ⟨lo, hi⟩
  have hvb : b*v ≤ 1/4 := by nlinarith
  have hza : 3/4 ≤ a*z := by linarith
  have ha : 0 < a :=
    pos_of_mul_pos_left (by linarith : 0 < a*z) (by linarith)
  have hax : 3 ≤ 8*a*x := by nlinarith
  have hbx : b*x ≤ 1/8 := by nlinarith
  refine ⟨hb, (mul_le_mul_iff_left₀ hx).mp ?_, hax, ?_⟩
  · nlinarith
  · have := mul_nonneg hb (by linarith : 0 ≤ v)
    nlinarith

theorem band {Z V : ℝ} (hw : 0 < w)
    (h : Target a b z v w) (hc : Control x a b)
    (hz : |Z-z| ≤ x*w/50) (hv : |V-v| ≤ x*w/50) :
    w ≤ a*Z+b*V-1 ∧ a*Z+b*V-1 ≤ 2*w := by
  rcases h with ⟨lo, hi⟩
  rcases hc with ⟨hb, hba, _, hm⟩
  have ha := hb.trans hba
  have h1 := mul_le_mul_of_nonneg_left (abs_le.mp hz).1 ha
  have h2 := mul_le_mul_of_nonneg_left (abs_le.mp hz).2 ha
  have h3 := mul_le_mul_of_nonneg_left (abs_le.mp hv).1 hb
  have h4 := mul_le_mul_of_nonneg_left (abs_le.mp hv).2 hb
  have h5 := mul_le_mul_of_nonneg_right hm hw.le
  constructor <;> linarith

theorem width {Z V : ℝ} (hw : 0 < w) (hc : Control x a b)
    (hz : x*w/100 ≤ Z-z) (hv : v ≤ V) :
    w/400 ≤ (a*Z+b*V-1) - (a*z+b*v-1) := by
  rcases hc with ⟨hb, hba, hl, _⟩
  linarith [mul_le_mul_of_nonneg_left hz (hb.trans hba),
    mul_le_mul_of_nonneg_left hv hb, mul_le_mul_of_nonneg_right hl hw.le]

end Erdos.P667.Digits
