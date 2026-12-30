module
public import Erdos.P810Centers
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Abel

/-! Differences in a separated shell produce rainbow rectangles. -/
@[expose] public section
namespace Erdos.P810.Shell
variable {G : Type} [AddCommGroup G]

def NoTriple (Z : Set G) : Prop :=
  ∀ z v : G, z ∈ Z → z + v ∈ Z → z - v ∈ Z → v = 0

def Edge (X Y Z : Set G) (x y z : G) : Prop :=
  x ∈ X ∧ y ∈ Y ∧ z ∈ Z ∧ y - x = z

theorem unique {X Y Z : Set G} {x y z u : G}
    (h : Edge X Y Z x y z) (k : Edge X Y Z x y u) : z = u :=
  h.2.2.2.symm.trans k.2.2.2

theorem rainbow (X Y : Set G) {Z : Set G} (hs : NoTriple Z) :
    Centers.Matrix (Edge X Y Z) := by
  constructor
  · intro x y z c h k
    exact sub_left_inj.mp (h.2.2.2.trans k.2.2.2.symm)
  · intro x y z c h k
    exact sub_right_inj.mp (h.2.2.2.trans k.2.2.2.symm)
  · intro x y u w c a b xu _ h k i j
    have ha : c + (u-x) = a := by
      rw [← k.2.2.2, ← i.2.2.2]
      abel
    have hb : c - (u-x) = b := by
      rw [← h.2.2.2, ← j.2.2.2]
      abel
    apply xu
    exact (sub_eq_zero.mp (hs c (u-x) h.2.2.1 (ha.symm ▸ i.2.2.1)
      (hb.symm ▸ j.2.2.1))).symm

variable {d : ℕ}
noncomputable def sq (x : Fin d → ℝ) : ℝ := ∑ i, x i ^ 2

theorem parallelogram (x v : Fin d → ℝ) :
    sq (x + v) + sq (x - v) = 2 * sq x + 2 * sq v := by
  unfold sq
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro i _
  change (x i + v i)^2 + (x i - v i)^2 = _
  ring

theorem separated {R w : ℝ} {Z : Set (Fin d → ℝ)}
    (range : ∀ z ∈ Z, R - w ≤ sq z ∧ sq z ≤ R)
    (gap : ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b → w < sq (a-b)) :
    NoTriple Z := by
  intro z v hz hp hm
  by_contra hv
  have hne : z + v ≠ z := fun h => hv (add_left_cancel (h.trans (add_zero z).symm))
  have hgap := gap (z+v) hp z hz hne
  rw [add_sub_cancel_left] at hgap
  linarith only [hgap, (range z hz).1, (range _ hp).2, (range _ hm).2,
    parallelogram z v]

end Erdos.P810.Shell
