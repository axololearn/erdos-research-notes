module
public import Erdos.P839Pairs
public import Mathlib.Tactic.NormNum

/-! Spacing after rounding and separation of integer and half-integer phases. -/
@[expose] public section
namespace Erdos.P839.Gaps

theorem steps {a b u v : ℝ} (hl : 250 ≤ b-a) (hh : b-a ≤ 550)
    (ha : -60 ≤ u-a ∧ u-a ≤ 60) (hb : -60 ≤ v-b ∧ v-b ≤ 60) :
    0 < v-u ∧ v-u ≤ 670 := by
  constructor <;> linarith

theorem phase {i j : ℤ} {x y : ℝ}
    (hx : -61 ≤ 259 * (x - (i + 1/2 : ℝ)) ∧ 259 * (x - (i + 1/2 : ℝ)) ≤ 61)
    (hy : -61 ≤ 259 * (x - y) ∧ 259 * (x - y) ≤ 61)
    (hz : -1 ≤ 100 * (y - j) ∧ 100 * (y - j) ≤ 1) : False := by
  rcases le_or_gt j i with le|lt
  · have h : (j : ℝ) ≤ i := by exact_mod_cast le
    linarith
  · have h : (i : ℝ) + 1 ≤ j := by exact_mod_cast (show i+1 ≤ j by omega)
    linarith

end Erdos.P839.Gaps
