module
public import Erdos.P84Prism
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Set.Finite.Basic

@[expose] public section
namespace Erdos.P84.Prism
namespace Model
variable {n : ℕ}

theorem dist_range {m u : Model n} (gu : u.Good) (hr : m.obs = u.obs) :
    Set.range m.dist ⊆ Set.range u.dist := by
  intro z hz
  obtain ⟨a,rfl⟩ := hz
  simp only [obs,Prod.mk.injEq] at hr
  obtain ⟨hK,hT,hM,hE,hJ⟩ := hr
  obtain ⟨i,hi⟩ := show m.T a ∈ Set.range u.T from hT ▸ Set.mem_range_self a
  obtain ⟨j,hj⟩ := show m.M a ∈ Set.range u.M from hM ▸ Set.mem_range_self a
  obtain ⟨k,hk⟩ := show m.E a ∈ Set.range u.E from hE ▸ Set.mem_range_self a
  obtain ⟨l,hl⟩ := show m.J a ∈ Set.range u.J from hJ ▸ Set.mem_range_self a
  have hm := gu.match4 i j k l (by rw [hi,hj,hk,hl,← hK]; unfold T M E J; omega)
  obtain ⟨rfl,rfl,rfl⟩ := hm
  unfold T at hi
  unfold M at hj
  exact ⟨i,by omega⟩

theorem realizes {m : Model n} (x y : ℤ) (hx : x ∈ Set.range m.s)
    (hy : y ∈ Set.range m.s) (hs : StrictMono m.s) (h : x < y) :
    y-x ∈ Set.range m.dist := by
  obtain ⟨i,rfl⟩ := hx
  obtain ⟨j,rfl⟩ := hy
  exact ⟨⟨(i,j),hs.lt_iff_lt.mp h⟩,rfl⟩

structure Segment (m : Model n) (W : ℤ) : Prop where
  ordered : StrictMono m.s
  start : 0 ∈ Set.range m.s
  finish : W ∈ Set.range m.s
  bounds : ∀ x ∈ Set.range m.s, 0 ≤ x ∧ x ≤ W

structure Rigid (m : Model n) (W : ℤ) : Prop extends Segment m W where
  split : ∀ x : ℤ, x ∈ Set.range m.dist → W-x ∈ Set.range m.dist →
    x ∈ Set.range m.s ∨ W-x ∈ Set.range m.s
  avoid : ∀ x ∈ Set.range m.s, ∀ y ∈ Set.range m.s,
    0 < x → x < W → 0 < y → y < W →
    W-x-y ∉ Set.range m.dist ∧ x+y-W ∉ Set.range m.dist

theorem orientation {m u : Model n} {W : ℤ} (gm : m.Good) (hr : u.obs=m.obs)
    (hm : Rigid m W) (hu : Segment u W) :
    Set.range u.s ⊆ Set.range m.s ∨ ∀ x ∈ Set.range u.s, W-x ∈ Set.range m.s := by
  have hd := dist_range gm hr
  have hh (x : ℤ) (hx : x ∈ Set.range u.s) :
      x ∈ Set.range m.s ∨ W-x ∈ Set.range m.s := by
    obtain ⟨h1,h2⟩ := hu.bounds x hx
    by_cases h : x=0
    · exact Or.inl (h ▸ hm.start)
    by_cases h' : x=W
    · exact Or.inl (h' ▸ hm.finish)
    apply hm.split
    · have := hd (realizes _ _ hu.start hx hu.ordered (by omega))
      simpa only [Int.sub_zero] using this
    exact hd (realizes _ _ hx hu.finish hu.ordered (by omega))
  by_cases h : Set.range u.s ⊆ Set.range m.s
  · exact Or.inl h
  right
  obtain ⟨z,hzu,hzm⟩ := Set.not_subset.mp h
  have hw := (hh z hzu).resolve_left hzm
  have hz := hu.bounds z hzu
  have hz0 : z ≠ 0 := fun e => hzm (e ▸ hm.start)
  have hzW : z ≠ W := fun e => hzm (e ▸ hm.finish)
  intro x hx
  obtain ⟨hx0,hxW⟩ := hu.bounds _ hx
  by_cases he : x = 0
  · rw [he,Int.sub_zero]; exact hm.finish
  by_cases he' : x = W
  · rw [he',show W-W=0 by omega]; exact hm.start
  rcases hh x hx with hx'|hx'
  · have hne : z ≠ x := fun e => hzm (e ▸ hx')
    have ha := hm.avoid x hx' (W-z) hw (by omega) (by omega) (by omega) (by omega)
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have ha' := hd (realizes _ _ hzu hx hu.ordered hlt)
      exact False.elim (ha.2 (by rw [show x+(W-z)-W=x-z by omega]; exact ha'))
    have ha' := hd (realizes _ _ hx hzu hu.ordered hgt)
    exact False.elim (ha.1 (by rw [show W-x-(W-z)=z-x by omega]; exact ha'))
  exact hx'


theorem range_equal {f g : Fin (n+3) → ℤ} (hf : Function.Injective f)
    (hs : Set.range f ⊆ Set.range g) : Set.range f = Set.range g := by
  obtain ⟨h,he⟩ := Set.range_subset_range_iff_exists_comp.mp hs
  have hi : Function.Injective h := by
    intro x y hxy
    exact hf (by rw [he,Function.comp_apply,Function.comp_apply,hxy])
  apply Set.Subset.antisymm hs
  rintro _ ⟨x,rfl⟩
  obtain ⟨y,rfl⟩ := Finite.surjective_of_injective hi x
  exact ⟨y,by rw [he]; rfl⟩

theorem reflected {m u : Model n} {W : ℤ} (gm : m.Good) (gu : u.Good)
    (hm : Rigid m W) (hu : Segment u W) (hr : u.obs=m.obs)
    (hne : u ≠ m) : Set.range (fun i => W-u.s i) = Set.range m.s := by
  rcases orientation gm hr hm hu with h|h
  · have he := Rails.sorted_unique hu.ordered hm.ordered
      (range_equal hu.ordered.injective h)
    exact False.elim (hne (unique gu gm he hr))
  apply range_equal
  · intro i j hij
    exact hu.ordered.injective (by dsimp only at hij; omega)
  rintro _ ⟨i,rfl⟩
  exact h _ (Set.mem_range_self i)

theorem at_most_two {m u v : Model n} {W : ℤ} (gm : m.Good)
    (gu : u.Good) (gv : v.Good) (hm : Rigid m W) (hu : Segment u W)
    (hv : Segment v W) (hur : u.obs=m.obs) (hvr : v.obs=m.obs) :
    u=m ∨ v=m ∨ u=v := by
  by_cases heu : u=m
  · exact Or.inl heu
  by_cases hev : v=m
  · exact Or.inr (Or.inl hev)
  have he := (reflected gm gu hm hu hur heu).trans (reflected gm gv hm hv hvr hev).symm
  have hr : Set.range u.s = Set.range v.s := by
    have h := congrArg (fun A : Set ℤ => (fun z => W-z) '' A) he
    rw [← Set.range_comp,← Set.range_comp] at h
    have hid (a : Fin (n+3) → ℤ) :
        (fun z => W-z) ∘ (fun i => W-a i) = a := by
      funext i
      dsimp only [Function.comp_apply]
      omega
    rwa [hid u.s,hid v.s] at h
  exact Or.inr (Or.inr (unique gu gv (Rails.sorted_unique hu.ordered hv.ordered hr)
    (hur.trans hvr.symm)))

end Model
end Erdos.P84.Prism
