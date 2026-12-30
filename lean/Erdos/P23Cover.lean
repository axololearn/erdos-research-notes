module
public import Erdos.P23Pairs

/-! Signed cut covers for weighted templates. -/
@[expose] public section
namespace Erdos.P23.Cover
open Finset

theorem branch {a b u v : ℝ} (P : ℝ → ℝ → ℝ → ℝ → Prop)
    (p : v * a ≥ u * b → P a b u v) (q : u * b ≥ v * a → P b a v u) :
    P a b u v ∨ P b a v u := by
  rcases le_total (u*b) (v*a) with h|h
  · exact Or.inl (p h)
  · exact Or.inr (q h)

theorem neighbor {a b x u v : ℝ} (hx : 0 ≤ x) (h : v * a ≥ u * b) :
    0 ≤ v * (a*x) - u * (b*x) := by
  simpa only [sub_mul, mul_assoc] using mul_nonneg (sub_nonneg.mpr h) hx

theorem cover {E C : Type*} (s : Finset E) (t : Finset C)
    (w : E → ℝ) (mass : C → ℝ) (uncut : C → E → ℝ) (aux : E → ℝ)
    (hw : ∀ e ∈ s, 0 ≤ w e) (hm : ∀ c ∈ t, 0 ≤ mass c)
    (hpos : 0 < ∑ c ∈ t, mass c) (ha : 0 ≤ ∑ e ∈ s, aux e * w e)
    (h : ∀ e ∈ s, 3197 * ((∑ c ∈ t, mass c * uncut c e) + aux e)
       ≤ 800 * ∑ c ∈ t, mass c) :
    ∃ c ∈ t, 3197 * (∑ e ∈ s, uncut c e * w e) ≤ 800 * ∑ e ∈ s, w e := by
  have z := Finset.sum_le_sum (s := s) (fun e he => mul_le_mul_of_nonneg_right (h e he) (hw e he))
  simp only [mul_assoc, add_mul, ← Finset.mul_sum, Finset.sum_add_distrib,
    Finset.sum_mul] at z
  by_contra! hc
  obtain ⟨i, hi, hmi⟩ : ∃ i ∈ t, 0 < mass i := by
    by_contra! hi
    exact (not_le_of_gt hpos) (Finset.sum_nonpos hi)
  have k : (∑ c ∈ t, 800 * (mass c * ∑ e ∈ s, w e)) <
      (∑ c ∈ t, 3197 * (mass c * ∑ e ∈ s, uncut c e * w e)) := by
    apply Finset.sum_lt_sum
    · intro c hc'
      linarith only [mul_le_mul_of_nonneg_left (hc c hc').le (hm c hc')]
    · exact ⟨i, hi, by linarith only [mul_lt_mul_of_pos_left (hc i hi) hmi]⟩
  simp only [← Finset.mul_sum] at k
  rw [Finset.sum_comm (s := s), Finset.sum_comm (s := s)] at z
  simp only [← Finset.mul_sum] at z
  linarith

theorem density {cost total : ℝ} (hc : 3197 * cost ≤ 800 * total)
    (hp : 2 * total ≤ 3197/10000) : cost ≤ 1/25 := by linarith

end Erdos.P23.Cover
