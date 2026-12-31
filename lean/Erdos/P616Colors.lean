module
public import Mathlib.Data.Nat.Basic

/-! Lower bound for the surviving labels under the chromatic hypothesis. -/
@[expose] public section
namespace Erdos.P616.Colors

theorem keep {α : Type*} (edge : α → α → Prop) (l : α → ℕ)
    (h n k : ℕ) (block : α → ℕ → Prop) (tier : ℕ → ℕ)
    (bad : α → ℕ)
    (budget : ∀ a b, edge a b → l a+l b ≤ h)
    (price : ∀ a b i, i < n → edge a b → block a i → block b i →
       l a+l b+(h-2*tier i+1) ≤ h)
    (good : α → Prop)
    (fail : ∀ a, ¬good a → l a > h/2 ∨
       (bad a < n ∧ block a (bad a) ∧ tier (bad a) ≤ l a))
    (need : ∀ f : α → ℕ, (∀ a, f a < n+1+k) → ∃ a b, edge a b ∧ f a = f b)
    (g : α → ℕ) (bounded : ∀ a, good a → g a < k) :
    ∃ a b, good a ∧ good b ∧ edge a b ∧ g a = g b := by
  classical
  let f a := if good a then n+1+g a else if l a > h/2 then n else bad a
  have small : ∀ a, f a < n+1+k := by
    intro a
    dsimp [f]
    split
    · have := bounded a (by assumption)
      omega
    · have := fail a (by assumption)
      split <;> omega
  obtain ⟨a,b,e,c⟩ := need f small
  have := budget a b e
  dsimp [f] at c
  by_cases u : good a
  · by_cases v : good b
    · exact ⟨a,b,u,v,e,by rw [ite_eq_left u,ite_eq_left v] at c; omega⟩
    · have := fail b v
      rw [ite_eq_left u,ite_eq_right v] at c
      split at c <;> omega
  have A := fail a u
  by_cases v : good b
  · rw [ite_eq_right u,ite_eq_left v] at c
    split at c <;> omega
  have B := fail b v
  rw [ite_eq_right u,ite_eq_right v] at c
  split at c <;> split at c <;> try omega
  obtain nu | ⟨aa,ab,ac⟩ := A
  · omega
  obtain nv | ⟨ba,bb,bc⟩ := B
  · omega
  rw [← c] at bb bc
  have := price a b _ aa e ab bb
  omega

theorem move {x d a b : ℕ} (bound : a+b ≤ (d+x)/2) :
    ((x ≤ d/3 → min a b ≤ d/3) ∧ (x > d/3 → min a b < x)) ∧
    (x ≤ d-1 → a ≤ d-1 ∧ b ≤ d-1) := by omega
end Erdos.P616.Colors
