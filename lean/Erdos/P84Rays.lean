module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Range

/-! Projections onto the retained paths, and counting a single parity at a gap. -/
@[expose] public section
namespace Erdos.P84.Rays
open Finset

theorem separated {x y g k H : ℤ} (hg : g ≤ H) (hk : k ≤ H)
    (hd : 2*H < (y+k)-(x-g)) :
    x < y ∧ (y+k)-(x-g) = g+(y-x)+k := by omega

theorem toward_tip {x z g b L h : ℤ} (hb : b ≤ L-z)
    (hd : h < z-(x-g)+b) : x-g ≤ L-h := by omega

theorem toward_base {x z g b h : ℤ} (hb : b ≤ z)
    (hd : h < x+g-z+b) : h ≤ x+g := by omega

/-- The supports have already been restricted to the entries needed above h.
    On the diameter use lo = h and hi = d. On a ray use lo = 0 and hi = L. -/
theorem budget (S T : Finset ℤ) (lo hi h p : ℤ)
    (le : lo ≤ hi) (even : h%2 = 0)
    (hs : ∀ s ∈ S, lo ≤ s+h ∧ s+h ≤ hi ∧ s%2 = p)
    (ht : ∀ t ∈ T, lo ≤ t ∧ t ≤ hi ∧ t%2 = p) :
    2*((S.card:ℤ)+T.card) ≤ hi-lo+2+2*((S.filter fun s => s+h ∈ T).card:ℤ) := by
  let A := S.image fun s => s+h
  have ha : A.card = S.card := by
    apply card_image_of_injective
    intro x y e
    change x+h=y+h at e
    omega
  have both : (A ∩ T).card ≤ (S.filter fun s => s+h ∈ T).card := by
    apply le_trans _ (card_image_le (f := fun s => s+h))
    apply card_le_card
    intro t he
    obtain ⟨h1,h2⟩ := mem_inter.mp he
    obtain ⟨s,h3,rfl⟩ := mem_image.mp h1
    exact mem_image.mpr ⟨s,mem_filter.mpr ⟨h3,h2⟩,rfl⟩
  have loc (x : ℤ) (hx : x ∈ A ∪ T) : lo ≤ x ∧ x ≤ hi ∧ x%2 = p := by
    rcases mem_union.mp hx with h1 | h2
    · obtain ⟨s,h3,rfl⟩ := mem_image.mp h1
      have := hs s h3
      omega
    exact ht x h2
  have hu : (A ∪ T).card ≤ (range (((hi-lo)/2).toNat+1)).card := by
    apply card_le_card_of_injOn (fun x => ((x-lo)/2).toNat)
    · intro x hx
      have := loc x hx
      apply mem_range.mpr
      change ((x-lo)/2).toNat < ((hi-lo)/2).toNat+1
      omega
    · intro x hx y hy eq
      have := loc x hx
      have := loc y hy
      change ((x-lo)/2).toNat = ((y-lo)/2).toNat at eq
      omega
  rw [card_range] at hu
  have := card_union_add_card_inter A T
  omega

end Erdos.P84.Rays
