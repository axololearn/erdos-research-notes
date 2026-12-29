module
public import Mathlib.Data.Rat.BigOperators
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

/-! Prefix exchange and the geometric height accounting for Erdős 295. -/

@[expose] public section
namespace Erdos.P295
open Finset

def admissible (N : ℕ) (S : Finset ℕ) : Prop :=
  (∀ x ∈ S, N ≤ x) ∧ (∑ x ∈ S, (x : ℚ)⁻¹) = 1

def shortest (N k : ℕ) (S : Finset ℕ) : Prop :=
  admissible N S ∧ S.card = k ∧ ∀ T, admissible N T → k ≤ T.card

theorem exchange {N k C : ℕ} {P Q T : Finset ℕ}
    (h : shortest N k (P ∪ T))
    (hp : ∀ p ∈ P, p < C)
    (ht : ∀ t ∈ T, C ≤ t)
    (hq : ∀ q ∈ Q, N ≤ q)
    (he : (∑ p ∈ P, (p : ℚ)⁻¹) = ∑ q ∈ Q, (q : ℚ)⁻¹)
    (hqc : ∀ q ∈ Q, q < C) : P.card ≤ Q.card := by
  have d : Disjoint P T := disjoint_left.mpr fun x hx tx =>
    (not_lt_of_ge (ht x tx)) (hp x hx)
  have e : Disjoint Q T := disjoint_left.mpr fun x hx tx =>
    (not_lt_of_ge (ht x tx)) (hqc x hx)
  have hqt : admissible N (Q ∪ T) := by
    constructor
    · intro x hx
      rcases mem_union.mp hx with hy|hy
      · exact hq _ hy
      · exact h.1.1 x (mem_union_right _ hy)
    · rw [sum_union e, ← he, ← sum_union d]
      exact h.1.2
  have hh := h.2.2 _ hqt
  rw [← h.2.1, card_union_of_disjoint d, card_union_of_disjoint e] at hh
  exact Nat.le_of_add_le_add_right hh

structure Profile where
  a : ℕ → ℚ
  w : ℕ → ℕ
  nonneg : ∀ j, 0 ≤ a j
  step : ∀ j, a (j+1) = a j / 8 + w j

def Profile.good (S : Profile) (j : ℕ) : Prop := S.a j ≤ 2 ∧ S.w j = 0

theorem charge (S : Profile) (j : ℕ) :
    S.a (j+1) ≤ S.a j + 2 * (S.w j : ℚ) := by
  rw [S.step]
  have h : (0 : ℚ) ≤ S.w j := by positivity
  linarith [S.nonneg j]

theorem bad (S : Profile) (j : ℕ) (hm : ¬S.good j) :
    1 + S.a (j+1) ≤ S.a j + 2 * (S.w j : ℚ) := by
  rw [S.step]
  by_cases hw : S.w j = 0
  · have hb : 2 < S.a j := lt_of_not_ge fun ha => hm ⟨ha, hw⟩
    rw [hw, Nat.cast_zero]
    linarith
  · have h : (1 : ℚ) ≤ S.w j := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hw
    linarith [S.nonneg j]

def Profile.total (S : Profile) (l n : ℕ) := ∑ j ∈ range n, S.w (l+j)

theorem run (R S : Profile) (l n : ℕ)
    (hm : ∀ j < n, ¬(R.good (l+j) ∧ S.good (l+j))) :
    (n : ℚ) + R.a (l+n) + S.a (l+n) ≤
      R.a l + S.a l + 2*((R.total l n : ℚ) + S.total l n) := by
  unfold Profile.total
  induction n with
  | zero => simp
  | succ n ih =>
    have hp := ih (fun j h => hm j (Nat.lt_succ_of_lt h))
    have hn : 1 + R.a (l+n+1) + S.a (l+n+1) ≤
        R.a (l+n) + S.a (l+n) + 2*((R.w (l+n) : ℚ) + S.w (l+n)) := by
      by_cases hr : R.good (l+n)
      · linarith [charge R (l+n), bad S (l+n) (fun hs => hm n (Nat.lt_succ_self _) ⟨hr,hs⟩)]
      · linarith [bad R (l+n) hr, charge S (l+n)]
    rw [sum_range_succ, sum_range_succ, ← Nat.add_assoc]
    simp only [Nat.cast_add, Nat.cast_one]
    linarith

