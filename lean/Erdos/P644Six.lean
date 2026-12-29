module
public import Erdos.P644

/-! Six rows. See notes/644/intercambio.md. -/
@[expose] public section
namespace Erdos.P644.Exchange
open Finset

variable {X : Type*} [DecidableEq X]

def unitAt (A : Finset X) (x : X) : ℕ := if x ∈ A then 1 else 0

omit [DecidableEq X] in
theorem subcard (A : Finset X) {a : ℕ} (h : a ≤ A.card) :
    ∃ B ⊆ A, B.card = a := by
  obtain ⟨B, _,hB,sz⟩ := exists_subsuperset_card_eq (empty_subset A)
    (by simp : (∅ : Finset X).card ≤ a) h
  exact ⟨B,hB,sz⟩

theorem minmeet (A Y : Finset X) {a : ℕ} (h : a ≤ A.card) :
    ∃ B ⊆ A, B.card = a ∧ (B ∩ Y).card ≤ (A ∩ Y).card + a - A.card := by
  by_cases hs : a ≤ (A \ Y).card
  · obtain ⟨B,hB,sz⟩ := subcard _ hs
    have empty : B ∩ Y = ∅ := by
      ext x
      simp only [mem_inter,notMem_empty,iff_false]
      exact fun hc => (mem_sdiff.mp (hB hc.1)).2 hc.2
    exact ⟨B,hB.trans sdiff_subset,sz,by simp [empty]⟩
  · obtain ⟨B,hB,b,sz⟩ := exists_subsuperset_card_eq
      (sdiff_subset : A \ Y ⊆ A) (le_of_not_ge hs) h
    have eq : B \ Y = A \ Y := by
      ext x
      exact ⟨fun hh => mem_sdiff.mpr ⟨b (mem_sdiff.mp hh).1,(mem_sdiff.mp hh).2⟩,
        fun hh => mem_sdiff.mpr ⟨hB hh,(mem_sdiff.mp hh).2⟩⟩
    have hb := card_sdiff_add_card_inter B Y
    rw [eq] at hb
    have := card_sdiff_add_card_inter A Y
    exact ⟨B,b,sz,by omega⟩

variable [Fintype X]

def excess (A B C D E F : Finset X) : ℕ :=
  ∑ x, (unitAt A x + unitAt B x + unitAt C x + unitAt D x +
    unitAt E x + unitAt F x - 3)

def low (H : Finset (Finset X)) (p : ℕ) : Prop :=
  ∀ A ∈ H, ∀ B ∈ H, ∀ C ∈ H, ∀ D ∈ H, ∀ E ∈ H, ∀ F ∈ H,
    p ≤ excess A B C D E F

theorem points (A : Finset X) : (∑ x, unitAt A x) = A.card := by
  simp [unitAt]

theorem replace_cost {A B C D U V Y : Finset X}
    (ub : U ⊆ A \ B) (vb : V ⊆ A \ B) (apart : ∀ x ∈ U, x ∉ V)
    (c : ∀ x ∈ A, x ∈ C → x ∈ U) (d : ∀ x ∈ A, x ∈ D → x ∈ V) :
    excess A A B C D Y ≤ (B ∩ Y).card + ((U ∪ V) ∩ Y).card := by
  rw [←points,←points,←sum_add_distrib]
  apply sum_le_sum
  intro x _
  have hu : x ∈ U → x ∉ B := fun hx => (mem_sdiff.mp (ub hx)).2
  have hv : x ∈ V → x ∉ B := fun hx => (mem_sdiff.mp (vb hx)).2
  have ha := apart x
  have hc := c x
  have hd := d x
  simp only [unitAt,mem_inter,mem_union]
  by_cases hx : x ∈ A
  · have small : ¬(x ∈ C ∧ x ∈ D) := fun h => ha (hc hx h.1) (hd hx h.2)
    by_cases xb : x ∈ B
    · have xc : x ∉ C := fun h => hu (hc hx h) xb
      have xd : x ∉ D := fun h => hv (hd hx h) xb
      simp only [hx,xb,xc,xd,ite_true,ite_false,true_and]
      split_ifs <;> omega
    · simp only [hx,xb,ite_true,ite_false,false_and]
      by_cases xc : x ∈ C
      · have xd : x ∉ D := fun h => small ⟨xc,h⟩
        simp [xc,xd,hc hx xc]
      · by_cases xd : x ∈ D
        · simp [xc,xd,hd hx xd]
        · simp [xc,xd]
          split_ifs <;> omega
  · simp only [hx,ite_false]
    by_cases xb : x ∈ B <;> by_cases xy : x ∈ Y <;>
      simp only [xb,xy,and_true,and_false,ite_true,ite_false] <;>
      split_ifs <;> omega

