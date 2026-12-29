module
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Finset.Max
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

public import Mathlib.Algebra.BigOperators.Ring.Finset

/-! The sampling and disjoint-test step in arcos.md §4. The hypotheses on
incidence counts are exact finite inequalities, with no asymptotic notation.
All omissions are allowed to depend on the bit word. -/
@[expose] public section
namespace Erdos.P153
open Finset
variable {V E X : Type} [DecidableEq V] [DecidableEq E]

/-- Keep exactly those rows whose support is a subset of Y. -/
def rows (edges : Finset E) (pts : E → Finset V) (Y : Finset V) : Finset E :=
  edges.filter fun e => pts e ⊆ Y

omit [DecidableEq E] in
theorem mem_rows {edges : Finset E} {pts : E → Finset V} {Y : Finset V} {e : E} :
    e ∈ rows edges pts Y ↔ e ∈ edges ∧ pts e ⊆ Y := mem_filter

/-- Number of s-subsets through a fixed d-subset. -/
theorem through_count {P T : Finset V} {s : ℕ} (ts : T.card ≤ s) (sub : T ⊆ P) :
    ((P.powersetCard s).filter fun Y => T ⊆ Y).card =
      (P.card - T.card).choose (s - T.card) := by
  classical
  rw [← card_sdiff_of_subset sub, ← card_powersetCard]
  refine card_bij (fun Y _ => Y \ T) ?_ ?_ ?_
  · intro Y hy
    obtain ⟨hy, ht⟩ := mem_filter.mp hy
    obtain ⟨ys, yc⟩ := mem_powersetCard.mp hy
    exact mem_powersetCard.mpr ⟨sdiff_subset_sdiff ys (Subset.refl _),
      by rw [card_sdiff_of_subset ht, yc]⟩
  · intro Y hy Z hz e
    have h := congrArg (fun u : Finset V => u ∪ T) e
    simpa only [sdiff_union_of_subset (mem_filter.mp hy).2,
      sdiff_union_of_subset (mem_filter.mp hz).2] using h
  · intro Z hz
    obtain ⟨zs, zc⟩ := mem_powersetCard.mp hz
    have hd : Disjoint T Z := disjoint_left.mpr fun _ ht h => (mem_sdiff.mp (zs h)).2 ht
    refine ⟨T ∪ Z, mem_filter.mpr ⟨mem_powersetCard.mpr ⟨union_subset sub
      (Subset.trans zs sdiff_subset), ?_⟩, subset_union_left⟩, ?_⟩
    · rw [card_union_of_disjoint hd]
      omega
    · ext x
      simp only [mem_sdiff, mem_union]
      constructor
      · rintro ⟨(h | h), hn⟩
        · exact False.elim (hn h)
        · exact h
      · exact fun h => ⟨Or.inr h, (mem_sdiff.mp (zs h)).2⟩

omit [DecidableEq E] in
theorem sum_rows {P : Finset V} {s d : ℕ} {edges : Finset E} {pts : E → Finset V}
    (ds : d ≤ s) (h : ∀ e ∈ edges, pts e ⊆ P ∧ (pts e).card = d) :
    (∑ Y ∈ P.powersetCard s, (rows edges pts Y).card) =
       edges.card * (P.card-d).choose (s-d) := by
  classical
  calc
    _ = ∑ Y ∈ P.powersetCard s, ∑ e ∈ edges, if pts e ⊆ Y then 1 else 0 := by
      apply sum_congr rfl
      intro Y _
      rw [← sum_filter]
      simp [rows]
    _ = ∑ e ∈ edges, (P.card-d).choose (s-d) := by
      rw [sum_comm]
      apply sum_congr rfl
      intro e he
      obtain ⟨h₁, h₂⟩ := h e he
      rw [← sum_filter]
      simp only [sum_const, nsmul_eq_mul, Nat.cast_id, mul_one,
        through_count (by omega : (pts e).card ≤ s) h₁, h₂]
    _ = _ := by simp [sum_const]

def pairPts (pts : E → Finset V) (p : E × E) := pts p.1 ∪ pts p.2