theorem inner_run (R S : Profile) (l n : ℕ)
    (hm : ∀ j < n, ¬(R.good (l+j) ∧ S.good (l+j)))
    (hh : R.a l + S.a l ≤ 1/2)
    (he : R.total l n = S.total l n) : n ≤ 4 * R.total l n := by
  have h := run R S l n hm
  rw [← he] at h
  by_contra! hc
  have ht : (4 : ℚ) * R.total l n + 1 ≤ n := by
    exact_mod_cast Nat.succ_le_of_lt hc
  linarith [R.nonneg (l+n), S.nonneg (l+n)]


theorem outer_run (R S : Profile) (n D : ℕ)
    (hm : ∀ j < n, ¬(R.good (0+j) ∧ S.good (0+j)))
    (hr : R.a 0 + 2*(R.total 0 n : ℚ) ≤ 1 + 2*D)
    (hs : S.a 0 + 2*(S.total 0 n : ℚ) ≤ 1 + 2*D) :
    n ≤ 4 * D + 2 := by
  have h := run R S 0 n hm
  have hh : (n : ℚ) ≤ 4 * D + 2 := by linarith [R.nonneg (0+n), S.nonneg (0+n)]
  exact_mod_cast hh

/-- Overlap charge in a subcover of multiplicity at most two. -/
theorem charge_cover {ι : Type*} (A : Finset ι) (U : Finset ℕ)
    (covered : ι → ℕ → ℕ) (w : ℕ → ℕ)
    (cov : ∀ j ∈ U, 1 ≤ ∑ i ∈ A, covered i j)
    (mul : ∀ j ∈ U, (∑ i ∈ A, covered i j) ≤ 2)
    (runBound : ∀ i ∈ A, (∑ j ∈ U, covered i j) ≤
                   4 * ∑ j ∈ U, covered i j * w j) :
    U.card ≤ 8 * ∑ j ∈ U, w j := by
  calc
    _ = ∑ _j ∈ U, 1 := by simp
    _ ≤ ∑ j ∈ U, ∑ i ∈ A, covered i j := sum_le_sum cov
    _ = ∑ i ∈ A, ∑ j ∈ U, covered i j := sum_comm
    _ ≤ ∑ i ∈ A, 4 * ∑ j ∈ U, covered i j * w j := sum_le_sum runBound
    _ = 4 * ∑ j ∈ U, (∑ i ∈ A, covered i j) * w j := by
      rw [← mul_sum, sum_comm]
      simp_rw [sum_mul]
    _ ≤ 4 * ∑ j ∈ U, 2 * w j :=
      Nat.mul_le_mul_left _ (sum_le_sum fun j hj => Nat.mul_le_mul_right _ (mul j hj))
    _ = _ := by rw [← mul_sum, ← mul_assoc]; rfl


/-- A rational separation test with an integral scale C as a proxy for exp(2L). -/
theorem collide {x y z : ℚ} {p q : ℤ} {u v C : ℕ}
    (hu : 0 < u) (hv : 0 < v) (hub : u ≤ C) (hvb : v ≤ C)
    (hx : (x-z) * (u : ℚ) = p)
    (hy : (y-z) * (v : ℚ) = q)
    (hsmall : |x-y| * (C : ℚ)^2 < 1) : x = y := by
  have hup : (0 : ℚ) < u := by exact_mod_cast hu
  have hvp : (0 : ℚ) < v := by exact_mod_cast hv
  have hb : (u : ℚ) * v ≤ (C : ℚ)^2 := by
    rw [sq]
    exact_mod_cast Nat.mul_le_mul hub hvb
  have htop := lt_of_le_of_lt (mul_le_mul_of_nonneg_left hb (abs_nonneg (x-y))) hsmall
  have hident : (x-y) * ((u : ℚ)*v) = ((p*(v:ℤ)-q*(u:ℤ) : ℤ) : ℚ) := by
    push_cast
    rw [← hx, ← hy]
    ring
  have hlt : |((p*(v:ℤ)-q*(u:ℤ) : ℤ) : ℚ)| < 1 := by
    rw [← hident, abs_mul, abs_of_pos (mul_pos hup hvp)]
    exact htop
  have hi : |p*(v:ℤ)-q*(u:ℤ)| < 1 := by exact_mod_cast hlt
  have hz : p*(v:ℤ)-q*(u:ℤ) = 0 := by
    obtain ⟨hl,huu⟩ := abs_lt.mp hi
    omega
  rw [hz, Int.cast_zero] at hident
  exact sub_eq_zero.mp ((mul_eq_zero.mp hident).resolve_right (ne_of_gt (mul_pos hup hvp)))

end Erdos.P295
