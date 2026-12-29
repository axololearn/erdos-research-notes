module
public import Erdos.P644Plane

/-! The pair covering obstruction for a range of residues. -/
@[expose] public section
namespace Erdos.P644.Plane
open Finset

variable {X I : Type*}

/-- Bound for the second moment of a list with bounded entries.
In the induction the integer v can be negative. -/
theorem carried_squares (t : Finset X) (a : X → ℤ) (q : ℤ)
    (bounds : ∀ x ∈ t, 0 ≤ a x ∧ a x ≤ q) (v : ℤ) :
    ∑ x ∈ t, (a x)^2 ≤ q^2*v + ((∑ x ∈ t, a x) - q*v)^2 := by
  classical
  induction t using Finset.induction_on generalizing v with
  | empty =>
    simp only [sum_empty]
    have pos : 0 ≤ v*(v+1) := by
      rcases le_or_gt 0 v with h|h
      · exact mul_nonneg h (by omega)
      · exact mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    linarith only [mul_nonneg (sq_nonneg q) pos]
  | @insert x t hx ih =>
    have tx := bounds x (mem_insert_self _ _)
    have b := fun y (hy : y ∈ t) => bounds y (mem_insert_of_mem hy)
    rw [sum_insert hx, sum_insert hx]
    rcases le_total (q*v) (∑ y ∈ t, a y) with h|h
    · linarith only [ih b v, mul_nonneg (sub_nonneg.mpr h) tx.1]
    · linarith only [ih b (v-1), mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr tx.2)]

theorem bounded_squares (t : Finset X) (a : X → ℤ) (q u s : ℤ)
    (bounds : ∀ x ∈ t, 0 ≤ a x ∧ a x ≤ q)
    (sm : s ≤ q) (budget : ∑ x ∈ t, a x ≤ q*u+s) :
    ∑ x ∈ t, (a x)^2 ≤ s*(∑ x ∈ t, a x)+(q-s)*q*u := by
  rcases le_total (∑ x ∈ t, a x) (q*u) with h|h
  · have step (x : X) (hx : x ∈ t) : (a x)^2 ≤ q*a x := by
      rw [sq]
      exact mul_le_mul_of_nonneg_right (bounds x hx).2 (bounds x hx).1
    have hs := sum_le_sum step
    rw [← mul_sum] at hs
    linarith only [hs,mul_nonneg (sub_nonneg.mpr sm) (sub_nonneg.mpr h)]
  · linarith only [carried_squares t a q bounds u,
      mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr budget)]

variable [Fintype I]

/-- Rowwise energy including the diagonal. -/
theorem row_square (T : Finset X) (a : X → I → ℤ) (x : X) (q u s : ℤ)
    (bits : ∀ y i, a y i = 0 ∨ a y i = 1)
    (wt : ∑ i, a x i = q+1) (cov : ∀ y, 1 ≤ gram univ a x y)
    (sm : s ≤ q)
    (budget : ∑ y ∈ T, (gram univ a x y - 1) ≤ q*u+s) :
    ∑ y ∈ T, (gram univ a x y)^2 ≤
      (s+2) * (∑ y ∈ T, gram univ a x y) - (s+1)*T.card + (q-s)*q*u := by
  have bounds (y : X) (_hy : y ∈ T) : 0 ≤ gram univ a x y - 1 ∧
      gram univ a x y - 1 ≤ q := by
    have hi : gram univ a x y ≤ q+1 := by
      rw [← wt]
      unfold gram
      refine sum_le_sum fun i _ => ?_
      rcases bits x i with h|h <;> rcases bits y i with g|g <;> simp [h,g]
    have := cov y
    omega
  have hs := bounded_squares T (fun y => gram univ a x y-1) q u s bounds sm budget
  have shift (y : X) : (gram univ a x y - 1)^2 = (gram univ a x y)^2 - 2*gram univ a x y + 1 := by
    ring
  simp only [shift, sum_add_distrib, sum_sub_distrib, ← mul_sum, sum_const, nsmul_eq_mul] at hs
  linarith

