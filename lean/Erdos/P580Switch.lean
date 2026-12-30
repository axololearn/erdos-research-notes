module
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! A switch of a penultimate vertex after deleting its leaf children.
Names of the remaining tree vertices are their current host locations.
The derivation of degree bounds and minimality is external. -/
@[expose] public section
namespace Erdos.P580
open Finset
variable {α : Type} [DecidableEq α]

def flipAt (z w : α) (x : α) : α :=
  if x = z then w else if x = w then z else x

theorem flip_inj (z w : α) : Function.Injective (flipAt z w) := by
  have hi : Function.Involutive (flipAt z w) := by
    intro x
    by_cases eq : z = w
    · subst w
      by_cases hx : x = z <;> simp [flipAt,hx]
    by_cases hx : x = z
    · subst x
      simp [flipAt,Ne.symm eq]
    by_cases hw : x = w
    · subst x
      simp [flipAt,Ne.symm eq]
    simp [flipAt,hx,hw]
  exact hi.injective

/-- If z has only the neighbour p and w sees p in the host, it suffices
that all current tree neighbours of w see z in the host. -/
theorem flip_edges (R E : α → α → Prop) (p z w : α)
    (symR : ∀ x y, R x y → R y x)
    (symE : ∀ x y, E x y → E y x)
    (irr : ∀ x, ¬ R x x)
    (prior : ∀ x y, R x y → E x y)
    (leaf : ∀ x, R z x → x = p)
    (wp : w ≠ p) (zp : z ≠ p) (zw : z ≠ w)
    (sees : E p w) (safe : ∀ x, R w x → E z x) :
    ∀ x y, R x y → E (flipAt z w x) (flipAt z w y) := by
  have zcase (y : α) (h : R z y) :
      E (flipAt z w z) (flipAt z w y) := by
    rw [leaf y h]
    simpa [flipAt,Ne.symm zp,Ne.symm wp] using symE _ _ sees
  have wcase (y : α) (h : R w y) :
      E (flipAt z w w) (flipAt z w y) := by
    have yz : y ≠ z := by
      intro h'
      subst y
      exact wp (leaf w (symR w z h))
    have yw : y ≠ w := by
      intro h'
      subst y
      exact irr w h
    simpa [flipAt,Ne.symm zw,yz,yw] using safe _ h
  intro x y h
  by_cases xz : x = z
  · subst x
    exact zcase y h
  by_cases xw : x = w
  · subst x
    exact wcase y h
  by_cases yz : y = z
  · subst y
    exact symE _ _ (zcase x (symR x z h))
  by_cases yw : y = w
  · subst y
    exact symE _ _ (wcase x (symR x w h))
  simpa [flipAt,xz,xw,yz,yw] using prior x y h

/-- C consists of occupied movable good neighbours of p. F bounds
the exceptional vertices which a candidate can use in the tree. -/
theorem switch_exists (R E : α → α → Prop) (p z : α)
    (symR : ∀ x y, R x y → R y x)
    (symE : ∀ x y, E x y → E y x)
    (irr : ∀ x, ¬ R x x)
    (prior : ∀ x y, R x y → E x y)
    (leaf : ∀ x, R z x → x = p)
    (zp : z ≠ p)
    (C F : Finset α) (N : α → Finset α)
    (cand : ∀ w ∈ C, w ≠ p ∧ z ≠ w ∧ E p w)
    (forbidden : ∀ w ∈ C, ∀ v, R w v → ¬ E z v → v ∈ F)
    (inc : ∀ v ∈ F, ∀ w ∈ C, R w v → w ∈ N v)
    (enough : (∑ v ∈ F, #(N v)) < #C) :
    ∃ w ∈ C, Function.Injective (flipAt z w) ∧ flipAt z w z = w ∧
      (∀ x, x ≠ z → x ≠ w → flipAt z w x = x) ∧
      ∀ x y, R x y → E (flipAt z w x) (flipAt z w y) := by
  have ns : ¬ C ⊆ F.biUnion N :=
    fun sub => (Nat.not_le.mpr enough) ((card_le_card sub).trans card_biUnion_le)
  obtain ⟨w,hw,hn⟩ := not_subset.mp ns
  obtain ⟨wp,zw,pw⟩ := cand w hw
  refine ⟨w, hw, flip_inj z w, by simp [flipAt], ?_, ?_⟩
  · intro x xz xw
    simp [flipAt,xz,xw]
  apply flip_edges R E p z w symR symE irr prior leaf wp zp zw pw
  intro x h
  by_contra no
  have hx := forbidden w hw x h no
  exact hn (mem_biUnion.mpr ⟨x,hx,inc x hx w hw h⟩)

omit [DecidableEq α] in
/-- The count for the mobile candidates of class A in irregular §5.
All fixed positions and all positions of class B can be discarded. -/
theorem enough_mobile {q b d e r J n m A B : ℕ}
    (C F : Finset α) (N : α → Finset α)
    (qe : e ≤ q) (qr : r ≤ q)
    (slack : d + 4*q ≤ b)
    (partition : m = n + A + B) (excess : A+d = b+1+J)
    (lower : m ≤ #C + n + B + 1 + e + r)
    (loss : #F + 1 ≤ e)
    (degrees : (∑ v ∈ F, #(N v)) ≤ 2 * #F + J) :
    (∑ v ∈ F, #(N v)) < #C := by omega

end Erdos.P580
