module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

/-! Finite counting step of the fixed-excess argument. -/

@[expose] public section
namespace Erdos.P295Excess
open Finset

/-- Decompose a family into a terminal part and at most L smaller families.
The cover need not be disjoint. -/
theorem split_bound {α ι : Type*} [DecidableEq α]
    (S T : Finset α) (J : Finset ι) (blocks : ι → Finset α)
    (W L B : ℕ)
    (cover : ∀ a ∈ S, a ∈ T ∨ ∃ j ∈ J, a ∈ blocks j)
    (small : T.card ≤ W) (length : J.card ≤ L)
    (hb : ∀ j ∈ J, (blocks j).card ≤ B) : S.card ≤ W + L * B := by
  have h : S ⊆ T ∪ J.biUnion blocks := by
    intro a ha
    rw [mem_union, mem_biUnion]
    exact cover a ha
  calc
    _ ≤ _ := card_le_card h
    _ ≤ T.card + (J.biUnion blocks).card := card_union_le _ _
    _ ≤ W + ∑ j ∈ J, (blocks j).card := Nat.add_le_add small card_biUnion_le
    _ ≤ W + ∑ _ ∈ J, B := Nat.add_le_add_left (sum_le_sum hb) _
    _ = W + J.card * B := by simp
    _ ≤ _ := Nat.add_le_add_left (Nat.mul_le_mul_right _ length) _

/-- W bounds the terminal clusters, L the number of recursive pieces.
The base diameter for zero free summands is at most W/L. -/
theorem pressure (f : ℕ → ℕ) (L W n : ℕ)
    (hL : 1 ≤ L) (base : L * f 0 ≤ W)
    (step : ∀ j < n+1, f (j+1) ≤ W + L * f j) :
    f (n+1) ≤ (n+2) * W * L ^ n := by
  induction n with
  | zero =>
    rw [pow_zero, mul_one]
    have h := step 0 (by decide)
    omega
  | succ n ih =>
    have he := ih (fun j hj => step j (Nat.lt_succ_of_lt hj))
    have hl : 1 ≤ L ^ (n+1) := Nat.one_le_pow _ _ hL
    have hw : W ≤ W * L ^ (n+1) := le_mul_of_one_le_right' hl
    calc
      _ ≤ W + L * f (n+1) := step _ (Nat.lt_succ_self _)
      _ ≤ W * L ^ (n+1) + L * ((n+2) * W * L ^ n) :=
        Nat.add_le_add hw (Nat.mul_le_mul_left _ he)
      _ = _ := by ring

/-- The gap in normalized costs that forces a second exponential
denominator under the stated rational-approximation input. -/
theorem second (b tail rest edit : ℚ) (hb : 0 < b)
    (hmass : 999*b / 1000 ≤ tail + rest)
    (hsmall : edit ≤ b / 20000)
    (hgap : rest + edit ≤ 341*b / 20000 → tail < 98*b / 100) :
    17*b / 1000 < rest := by
  by_contra! h
  linarith [hgap (by linarith)]

end Erdos.P295Excess
