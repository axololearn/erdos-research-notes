module
public import Mathlib.Data.Nat.Basic

/-! Abstract tree calculation for a common extending cup. The geometric
translation into this numerical system is external to this module. -/
@[expose] public section
namespace Erdos.P107

/-- Number of points, longest cup and cap, upper bound on the sum of
edge ranks, upper bound on the size of a convex polygon. -/
inductive Cut : ℕ → ℕ → ℕ → ℕ → ℕ → Prop where
  | one (r p : ℕ) (hr : 1 ≤ r) : Cut 1 1 1 r p
  | high {n k a b c d r p : ℕ}
      (left : Cut n a b r p) (right : Cut k c d (r+1) p)
      (cross : a+d ≤ p) (rank : d ≤ r) :
      Cut (n+k) (max (a+1) c) (max b (d+1)) (r+1) p
  | flip {n a b r p : ℕ} (base : Cut n a b r p) : Cut n b a r p

private theorem sizes {n a b r p : ℕ} (h : Cut n a b r p) :
    1 ≤ a ∧ 1 ≤ b ∧ a ≤ r ∧ b ≤ r := by
  induction h <;> omega

/-- Maximum of the values at indices 1 through k, or zero for k = 0. -/
def best (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => max (f (k+1)) (best f k)

private theorem best_ge {i k : ℕ} (f : ℕ → ℕ) (hi : 1 ≤ i) (hk : i ≤ k) :
    f i ≤ best f k := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [best]
    by_cases h : i = k+1
    · subst i
      omega
    · have := ih (by omega)
      omega

def step (prev : ℕ → ℕ → ℕ → ℕ) (p r u v : ℕ) :=
  best (fun i => prev (r-1) i v + prev r u (min (v-1) (p-i))) (u-1)

/-- Numerical recursion with a fuel parameter bounding u + v. -/
def bound (p : ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, _ => 1
  | k+1, r, u, v =>
    let x := min r u
    let y := min r v
    if x ≤ 1 ∨ y ≤ 1 then 1 else
      max 1 (max (step (bound p k) p r x y) (step (bound p k) p r y x))

private theorem bound_symm (p k r u v : ℕ) :
    bound p k r u v = bound p k r v u := by
  cases k with
  | zero => rfl
  | succ k =>
    simp only [bound, or_comm, max_comm]

theorem count_bound {n a b r p : ℕ} (t : Cut n a b r p)
    (k u v : ℕ) (ha : a ≤ u) (hb : b ≤ v) (hs : u+v ≤ k) :
    n ≤ bound p k r u v := by
  induction t generalizing k u v with
  | one r p hr =>
    cases k with
    | zero => omega
    | succ k =>
      rw [bound]
      dsimp only
      split
      · omega
      · exact le_max_left _ _
  | flip h ih =>
    rw [bound_symm]
    exact ih k v u hb ha (by omega)
  | @high n j a b c d r p left right cross rank ih1 ih2 =>
    have := sizes left
    have := sizes right
    cases k with
    | zero => omega
    | succ k =>
      rw [bound]
      dsimp only
      split
      · omega
      · apply le_trans _ (le_max_right _ _)
        apply le_trans _ (le_max_left _ _)
        unfold step
        apply le_trans _ (best_ge (i := a) _ (by omega) (by omega))
        apply Nat.add_le_add
        · exact ih1 k _ _ (by omega) (by omega) (by omega)
        · exact ih2 k _ _ (by omega) (by omega) (by omega)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem five {n a b : ℕ} (h : Cut n a b 5 6) : n ≤ 27 := by
  have z := sizes h
  exact Nat.le_trans (count_bound h 10 5 5 z.2.2.1 z.2.2.2 (by decide)) (by decide +kernel)

theorem sharp : Cut 27 5 5 5 6 := by
  have h422 : Cut 2 2 2 4 6 := Cut.high (Cut.one 3 6 (by decide)) (Cut.one 4 6 (by decide)) (by decide) (by decide)
  have h423 : Cut 3 2 3 4 6 := Cut.high (Cut.one 3 6 (by decide)) h422 (by decide) (by decide)
  have h424 : Cut 4 2 4 4 6 := Cut.high (Cut.one 3 6 (by decide)) h423 (by decide) (by decide)
  have h322 : Cut 2 2 2 3 6 := Cut.high (Cut.one 2 6 (by decide)) (Cut.one 3 6 (by decide)) (by decide) (by decide)
  have h323 : Cut 3 2 3 3 6 := Cut.high (Cut.one 2 6 (by decide)) h322 (by decide) (by decide)
  have h432 : Cut 3 3 2 4 6 := Cut.high h322 (Cut.one 4 6 (by decide)) (by decide) (by decide)
  have h433 : Cut 6 3 3 4 6 := Cut.high h323 h432 (by decide) (by decide)
  have h434 : Cut 9 3 4 4 6 := Cut.high h323 h433 (by decide) (by decide)
  have h222 : Cut 2 2 2 2 6 := Cut.high (Cut.one 1 6 (by decide)) (Cut.one 2 6 (by decide)) (by decide) (by decide)
  have h332 : Cut 3 3 2 3 6 := Cut.high h222 (Cut.one 3 6 (by decide)) (by decide) (by decide)
  have h333 : Cut 5 3 3 3 6 := Cut.high h222 h332 (by decide) (by decide)
  have h442 : Cut 4 4 2 4 6 := Cut.high h332 (Cut.one 4 6 (by decide)) (by decide) (by decide)
  have h443 : Cut 9 4 3 4 6 := Cut.high h333 h442 (by decide) (by decide)
  have h552 : Cut 5 5 2 5 6 := Cut.high h442 (Cut.one 5 6 (by decide)) (by decide) (by decide)
  have h553 : Cut 14 5 3 5 6 := Cut.high h443 h552 (by decide) (by decide)
  have h554 : Cut 23 5 4 5 6 := Cut.high h434 h553 (by decide) (by decide)
  have h555 : Cut 27 5 5 5 6 := Cut.high h424 h554 (by decide) (by decide)
  exact h555

end Erdos.P107
