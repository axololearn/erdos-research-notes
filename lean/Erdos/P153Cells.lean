module
public import Erdos.P153Problem

@[expose] public section
/-! A separated-family estimate for a finite Sidon set.
One translate for each occupied cell, with multiplicity at most two. -/
namespace Erdos.P153
open Finset

def cells (A : Finset ℕ) (L : ℕ) := A.image fun a => a/L

theorem cell_bounds {L : ℕ} (hl : 0 < L) (a : ℕ) :
    L*(a/L) ≤ a ∧ a < L*(a/L+1) :=
  ⟨Nat.mul_div_le _ _, Nat.lt_mul_div_succ a hl⟩

theorem same_cell {L a b : ℕ} (hl : 0 < L) (eq : a/L=b/L) :
    a < b+L ∧ b < a+L := by
  have ha := cell_bounds hl a
  have hb := cell_bounds hl b
  rw [eq,Nat.mul_succ] at ha
  rw [Nat.mul_succ] at hb
  omega

def companions (A : Finset ℕ) (L : ℕ) :=
  (A ×ˢ A).filter fun p => p.1/L=p.2/L

theorem companions_bound {A : Finset ℕ} {L : ℕ} (ha : NatSidon A) (hl : 0 < L) :
    (companions A L).card ≤ A.card + 2*L := by
  let U := companions A L
  let P := fun z : ℕ × ℕ => z.1 = z.2
  have diag : (U.filter P).card ≤ A.card := by
    refine card_le_card_of_injOn Prod.fst ?_ ?_
    · exact fun _ h => (mem_product.mp (mem_filter.mp (mem_filter.mp h).1).1).1
    · intro p hp q hq eq
      have e : p.1=p.2 := (mem_filter.mp hp).2
      have f : q.1=q.2 := (mem_filter.mp hq).2
      exact Prod.ext eq (e.symm.trans (eq.trans f))
  have others : (U.filter fun z => ¬ P z).card ≤ (range (2*L)).card := by
    refine card_le_card_of_injOn (fun z => L+z.1-z.2) ?_ ?_
    · intro p hp
      have h := same_cell hl (mem_filter.mp (mem_filter.mp hp).1).2
      rw [mem_coe, mem_range]
      change L+p.1-p.2 < 2*L
      omega
    · intro p hp q hq eq
      obtain ⟨h₁,ne⟩ := mem_filter.mp hp
      obtain ⟨h₂,_⟩ := mem_filter.mp hq
      obtain ⟨h₃,ev⟩ := mem_filter.mp h₁
      obtain ⟨h₄,ew⟩ := mem_filter.mp h₂
      obtain ⟨hx,hy⟩ := mem_product.mp h₃
      obtain ⟨hu,hv⟩ := mem_product.mp h₄
      have fp := same_cell hl ev
      have fq := same_cell hl ew
      change L+p.1-p.2=L+q.1-q.2 at eq
      rcases ha _ hx _ hv _ hy _ hu (by omega) with h | h
      · exact False.elim (ne h.1)
      · exact Prod.ext h.1 h.2.symm
  rw [card_range] at others
  have he := card_filter_add_card_filter_not (s:=U) P
  exact he ▸ Nat.add_le_add diag others

theorem cells_lower {A : Finset ℕ} {L : ℕ} (ha : NatSidon A) (hl : 0 < L) :
    A.card^2 ≤ (cells A L).card * (A.card + 2*L) := by
  let F := fun i => A.filter fun a => a/L=i
  have he : (∑ i ∈ cells A L, (F i).card) = A.card := by
    unfold F
    rw [sum_card_fiberwise_eq_card_filter]
    congr 1
    exact filter_true_of_mem fun a h => mem_image.mpr ⟨a,h,rfl⟩
  let G := fun i => F i ×ˢ F i
  have disj : (↑(cells A L) : Set ℕ).PairwiseDisjoint G := by
    intro i _ j _ ne
    refine disjoint_left.mpr fun z hi hj => ?_
    have e := (mem_filter.mp (mem_product.mp hi).1).2
    have f := (mem_filter.mp (mem_product.mp hj).1).2
    exact ne (e.symm.trans f)
  have sub : (cells A L).biUnion G ⊆ companions A L := by
    intro z hz
    obtain ⟨i,_,h⟩ := mem_biUnion.mp hz
    obtain ⟨hp,hq⟩ := mem_product.mp h
    obtain ⟨a,e⟩ := mem_filter.mp hp
    obtain ⟨b,f⟩ := mem_filter.mp hq
    exact mem_filter.mpr ⟨mem_product.mpr ⟨a,b⟩,e.trans f.symm⟩
  have le := le_trans (card_le_card sub) (companions_bound ha hl)
  rw [card_biUnion disj] at le
  simp only [G,card_product,←sq] at le
  have h := cauchy_nat (cells A L) (fun i => (F i).card)
  rw [he] at h
  exact le_trans h (Nat.mul_le_mul_left _ le)

def cellStrip (base L i : ℕ) := strip (base+L*i) (base+L*(i+1))

theorem strips_disjoint (base L : ℕ) (S : Finset ℕ) (offset : ℕ) :
    (↑S : Set ℕ).PairwiseDisjoint (fun i => cellStrip base L (i+offset)) := by
  intro i _ j _ ne
  refine disjoint_left.mpr fun z hi hj => ?_
  have a := mem_strip.mp hi
  have b := mem_strip.mp hj
  rcases Nat.lt_or_gt_of_ne ne with h|h
  · have := Nat.mul_le_mul_left L (show i+offset+1 ≤ j+offset by omega)
    omega
  · have := Nat.mul_le_mul_left L (show j+offset+1 ≤ i+offset by omega)
    omega

theorem sum_strips_le {base L D offset : ℕ} (S : Finset ℕ) (w : ℕ → ℕ)
    (hw : ∀ i, D ≤ i → w i = 0) :
    (∑ i ∈ S, ∑ x ∈ cellStrip base L (i+offset), w x) ≤ ∑ x ∈ range D, w x := by
  rw [← sum_biUnion (strips_disjoint base L S offset)]
  let B := S.biUnion fun i => cellStrip base L (i+offset)
  have h : (∑ x ∈ B ∩ range D, w x) = ∑ x ∈ B, w x := by
    refine sum_subset inter_subset_left (fun i hi hn => hw i ?_)
    by_contra hl
    exact hn (mem_inter.mpr ⟨hi,mem_range.mpr (by omega)⟩)
  rw [← h]
  exact sum_le_sum_of_subset inter_subset_right

end Erdos.P153
