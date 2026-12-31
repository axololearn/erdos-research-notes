module
public import Erdos.P25Cubes
/-! A stopping rule with retrospective tests on an infinite path. -/
@[expose] public section
namespace Erdos.P25Path
open Finset

abbrev Path := ℕ → ℕ
abbrev Tests := ℕ → Path → ℕ → Prop

def Ready (R : Tests) (y : Path) (m : ℕ) : Prop :=
  ∀ r, m < r → R m y r → y r = 0

def First (R : Tests) (y : Path) (a m : ℕ) : Prop :=
  a ≤ m ∧ Ready R y m ∧ ∀ k, a ≤ k → k < m → ¬Ready R y k

theorem unique {R : Tests} {y : Path} {a m n : ℕ}
    (hm : First R y a m) (hn : First R y a n) : m = n := by
  rcases lt_trichotomy m n with h | h | h
  · exact False.elim (hn.2.2 _ hm.1 h hm.2.1)
  · exact h
  · exact False.elim (hm.2.2 _ hn.1 h hn.2.1)

theorem transfer {R : Tests} {x y : Path} {m k : ℕ}
    (pre : ∀ i, i ≤ m → x i = y i)
    (ctx : ∀ i, i ≤ m → R i x = R i y)
    (nested : ∀ i, i ≤ m → ∀ r, R i x r → R m x r)
    (hk : k ≤ m) (hy : Ready R y k) (hx : Ready R x m) :
    Ready R x k := by
  intro r hkr hr
  rcases le_or_gt r m with h | h
  · rw [pre r h]
    rw [ctx k hk] at hr
    exact hy r hkr hr
  · exact hx r h (nested k hk r hr)

theorem select {R : Tests} {x y : Path} {a m : ℕ}
    (pre : ∀ i, i ≤ m → x i = y i)
    (ctx : ∀ i, i ≤ m → R i x = R i y)
    (nested : ∀ i, i ≤ m → ∀ r, R i x r → R m x r)
    (fst : First R x a m) (h : Ready R y m) :
    First R y a m := by
  refine ⟨fst.1, h, ?_⟩
  intro k ha hk hy
  exact fst.2.2 _ ha hk (transfer pre ctx nested hk.le hy fst.2.1)

noncomputable def mute (R : Tests) (y : Path) (m : ℕ) : Path :=
  fun i => if i ≤ m then y i else by classical exact if R m y i then 0 else y i

theorem masked {P : Path → Prop} (incr : ∀ x y, x ≤ y → P x → P y)
    (R : Tests) (y : Path) (m : ℕ) (h : P (mute R y m)) : P y := by
  refine incr _ _ ?_ h
  intro i
  unfold mute
  split
  · exact le_rfl
  · split
    · exact Nat.zero_le _
    · exact le_rfl

theorem toll {I A : Type*} (s : Finset I) (u : Finset A)
    (cost ρ : I → A → ℝ) (w : I → ℝ) (c : ℝ)
    (hw : ∑ i ∈ s, w i ≤ 1) (hc : 0 ≤ c)
    (norm : ∀ i ∈ s, ∑ a ∈ u, ρ i a = 1)
    (pt : ∀ i ∈ s, ∀ a ∈ u, cost i a ≤ c * w i * ρ i a) :
    ∑ i ∈ s, ∑ a ∈ u, cost i a ≤ c := by
  calc
    _ ≤ ∑ i ∈ s, c * w i := by
      refine sum_le_sum ?_
      intro i hi
      have h := sum_le_sum (pt i hi)
      rw [← mul_sum, norm i hi, mul_one] at h
      exact h
    _ ≤ c := by
      rw [← mul_sum]
      exact mul_le_of_le_one_right hc hw

end Erdos.P25Path
