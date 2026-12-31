module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Basic
public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Counting both directions on a progression and compensating at its minimum. -/
@[expose] public section
namespace Erdos.P635.Minimum
open Finset

def choices (N d : ℕ) (S : Finset ℕ) : Finset ℕ :=
  (S.image (fun y => y-d)) ∪ ((S.filter (fun y => y+d ≤ N)).image (fun y => y+d))

theorem one_missing {N d : ℕ} (S : Finset ℕ)
    (bound : ∀ y ∈ S, d ≤ y ∧ y ≤ N)
    (div : ∀ y ∈ S, d ∣ y)
    (free : ∀ x ∈ S, ∀ y ∈ S, x ≠ y+2*d) :
    2*S.card ≤ (choices N d S).card + 1 := by
  let R := S.filter (fun y => y+d ≤ N)
  have hrs : R ⊆ S := filter_subset _ _
  have hmiss : (S \ R).card ≤ 1 := by
    apply card_le_one.mpr
    intro a ha b hb
    obtain ⟨ha, ha'⟩ := mem_sdiff.mp ha
    obtain ⟨hb, hb'⟩ := mem_sdiff.mp hb
    simp [R, ha] at ha'
    simp [R, hb] at hb'
    have haN := (bound a ha).2
    have hbN := (bound b hb).2
    rcases lt_trichotomy a b with h|h|h
    · have := Nat.le_of_dvd (show 0 < b-a by omega) (Nat.dvd_sub (div b hb) (div a ha))
      omega
    · exact h
    · have := Nat.le_of_dvd (show 0 < a-b by omega) (Nat.dvd_sub (div a ha) (div b hb))
      omega
  rw [card_sdiff_of_subset hrs] at hmiss
  have hdis : Disjoint (S.image (fun y => y-d)) (R.image (fun y => y+d)) := by
    apply disjoint_left.mpr
    intro z hz hz'
    obtain ⟨x,hx,he⟩ := mem_image.mp hz
    obtain ⟨y,hy,hf⟩ := mem_image.mp hz'
    have hx0 := (bound x hx).1
    apply free x hx y (hrs hy)
    omega
  have hin : Set.InjOn (fun y => y-d) (S : Set ℕ) := by
    intro x hx y hy he
    have hx0 := (bound x hx).1
    have hy0 := (bound y hy).1
    dsimp at he
    omega
  unfold choices
  rw [card_union_of_disjoint hdis, card_image_of_injOn hin, card_image_of_injective _ (by
    intro a b h
    dsimp at h
    omega)]
  omega

theorem compensate {S U : Finset ℕ} {x w N d : ℕ}
    (hm : ∀ y ∈ S, x ≤ y)
    (h : d < w) (hw : w ≤ x) (extra : x-w ∈ U)
    (sub : choices N d S ⊆ U)
    (bound : ∀ y ∈ S, d ≤ y ∧ y ≤ N)
    (div : ∀ y ∈ S, d ∣ y)
    (free : ∀ a ∈ S, ∀ b ∈ S, a ≠ b+2*d) :
    2*S.card ≤ U.card := by
  have hc := one_missing S bound div free
  have hn : x-w ∉ choices N d S := by
    intro hz
    rcases mem_union.mp hz with h₁|h₂
    · obtain ⟨y,hy,e⟩ := mem_image.mp h₁
      have := hm y hy
      omega
    · obtain ⟨y,hy,e⟩ := mem_image.mp h₂
      have := hm y (mem_filter.mp hy).1
      omega
  have hsub := insert_subset extra sub
  have hb := card_le_card hsub
  rw [card_insert_of_notMem hn] at hb
  exact hc.trans hb


theorem saturated {A U : Finset ℕ} (k : ℕ) (sub : A ⊆ U)
    (low : k ≤ A.card+1) (bad : U.card < k) : A = U := by
  exact eq_of_subset_of_card_le sub (by omega)

theorem power_gap {b A d : ℕ} (hb : A^2 ≤ b) (hd : 0 < d)
    (hy : A*b*d ≤ d^2) : A^3 ≤ d := by
  have h : A*b ≤ d := Nat.le_of_mul_le_mul_right (by simpa [sq] using hy) hd
  nlinarith [Nat.mul_le_mul_left A hb]

theorem highest_power {r p c : ℚ} (hr : p ≤ r) (hc : c ≤ p+r) : c ≤ 2*r := by
  linarith

theorem weight_merge {d a t u v : ℚ} (ha : 3*a ≤ d) (hd : 6*t ≤ d)
    (hu : d-a-t ≤ u+v) : d ≤ 2*u+2*v := by linarith

end Erdos.P635.Minimum
