module
public import Erdos.P835Cover
public import Mathlib.Algebra.BigOperators.Ring.Finset

@[expose] public section
namespace Erdos.P835.Cover
open Equiv Equiv.Perm

variable {X I : Type*} [Fintype X] [Fintype I] [DecidableEq X] [DecidableEq I]
variable {m : X × I → I → Prop}

/-- A common coding of the set of stars for every row of the circuit. -/
abbrev Coded (X I : Type*) (m : X × I → I → Prop) := {A : System X I // A.mem = m}

noncomputable def step (A D : Coded X I m) (i : I) : Perm X :=
  matching (A:=A.val) (D:=D.val) (A.property.trans D.property.symm) i

/-- Start at A, go through all systems in the list, end at D. -/
noncomputable def transport (i : I) (D : Coded X I m) :
    Coded X I m → List (Coded X I m) → Perm X
  | A, [] => step A D i
  | A, C::L => transport i D C L * step A C i

theorem step_sign (A D : Coded X I m) (hc : 4 ∣ Fintype.card I) :
    (∏ i, sign (step A D i)) = sign A.val.h * sign D.val.h :=
  factor (A:=A.val) (D:=D.val) (A.property.trans D.property.symm) hc

theorem transport_sign (A D : Coded X I m) (L : List (Coded X I m))
    (hc : 4 ∣ Fintype.card I) :
    (∏ i, sign (transport i D A L)) = sign A.val.h * sign D.val.h := by
  induction L generalizing A with
  | nil => exact step_sign A D hc
  | cons C L ih =>
    simp only [transport,sign_mul,Finset.prod_mul_distrib,ih,step_sign _ _ hc]
    calc
      _ = (sign C.val.h * sign C.val.h) * (sign A.val.h * sign D.val.h) := by ac_rfl
      _ = _ := by rw [Int.units_mul_self,one_mul]

theorem circuit (A : Coded X I m) (L : List (Coded X I m)) (hc : 4 ∣ Fintype.card I) :
    (∏ i, sign (transport i A A L)) = 1 := by
  rw [transport_sign A A L hc, Int.units_mul_self]

theorem change_labels (A : System X I) (e : Perm X) (hc : 2 ∣ Fintype.card I) :
    sign (A.h * prodCongrLeft (fun _ : I => e)) = sign A.h := by
  obtain ⟨t,ht⟩ := hc
  rw [sign_mul,sign_prodCongrLeft,Finset.prod_const,Finset.card_univ,ht,pow_mul,
      sq,Int.units_mul_self,one_pow,mul_one]

end Erdos.P835.Cover