theorem regular_gap (T : Finset X) (a : X → I → ℤ) (q u s : ℤ)
    (hq : 2 ≤ q) (hs : 1 ≤ s) (sm : s < q)
    (test : 2*s*(s+1) < q*(q+1)+q*(q-s)*u)
    (b : (Fintype.card I : ℤ) = q^2+q+1)
    (len : (T.card : ℤ) = (q^2+q+1)*u+q*s-s)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (wt : ∀ x ∈ T, ∑ i, a x i = q+1)
    (cov : ∀ x y, 1 ≤ gram univ a x y)
    (budget : ∀ x ∈ T, ∑ y ∈ T, (gram univ a x y-1) ≤ q*u+s)
    (bounded : ∀ i, (q+1)*u ≤ weight T a i ∧ weight T a i ≤ (q+1)*u+s) : False := by
  have total : ∑ i, weight T a i = (T.card : ℤ)*(q+1) := by
    unfold weight
    rw [sum_comm, sum_congr rfl wt, sum_const, nsmul_eq_mul]
  have cap (i : I) (_hi : i ∈ univ) :
      (weight T a i)^2 ≤ (2*(q+1)*u+s)*weight T a i - ((q+1)*u+s)*((q+1)*u) := by
    have g := bounded i
    linarith only [mul_nonneg (sub_nonneg.mpr g.1) (sub_nonneg.mpr g.2)]
  have dc := sum_le_sum cap
  rw [sum_sub_distrib, ← mul_sum, sum_const, nsmul_eq_mul, card_univ, b, total] at dc
  have u1 := sum_le_sum (s := T) (fun x hx =>
    row_square T a x q u s bits (wt x hx) (cov x) sm.le (budget x hx))
  simp only [sum_add_distrib, sum_sub_distrib, ← mul_sum, sum_const, nsmul_eq_mul,
    gram_total] at u1
  have extra := (energy_floor T a q u b bits wt).trans u1
  change _ ≤ (s+2) * (∑ i, (weight T a i)^2) - _ + _ at extra
  rw [total, len] at extra
  rw [len] at dc
  have pos : 0 < s*(q-1)*(q*(q+1)+q*(q-s)*u-2*s*(s+1)) :=
    mul_pos (mul_pos (by omega) (by omega)) (sub_pos.mpr test)
  linarith only [extra, pos, mul_le_mul_of_nonneg_left dc (show 0 ≤ s+1 by omega)]


/-- Retain exactly N-s zero entries in a nonnegative integer vector of mass s. -/
theorem select_zeros [Fintype X] (f : X → ℤ) (s : ℤ)
    (nn : ∀ x, 0 ≤ f x) (total : ∑ x, f x = s)
    (sz : s ≤ (Fintype.card X : ℤ)) :
    ∃ T : Finset X, (T.card : ℤ) = Fintype.card X - s ∧ ∀ x ∈ T, f x = 0 := by
  classical
  let e := univ.filter (fun x : X => ¬ f x = 0)
  have pos (x : X) (hx : x ∈ e) : 1 ≤ f x := by
    have := (mem_filter.mp hx).2
    have := nn x
    omega
  have cnt := (sum_le_sum pos).trans (sum_le_sum_of_subset_of_nonneg (subset_univ e)
    (fun x _ _ => nn x))
  rw [sum_const, nsmul_eq_mul, mul_one, total] at cnt
  have ha := card_filter_add_card_filter_not (s := univ) (fun x : X => f x = 0)
  change (univ.filter (fun x : X => f x = 0)).card + e.card = _ at ha
  rw [card_univ] at ha
  let d := ((Fintype.card X : ℤ) - s).toNat
  have ht : d ≤ (univ.filter (fun x : X => f x = 0)).card := by unfold d; omega
  obtain ⟨t, _, sub, e'⟩ := exists_subsuperset_card_eq (empty_subset _) (by simp) ht
  refine ⟨t, ?_, fun x hx => (mem_filter.mp (sub hx)).2⟩
  unfold d at e'
  omega

