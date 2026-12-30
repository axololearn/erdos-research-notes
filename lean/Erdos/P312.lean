module
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith

/-! Finite counting for two selections of rows or projections. -/
@[expose] public section
namespace Erdos.P312
open Finset Classical

variable {H S A : Type} [Fintype H] [Fintype S] [Fintype A]

/-- Counting acceptable residue lists on samples with a uniform inclusion quota. -/
theorem samples (pass : H → S → Prop) (code : H → S → A) (r : ℕ)
    (many : ∀ h, Fintype.card S ≤ r * (univ.filter (pass h)).card)
    (decodes : ∀ h h' s, pass h s → pass h' s → code h s = code h' s → h = h')
    [Nonempty S] : Fintype.card H ≤ r * Fintype.card A := by
  have aux (s : S) : (univ.filter (fun h => pass h s)).card ≤ Fintype.card A := by
    let X := univ.filter (fun h => pass h s)
    let f (h : X) := code h.val s
    have inj : Function.Injective f := by
      intro h h' eq
      exact Subtype.ext (decodes h.val h'.val s (mem_filter.mp h.property).2
        (mem_filter.mp h'.property).2 eq)
    simpa only [Fintype.card_coe, X] using Fintype.card_le_of_injective f inj
  have a := sum_le_sum (s := univ) (fun h _ => many h)
  have b := sum_le_sum (s := univ) (fun s _ => aux s)
  simp only [card_eq_sum_ones, sum_filter, ← mul_sum] at a b
  rw [sum_comm (s := (univ : Finset H)) (t := (univ : Finset S))] at a
  have h := a.trans (Nat.mul_le_mul_left r b)
  simp only [sum_const, card_univ, nsmul_eq_mul] at h
  rw [← mul_assoc, mul_right_comm r] at h
  exact Nat.le_of_mul_le_mul_right h Fintype.card_pos

/-- Projection by one extra coordinate. H lists the obstructions on forms
S, and a is a bound for the number of forms on one hyperplane. -/
theorem outside (bad : H → S → Prop) (a : ℕ)
    (few : ∀ h, (univ.filter (bad h)).card ≤ a)
    (small : Fintype.card H * a < Fintype.card S) :
    ∃ s, ∀ h, ¬ bad h s := by
  by_contra! cover
  have pos (s : S) : 1 ≤ (univ.filter (fun h => bad h s)).card := by
    obtain ⟨h,hh⟩ := cover s
    exact card_pos.mpr ⟨h,mem_filter.mpr ⟨mem_univ _,hh⟩⟩
  have left := sum_le_sum (s := univ) (fun s _ => pos s)
  have right := sum_le_sum (s := univ) (fun h _ => few h)
  simp only [card_eq_sum_ones, sum_filter] at left right
  rw [sum_comm (s := (univ : Finset S)) (t := (univ : Finset H))] at left
  have c := left.trans right
  simp only [sum_const,card_univ,nsmul_eq_mul,mul_one] at c
  exact (Nat.not_le.mpr small) c

/-- Total degree of the equations used before adding the final cut. -/
theorem degree (a j b d : ℕ) (hj : 3 ≤ j) (ha : j ≤ a)
    (h : 8*a + j*b ≤ d) :
    (a-j)*8 + (j-3)*b + 2*d ≤ 3*d := by
  have := Nat.mul_le_mul_right b (Nat.sub_le j 3)
  omega
end Erdos.P312
