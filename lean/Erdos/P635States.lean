module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Basic
public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Combinatorial termination and budget calculations for states. -/
@[expose] public section
namespace Erdos.P635.States
open Finset

theorem strict_gain {ι κ : Type*} [DecidableEq ι] [DecidableEq κ]
    {S T : Finset ι} {B A : Finset κ} (h : T ⊆ S) (hab : A ⊆ B)
    (hg : T.card + B.card < S.card + A.card) :
    (B \ A).card < (S \ T).card := by
  rw [card_sdiff_of_subset hab, card_sdiff_of_subset h]
  have ht := card_le_card h
  have ha := card_le_card hab
  omega

theorem no_stall {ι κ : Type*} [DecidableEq ι] [DecidableEq κ]
    {S T : Finset ι} {B A : Finset κ}
    (gain : T ≠ S → (B \ A).card < (S \ T).card)
    (f : ι → κ) (into : ∀ y ∈ S \ T, f y ∈ B \ A)
    (inj : Set.InjOn f ↑(S \ T)) : T = S := by
  by_contra h
  exact (not_le.mpr (gain h)) (card_le_card_of_injOn f into inj)

theorem margins {b s K m : ℚ} (h : b ≤ s) (u : m ≤ b)
    (d : s-K ≤ m) :
    s ≤ b+2*K ∧ s-m ≤ 2*K ∧ b-m ≤ b+2*K-s ∧
    0 ≤ 2*K-s+m ∧ 2*K-(s-m) = (b+2*K-s)-(b-m) := by
  constructor
  · linarith
  constructor
  · linarith
  constructor
  · linarith
  constructor
  · linarith
  ring

theorem six_coefficients {l : ℚ} (h : 120 < l) :
    l < 6*l/5 - 15*(1+l/200) := by linarith

theorem bit_budget {b s k x : ℚ} (hb : 0 ≤ b) (hs : b ≤ s)
    (hk : 0 ≤ k) :
    2*(b+2*k) + 13*b + 2*k*(1+x) ≤ 16*(s+2*k)+2*k*x := by linarith

theorem remains {p r delta slots levels : ℚ}
    (h : 0 < p) (hd : 2*levels*slots*delta = p)
    (hp : p ≤ r) : 0 < r - levels*slots*delta := by
  linarith

end Erdos.P635.States