theorem no_cover_residues [Fintype X] (q u s : ℤ)
    (hq : 2 ≤ q) (hu : 1 ≤ u) (hs : 1 ≤ s) (sm : s < q)
    (test : 2*s*(s+1) < q*(q+1)+q*(q-s)*u)
    (b : (Fintype.card I : ℤ) = q^2+q+1)
    (n : (Fintype.card X : ℤ) = (q^2+q+1)*u+q*s) (a : X → I → ℤ)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (cols : ∀ i, weight univ a i = (q+1)*u+s)
    (cov : ∀ x y, 1 ≤ gram univ a x y) : False := by
  classical
  let f (x : X) := (∑ i, a x i) - (q+1)
  have allrows (x : X) : ∑ y, gram univ a x y = (∑ i, a x i)*((q+1)*u+s) := by
    rw [gram_sum]
    change (∑ i, a x i * weight univ a i) = _
    simp only [cols, ← sum_mul]
  have nn (x : X) : 0 ≤ f x := by
    have h := sum_le_sum (s := univ) (fun y _ => cov x y)
    rw [sum_const, nsmul_eq_mul, card_univ, n, allrows] at h
    by_contra! bad
    unfold f at bad
    have aux : ∑ i, a x i ≤ q := by omega
    have pos : 0 < (q+1)*u+s := by nlinarith
    linarith only [h, mul_le_mul_of_nonneg_right aux pos.le, hu]
  have total : ∑ x, f x = s := by
    unfold f
    rw [sum_sub_distrib, sum_comm]
    change (∑ i, weight univ a i) - ∑ _x : X, (q+1) = s
    simp only [cols, sum_const, nsmul_eq_mul, card_univ, b, n]
    ring
  have sz : s ≤ (Fintype.card X : ℤ) := by
    have pos : 0 ≤ (q^2+q+1)*u := mul_nonneg (by nlinarith) (by omega)
    nlinarith
  obtain ⟨T,ct,zero⟩ := select_zeros f s nn total sz
  have wt (x : X) (hx : x ∈ T) : ∑ i, a x i = q+1 := by
    have h := zero x hx
    unfold f at h
    omega
  refine regular_gap T a q u s hq hs sm test b (by omega) bits wt cov ?_ ?_
  · intro x hx
    have big := sum_le_sum_of_subset_of_nonneg (f := fun y => gram univ a x y - 1)
      (subset_univ T) (fun y _ _ => sub_nonneg.mpr (cov x y))
    refine big.trans ?_
    rw [sum_sub_distrib, allrows, wt x hx, sum_const, nsmul_eq_mul, card_univ, n]
    exact le_of_eq (by ring)
  · intro i
    have sub := subset_univ T
    have c : ((univ \ T).card : ℤ) = s := by
      rw [card_sdiff_of_subset sub, card_univ]
      omega
    have z := sum_sdiff (f := fun x => a x i) sub
    change _ + weight T a i = weight univ a i at z
    rw [cols] at z
    have low := sum_nonneg (s := univ \ T) (f := fun x => a x i)
      (fun x _ => by rcases bits x i with h|h <;> simp [h])
    have high := sum_le_card_nsmul (univ \ T) (fun x => a x i) 1
      (fun x _ => by rcases bits x i with h|h <;> simp [h])
    rw [nsmul_eq_mul, c, mul_one] at high
    omega

/-- The full finite statement in terms of b sets, with repetitions allowed. -/
theorem residue_transversal [Fintype X] {q u s : ℕ} (hq : 2 ≤ q) (hu : 1 ≤ u)
    (hs : 1 ≤ s) (sm : s < q) (test : 2*s*(s+1) < q*(q+1)+q*(q-s)*u)
    (b : Fintype.card I = q^2+q+1) (n : Fintype.card X = (q^2+q+1)*u+q*s)
    (A : I → Finset X) (sz : ∀ i, (A i).card = q^2*u+(q-1)*s) :
    ∃ x y : X, ∀ i, x ∈ A i ∨ y ∈ A i := by
  classical
  let a : X → I → ℤ := fun x i => if x ∈ A i then 0 else 1
  have bits (x : X) (i : I) : a x i = 0 ∨ a x i = 1 := by
    unfold a
    split <;> simp
  have cols (i : I) : weight univ a i = ((q : ℤ)+1)*u+s := by
    have indeq (x : X) : a x i = 1 - (if x ∈ A i then 1 else 0) := by
      by_cases hx : x ∈ A i <;> simp [a, hx]
    have filt : univ.filter (fun x => x ∈ A i) = A i := by ext; simp
    unfold weight
    simp only [indeq, sum_sub_distrib, sum_boole, filt, sum_const, nsmul_eq_mul, card_univ, sz, n]
    simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_sub (show 1 ≤ q by omega), Nat.cast_one]
    ring
  by_contra! fail
  have ti : 2*(s : ℤ)*(s+1) < (q : ℤ)*(q+1)+q*((q : ℤ)-s)*u := by
    have t := Int.ofNat_lt.mpr test
    simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_sub sm.le, Nat.cast_one, Nat.cast_ofNat] at t
    exact t
  apply no_cover_residues (X := X) (I := I) q u s (by omega) (by omega)
    (by omega) (by omega) ti (by exact_mod_cast b) (by exact_mod_cast n) a bits cols
  intro x y
  obtain ⟨i, hx, hy⟩ := fail x y
  have nn (j : I) (_hj : j ∈ univ) : 0 ≤ a x j * a y j := by
    rcases bits x j with h|h <;> rcases bits y j with g|g <;> simp [h,g]
  have le := single_le_sum nn (mem_univ i)
  have he : a x i * a y i = 1 := by simp [a, hx, hy]
  rw [he] at le
  exact le
end Erdos.P644.Plane
