module
public import Erdos.P25Rank

/-! Two-color step under the Harris inequality for every partition. -/
@[expose] public section
namespace Erdos.P25Branch
open Finset

variable {I X : Type*} [DecidableEq I] [Fintype I]
def miss (s : Finset I) (i : I) : ℝ := if i ∈ s then 0 else 1
def emptyColor (s t : Finset I) : ℝ := ∏ i ∈ t, miss s i

theorem color (s t : Finset I) (h : Disjoint s t) :
    ∑ c ∈ (univ : Finset I).powerset,
        emptyColor s c * emptyColor t (univ \ c) =
    (2:ℝ)^((univ : Finset I) \ (s ∪ t)).card := by
  unfold emptyColor
  rw [← prod_add]
  have he : ((univ : Finset I) \ (s ∪ t)) = univ.filter (fun i => i ∉ s ∪ t) := by
    ext i
    simp
  conv_rhs =>
    rw [he, ← prod_const, prod_filter]
  apply prod_congr rfl
  intro i _
  by_cases a : i ∈ s
  · simp [miss, a, disjoint_left.mp h a]
  by_cases b : i ∈ t
  · simp [miss, a, b]
  simp [a,b,miss]
  norm_num

omit [Fintype I] in
theorem pos (s t : Finset I) : 0 ≤ emptyColor s t := by
  apply prod_nonneg
  intro i _
  unfold miss
  split <;> simp

def both (s t : Finset I) :=
  ∑ c ∈ (univ : Finset I).powerset, emptyColor s c * emptyColor t (univ \ c)

theorem row {k : ℕ} (s t : Finset I) (hs : s.card ≤ k) (ht : t.card ≤ k) :
    (2:ℝ)^Fintype.card I ≤ (2:ℝ)^(k+k)*both s t +
     (2:ℝ)^Fintype.card I * ∑ i ∈ s, (if i ∈ t then (1:ℝ) else 0) := by
  have hn : 0 ≤ both s t :=
    sum_nonneg fun _ _ => mul_nonneg (pos _ _) (pos _ _)
  by_cases h : Disjoint s t
  · apply le_add_of_le_of_nonneg _ (by positivity)
    unfold both
    rw [color s t h, ← pow_add]
    apply pow_le_pow_right₀ (by norm_num)
    have eq := card_sdiff_add_card_eq_card (subset_univ (s ∪ t))
    rw [card_univ] at eq
    have := card_union_le s t
    omega
  obtain ⟨i,a,b⟩ := not_disjoint_iff.mp h
  apply le_add_of_nonneg_of_le (by positivity)
  have l := single_le_sum (s:=s) (f:=fun j => if j ∈ t then (1:ℝ) else 0)
    (fun _ _ => by split <;> simp) a
  simp only [b, ↓reduceIte] at l
  exact le_mul_of_one_le_right (by positivity) l

omit [Fintype I] in
theorem price (s : Finset I) (S : Finset X) (L : X → Finset I) (w : X → ℝ)
    {δ : ℝ} (small : ∀ i, ∑ y ∈ S, w y * (if i ∈ L y then (1:ℝ) else 0) ≤ δ) :
    ∑ y ∈ S, w y * (∑ i ∈ s, if i ∈ L y then (1:ℝ) else 0) ≤ s.card * δ := by
  simp only [mul_sum]
  rw [sum_comm]
  convert sum_le_sum (s:=s) (fun i _ => small i) using 1
  simp

theorem sumColor (S : Finset X) (L : X → Finset I) (w : X → ℝ)
    {u : ℝ} (harris : ∀ c : Finset I,
      (∑ x ∈ S, w x * emptyColor (L x) c) *
      (∑ y ∈ S, w y * emptyColor (L y) (univ \ c)) ≤ u) :
    ∑ x ∈ S, ∑ y ∈ S, w x * w y * both (L x) (L y) ≤
    (2:ℝ)^Fintype.card I * u := by
  unfold both
  simp only [mul_sum]
  conv_lhs =>
    arg 2
    ext x
    rw [sum_comm]
  rw [sum_comm]
  have h := sum_le_sum (s:=(univ : Finset I).powerset) (fun i _ => harris i)
  simp only [sum_const, nsmul_eq_mul, card_powerset, card_univ, Nat.cast_pow,
    Nat.cast_ofNat] at h
  refine le_trans ?_ h
  apply sum_le_sum
  intro c _
  rw [sum_mul]
  apply sum_le_sum
  intro x _
  rw [mul_sum]
  apply sum_le_sum
  intro y _
  exact le_of_eq (by ring)

theorem branch (S : Finset X) (L : X → Finset I) (w : X → ℝ)
    (k : ℕ) (wk : ∀ x ∈ S, (L x).card ≤ k)
    (hw : ∀ x, 0 ≤ w x) (mass : ∑ x ∈ S, w x ≤ 1)
    {u δ : ℝ} (hd : 0 ≤ δ)
    (small : ∀ i, ∑ y ∈ S, w y * (if i ∈ L y then (1:ℝ) else 0) ≤ δ)
    (harris : ∀ c : Finset I, (∑ x ∈ S, w x * emptyColor (L x) c) *
      (∑ y ∈ S, w y * emptyColor (L y) (univ \ c)) ≤ u) :
    (∑ x ∈ S, w x)^2 ≤ (2:ℝ)^(k+k) * u + k * δ := by
  let D := (2:ℝ)^Fintype.card I
  let B := (2:ℝ)^(k+k)
  let A (x y : X) := ∑ i ∈ L x, if i ∈ L y then (1:ℝ) else 0
  have hD : 0 < D := by unfold D; positivity
  have hB : 0 ≤ B := by unfold B; positivity
  have hp : ∑ x ∈ S, ∑ y ∈ S, w x * w y * A x y ≤ k * δ := by
    calc
      _ ≤ ∑ x ∈ S, w x * (k * δ) := by
        apply sum_le_sum
        intro x hx
        simp only [mul_assoc, ← mul_sum]
        apply mul_le_mul_of_nonneg_left _ (hw x)
        exact (price (L x) S L w small).trans
          (mul_le_mul_of_nonneg_right (by exact_mod_cast wk x hx) hd)
      _ ≤ k * δ := by
        rw [← sum_mul]
        exact mul_le_of_le_one_left (by positivity) mass
  apply le_of_mul_le_mul_left _ hD
  calc
    _ = ∑ x ∈ S, ∑ y ∈ S, D * (w x * w y) := by
      simp only [← mul_sum, ← sum_mul, sq]
    _ ≤ ∑ x ∈ S, ∑ y ∈ S,
        (B * (w x * w y * both (L x) (L y)) + D * (w x * w y * A x y)) := by
      apply sum_le_sum
      intro x hx
      apply sum_le_sum
      intro y hy
      have r : D ≤ B * both (L x) (L y) + D * A x y := row _ _ (wk x hx) (wk y hy)
      exact (mul_le_mul_of_nonneg_right r (mul_nonneg (hw x) (hw y))).trans_eq (by ring)
    _ ≤ B * (D*u) + D * (k*δ) := by
      simp only [sum_add_distrib, ← mul_sum]
      exact add_le_add (mul_le_mul_of_nonneg_left (sumColor S L w harris) hB)
        (mul_le_mul_of_nonneg_left hp hD.le)
    _ = D * (2^(k+k) * u + k * δ) := by unfold B; ring

end Erdos.P25Branch
