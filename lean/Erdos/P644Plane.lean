module
public import Erdos.P644

/-! A residue obstruction for b = q²+q+1 blocks. No plane is assumed.
    The separate q = 2 equality case is treated in Erdos.P644. -/
@[expose] public section
open Finset

namespace Erdos.P644.Plane
variable {X I : Type*} [Fintype I]

def weight (s : Finset X) (a : X → I → ℤ) (i : I) : ℤ := ∑ x ∈ s, a x i

theorem row_bound (v : I → ℤ) (i : I) (q u : ℤ)
    (b : (Fintype.card I : ℤ) = q^2+q+1) (h : ∑ j, v j = (q+1)*v i) :
    (v i)^2 + (2*u+1)*(q*v i) - (q^2+q)*(u*(u+1)) ≤ ∑ j, (v j)^2 := by
  classical
  have hl := sum_le_sum (s := univ.erase i) (fun j _ => int_parabola (v j) u)
  have he : ((univ.erase i).card : ℤ) = q^2+q := by
    have hi := card_pos.mpr (show (univ : Finset I).Nonempty from ⟨i, mem_univ _⟩)
    rw [card_erase_of_mem (mem_univ i), card_univ]
    rw [card_univ] at hi
    omega
  rw [sum_sub_distrib, ← mul_sum, sum_const, nsmul_eq_mul, he,
    sum_erase_eq_sub (mem_univ i), sum_erase_eq_sub (mem_univ i), h] at hl
  linarith

theorem energy_floor (s : Finset X) (a : X → I → ℤ) (q u : ℤ)
    (b : (Fintype.card I : ℤ) = q^2+q+1)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (wt : ∀ x ∈ s, ∑ i, a x i = q+1) :
    (∑ i, (weight s a i)^2) + (2*u+1)*(q * ∑ i, weight s a i) -
      (q^2+q+1)*((q^2+q)*(u*(u+1))) ≤
    ∑ x ∈ s, ∑ y ∈ s, (gram univ a x y)^2 := by
  let p := gram s (fun i x => a x i)
  have diag (i : I) : p i i = weight s a i := by
    unfold p gram weight
    refine sum_congr rfl fun x _ => ?_
    rw [← sq, bit_sq (bits x i)]
  have row (i : I) : ∑ j, p i j = (q+1)*p i i := by
    unfold p
    rw [gram_sum]
    change (∑ x ∈ s, a x i * ∑ j, a x j) = (q+1) * p i i
    rw [diag]
    unfold weight
    rw [mul_sum]
    refine sum_congr rfl fun x hx => ?_
    rw [wt x hx, mul_comm]
  have aux := sum_le_sum (s := univ) (fun i _ => row_bound (p i) i q u b (row i))
  simp only [diag, sum_sub_distrib, sum_add_distrib, ← mul_sum, sum_const, card_univ,
    nsmul_eq_mul, b] at aux
  rw [gram_squares]
  change _ ≤ ∑ i, ∑ j, (p i j)^2
  linarith only [aux]

theorem energy_ceil (s : Finset X) (a : X → I → ℤ) (q : ℤ)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (wt : ∀ x ∈ s, ∑ i, a x i = q+1)
    (cov : ∀ x y, 1 ≤ gram univ a x y) :
    ∑ x ∈ s, ∑ y ∈ s, (gram univ a x y)^2 ≤
      (q+2)*(∑ i, (weight s a i)^2) - (s.card : ℤ)*(s.card*(q+1)) := by
  have le (x : X) (hx : x ∈ s) (y : X) (_ : y ∈ s) :
      (gram univ a x y)^2 ≤ (q+2)*gram univ a x y - (q+1) := by
    have hi : gram univ a x y ≤ q+1 := by
      rw [← wt x hx]
      unfold gram
      refine sum_le_sum fun i _ => ?_
      rcases bits x i with h|h <;> rcases bits y i with g|g <;> simp [h,g]
    nlinarith [mul_nonneg (sub_nonneg.mpr (cov x y)) (sub_nonneg.mpr hi)]
  have z := sum_le_sum (s := s) fun x hx => sum_le_sum (le x hx)
  simp only [sum_sub_distrib, ← mul_sum, sum_const, nsmul_eq_mul, gram_total] at z
  exact z

theorem no_small_slack (s : Finset X) (a : X → I → ℤ) (e : X) (q u : ℤ)
    (hq : 3 ≤ q) (b : (Fintype.card I : ℤ) = q^2+q+1)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (wt : ∀ x ∈ s, ∑ i, a x i = q+1)
    (exc : ∑ i, a e i = q+2)
    (cols : ∀ i, weight s a i = (q+1)*u+1-a e i)
    (sz : (s.card : ℤ) = (q^2+q+1)*u+q-1)
    (cov : ∀ x y, 1 ≤ gram univ a x y) : False := by
  have sqd (i : I) : (weight s a i)^2 = ((q+1)*u+1)^2 - (2*(q+1)*u+1)*a e i := by
    rw [cols]
    rcases bits e i with h|h <;> rw [h] <;> ring
  have aux := (energy_floor s a q u b bits wt).trans (energy_ceil s a q bits wt cov)
  simp only [sqd] at aux
  simp only [cols, sum_sub_distrib, sum_const, card_univ, nsmul_eq_mul,
    ← mul_sum, exc, sz, b] at aux
  have gap : 0 < (q+1)*(q-1)*(q-2) :=
    mul_pos (mul_pos (by omega) (by omega)) (by omega)
  linarith only [aux,gap]


