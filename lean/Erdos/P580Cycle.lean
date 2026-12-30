module
public import Erdos.P580Switch
public import Erdos.P580Urn

/-! Rotation in notes/580/tres-sitios.md and counts in dos-libres.md.
The deductions from a minimal tree obstruction are external. -/
@[expose] public section
namespace Erdos.P580
open Finset
variable {α : Type} [DecidableEq α]

def rotateAt (z y u : α) (a : α) : α :=
  flipAt z u (flipAt z y a)

theorem rotate_inj (z y u : α) : Function.Injective (rotateAt z y u) :=
  (flip_inj z u).comp (flip_inj z y)

theorem rotate_edges (R E : α → α → Prop) (z y u : α)
    (zy : z ≠ y) (zu : z ≠ u) (yu : y ≠ u)
    (symR : ∀ x t, R x t → R t x) (symE : ∀ x t, E x t → E t x)
    (prior : ∀ x t, R x t → E x t)
    (apart : ∀ x ∈ ({z,y,u} : Finset α), ∀ t, R x t → t ∉ ({z,y,u} : Finset α))
    (first : ∀ t, R z t → E y t) (second : ∀ t, R y t → E u t)
    (third : ∀ t, R u t → E z t) :
    ∀ x t, R x t → E (rotateAt z y u x) (rotateAt z y u t) := by
  have unchanged (t : α) (h : t ∉ ({z,y,u} : Finset α)) :
      rotateAt z y u t = t := by
    simp only [mem_insert,mem_singleton,not_or] at h
    simp [rotateAt, flipAt, h.1, h.2.1, h.2.2]
  have left (x t : α) (hx : x ∈ ({z,y,u} : Finset α)) (h : R x t) :
      E (rotateAt z y u x) (rotateAt z y u t) := by
    rw [unchanged t (apart x hx t h)]
    simp only [mem_insert,mem_singleton] at hx
    rcases hx with rfl|rfl|rfl
    · simpa [rotateAt,flipAt,zy.symm,yu] using first t h
    · simpa [rotateAt,flipAt,zy.symm] using second t h
    · simpa [rotateAt,flipAt,zu.symm,yu.symm] using third t h
  intro x t h
  by_cases hx : x ∈ ({z,y,u} : Finset α)
  · exact left x t hx h
  by_cases ht : t ∈ ({z,y,u} : Finset α)
  · exact symE _ _ (left _ _ ht (symR _ _ h))
  rw [unchanged _ hx,unchanged _ ht]
  exact prior x t h

/-- The rows with at most t free neighbours leave a candidate even
after removing the high degree occupants. -/
theorem cycle_candidate {k D l s t f b : ℕ}
    (deg : 3*D ≤ k) (pos : 0 < l) (small : l+2 ≤ D)
    (leaves : s ≤ l) (children : 2*t ≤ s) (room : l+t ≤ f)
    (bad : b*(f-t) ≤ f*D) : D+b+s < k+t := by
  by_contra h
  have lb : 2*D+t ≤ b+l := by omega
  have eq : f-t+t=f := by omega
  have hm := Nat.mul_le_mul_right l lb
  have h₁ : D < b := by omega
  have h₂ : l ≤ f-t := by omega
  have h₃ : t < l := by omega
  have h₄ : l < D := by omega
  have h₅ := congrArg (fun z : ℕ => z*D) eq
  nlinarith only [bad,hm,h₁,h₂,h₃,h₄,h₅]

/-- Unit demands not chargeable to the excess degree. If all
neighbours require a witness, one witness is insufficient. -/
theorem two_targets {j d hits : ℕ} (le : j ≤ d)
    (one : 0 < j → 1 ≤ hits)
    (two : 0 < j → j = d → 2 ≤ hits) :
    j ≤ hits + (d-2) := by
  by_cases h : 0 < j
  · have := one h
    by_cases eq : j = d
    · have := two h eq
      omega
    omega
  omega

theorem pair_counts {k D b L s inc : ℕ}
    (start : k ≤ b+D)
    (over : L+b+4 ≤ 2*D+s)
    (lo : b ≤ inc+L+s) (hi : inc+1 ≤ D+L) :
    3*k+9 ≤ 8*D+3*s := by omega

theorem cycle_bound {k D l s t : ℕ}
    (leaves : s ≤ l) (pos : 0 < t)
    (three : k+2*l+t ≤ 4*D+s)
    (pair : 3*k+9 ≤ 8*D+3*s) :
    6*k+12 ≤ 20*D := by omega
end Erdos.P580
