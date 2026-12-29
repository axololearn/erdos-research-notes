module
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Card

/-! A family with no dense pair of disjoint subfamilies has intersecting
frequent pairs of symbols. -/
@[expose] public section
namespace Erdos.P761.Stars
open Finset
variable {α : Type*} [DecidableEq α]

def core (V : Finset (Finset α)) (p : Finset α) := V.filter (p ⊆ ·)
def touch (V : Finset (Finset α)) (p : Finset α) := V.filter (¬Disjoint p ·)

def Sparse (V : Finset (Finset α)) (l : ℕ) : Prop :=
  ∀ A B, A ⊆ V → B ⊆ V → Disjoint A B → l ≤ #A → l ≤ #B →
  ∃ a ∈ A, #B < 4 * #(touch B a)

variable {V : Finset (Finset α)} {p q : Finset α} {k l D : ℕ}

theorem count_touch (deg : ∀ r, #r = 3 → #(core V r) ≤ D)
    (h : #p = 2) (d : Disjoint q p) :
    #(touch (core V p) q) ≤ #q * D := by
  have cov : touch (core V p) q ⊆ q.biUnion (fun i => core V (insert i p)) := by
    intro a ha
    obtain ⟨am, ad⟩ := mem_filter.mp ha
    obtain ⟨av, ap⟩ := mem_filter.mp am
    obtain ⟨i, iq, ia⟩ := not_disjoint_iff.mp ad
    exact mem_biUnion.mpr ⟨i, iq, mem_filter.mpr ⟨av, insert_subset ia ap⟩⟩
  refine (card_le_card cov).trans (card_biUnion_le_card_mul _ _ _ ?_)
  intro i hi
  apply deg
  rw [card_insert_of_notMem (disjoint_left.mp d hi), h]

theorem frequent_intersect (s : Sparse V l) (uniform : ∀ a ∈ V, #a = k)
    (deg : ∀ r, #r = 3 → #(core V r) ≤ D) (hk : 1 ≤ k)
    (hp : #p = 2) (hq : #q = 2)
    (fp : 16 * (k * D) + 4 * l < #(core V p))
    (fq : 16 * (k * D) + 4 * l < #(core V q)) : ¬ Disjoint p q := by
  intro hd
  let A := core V p \ touch (core V p) q
  have av : A ⊆ V := fun _ ha => (mem_filter.mp (mem_sdiff.mp ha).1).1
  have ad : ∀ a ∈ A, Disjoint a q := by
    intro a ha
    exact Disjoint.symm (by
      by_contra he
      exact (mem_sdiff.mp ha).2 (mem_filter.mpr ⟨(mem_sdiff.mp ha).1, he⟩))
  have ab : Disjoint A (core V q) := by
    rw [disjoint_left]
    intro a ha hb
    have pos : 0 < #q := by omega
    obtain ⟨i, iq⟩ := card_pos.mp pos
    exact disjoint_left.mp (ad a ha) ((mem_filter.mp hb).2 iq) iq
  have large : l ≤ #A := by
    have e := card_sdiff_add_card_eq_card (show touch (core V p) q ⊆ core V p from filter_subset _ _)
    have b := count_touch deg hp hd.symm
    rw [hq] at b
    have r := Nat.mul_le_mul_right D hk
    unfold A
    omega
  obtain ⟨a, ha, nh⟩ := s A (core V q) av (filter_subset _ _) ab large (by omega)
  have b := count_touch deg hq (ad a ha)
  rw [uniform a (av ha)] at b
  omega

end Erdos.P761.Stars
