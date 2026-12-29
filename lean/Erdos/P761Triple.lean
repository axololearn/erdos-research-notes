module
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Finset.Powerset

/-! A forest coloring of the triple shift graph. The input consists of
ordered blocks of Boolean ideals. Every copy except the last within a
block has a different slot (a maximal set, a color of that set). -/
@[expose] public section
namespace Erdos.P761.Triple
open Finset

variable {X C : Type*} [LinearOrder X] [DecidableEq C]

structure Blocks (X C : Type*) [LinearOrder X] [DecidableEq C] where
  ideal : X → Finset (Finset C)
  slot : X → Finset C × C
  down : ∀ y A B, A ⊆ B → B ∈ ideal y → A ∈ ideal y
  order : ∀ x y, x < y → ideal x ⊆ ideal y → ideal x = ideal y
  active : ∀ x y, x < y → ideal x = ideal y →
    (slot x).1 ∈ ideal y ∧ (slot x).2 ∈ (slot x).1 ∧
      ∀ A ∈ ideal y, (slot x).1 ⊆ A → (slot x).1 = A
  distinct : ∀ x x' y, x < y → x' < y → ideal x = ideal y → ideal x' = ideal y →
    slot x = slot x' → x = x'

variable (b : Blocks X C) {x y z w : X}

noncomputable def diff {α : Type*} (u : α) (S T : Finset α) : α := by
  classical
  exact if h : ∃ a ∈ S, a ∉ T then h.choose else u

private theorem diff_mem {α : Type*} (u : α) {S T : Finset α} (h : ¬ S ⊆ T) :
    diff u S T ∈ S ∧ diff u S T ∉ T := by
  have h' : ∃ a ∈ S, a ∉ T := by
    by_contra! h'
    exact h fun _ ha => h' _ ha
  unfold diff
  rw [dite_eq_left h']
  exact h'.choose_spec

noncomputable def Blocks.palette (b : Blocks X C) (x y : X) : Finset C :=
  if b.ideal x = b.ideal y then (b.slot x).1 else diff ∅ (b.ideal x) (b.ideal y)

theorem outgoing (h : x < y) : b.palette x y ∈ b.ideal x := by
  unfold Blocks.palette
  split
  · rename_i eq
    rw [eq]
    exact (b.active _ _ h eq).1
  · rename_i ne
    exact (diff_mem ∅ (mt (b.order x y h) ne)).1

theorem conflict (h : x < y) (k : y < z) (bad : b.palette x y ⊆ b.palette y z) :
    b.ideal x = b.ideal y ∧ (b.slot x).1 = b.palette y z ∧
    (b.slot x).2 ∈ b.palette x y := by
  have hx := b.down _ _ _ bad (outgoing b k)
  have eq : b.ideal x = b.ideal y := by
    by_contra ne
    rw [Blocks.palette, ite_eq_right ne] at hx
    exact (diff_mem ∅ (mt (b.order x y h) ne)).2 hx
  have flag := b.active x y h eq
  have pe : b.palette x y = (b.slot x).1 := by rw [Blocks.palette, ite_eq_left eq]
  rw [pe] at bad ⊢
  exact ⟨eq,flag.2.2 _ (outgoing b k) bad, flag.2.1⟩

noncomputable def Blocks.paint (b : Blocks X C) (x y z : X) : C :=
  if b.palette x y ⊆ b.palette y z then (b.slot x).2
  else diff (b.slot x).2 (b.palette x y) (b.palette y z)

theorem admissible (h : x < y) (k : y < z) : b.paint x y z ∈ b.palette x y := by
  unfold Blocks.paint
  split
  · rename_i bad
    exact (conflict b h k bad).2.2
  · rename_i good
    exact (diff_mem _ good).1

theorem forced (g : w < x) (h : x < y) (k : y < z)
    (same : b.paint w x y = b.paint x y z) :
    b.ideal w = b.ideal x ∧ b.slot w = (b.palette x y, b.paint x y z) := by
  have hit : b.paint w x y ∈ b.palette x y := same.symm ▸ admissible b h k
  unfold Blocks.paint at hit same
  split at hit
  · rename_i bad
    obtain ⟨eq,flag,_⟩ := conflict b g h bad
    rw [ite_eq_left bad] at same
    exact ⟨eq,Prod.ext flag same⟩
  · rename_i good
    exact False.elim ((diff_mem (b.slot w).2 good).2 hit)

def valid (v : X × X × X) := v.1 < v.2.1 ∧ v.2.1 < v.2.2
def next (v u : X × X × X) := v.2.1 = u.1 ∧ v.2.2 = u.2.1
def adj (v u : X × X × X) := next v u ∨ next u v
noncomputable def Blocks.color (b : Blocks X C) (v : X × X × X) :=
  b.paint v.1 v.2.1 v.2.2

/-- Every nonempty finite monochromatic induced subgraph has a vertex
with at most one neighbor. This suffices to exclude every undirected cycle. -/
theorem forest (S : Finset (X × X × X)) (hs : S.Nonempty) (c : C)
    (hc : ∀ v ∈ S, valid v ∧ b.color v = c) :
    ∃ v ∈ S, ∀ u ∈ S, adj u v → ∀ u' ∈ S, adj u' v → u = u' := by
  obtain ⟨⟨x,y,z⟩,hv,hmax⟩ := S.exists_max_image Prod.fst hs
  refine ⟨(x,y,z),hv,?_⟩
  obtain ⟨⟨h,k⟩,col⟩ := hc _ hv
  have prev (u : X × X × X) (hu : u ∈ S) (ha : adj u (x,y,z)) :
      u.1 < x ∧ u.2 = (x,y) ∧ b.ideal u.1 = b.ideal x ∧
        b.slot u.1 = (b.palette x y, b.paint x y z) := by
    obtain ⟨w,v,t⟩ := u
    obtain ⟨⟨g,_⟩,color⟩ := hc _ hu
    rcases ha with ⟨rfl,rfl⟩ | ⟨e,_⟩
    · exact ⟨g,rfl,forced b g h k (color.trans col.symm)⟩
    · exact False.elim ((not_lt_of_ge (hmax _ hu)) (by rw [← e]; exact h))
  intro u hu au v h' av
  obtain ⟨g,uv,e,s⟩ := prev _ hu au
  obtain ⟨g',vv,e',s'⟩ := prev _ h' av
  exact Prod.ext (b.distinct _ _ _ g g' e e' (s.trans s'.symm)) (uv.trans vv.symm)

end Erdos.P761.Triple
