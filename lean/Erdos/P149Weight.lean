module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum

/-! Comparing the Peng–Wu inequality to the path-switch criterion. -/
@[expose] public section
namespace Erdos.P149Weight

variable {C B q a t x : ℝ}

/-- The unshifted variable x is the open degree in the conflict graph. -/
theorem compare (hC : B+1 < C) (h : x ≤ B) (ht : 0 ≤ t) (ht' : t < 1)
    (hbudget : C+B-1/3-t*(C-1-B) ≤ 6*q+2*a) :
    0 < 3*q + a - 1/3 - x ∧
    (1-t)/(3*q + a - 1/3 - x) ≤ 2*(1/(C-1-x)) := by
  have hp : 0 < C-1-x := by linarith
  have hl : (1-t)*(C-1-x) ≤ 2*(3*q+a-1/3-x) := by
    linarith only [hbudget, h, mul_nonneg ht (sub_nonneg.mpr h)]
  have hq : 0 < 3*q+a-1/3-x := by
    linarith only [hl, mul_pos (sub_pos.mpr ht') hp]
  refine ⟨hq, ?_⟩
  rw [← mul_div_assoc, mul_one, div_le_div_iff₀ hq hp]
  exact hl

theorem clique {V : Type*} (S : Finset V) (d : V → ℝ)
    (hC : B+1 < C) (h : ∀ e ∈ S, d e ≤ B)
    (ht : 0 ≤ t) (ht' : t < 1)
    (hbudget : C+B-1/3-t*(C-1-B) ≤ 6*q+2*a)
    (hPW : ∑ e ∈ S, (1/(C-1-d e)) ≤ 1) :
    ∑ e ∈ S, (1-t)/(3*q+a-1/3-d e) ≤ 2 := by
  calc
    _ ≤ ∑ e ∈ S, 2*(1/(C-1-d e)) := Finset.sum_le_sum
      fun e he => (compare hC (h e he) ht ht' hbudget).2
    _ ≤ 2 := by rw [← Finset.mul_sum]; linarith

theorem shift (hb : 0 < B) (ha : 2*q+1 ≤ x)
    (h : x ≤ B) (hp : 0 < 3*q+1-1/3-x) :
    1/(B+1) ≤ (1-1/(B+1))/(3*q+1-1/3-x) := by
  have h1 : 0 < B+1 := by linarith only [hb]
  rw [div_le_div_iff₀ h1 hp, sub_mul, div_mul_cancel₀ _ h1.ne']
  linarith

theorem six : (90:ℝ)+60-1/3-0*(90-1-60) ≤ 6*25+2*0 := by norm_num
theorem seven : (245/2:ℝ)+84-1/3-(1/85)*(245/2-1-84) ≤ 6*34+2*1 := by norm_num
theorem eight : (160:ℝ)+112-1/3-(1/113)*(160-1-112) ≤ 6*45+2*1 := by norm_num
theorem cover : 13*(3/20:ℝ) < 2 ∧ (84/85:ℝ)*(10*(3/20)+4*(3/23)) < 2 := by norm_num

end Erdos.P149Weight
