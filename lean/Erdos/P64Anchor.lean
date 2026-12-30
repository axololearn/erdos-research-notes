module
public import Erdos.P64
public import Mathlib.Data.Finset.Lattice.Union
public import Mathlib.Data.Finset.Max

/-! Uncrossing small connected sets of boundary three.
The graph need not have large girth. -/
@[expose] public section
namespace Erdos.P64.Anchor
open Finset
variable {V : Type*} [DecidableEq V] {G : Graph V} {S T C : Finset V}

def hood (G : Graph V) (S : Finset V) := S ∪ S.biUnion G

def boundary (G : Graph V) (S : Finset V) := hood G S \ S

theorem mono (G : Graph V) (h : S ⊆ T) : hood G S ⊆ hood G T := by
  intro x hx
  rcases mem_union.mp hx with hx|hx
  · exact mem_union_left _ (h hx)
  obtain ⟨y,hy,xy⟩ := mem_biUnion.mp hx
  exact mem_union_right _ (mem_biUnion.mpr ⟨_,h hy,xy⟩)

theorem boundary_add (G : Graph V) (S : Finset V) :
    #(boundary G S) + #S = #(hood G S) :=
  card_sdiff_add_card_eq_card (subset_union_left (s₁ := S))

theorem submodular (G : Graph V) (S T : Finset V) :
    #(boundary G (S ∪ T)) + #(boundary G (S ∩ T)) ≤
      #(boundary G S) + #(boundary G T) := by
  have lu : hood G (S ∪ T) ⊆ hood G S ∪ hood G T := by
    intro x hx
    rcases mem_union.mp hx with hx|hx
    · rcases mem_union.mp hx with hx|hx
      · exact mem_union_left _ (mem_union_left _ hx)
      exact mem_union_right _ (mem_union_left _ hx)
    obtain ⟨y,hy,xy⟩ := mem_biUnion.mp hx
    rcases mem_union.mp hy with hs|ht
    · exact mem_union_left _ (mem_union_right _ (mem_biUnion.mpr ⟨_,hs,xy⟩))
    exact mem_union_right _ (mem_union_right _ (mem_biUnion.mpr ⟨_,ht,xy⟩))
  have li : hood G (S ∩ T) ⊆ hood G S ∩ hood G T := by
    intro x hx
    exact mem_inter.mpr ⟨mono G inter_subset_left hx,mono G inter_subset_right hx⟩
  have h1 := card_le_card lu
  have h2 := card_le_card li
  have h3 := card_union_add_card_inter (hood G S) (hood G T)
  have h4 := card_union_add_card_inter S T
  have h5 := boundary_add G (S ∪ T)
  have h6 := boundary_add G (S ∩ T)
  have h7 := boundary_add G S
  have h8 := boundary_add G T
  omega

def Linked (G : Graph V) (S : Finset V) : Prop :=
  ∀ A : Finset V, (S ∩ A).Nonempty → ¬S ⊆ A →
    ∃ x ∈ S ∩ A, ∃ y ∈ S, y ∉ A ∧ y ∈ G x

theorem unite (hs : Linked G S) (ht : Linked G T)
    (hi : (S ∩ T).Nonempty) : Linked G (S ∪ T) := by
  intro A ha hb
  have meet : (S ∩ A).Nonempty ∨ (T ∩ A).Nonempty := by
    obtain ⟨x,hx⟩ := ha
    obtain ⟨xu,xa⟩ := mem_inter.mp hx
    exact (mem_union.mp xu).imp (fun h => ⟨x,mem_inter.mpr ⟨h,xa⟩⟩)
        (fun h => ⟨x,mem_inter.mpr ⟨h,xa⟩⟩)
  obtain ⟨z,hz⟩ := hi
  obtain ⟨zs,zt⟩ := mem_inter.mp hz
  have chosen : ∃ B : Finset V, B ⊆ S ∪ T ∧ Linked G B ∧
       (B ∩ A).Nonempty ∧ ¬B ⊆ A := by
    by_cases s : S ⊆ A
    · exact ⟨T,subset_union_right,ht,⟨z,mem_inter.mpr ⟨zt,s zs⟩⟩,
        fun t => hb (union_subset s t)⟩
    by_cases t : T ⊆ A
    · exact ⟨S,subset_union_left,hs,⟨z,mem_inter.mpr ⟨zs,t zt⟩⟩,s⟩
    rcases meet with h|h
    · exact ⟨S,subset_union_left,hs,h,s⟩
    exact ⟨T,subset_union_right,ht,h,t⟩
  obtain ⟨B,hB,hL,b1,b2⟩ := chosen
  obtain ⟨x,hx,y,hy,yn,yx⟩ := hL A b1 b2
  obtain ⟨xb,xa⟩ := mem_inter.mp hx
  exact ⟨x,mem_inter.mpr ⟨hB xb,xa⟩,y,hB hy,yn,yx⟩