/-- An oriented list of conflicts suffices. It need not contain both
orientations of a pair, and extra distinct pairs are permitted. -/
def Covers (G : Finset E) (L : E → Finset X) (C : Finset (E × E)) : Prop :=
  ∀ e ∈ G, ∀ f ∈ G, e ≠ f → ¬ Disjoint (L e) (L f) → (e,f) ∈ C ∨ (f,e) ∈ C

/-- The integer form of the expectation inequality in (6). -/
def Budget (k s n c₃ c₄ b t : ℕ) : Prop :=
  c₃ * (k-3).choose (s-3) + c₄ * (k-4).choose (s-4) +
    16 * (b * (k-2).choose (s-2)) + k.choose s * t ≤ n * (k-2).choose (s-2)

omit [DecidableEq E] in
theorem matrix_sample {P : Finset V} {s t : ℕ} {G B : Finset E}
    {pts : E → Finset V} {C₃ C₄ : Finset (E × E)}
    (hs : 4 ≤ s) (sk : s ≤ P.card)
    (hg : ∀ e ∈ G, pts e ⊆ P ∧ (pts e).card = 2)
    (hb : ∀ e ∈ B, pts e ⊆ P ∧ (pts e).card = 2)
    (h₃ : ∀ p ∈ C₃, pairPts pts p ⊆ P ∧ (pairPts pts p).card = 3)
    (h₄ : ∀ p ∈ C₄, pairPts pts p ⊆ P ∧ (pairPts pts p).card = 4)
    (h : Budget P.card s G.card C₃.card C₄.card B.card t) :
    ∃ Y ∈ P.powersetCard s,
      (rows C₃ (pairPts pts) Y).card + (rows C₄ (pairPts pts) Y).card +
        16 * (rows B pts Y).card + t ≤ (rows G pts Y).card := by
  classical
  by_contra hn
  have hlt : ∀ Y ∈ P.powersetCard s, (rows G pts Y).card <
      (rows C₃ (pairPts pts) Y).card + (rows C₄ (pairPts pts) Y).card +
         16 * (rows B pts Y).card + t :=
    fun Y hY => Nat.lt_of_not_ge fun hle => hn ⟨Y, hY, hle⟩
  have hsum := sum_lt_sum_of_nonempty (powersetCard_nonempty.mpr sk) hlt
  simp only [sum_add_distrib, ← mul_sum, sum_const, nsmul_eq_mul, Nat.cast_id, card_powersetCard] at hsum
  rw [sum_rows (by omega : 2 ≤ s) hg, sum_rows (by omega : 3 ≤ s) h₃,
      sum_rows (by omega : 4 ≤ s) h₄, sum_rows (by omega : 2 ≤ s) hb] at hsum
  exact Nat.not_lt_of_ge h hsum

/-- Remove only one endpoint of every listed contact. -/
theorem prune_contacts {Y : Finset V} {G : Finset E} {L : E → Finset X}
    {pts : E → Finset V} {C₃ C₄ : Finset (E × E)}
    (cov : Covers G L (C₃ ∪ C₄)) :
    ∃ A ⊆ rows G pts Y,
      (A : Set E).Pairwise (fun e f => Disjoint (L e) (L f)) ∧
      (rows G pts Y).card ≤ A.card + (rows C₃ (pairPts pts) Y).card +
        (rows C₄ (pairPts pts) Y).card := by
  let D := rows C₃ (pairPts pts) Y ∪ rows C₄ (pairPts pts) Y
  let U := D.image Prod.fst
  refine ⟨rows G pts Y \ U, sdiff_subset, ?_, ?_⟩
  · have del (e f : E) (he : e ∈ rows G pts Y) (hf : f ∈ rows G pts Y)
        (hc : (e,f) ∈ C₃ ∪ C₄) : e ∈ U := by
      apply mem_image.mpr
      refine ⟨(e,f), ?_, rfl⟩
      have hh : pairPts pts (e,f) ⊆ Y :=
        union_subset (mem_rows.mp he).2 (mem_rows.mp hf).2
      exact mem_union.mpr ((mem_union.mp hc).imp (fun x => mem_rows.mpr ⟨x,hh⟩)
        (fun x => mem_rows.mpr ⟨x,hh⟩))
    intro e he f hf ne
    have ae := mem_sdiff.mp he
    have af := mem_sdiff.mp hf
    by_contra nd
    rcases cov e (mem_rows.mp ae.1).1 f (mem_rows.mp af.1).1 ne nd with h | h
    · exact ae.2 (del e f ae.1 af.1 h)
    · exact af.2 (del f e af.1 ae.1 h)
  · have hl : U.card ≤ D.card := card_image_le
    have hl₂ : D.card ≤ (rows C₃ (pairPts pts) Y).card +
        (rows C₄ (pairPts pts) Y).card := card_union_le _ _
    have hl₃ := card_le_card_sdiff_add_card (s := rows G pts Y) (t := U)
    omega


