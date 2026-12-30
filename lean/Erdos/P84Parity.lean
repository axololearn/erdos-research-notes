module
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Finset.Card

@[expose] public section
namespace Erdos.P84
open Finset

/-- Encoding of ordered pairs of missing even distances (halved).
    The smaller gives the step, the difference and order give the starting point. -/
def triangle (p : ℕ × ℕ) : ℕ × ℕ :=
  if p.1 ≤ p.2 then (2*(p.2-p.1),p.1) else (2*(p.1-p.2)-1,p.2)

theorem triangle_inj : Function.Injective triangle := by
  rintro ⟨a,b⟩ ⟨c,d⟩ h
  simp only [triangle] at h
  split at h <;> split at h <;> simp only [Prod.mk.injEq] at h ⊢ <;> omega

def exceptions (n : ℕ) (u v : ℕ → Bool) : Finset (ℕ × ℕ) :=
  ((range n) ×ˢ (range n)).filter (fun p =>
    p.1 < p.2 ∧ v (p.2-p.1) ≠ decide (u p.1 = u p.2))

def missing (n : ℕ) (v : ℕ → Bool) : Finset ℕ :=
  (range n).filter (fun h => 0 < h ∧ 2*h < n ∧ v (2*h) = false)

theorem triangle_bad (n : ℕ) (u v : ℕ → Bool) (i h : ℕ)
    (hp : 0 < h) (hN : i + 2*h < n) (hm : v (2*h) = false) :
    (i,i+h) ∈ exceptions n u v ∨ (i+h,i+2*h) ∈ exceptions n u v ∨
      (i,i+2*h) ∈ exceptions n u v := by
  simp only [exceptions,mem_filter,mem_product,mem_range]
  rw [show i+h-i=h by omega, show i+2*h-(i+h)=h by omega,
      show i+2*h-i=2*h by omega, hm]
  by_cases h₁ : v h = decide (u i = u (i+h))
  · by_cases h₂ : v h = decide (u (i+h) = u (i+2*h))
    · right; right
      refine ⟨⟨by omega, by omega⟩,by omega,?_⟩
      have eq := h₁.symm.trans h₂
      revert eq
      cases u i <;> cases u (i+h) <;> cases u (i+2*h) <;> decide
    · right; left
      exact ⟨⟨by omega, by omega⟩,by omega,h₂⟩
  · left
    exact ⟨⟨by omega, by omega⟩,by omega,h₁⟩


theorem cover_by_three (T F : Finset (ℕ × ℕ)) (f g k : ℕ × ℕ → ℕ × ℕ)
    (hf : Function.Injective f) (hg : Function.Injective g) (hk : Function.Injective k)
    (cover : ∀ p ∈ T, f p ∈ F ∨ g p ∈ F ∨ k p ∈ F) :
    T.card ≤ 3*F.card := by
  let U (a : ℕ × ℕ → ℕ × ℕ) := T.filter (fun p => a p ∈ F)
  have hb (a) (ha : Function.Injective a) : (U a).card ≤ F.card :=
    card_le_card_of_injOn a (fun _ hi => (mem_filter.mp hi).2) ha.injOn
  have hT : T ⊆ U f ∪ (U g ∪ U k) := by
    intro p hp
    simp only [U,mem_union,mem_filter,hp,true_and]
    exact cover p hp
  have hu := (card_le_card hT).trans (card_union_le _ _)
  have hu' := card_union_le (U g) (U k)
  have := hb f hf
  have := hb g hg
  have := hb k hk
  omega

/-- All but at most sqrt(3·exceptions) of the positive even distances below n are forced. -/
theorem missing_even_bound (n : ℕ) (u v : ℕ → Bool) :
    (missing n v).card * (missing n v).card ≤ 3*(exceptions n u v).card := by
  rw [← card_product, ← card_image_of_injective _ triangle_inj]
  apply cover_by_three _ _
    (fun p => (p.1,p.1+p.2)) (fun p => (p.1+p.2,p.1+2*p.2))
    (fun p => (p.1,p.1+2*p.2))
  · rintro ⟨a,b⟩ ⟨c,d⟩ h
    simp only [Prod.mk.injEq] at h ⊢
    omega
  · rintro ⟨a,b⟩ ⟨c,d⟩ h
    simp only [Prod.mk.injEq] at h ⊢
    omega
  · rintro ⟨a,b⟩ ⟨c,d⟩ h
    simp only [Prod.mk.injEq] at h ⊢
    omega
  intro p hp
  obtain ⟨⟨a,b⟩,hab,rfl⟩ := mem_image.mp hp
  simp only [mem_product,missing,mem_filter] at hab
  obtain ⟨⟨_,ha,han,hav⟩,⟨_,hb,hbn,hbv⟩⟩ := hab
  simp only [triangle]
  split
  · exact triangle_bad n u v _ _ ha (by dsimp; omega) hav
  · exact triangle_bad n u v _ _ hb (by dsimp; omega) hbv

end Erdos.P84
