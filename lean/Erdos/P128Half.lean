module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! Transfer from a simultaneous load bound to nonuniform edge masses. -/
@[expose] public section

namespace Erdos.P128.Half
open Finset

theorem transfer {α : Type*} (E : Finset α) (w z : α → ℝ) {B t : ℝ}
    (ht : 0 ≤ t) (hz : ∀ e ∈ E, 0 ≤ z e ∧ z e ≤ 1) (hB : ∑ e ∈ E, z e ≤ B) :
    ∑ e ∈ E, w e * z e ≤ t * B + ∑ e ∈ E, max (w e - t) 0 := by
  calc
    _ ≤ ∑ e ∈ E, (t * z e + max (w e - t) 0) := by
      apply sum_le_sum
      intro e he
      obtain ⟨hz0,hz1⟩ := hz e he
      by_cases hw : w e ≤ t
      · rw [max_eq_right (sub_nonpos.mpr hw), add_zero]
        exact mul_le_mul_of_nonneg_right hw hz0
      · rw [max_eq_left (sub_nonneg.mpr (le_of_not_ge hw))]
        nlinarith [mul_nonneg (sub_nonneg.mpr (le_of_not_ge hw)) (sub_nonneg.mpr hz1)]
    _ ≤ _ := by
      rw [sum_add_distrib, ← mul_sum]
      exact add_le_add_left (mul_le_mul_of_nonneg_left hB ht) _

theorem both {α V : Type*} (E : Finset α) (a b : α → V) (w : α → ℝ) (x : V → ℝ)
    {B t C : ℝ} (ht : 0 ≤ t) (hx : ∀ i, 0 ≤ x i ∧ x i ≤ 1)
    (hleft : ∑ e ∈ E, x (a e) * x (b e) ≤ B)
    (hright : ∑ e ∈ E, (1 - x (a e)) * (1 - x (b e)) ≤ B)
    (hcap : t * B + ∑ e ∈ E, max (w e - t) 0 ≤ C) :
    (∑ e ∈ E, w e * (x (a e) * x (b e)) ≤ C) ∧
    (∑ e ∈ E, w e * ((1 - x (a e)) * (1 - x (b e))) ≤ C) := by
  have prod {x y : ℝ} (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1) :
      0 ≤ x*y ∧ x*y ≤ 1 :=
    ⟨mul_nonneg hx.1 hy.1, by simpa using (mul_le_mul hx.2 hy.2 hy.1 (zero_le_one : (0:ℝ) ≤ 1))⟩
  have hc (i : V) : 0 ≤ 1 - x i ∧ 1 - x i ≤ 1 :=
    ⟨sub_nonneg.mpr (hx i).2, sub_le_self _ (hx i).1⟩
  constructor
  · exact (transfer E w _ ht (fun e _ => prod (hx (a e)) (hx (b e))) hleft).trans hcap
  · exact (transfer E w _ ht (fun e _ => prod (hc (a e)) (hc (b e))) hright).trans hcap

theorem endpoint {u v a b c : ℝ} (hu : 0 < u) (hv : 0 < v) (ha : 0 ≤ a) :
    c - b*u - a*u^2 ≤ c ∨ c + b*v - a*v^2 ≤ c := by
  rcases le_total 0 b with h|h
  · left
    exact le_trans (sub_le_self _ (mul_nonneg ha (sq_nonneg u)))
      (sub_le_self _ (mul_nonneg h hu.le))
  · right
    exact le_trans (sub_le_self _ (mul_nonneg ha (sq_nonneg v)))
      (add_le_of_nonpos_right (mul_nonpos_of_nonpos_of_nonneg h hv.le))

namespace Example

