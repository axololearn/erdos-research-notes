module
public import Mathlib.GroupTheory.Perm.Sign
public import Mathlib.Algebra.BigOperators.Ring.Finset

@[expose] public section
namespace Erdos.P835.Cover
open Equiv Equiv.Perm

variable {X I : Type*}

/-- Rows are complementary pairs of blocks. Each point selects the side
containing it. Deleting that point gives the star labelled by h. -/
structure System (X I : Type*) where
  h : Perm (X × I)
  side : X → I → Bool
  mem : X × I → I → Prop
  mark : ∀ x i t, mem (h (x,i)) t ↔ t ≠ i ∧ side x t = side x i
  sep : ∀ a b, (∀ t, mem a t ↔ mem b t) → a = b

variable (A D : System X I)
def shift : Perm (X × I) := D.h⁻¹ * A.h

def SameMarks : Prop := A.mem = D.mem

theorem match_iff {x y : X} {i j : I} :
    shift A D (x,i) = (y,j) ↔ A.h (x,i) = D.h (y,j) := by
  change D.h.symm (A.h (x,i)) = _ ↔ _
  exact D.h.symm_apply_eq

theorem opposite (hs : SameMarks A D) {x y : X} {i j : I}
    (h : shift A D (x,i) = (y,j)) (hne : i ≠ j) :
    A.side x i ≠ A.side x j ∧ D.side y i ≠ D.side y j := by
  replace h := (match_iff A D).mp h
  unfold SameMarks at hs
  constructor
  · intro e
    have H := (A.mark x i j).mpr ⟨hne.symm,e.symm⟩
    rw [h, hs, D.mark] at H
    exact H.1 rfl
  · intro e
    have H := (D.mark y j i).mpr ⟨hne,e⟩
    rw [← h, ← hs, A.mark] at H
    exact H.1 rfl

theorem partner (hs : SameMarks A D) {x y : X} {i j : I}
    (h : shift A D (x,i) = (y,j)) :
    shift A D (x,j) = (y,i) := by
  by_cases he : i = j
  · exact he ▸ h
  obtain ⟨ha,hd⟩ := opposite A D hs h he
  replace h := (match_iff A D).mp h
  unfold SameMarks at hs
  apply (match_iff A D).mpr
  apply A.sep
  intro t
  have eq := A.mark x i t
  rw [hs,h,D.mark] at eq
  rw [A.mark, hs, D.mark]
  by_cases hti : t = i
  · subst t
    simp [ha]
  by_cases htj : t = j
  · subst t
    simp [Ne.symm hd]
  simp only [hti, htj, ne_eq, not_false_eq_true, true_and] at eq ⊢
  revert ha hd eq
  cases A.side x i <;> cases A.side x j <;> cases D.side y i <;>
    cases D.side y j <;> cases A.side x t <;> cases D.side y t <;> decide


theorem whole (hs : SameMarks A D) {x y : X} {i : I}
    (h : shift A D (x,i) = (y,i)) (j : I) :
    shift A D (x,j) = (y,j) := by
  replace h := (match_iff A D).mp h
  unfold SameMarks at hs
  have sides : ∀ t, A.side x t = A.side x i ↔ D.side y t = D.side y i := by
    intro t
    by_cases he : t = i
    · subst t
      simp
    have eq := A.mark x i t
    rw [hs,h,D.mark] at eq
    simpa [he] using eq.symm
  apply (match_iff A D).mpr
  apply A.sep
  intro t
  rw [A.mark, hs, D.mark]
  have ht := sides t
  have hj := sides j
  apply and_congr_right
  intro _
  revert ht hj
  cases A.side x i <;> cases A.side x j <;> cases D.side y i <;>
    cases D.side y j <;> cases A.side x t <;> cases D.side y t <;> decide

variable {A D}
def row (hs : SameMarks A D) (x : X) : Perm I :=
  let inv : Function.Involutive (fun i => (shift A D (x,i)).2) := by
    intro i
    exact congrArg Prod.snd (partner A D hs (x:=x) (i:=i) (Prod.eta _).symm)
  inv.toPerm

theorem split_row (hs : SameMarks A D) (x : X) :
    row hs x = 1 ∨ (∀ i, A.side x (row hs x i) ≠ A.side x i) := by
  by_cases h : ∃ i, row hs x i = i
  · obtain ⟨i,hi⟩ := h
    left
    ext j
    apply congrArg Prod.snd (whole A D hs (y:=(shift A D (x,i)).1) (i:=i) ?_ j)
    exact Prod.ext rfl hi
  right
  intro i
  have hne : i ≠ row hs x i := fun e => h ⟨i,e.symm⟩
  exact (opposite A D hs (y:=(shift A D (x,i)).1) (Prod.eta _).symm hne).1.symm


