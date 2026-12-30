module
public import Mathlib.Data.Finset.Card

/-! No four disjoint commuting perfect matchings on a set whose size
is not divisible by eight. -/
@[expose] public section
namespace Erdos.P835.Orbit
open Finset
variable {X : Type*} [DecidableEq X]

def Compatible (l : List (X → X)) : Prop :=
  ∀ f ∈ l, Function.Involutive f ∧ ∀ g ∈ l, ∀ x, f (g x) = g (f x)

def orb : List (X → X) → X → Finset X
  | [],x => {x}
  | f::l,x => orb l x ∪ (orb l x).image f

theorem self (l : List (X → X)) (x : X) : x ∈ orb l x := by
  induction l with
  | nil => simp [orb]
  | cons f l ih => exact mem_union.mpr (.inl ih)

theorem one (l : List (X → X)) (f : X → X) (hf : f ∈ l) (x : X) :
    f x ∈ orb l x := by
  induction l with
  | nil => simp at hf
  | cons g l ih =>
    rcases List.mem_cons.mp hf with rfl | h
    · exact mem_union.mpr (.inr (mem_image.mpr ⟨_,self _ _,rfl⟩))
    exact mem_union.mpr (.inl (ih h))

theorem transport (l : List (X → X)) (f : X → X)
    (hf : ∀ g ∈ l, ∀ x, f (g x) = g (f x)) (x : X) :
    (orb l x).image f = orb l (f x) := by
  induction l with
  | nil => simp [orb]
  | cons g l ih =>
    have h : f ∘ g = g ∘ f := funext (hf g (by simp))
    have e := ih (fun j hj => hf j (List.mem_cons_of_mem _ hj))
    rw [orb,orb,image_union,image_image,h,← image_image,e]

omit [DecidableEq X] in
theorem compatible_tail {l : List (X → X)} {f : X → X}
    (h : Compatible (f::l)) : Compatible l := by
  intro g hg
  obtain ⟨a,b⟩ := h g (List.mem_cons_of_mem _ hg)
  exact ⟨a,fun j hj => b j (List.mem_cons_of_mem _ hj)⟩

theorem same (l : List (X → X)) (h : Compatible l) (x y : X) (hy : y ∈ orb l x) :
    orb l y = orb l x := by
  induction l generalizing x y with
  | nil => simpa [orb] using hy
  | cons f l ih =>
    obtain ⟨inv,com⟩ := h f (by simp)
    have e (z : X) := transport l f (fun g hg => com g (List.mem_cons_of_mem _ hg)) z
    have ht := compatible_tail h
    rw [orb,e] at hy
    rw [orb,orb,e,e]
    rcases mem_union.mp hy with h1 | h1
    · have a := ih ht _ _ h1
      rw [a,← e,← e,a]
    have a := ih ht _ _ h1
    have b : orb l (f y) = orb l x := by
      rw [← e,a,e,inv]
    rw [a,b,union_comm]

theorem divides (l : List (X → X)) (h : Compatible l) (x : X) :
    (orb l x).card ∣ 2^l.length := by
  induction l with
  | nil => simp [orb]
  | cons f l ih =>
    obtain ⟨inv,com⟩ := h f (by simp)
    have e := transport l f (fun g hg => com g (List.mem_cons_of_mem _ hg)) x
    have ht := compatible_tail h
    have hi := ih ht
    rw [orb,e,List.length_cons,Nat.pow_succ]
    by_cases h1 : Disjoint (orb l x) (orb l (f x))
    · rw [card_union_of_disjoint h1,← e,card_image_of_injective _ inv.injective,
        ← Nat.mul_two]
      obtain ⟨r,hr⟩ := hi
      exact ⟨r,by rw [hr,Nat.mul_right_comm]⟩
    obtain ⟨y,hx,hy⟩ := not_disjoint_iff.mp h1
    rw [← same l ht _ _ hx,← same l ht _ _ hy,union_self,same l ht _ _ hx]
    obtain ⟨r,hr⟩ := hi
    exact ⟨r*2,by rw [hr,Nat.mul_assoc]⟩

theorem multiple (a b c d : X → X) (h : Compatible [a,b,c,d])
    (sep : ∀ x, ({x,a x,b x,c x,d x} : Finset X).card = 5)
    (S : Finset X) (closed : ∀ x ∈ S, orb [a,b,c,d] x ⊆ S) :
    8 ∣ S.card := by
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    by_cases hh : S.Nonempty
    · obtain ⟨x,hx⟩ := hh
      let L := [a,b,c,d]
      have hs : 5 ≤ (orb L x).card := by
        rw [← sep x]
        apply card_le_card
        intro y hy
        simp only [mem_insert,mem_singleton] at hy
        rcases hy with rfl|rfl|rfl|rfl|rfl
        · exact self L _
        all_goals (apply one; simp [L])
      have hd : (orb L x).card ∣ 16 := divides L h x
      have h8 : 8 ∣ (orb L x).card := by
        obtain ⟨m,hm⟩ := hd
        have small : m ≤ 3 := by
          have hm' := Nat.mul_le_mul_right m hs
          omega
        rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl | rfl | rfl | rfl <;> omega
      have sub : orb L x ⊆ S := closed x hx
      have lt : S \ orb L x ⊂ S :=
        ⟨sdiff_subset,fun he => (mem_sdiff.mp (he hx)).2 (self L x)⟩
      have he := ih _ lt (by
        intro y hy z hz
        obtain ⟨ys,yn⟩ := mem_sdiff.mp hy
        apply mem_sdiff.mpr
        refine ⟨closed y ys hz,?_⟩
        intro he
        apply yn
        rw [← same L h _ _ he,same L h y z hz]
        exact self _ _)
      rw [card_sdiff_of_subset sub] at he
      have := card_le_card sub
      omega
    rw [not_nonempty_iff_eq_empty.mp hh,card_empty]
    exact Nat.dvd_zero _

end Erdos.P835.Orbit
