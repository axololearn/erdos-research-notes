module
public import Erdos.P25Cubes

/-! Weighted sensitivity by charged squares of commuting resamplings. -/
@[expose] public section
namespace Erdos.P25Rank
open Finset

variable {X I : Type*}

/-- Each resampling is a permutation. A strictly earlier label survives
every shift outside its certificate, in both directions. -/
structure Scheme (X I : Type*) where
  move : I → X ≃ X
  commute : ∀ i k x, move i (move k x) = move k (move i x)
  rank : X → ℕ
  paid : X → I → Bool
  same : ∀ x y, rank x = rank y → paid x = paid y
  out : ∀ x i, rank x < rank (move i x) → paid x i = true
  back : ∀ x i, rank (move i x) < rank x → paid (move i x) i = true
  w : I → ℝ
  pos : ∀ i, 0 ≤ w i

namespace Scheme
variable (s : Scheme X I)

noncomputable def e (x : X) (i : I) : ℝ :=
  if s.rank (s.move i x) < s.rank x then s.w i else 0

noncomputable def c (x : X) (i : I) : ℝ :=
  if s.paid x i then s.w i else 0

noncomputable def charge (x : X) (i k : I) : ℝ :=
  s.c x i * (s.c x k + s.e x k)

theorem en (x : X) (i : I) : 0 ≤ s.e x i := by
  unfold e
  split
  · exact s.pos _
  · exact le_rfl

theorem cn (x : X) (i : I) : 0 ≤ s.c x i := by
  unfold c
  split
  · exact s.pos _
  · exact le_rfl

theorem pn (x : X) (i k : I) : 0 ≤ s.charge x i k :=
  mul_nonneg (s.cn x i) (add_nonneg (s.cn x k) (s.en x k))

theorem square (x : X) (i k : I) :
    s.e x i * s.e x k ≤ s.charge (s.move i x) i k + s.charge (s.move k x) k i := by
  by_cases hi : s.rank (s.move i x) < s.rank x
  · by_cases hk : s.rank (s.move k x) < s.rank x
    · have hci : s.c (s.move i x) i = s.w i := ite_eq_left (s.back x i hi)
      have hck : s.c (s.move k x) k = s.w k := ite_eq_left (s.back x k hk)
      have ei : s.e x i = s.w i := ite_eq_left hi
      have ek : s.e x k = s.w k := ite_eq_left hk
      rw [ei, ek]
      by_cases chi : s.paid (s.move i x) k = true
      · refine le_add_of_le_of_nonneg ?_ (s.pn ..)
        rw [charge, hci, show s.c (s.move i x) k = s.w k from ite_eq_left chi]
        exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (s.en ..)) (s.pos _)
      by_cases chk : s.paid (s.move k x) i = true
      · refine le_add_of_nonneg_of_le (s.pn ..) ?_
        rw [charge, hck, show s.c (s.move k x) i = s.w i from ite_eq_left chk, mul_comm (s.w i)]
        exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (s.en ..)) (s.pos _)
      have hy := not_lt.mp (mt (s.out _ _) chi)
      have hz := not_lt.mp (mt (s.out _ _) chk)
      rw [s.commute i k x] at hz
      have ne : s.rank (s.move i x) ≠ s.rank (s.move k x) := by
        intro he
        exact chi (by rw [s.same _ _ he]; exact s.back x k hk)
      rcases ne.lt_or_gt with lt | gt
      · refine le_add_of_nonneg_of_le (s.pn ..) ?_
        have eiz : s.e (s.move k x) i = s.w i := ite_eq_left
          (by rw [s.commute i k x]; exact hy.trans_lt lt)
        rw [charge, hck, eiz, mul_comm (s.w i)]
        exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (s.cn ..)) (s.pos _)
      · refine le_add_of_le_of_nonneg ?_ (s.pn ..)
        rw [charge, hci, show s.e (s.move i x) k = s.w k from ite_eq_left (hz.trans_lt gt)]
        exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (s.cn ..)) (s.pos _)
    · rw [show s.e x k = 0 from ite_eq_right hk, mul_zero]
      exact add_nonneg (s.pn ..) (s.pn ..)
  · rw [show s.e x i = 0 from ite_eq_right hi, zero_mul]
    exact add_nonneg (s.pn ..) (s.pn ..)

variable [Fintype I] [Fintype X]

noncomputable def down (x : X) := ∑ i, s.e x i
noncomputable def bill (x : X) := ∑ i, s.c x i

omit [Fintype I] in
theorem cost (i k : I) :
    ∑ x, s.e x i * s.e x k ≤
      (∑ x, s.charge x i k) + ∑ x, s.charge x k i := by
  have h := sum_le_sum (s := (univ : Finset X)) (fun x _ => s.square x i k)
  rw [sum_add_distrib] at h
  exact h.trans_eq (congrArg₂ (· + ·)
    (Equiv.sum_comp (s.move i) (fun y => s.charge y i k))
    (Equiv.sum_comp (s.move k) (fun y => s.charge y k i)))

theorem matrix :
    ∑ x, (s.down x)^2 ≤ 2 * ∑ x, s.bill x * (s.bill x + s.down x) := by
  have ch : ∑ i, ∑ k, ∑ x, s.charge x i k = ∑ x, s.bill x * (s.bill x + s.down x) := by
    unfold charge bill down
    simp_rw [← sum_add_distrib, sum_mul, mul_sum]
    conv_rhs =>
      rw [sum_comm]
      arg 2
      ext i
      rw [sum_comm]
  have h := sum_le_sum (s := (univ : Finset I))
    (fun i _ => sum_le_sum (s := (univ : Finset I)) (fun k _ => s.cost i k))
  simp_rw [sum_add_distrib] at h
  rw [ch, sum_comm (f := fun k i => ∑ x, s.charge x i k), ch, ← two_mul] at h
  refine Eq.trans_le ?_ h
  simp_rw [down, sq, sum_mul, mul_sum]
  conv_lhs =>
    rw [sum_comm]
    arg 2
    ext i
    rw [sum_comm]

theorem spent :
    ∑ x, (s.bill x - s.down x)^2 ≤ 3 * ∑ x, (s.bill x)^2 := by
  have h := s.matrix
  simp_rw [sub_sq, mul_add, sum_add_distrib, sum_sub_distrib, mul_assoc,
    ← mul_sum, ← sq] at *
  linarith

end Scheme
end Erdos.P25Rank