/-- Even with repetitions no such b columns can cover every pair of rows. -/
theorem no_cover_aux [Fintype X] (q u : ℤ) (hq : 3 ≤ q) (hu : 1 ≤ u)
    (b : (Fintype.card I : ℤ) = q^2+q+1)
    (n : (Fintype.card X : ℤ) = (q^2+q+1)*u+q) (a : X → I → ℤ)
    (bits : ∀ x i, a x i = 0 ∨ a x i = 1)
    (cols : ∀ i, weight univ a i = (q+1)*u+1)
    (cover : ∀ x y, 1 ≤ gram univ a x y) : False := by
  classical
  let f (x : X) := (∑ i, a x i) - (q+1)
  have nn (x : X) : 0 ≤ f x := by
    have h := sum_le_sum (s := univ) (fun y _ => cover x y)
    rw [sum_const, nsmul_eq_mul, card_univ, n, gram_sum] at h
    change _ ≤ ∑ i, a x i * weight univ a i at h
    simp only [cols, ← sum_mul] at h
    by_contra! bad
    unfold f at bad
    have aux : ∑ i, a x i ≤ q := by omega
    have pos : 0 < (q+1)*u+1 := by nlinarith
    have h' := mul_le_mul_of_nonneg_right aux pos.le
    linarith only [h,h', hu]
  have total : ∑ x, f x = 1 := by
    unfold f
    rw [sum_sub_distrib, sum_comm]
    change (∑ i, weight univ a i) - ∑ _x : X, (q+1) = 1
    simp only [cols, sum_const, nsmul_eq_mul, card_univ, b, n]
    ring
  obtain ⟨e, he, hn⟩ := exists_ne_zero_of_sum_ne_zero (show ∑ x, f x ≠ 0 by omega)
  have fe : f e = 1 := by
    have h := single_le_sum (s := univ) (fun x _ => nn x) he
    have := nn e
    omega
  have rest : ∑ x ∈ univ.erase e, f x = 0 := by
    rw [sum_erase_eq_sub he, total, fe, sub_self]
  refine no_small_slack (univ.erase e) a e q u hq b bits ?_ ?_ ?_ ?_ cover
  · intro x hx
    have h := (sum_eq_zero_iff_of_nonneg (s := univ.erase e) (fun y _ => nn y)).mp rest x hx
    unfold f at h
    omega
  · unfold f at fe
    omega
  · intro i
    unfold weight
    rw [sum_erase_eq_sub he]
    exact congrArg (fun z => z - a e i) (cols i)
  · have hp : 0 < Fintype.card X := by
      have := card_pos.mpr (show (univ : Finset X).Nonempty from ⟨e, he⟩)
      rwa [card_univ] at this
    rw [card_erase_of_mem he, card_univ]
    omega

/-- The covering obstruction is valid for every integer q ≥ 2. -/
theorem two_point [Fintype X] {q u : ℕ} (hq : 2 ≤ q) (hu : 1 ≤ u)
    (b : Fintype.card I = q^2+q+1) (n : Fintype.card X = (q^2+q+1)*u+q)
    (A : I → Finset X) (sz : ∀ i, (A i).card = q^2*u+q-1) :
    ∃ x y : X, ∀ i, x ∈ A i ∨ y ∈ A i := by
  classical
  by_cases h : q = 2
  · subst q
    norm_num at b n sz
    let e := Fintype.equivFinOfCardEq b
    obtain ⟨x,y,hxy⟩ := seven_residue_one hu n (fun i => A (e.symm i))
      (fun i => by have := sz (e.symm i); omega)
    refine ⟨x,y,fun i => ?_⟩
    simpa using hxy (e i)
  let a : X → I → ℤ := fun x i => if x ∈ A i then 0 else 1
  have bits (x : X) (i : I) : a x i = 0 ∨ a x i = 1 := by
    unfold a
    split <;> simp
  have cols (i : I) : weight univ a i = ((q : ℤ)+1)*u+1 := by
    have indeq (x : X) : a x i = 1 - (if x ∈ A i then 1 else 0) := by
      by_cases hx : x ∈ A i <;> simp [a, hx]
    have filt : univ.filter (fun x => x ∈ A i) = A i := by ext; simp
    unfold weight
    simp only [indeq, sum_sub_distrib, sum_boole, filt, sum_const, nsmul_eq_mul, card_univ, sz, n]
    rw [Nat.cast_sub (show 1 ≤ q^2*u+q by omega)]
    push_cast
    ring
  by_contra! fail
  apply no_cover_aux (X := X) (I := I) q u (by omega) (by omega)
    (by exact_mod_cast b) (by exact_mod_cast n) a bits cols
  intro x y
  obtain ⟨i, hx, hy⟩ := fail x y
  have nn (j : I) (_hj : j ∈ univ) : 0 ≤ a x j * a y j := by
    rcases bits x j with h|h <;> rcases bits y j with g|g <;> simp [h,g]
  have le := single_le_sum nn (mem_univ i)
  have he : a x i * a y i = 1 := by simp [a, hx, hy]
  rw [he] at le
  exact le
end Erdos.P644.Plane