variable {H : Finset (Finset X)} {k s p : ℕ} {A B Y : Finset X}

def avoid (H : Finset (Finset X)) (n : ℕ) : Prop :=
  ∀ S : Finset X, S.card ≤ n → ∃ E ∈ H, ∀ x ∈ S, x ∉ E

omit [Fintype X] in
theorem choose_trace (av : avoid H (k-s)) (ca : A.card = k)
    {U : Finset X} (hu : U ⊆ A) (cu : U.card = s) :
    ∃ C ∈ H, ∀ x ∈ A, x ∈ C → x ∈ U := by
  obtain ⟨C,hC,sk⟩ := av (A \ U) (by rw [card_sdiff_of_subset hu,ca,cu])
  refine ⟨C,hC,fun x xa xc => ?_⟩
  by_contra hx
  exact sk _ (mem_sdiff.mpr ⟨xa,hx⟩) xc

theorem one_side (av : avoid H (k-s)) (lo : low H p) (ha : A ∈ H) (hb : B ∈ H)
    (hy : Y ∈ H) (ca : A.card = k) (room : 2*s ≤ (A \ B).card) :
    p ≤ (B ∩ Y).card + (((A \ B) ∩ Y).card + 2*s - (A \ B).card) := by
  obtain ⟨S,hS,size,best⟩ := minmeet _ Y room
  obtain ⟨U,hu,cu⟩ := subcard S (by omega : s ≤ S.card)
  have u := hu.trans hS
  have v : S \ U ⊆ A \ B := sdiff_subset.trans hS
  have cv : (S \ U).card = s := by rw [card_sdiff_of_subset hu]; omega
  obtain ⟨C,hC,hc⟩ := choose_trace av ca (u.trans sdiff_subset) cu
  obtain ⟨D,hD,hd⟩ := choose_trace av ca (v.trans sdiff_subset) cv
  have step := replace_cost (Y:=Y) u v
    (fun x hx h => (mem_sdiff.mp h).2 hx) hc hd
  rw [union_comm U, sdiff_union_of_subset hu] at step
  exact (lo _ ha _ ha _ hb _ hC _ hD _ hy).trans (step.trans (Nat.add_le_add_left best _))

omit [Fintype X] in
theorem split_size (A B Y : Finset X) :
    (Y \ (A ∪ B)).card + (B ∩ Y).card + ((A \ B) ∩ Y).card = Y.card := by
  have eq : Y \ (A ∪ B) = (Y \ B) \ A := by ext x; simp; tauto
  have eq' : (A \ B) ∩ Y = (Y \ B) ∩ A := by ext x; simp; tauto
  rw [eq,eq', inter_comm B Y]
  have := card_sdiff_add_card_inter (Y \ B) A
  have := card_sdiff_add_card_inter Y B
  omega

theorem leakage (av : avoid H (k-s)) (lo : low H p) (ha : A ∈ H) (hb : B ∈ H)
    (hy : Y ∈ H) (ca : A.card = k) (cb : B.card = k) (cy : Y.card = k)
    (room : (A ∩ B).card + 2*s ≤ k) :
    (Y \ (A ∪ B)).card + p ≤ 2*s + (A ∩ B).card ∨
    (Y \ (A ∪ B)).card + 2*p ≤ k + (A ∩ B).card := by
  have ab := card_sdiff_add_card_inter A B
  have ba := card_sdiff_add_card_inter B A
  rw [inter_comm B A] at ba
  have one := one_side av lo ha hb hy ca (by omega)
  have two := one_side av lo hb ha hy cb (by omega)
  have one' := split_size A B Y
  have two' := split_size B A Y
  rw [union_comm B A] at two'
  have ov := card_union_add_card_inter (A ∩ Y) (B ∩ Y)
  have inc : (A ∩ Y) ∩ (B ∩ Y) ⊆ A ∩ B :=
    fun _ h => mem_inter.mpr ⟨(mem_inter.mp (mem_inter.mp h).1).1,
      (mem_inter.mp (mem_inter.mp h).2).1⟩
  have e : (A ∩ Y) ∪ (B ∩ Y) = Y ∩ (A ∪ B) := by ext x; simp; tauto
  rw [e] at ov
  have := card_le_card inc
  have := card_sdiff_add_card_inter Y (A ∪ B)
  omega

end Erdos.P644.Exchange
