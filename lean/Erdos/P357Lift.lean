module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Four finite estimates in the bounded-degree row argument. -/
@[expose] public section
namespace Erdos.P357Lift
open Finset

/-- Different columns j may use the same indices, but in a fixed column we use
each entry at most once as the stride varies. -/
theorem average {L N : ℕ} (J : Finset ℕ) (w e : ℕ → ℝ) (g : ℕ → ℕ → ℕ)
    (u B : ℝ) (hw : ∀ j ∈ J, 0 ≤ w j) (he : ∀ a, 0 ≤ e a)
    (hg : ∀ j ∈ J, Set.MapsTo (g j) ↑(range N) ↑(range L))
    (hi : ∀ j ∈ J, Set.InjOn (g j) ↑(range N))
    (hb : ∑ a ∈ range L, e a ≤ B)
    (step : ∀ h ∈ range N, u ≤ ∑ j ∈ J, w j * e (g j h)) :
    N * u ≤ (∑ j ∈ J, w j) * B := by
  have h := sum_le_sum step
  rw [sum_const, nsmul_eq_mul,card_range,sum_comm] at h
  refine h.trans ?_
  rw [sum_mul]
  apply sum_le_sum
  intro j hj
  rw [← mul_sum]
  apply mul_le_mul_of_nonneg_left _ (hw j hj)
  rw [← sum_image (hi j hj)]
  exact (sum_le_sum_of_subset_of_nonneg (image_subset_iff.mpr (hg j hj))
    (fun a _ _ => he a)).trans hb

theorem vanish (J : Finset ℕ) (w Q : ℕ → ℝ) (z : ℤ) (P M : ℝ)
    (hq : ∀ j ∈ J, |Q j| ≤ M)
    (hp : 0 < P) (hlt : (∑ j ∈ J, |w j|) * M < P)
    (hz : ∑ j ∈ J, w j * Q j = P*z) :
    ∑ j ∈ J, w j * Q j = 0 := by
  have b : |P * z| < P := by
    rw [← hz]
    apply lt_of_le_of_lt _ hlt
    rw [sum_mul]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    apply sum_le_sum
    intro j hj
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (hq j hj) (abs_nonneg _)
  rw [hz]
  by_cases h : z=0
  · simp [h]
  have ha : 1 ≤ |z| := by rw [abs_eq_max_neg]; omega
  have hc : (1:ℝ) ≤ |(z:ℝ)| := by exact_mod_cast ha
  rw [abs_mul, abs_of_pos hp] at b
  nlinarith

theorem deviations (S : Finset ℕ) (f Q : ℕ → ℝ) (z : ℕ → ℤ) (P : ℝ)
    (hp : 0 < P) (hq : ∀ i ∈ S, |Q i| ≤ P/2)
    (hf : ∀ i ∈ S, f i - Q i = P * z i) :
    ((S.filter fun i => z i ≠ 0).card : ℝ) * (P/2) ≤ ∑ i ∈ S, |f i| := by
  rw [← nsmul_eq_mul, ← sum_const]
  refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg (filter_subset (fun i => z i ≠ 0) S)
    (fun i _ _ => abs_nonneg (f i)))
  apply sum_le_sum
  intro i hi
  obtain ⟨a,b⟩ := mem_filter.mp hi
  have ha : 1 ≤ |z i| := by rw [abs_eq_max_neg]; omega
  have hc : (1:ℝ) ≤ |(z i : ℝ)| := by exact_mod_cast ha
  have h := abs_sub (f i) (Q i)
  rw [hf i a,abs_mul,abs_of_pos hp] at h
  nlinarith [hq i a]

theorem join (k a b x y e f H L : ℝ) (hL : 0 ≤ L) (sep : L ≤ b-a)
    (hx : x=k*a+e) (hy : y=k*b+f) (drift : |y-x| ≤ H) :
    L*|k| ≤ H + |e| + |f| := by
  have h : L*|k| ≤ |y-x+e-f| := by
    rw [show y-x+e-f = (b-a)*k by rw [hx,hy]; ring,
        abs_mul,abs_of_nonneg (hL.trans sep)]
    exact mul_le_mul_of_nonneg_right sep (abs_nonneg _)
  apply h.trans
  exact (abs_sub _ _).trans (add_le_add_left
    ((abs_add_le _ _).trans (add_le_add_left drift _)) _)

end Erdos.P357Lift
