module
public import Erdos.P64

/-! The one-defect half-order exclusion implies that bipartite parts
of that order avoiding all dyadic cycles have four or more defects. -/
@[expose] public section
namespace Erdos.P64
open Finset

variable {V : Type*} [DecidableEq V]

theorem simple_join {G : Graph V} (g : Simple G) {x y : V} (ne : x ≠ y) :
    Simple (join G x y) where
  loop v := by
    rw [mem_join ne]
    rintro (h | ⟨h,h'⟩ | ⟨h,h'⟩)
    · exact g.loop v h
    · exact ne (h.symm.trans h')
    · exact ne (h'.symm.trans h)
  symm u v := by
    rw [mem_join ne, mem_join ne]
    rintro (h | ⟨h,h'⟩ | ⟨h,h'⟩)
    · exact .inl (g.symm _ _ h)
    · exact .inr (.inr ⟨h',h⟩)
    · exact .inr (.inl ⟨h',h⟩)

omit [DecidableEq V] in
theorem third {G : Graph V} {c : V → Bool} (col : Paint G c) (mind : ∀ u, 2 ≤ #(G u))
    (v : V) : ∃ w, v ≠ w ∧ c v = c w := by
  obtain ⟨u,hu,_⟩ := exists_mem_ne (show 1 < #(G v) from mind v) v
  obtain ⟨w,hw,ne⟩ := exists_mem_ne (show 1 < #(G u) from mind u) v
  have a := col _ _ hu
  have b := col _ _ hw
  exact ⟨w,ne.symm,by cases hv : c v <;> cases hu' : c u <;> cases hw' : c w <;>
    simp [hv,hu',hw'] at a b ⊢⟩

variable [Fintype V]

def defects (G : Graph V) : Finset V := univ.filter (fun v => #(G v) = 2)

def Small (V : Type*) [Fintype V] : Prop :=
  ∀ G : Graph V, Simple G → Safe G → (∀ v, 2 ≤ #(G v)) → 2 ≤ #(defects G)

theorem four (small : Small V) {G : Graph V} (g : Simple G) (s : Safe G)
    (mind : ∀ u, 2 ≤ #(G u)) {c : V → Bool} (col : Paint G c) :
    4 ≤ #(defects G) := by
  have forbid (x y w : V) (ne : x ≠ y) (same : c x = c y)
      (cover : ∀ z ∈ defects G, z = x ∨ z = y ∨ z = w) : False := by
    have ex : y ∉ G x := fun h => col x y h same
    have ey : x ∉ G y := fun h => col y x h same.symm
    have grow (u : V) : #(join G x y u) =
        #(G u) + (if u = x ∨ u = y then 1 else 0) := by
      by_cases ux : u = x
      · simp [join, ux, card_insert_of_notMem ex]
      by_cases uy : u = y
      · simp [join, uy, Ne.symm ne, card_insert_of_notMem ey]
      simp [join, ux, uy]
    have le : defects (join G x y) ⊆ {w} := by
      intro z hz
      have deg := (mem_filter.mp hz).2
      rw [grow] at deg
      have dz := mind z
      split at deg
      · omega
      next bad =>
        have orig : z ∈ defects G := mem_filter.mpr ⟨mem_univ _, by omega⟩
        rcases cover z orig with eq | eq | eq
        · exact (bad (.inl eq)).elim
        · exact (bad (.inr eq)).elim
        · exact mem_singleton.mpr eq
    have lower := small _ (simple_join g ne) (safe_join s col ne same)
      (fun v => by rw [grow]; have := mind v; omega)
    have upper := card_le_card le
    rw [card_singleton] at upper
    omega
  have n := small _ g s mind
  by_contra bad
  by_cases two : #(defects G) = 2
  · obtain ⟨u,v,_,e⟩ := card_eq_two.mp two
    obtain ⟨w,ne,same⟩ := third col mind u
    apply forbid u w v ne same
    intro z hz
    simp [e] at hz
    exact hz.imp_right Or.inr
  obtain ⟨u,v,w,uv,uw,vw,e⟩ := card_eq_three.mp (show #(defects G) = 3 by omega)
  by_cases eq : c u = c v
  · exact forbid u v w uv eq (by simp [e])
  by_cases eq' : c u = c w
  · exact forbid u w v uw eq' (by simp [e])
  have same : c v = c w := by
    cases a : c u <;> cases b : c v <;> cases d : c w <;> simp [a,b,d] at eq eq' ⊢
  exact forbid v w u vw same (by simp [e])

end Erdos.P64