/-- Edge list of the template in §5, smaller endpoint first. -/
def edges : List (ℕ × ℕ) := [
  (0,1), (0,2), (0,3), (0,4),
  (1,8), (1,13), (1,14), (1,15), (1,17),
  (2,7), (2,13), (2,14), (2,15), (2,16),
  (3,5), (3,10), (3,11), (3,12), (3,17),
  (4,6), (4,9), (4,11), (4,12), (4,16),
  (5,7), (5,9), (5,13), (5,15), (5,16),
  (6,8), (6,10), (6,14), (6,15), (6,17),
  (7,8), (7,10), (7,12), (7,17),
  (8,9), (8,11), (8,16),
  (9,10), (9,14), (9,17),
  (10,13), (10,16),
  (11,13), (11,14), (11,15),
  (12,13), (12,14), (12,15),
  (16,17)]

/-- Six times the share of class i. -/
def share (i : ℕ) : ℕ :=
  if i ∈ [1,2,3,6,7,9,11,16] then 6 else if i=12 then 5 else 0

def base (x : ℕ → ℕ) (E : List (ℕ × ℕ)) : ℕ :=
  (E.map (fun e => x e.1 * x e.2)).sum

def extra (x : ℕ → ℕ) (E : List (ℕ × ℕ)) : ℕ :=
  (E.map (fun e => if e.1 = 0 then x e.1 * x e.2 else 0)).sum

/-- The smaller endpoint has weight t+z iff it is zero.
    The larger always has weight t. -/
def cost (x : ℕ → ℕ) (t z : ℝ) (E : List (ℕ × ℕ)) : ℝ :=
  (E.map (fun e => (if e.1=0 then t+z else t)*t * (x e.1 * x e.2 : ℕ))).sum

theorem split (x : ℕ → ℕ) (t z : ℝ) (E : List (ℕ × ℕ)) :
    cost x t z E = ↑(base x E)*t^2 + ↑(extra x E)*t*z := by
  induction E with
  | nil => simp [cost, base, extra]
  | cons e E ih =>
    unfold cost base extra at *
    by_cases h : e.1 = 0 <;> simp only [List.map_cons, List.sum_cons, ih,
      h, ↓reduceIte, Nat.cast_add, Nat.cast_zero] <;> ring

theorem coeff :
    base share edges = 168 ∧ extra share edges = 0 ∧
    base (fun i => 6 - share i) edges = 168 ∧
    extra (fun i => 6 - share i) edges = 36 := by
  decide +kernel

theorem bounds (t z : ℝ) (ht : 0 ≤ t) (hz : 0 ≤ t+z) :
    50 * cost share t z edges ≤ 36 * (18*t+z)^2 ∧
    50 * cost (fun i => 6 - share i) t z edges ≤ 36 * (18*t+z)^2 := by
  obtain ⟨a,b,c,d⟩ := coeff
  rw [split, split, a,b,c,d]
  push_cast
  constructor
  · nlinarith [mul_nonneg ht hz, sq_nonneg t, sq_nonneg z]
  · nlinarith [sq_nonneg (z - 7*t), sq_nonneg t]

def side (i : ℕ) : Bool := i ∈ [1,2,3,6,7,9,11,12,16]

theorem mono :
    edges.filter (fun e => side e.1 && side e.2) =
      [(2,7),(2,16),(3,11),(3,12),(7,12)] ∧
    edges.filter (fun e => !side e.1 && !side e.2) =
      [(0,4),(5,13),(5,15),(10,13)] := by
  decide +kernel

theorem eleven (t Z a b c d e : ℝ) (ht : 0 ≤ t)
    (hl : a+b ≤ 2*t+Z) (hr : c+d+e ≤ 3*t+Z) :
    52*(3*t^2+t*a+t*b) ≤ (18*t+Z)^2 ∧
    52*(t^2+t*c+t*d+t*e) ≤ (18*t+Z)^2 := by
  constructor
  · nlinarith [mul_le_mul_of_nonneg_left hl ht, sq_nonneg (Z-8*t)]
  · nlinarith [mul_le_mul_of_nonneg_left hr ht, sq_nonneg (Z-8*t)]

end Example
end Erdos.P128.Half