def Matching (U : Finset E) (L : E → Finset X) : Prop :=
  (U : Set E).Pairwise (fun e f => Disjoint (L e) (L f))

/-- The graph on a witness must use every row available on the witness.
It must not depend on the proof's pruning, omissions or the bits. -/
def MaxTests (W : Finset E) (L : E → Finset X) (U : Finset E) : Prop :=
  U ⊆ W ∧ Matching U L ∧ ∀ A ⊆ W, Matching A L → A.card ≤ U.card

omit [DecidableEq E] in
theorem max_tests_exists (W : Finset E) (L : E → Finset X) : ∃ U, MaxTests W L U := by
  classical
  let s := W.powerset.filter fun A => Matching A L
  have hn : s.Nonempty := by
    refine ⟨∅, mem_filter.mpr ⟨mem_powerset.mpr (empty_subset _), ?_⟩⟩
    simp [Matching]
  obtain ⟨U, hu, hmax⟩ := exists_max_image s card hn
  obtain ⟨hu, hm⟩ := mem_filter.mp hu
  exact ⟨U, mem_powerset.mp hu, hm, fun A hs ha =>
    hmax A (mem_filter.mpr ⟨mem_powerset.mpr hs, ha⟩)⟩

/-- Any choice of maximum matching passes. In particular, the witness may
be chosen *after* the omitted labels have been specified. -/
theorem disjoint_witness {P : Finset V} {s t : ℕ} {G B : Finset E}
    {pts : E → Finset V} {C₃ C₄ : Finset (E × E)} {L : E → Finset X}
    {test : Finset V → Finset E}
    (hs : 4 ≤ s) (sk : s ≤ P.card)
    (hg : ∀ e ∈ G, pts e ⊆ P ∧ (pts e).card = 2)
    (hb : ∀ e ∈ B, pts e ⊆ P ∧ (pts e).card = 2)
    (h₃ : ∀ p ∈ C₃, pairPts pts p ⊆ P ∧ (pairPts pts p).card = 3)
    (h₄ : ∀ p ∈ C₄, pairPts pts p ⊆ P ∧ (pairPts pts p).card = 4)
    (cov : Covers G L (C₃ ∪ C₄))
    (h : Budget P.card s G.card C₃.card C₄.card B.card t)
    (hfull : ∀ Y ∈ P.powersetCard s, rows G pts Y ⊆ test Y) :
    ∃ Y ∈ P.powersetCard s, ∀ U, MaxTests (test Y) L U →
      16 * (rows B pts Y).card + t ≤ U.card := by
  obtain ⟨Y, hy, h₀⟩ := matrix_sample hs sk hg hb h₃ h₄ h
  obtain ⟨A, ha, hm, hn⟩ := prune_contacts (pts := pts) (Y := Y) cov
  refine ⟨Y, hy, ?_⟩
  intro U hu
  have := hu.2.2 A (Subset.trans ha (hfull Y hy)) hm
  omega

omit [DecidableEq E] in
theorem successful_survivor {U Bad : Finset E} {t : ℕ} (pass : E → Bool) (ht : 0 < t)
    (hN : 16 * Bad.card + t ≤ U.card)
    (hpass : U.card ≤ 8 * (U.filter (fun e => pass e = true)).card) :
    ∃ e ∈ U, pass e = true ∧ e ∉ Bad := by
  classical
  by_contra hn
  have sub : U.filter (fun e => pass e = true) ⊆ Bad := by
    intro e he
    obtain ⟨hu, h⟩ := mem_filter.mp he
    exact Classical.byContradiction fun hb => hn ⟨e, hu, h, hb⟩
  have := card_le_card sub
  omega

end Erdos.P153
