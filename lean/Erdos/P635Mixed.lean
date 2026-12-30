module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Union
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Contraction and the dyadic estimates for a single impure vertex. -/
@[expose] public section
namespace Erdos.P635.Mixed
open Finset

/-- A family of disjoint paths or individual odd vertices.
The odd slots cost one more than the number of pure centers in each resource. -/
theorem contracted {ι κ : Type*} [DecidableEq κ]
    (R : Finset ι) (rows : ι → Finset κ) (size : ι → ℕ)
    (sep : Set.PairwiseDisjoint (R : Set ι) rows)
    (cost : ∀ i ∈ R, (rows i).card = size i + 1)
    (L : Finset κ) (lost : R.biUnion rows ⊆ L)
    (removed : ℕ) (strict : L.card < removed + ∑ i ∈ R, size i) :
    R.card < removed := by
  have b := card_le_card lost
  rw [card_biUnion sep] at b
  have h : ∑ i ∈ R, (rows i).card = ∑ i ∈ R, (size i + 1) :=
    sum_congr rfl cost
  rw [h, sum_add_distrib, sum_const, nsmul_eq_mul, Nat.cast_id, mul_one] at b
  omega

/-- Each resource reached by a high impure center meets a second one. -/
theorem shared {ι κ : Type*} [DecidableEq ι] [DecidableEq κ]
    (U : Finset κ) (near : κ → Finset ι) (x : ι)
    (private_bound : ∀ R : Finset κ, R ⊆ U →
      (∀ i ∈ R, near i ⊆ {x}) → R.card < 1)
    {i : κ} (hi : i ∈ U) : ∃ y ∈ near i, y ≠ x := by
  by_contra! no
  have h := private_bound {i} (singleton_subset_iff.mpr hi) (by
    intro j hj
    rw [mem_singleton.mp hj]
    exact fun a ha => mem_singleton.mpr (no a ha))
  simp at h

theorem two_sides {a b c u : ℤ} (hc : 8 ≤ c) (hu : 3 ≤ u)
    (ha : (c-1)*u-1 ≤ a) (hA : a ≤ (c-1)*u+1)
    (hb : (c+1)*u-1 ≤ b) (hB : b ≤ (c+1)*u+1) :
    a < b ∧ b < 2*a := by constructor <;> nlinarith

theorem close_pair {p b r s : ℤ} (hp : 24 ≤ p) (hb : 16 ≤ b)
    (hR : r ≤ b+1) (hs : 2*b-1 ≤ s)
    (ratio : s*(p-1) = r*(p+1)) : False := by
  have c : (b+1)*(p+1) < (2*b-1)*(p-1) := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_right hR (show 0 ≤ p+1 by omega),
    mul_le_mul_of_nonneg_right hs (show 0 ≤ p-1 by omega)]

theorem lower_terminal {a f : ℤ}
    (h : (f-1)*(a-1)*f < (f-2)*(f+1)*(a+1)) : a < f^2-f-1 := by
  linarith

theorem square_conflict {D p : ℕ} : D*p ∣ D^2*p ∧
    D*(D+1)*p = D^2*p+D*p := by
  constructor
  · exact ⟨D, by ring⟩
  · ring

theorem fermat_clash {B C : ℤ} (hB : 4 ∣ B) (hC : 4 ∣ C) :
    3*B ≠ C^2-C+2 := by
  obtain ⟨b, rfl⟩ := hB
  obtain ⟨c, rfl⟩ := hC
  intro h
  have hh : 4*(3*b-4*c^2+c) = 2 := by linarith
  omega

end Erdos.P635.Mixed