/-- Large connected set C, lower bound for all cuts touching C, and upper
size bound for connected small-order cuts imply a robust edge of C. -/
theorem anchor {K : ℕ} (hC : Linked G C) (large : K < #C)
    (low : ∀ S : Finset V, (S ∩ C).Nonempty → #S ≤ 2*K → 3 ≤ #(boundary G S))
    (size : ∀ S : Finset V, Linked G S → (S ∩ C).Nonempty →
      #S ≤ 2*K → #(boundary G S) ≤ 3 → #S ≤ K)
    (k : 0 < K) :
    ∃ x ∈ C, ∃ y ∈ C, y ∈ G x ∧
      ∀ S : Finset V, Linked G S → x ∈ S → y ∈ S → #S ≤ 2*K →
        4 ≤ #(boundary G S) := by
  classical
  by_contra neg
  have cheap {x y : V} (hx : x ∈ C) (hy : y ∈ C) (he : y ∈ G x) :
      ∃ S : Finset V, Linked G S ∧ x ∈ S ∧ y ∈ S ∧ #S ≤ K ∧ #(boundary G S) ≤ 3 := by
    have h : ¬∀ S : Finset V, Linked G S → x ∈ S → y ∈ S → #S ≤ 2*K →
        4 ≤ #(boundary G S) := fun a => neg ⟨x,hx,y,hy,he,a⟩
    push Not at h
    obtain ⟨S,hs,xs,ys,sm,b⟩ := h
    exact ⟨S,hs,xs,ys,size S hs ⟨x,mem_inter.mpr ⟨xs,hx⟩⟩ sm (by omega),by omega⟩
  let F := fun S : Finset V => Linked G S ∧ (S ∩ C).Nonempty ∧
    #S ≤ K ∧ #(boundary G S) ≤ 3
  have someF : ∃ n ∈ range (K+1), ∃ S, F S ∧ #S = n := by
    obtain ⟨x,hx⟩ := card_pos.mp (show 0 < #C by omega)
    have ne : ¬ C ⊆ {x} := by
      intro h
      have := card_le_card h
      rw [card_singleton] at this
      omega
    obtain ⟨a,ha,b,hb,_,e⟩ := hC {x} ⟨x,mem_inter.mpr ⟨hx,mem_singleton_self _⟩⟩ ne
    obtain ⟨S,hS,sa,_,sm,bnd⟩ := cheap (mem_inter.mp ha).1 hb e
    exact ⟨_,mem_range.mpr (Nat.lt_succ_of_le sm),S,
      ⟨hS,⟨a,mem_inter.mpr ⟨sa,(mem_inter.mp ha).1⟩⟩,sm,bnd⟩,rfl⟩
  let inds := (range (K+1)).filter fun n => ∃ S, F S ∧ #S=n
  have ine : inds.Nonempty := by
    obtain ⟨n,h1,h2⟩ := someF
    exact ⟨n,mem_filter.mpr ⟨h1,h2⟩⟩
  obtain ⟨S,⟨hs,hit,sm,bnd⟩,eq⟩ := (mem_filter.mp (max'_mem inds ine)).2
  obtain ⟨u,hu⟩ := hit
  obtain ⟨us,uc⟩ := mem_inter.mp hu
  obtain ⟨x,hx,y,hy,yn,e⟩ := hC S ⟨u,mem_inter.mpr ⟨uc,us⟩⟩
      (fun h => (Nat.not_le_of_lt large) ((card_le_card h).trans sm))
  obtain ⟨xc,xs⟩ := mem_inter.mp hx
  obtain ⟨T,ht,xt,yt,tm,bt⟩ := cheap xc hy e
  have ub := submodular G S T
  have inter := low (S ∩ T) ⟨x,mem_inter.mpr ⟨mem_inter.mpr ⟨xs,xt⟩,xc⟩⟩
      ((card_le_card inter_subset_left).trans (by omega))
  have su := unite hs ht ⟨x,mem_inter.mpr ⟨xs,xt⟩⟩
  have hu' : ((S ∪ T) ∩ C).Nonempty := ⟨x,mem_inter.mpr ⟨mem_union_left _ xs,xc⟩⟩
  have bu : #(boundary G (S ∪ T)) ≤ 3 := by omega
  have um := size _ su hu' ((card_union_le S T).trans (by omega)) bu
  have maxi := le_max' inds _ (mem_filter.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le um),
      S ∪ T,⟨su,hu',um,bu⟩,rfl⟩)
  have lt := card_lt_card (show S ⊂ S ∪ T from
    ⟨subset_union_left,fun h => yn (h (mem_union_right _ yt))⟩)
  omega

end Erdos.P64.Anchor