variable [Fintype I] [DecidableEq I]

theorem even_flip (r : Perm I) (s : I → Bool)
    (hc : 4 ∣ Fintype.card I)
    (hi : ∀ i, r (r i) = i) (ho : ∀ i, s (r i) ≠ s i) : sign r = 1 := by
  let J := {i // s i = true}
  let f : J × Bool → I := fun p => if p.2 then p.1.val else r p.1.val
  have hn (i : J) : s (r i.val) ≠ true := by simpa only [i.property] using ho i.val
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨i,b⟩ ⟨j,c⟩ e
      cases b <;> cases c <;> simp [f] at e ⊢
      · exact Subtype.ext e
      · exact (hn i (e ▸ j.property)).elim
      · exact (hn j (e ▸ i.property)).elim
      · exact Subtype.ext e
    · intro i
      by_cases he : s i = true
      · exact ⟨(⟨i,he⟩,true), rfl⟩
      have e : s (r i) = true := by
        have h := ho i
        cases h1 : s i <;> cases h2 : s (r i) <;> simp_all
      exact ⟨(⟨r i,e⟩,false), hi i⟩
  let e := Equiv.ofBijective f hf
  have hs : sign (prodCongrRight (fun _ : J => swap true false)) = sign r := by
    apply sign_eq_sign_of_equiv _ _ e
    rintro ⟨i,b⟩
    change f (i,swap true false b) = r (f (i,b))
    cases b <;> simp [f,hi]
  have hcard := Fintype.card_congr e
  rw [Fintype.card_prod, Fintype.card_bool] at hcard
  obtain ⟨t,ht⟩ := hc
  have hj : Fintype.card J = 2*t := by omega
  rw [← hs,sign_prodCongrRight,Finset.prod_const,Finset.card_univ,hj,pow_mul,sq,
      Int.units_mul_self,one_pow]

theorem row_sign (hs : SameMarks A D) (hc : 4 ∣ Fintype.card I) (x : X) :
    sign (row hs x) = 1 := by
  rcases split_row hs x with h|h
  · rw [h, sign_one]
  exact even_flip (row hs x) (A.side x) hc (fun i => (row hs x).symm_apply_apply i) h

variable [Fintype X] [DecidableEq X]

omit [Fintype I] [DecidableEq I] [Fintype X] [DecidableEq X] in
theorem at_point (hs : SameMarks A D) (x : X) (i : I) :
    (shift A D * prodCongrRight (row hs)) (x,i) = ((shift A D (x,i)).1,i) := by
  exact partner A D hs (i:=i) (x:=x) (Prod.eta _).symm

noncomputable def matching (hs : SameMarks A D) (i : I) : Perm X :=
  let f := fun x => (shift A D (x,i)).1
  let hf : Function.Injective f := by
    intro x y h
    have eq : (x,i) = (y,i) := by
      apply (shift A D * prodCongrRight (row hs)).injective
      rw [at_point,at_point]
      exact Prod.ext h rfl
    exact congrArg Prod.fst eq
  Equiv.ofBijective f (Fintype.bijective_iff_injective_and_card f |>.mpr ⟨hf,rfl⟩)

theorem factor (hs : SameMarks A D) (hc : 4 ∣ Fintype.card I) :
    (∏ i, sign (matching hs i)) = sign A.h * sign D.h := by
  have h : prodCongrLeft (matching hs) = shift A D * prodCongrRight (row hs) := by
    apply Equiv.ext
    rintro ⟨x,i⟩
    exact (at_point hs x i).symm
  rw [← sign_prodCongrLeft,h,sign_mul,sign_prodCongrRight]
  simp only [row_sign hs hc, Finset.prod_const_one, one_mul, shift,sign_mul,sign_inv,mul_comm]

theorem triangle {C : System X I}
    (had : SameMarks A D) (hdc : SameMarks D C) (hca : SameMarks C A)
    (hc : 4 ∣ Fintype.card I) :
    (∏ i, sign (matching hca i * matching hdc i * matching had i)) = 1 := by
  simp only [sign_mul, Finset.prod_mul_distrib, factor _ hc]
  calc
    _ = (sign A.h*sign A.h)*(sign D.h*sign D.h)*(sign C.h*sign C.h) := by ac_rfl
    _ = _ := by simp only [Int.units_mul_self, one_mul]
end Erdos.P835.Cover
