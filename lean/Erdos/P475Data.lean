module
public import Erdos.P475Split
public import Mathlib.Algebra.Field.ZMod

/-! Input data for the mirrored reductions at 59 and 67. -/
@[expose] public section
namespace Erdos.P475
open Finset
set_option maxHeartbeats 3200000
set_option maxRecDepth 16000

def Q59 : Finset (ZMod 59) := [1,3,4,5,7,9,12,15,16,17,19,20,21,22,25,26,27,28,29,35,36,41,45,46,48,49,51,53,57].toFinset

theorem data59 :
    Q59.card = 29 ∧ 1 ∈ Q59 ∧ 0 ∉ Q59 ∧ (∑ x ∈ Q59, x) = 0 ∧
    (∀ x ∈ Q59, -x ∉ Q59) ∧
    (∀ x : ZMod 59, x ≠ 0 → x ∈ Q59 ∨ -x ∈ Q59) := by
  decide +kernel

theorem mul59 : ∀ z : ZMod 59, z ≠ 0 →
      (∀ x ∈ Q59, z*x ∈ Q59) ∨ (∀ x ∈ Q59, -(z*x) ∈ Q59) := by
  decide +kernel

def Q67 : Finset (ZMod 67) := [1,4,6,9,10,14,15,16,17,19,21,22,23,24,25,26,29,33,35,36,37,39,40,47,49,54,55,56,59,60,62,64,65].toFinset

theorem data67 :
    Q67.card = 33 ∧ 1 ∈ Q67 ∧ 0 ∉ Q67 ∧ (∑ x ∈ Q67, x) = 0 ∧
    (∀ x ∈ Q67, -x ∉ Q67) ∧
    (∀ x : ZMod 67, x ≠ 0 → x ∈ Q67 ∨ -x ∈ Q67) := by
  decide +kernel

theorem mul67 : ∀ z : ZMod 67, z ≠ 0 →
      (∀ x ∈ Q67, z*x ∈ Q67) ∨ (∀ x ∈ Q67, -(z*x) ∈ Q67) := by
  decide +kernel


theorem valid_finite {F : Type} [AddCommGroup F] {l : List F}
    (h : ∀ j ∈ range (l.length+1), ∀ i ∈ range j, 0 < i →
         (l.take i).sum ≠ (l.take j).sum) : Valid l :=
  fun i j hi hij hj => h j (mem_range.mpr (by omega)) i (mem_range.mpr hij) hi

theorem sufficient {p : ℕ} [Fact p.Prime] (ho : 2 < p)
    {Q : Finset (ZMod p)} {r : ℕ}
    (d : Q.card = r ∧ 1 ∈ Q ∧ 0 ∉ Q ∧ (∑ x ∈ Q, x) = 0 ∧
      (∀ x ∈ Q, -x ∉ Q) ∧
      (∀ x : ZMod p, x ≠ 0 → x ∈ Q ∨ -x ∈ Q))
    (m : ∀ z : ZMod p, z ≠ 0 →
      (∀ x ∈ Q, z*x ∈ Q) ∨ (∀ x ∈ Q, -(z*x) ∈ Q))
    (full : HasOrder (joined Q Q))
    (cover : pairCover Q)
    (T : Finset (ZMod p)) (hn : 0 ∉ T) : HasOrder T := by
  obtain ⟨-,one,zero,hz,hd,all⟩ := d
  refine from_zero Fact.out ho ?_ T hn
  intro S h0 hs
  apply split_reduction cover one zero _ hz _ full _ _ hs
  · exact disjoint_left.mpr fun _ hx hy => hd _ hx (mem_refl.mp hy)
  · intro z h
    rcases m z h with hq|hq
    · left
      intro y hy
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hy
      exact hq _ hx
    · right
      intro y hy
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hy
      exact mem_refl.mpr (hq _ hx)

  · intro x hx
    have hh := all x (fun eq => h0 (eq ▸ hx))
    simpa only [joined,mem_union,mem_refl] using hh

local instance fact59 : Fact (Nat.Prime 59) := ⟨by decide⟩
local instance fact67 : Fact (Nat.Prime 67) := ⟨by decide⟩

def cycle59 : List (ZMod 59) := [1,2,4,8,16,32,5,10,20,40,21,42,25,50,41,23,46,33,7,14,28,56,53,47,35,11,22,44,29,58,57,55,51,43,27,54,49,39,19,38,17,34,9,18,36,13,26,52,45,31,3,6,12,24,48,37,15,30]

theorem full59 : HasOrder (joined Q59 Q59) := by
  refine ⟨cycle59, by decide +kernel, ?_, valid_finite ?_⟩
  · ext x
    exact (show ∀ x : ZMod 59, x ∈ cycle59.toFinset ↔
      x ∈ joined Q59 Q59 from by decide +kernel) x
  · decide +kernel

theorem reduce59 (cover : pairCover Q59) (T : Finset (ZMod 59)) (hn : 0 ∉ T) :
    HasOrder T :=
  sufficient (by decide) data59 mul59 full59 cover T hn

def cycle67 : List (ZMod 67) := [1,2,4,8,16,32,64,61,55,43,19,38,9,18,36,5,10,20,40,13,26,52,37,7,14,28,56,45,23,46,25,50,33,66,65,63,59,51,35,3,6,12,24,48,29,58,49,31,62,57,47,27,54,41,15,30,60,53,39,11,22,44,21,42,17,34]

theorem full67 : HasOrder (joined Q67 Q67) := by
  refine ⟨cycle67, by decide +kernel, ?_, valid_finite ?_⟩
  · ext x
    exact (show ∀ x : ZMod 67, x ∈ cycle67.toFinset ↔
      x ∈ joined Q67 Q67 from by decide +kernel) x
  · decide +kernel

theorem reduce67 (cover : pairCover Q67) (T : Finset (ZMod 67)) (hn : 0 ∉ T) :
    HasOrder T :=
  sufficient (by decide) data67 mul67 full67 cover T hn

end Erdos.P475
