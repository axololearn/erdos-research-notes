module
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Ring

/-! The normalized local polynomial permutes every finite quotient.
No primality assumption on the base of the powers is required. -/
@[expose] public section
namespace Erdos.P677Local
open Finset
variable {R : Type*} [CommRing R] {ι : Type*}

theorem perturb {p a : R} (hp : IsNilpotent p) (ha : IsUnit a) (b : R) :
    IsUnit (a + p*b) := by
  obtain ⟨u,rfl⟩ := ha
  have hn : IsNilpotent (p * (↑u⁻¹*b)) := by
    obtain ⟨n,hn⟩ := hp
    exact ⟨n,by rw [mul_pow,hn,zero_mul]⟩
  have he := u.isUnit.mul hn.isUnit_one_add
  rwa [mul_add,mul_one,← mul_assoc,mul_comm (↑u : R) p,mul_assoc,← mul_assoc (↑u : R),
    Units.mul_inv,one_mul] at he

def core (s : Finset ι) (a c : ι → R) (p x : R) := ∏ i ∈ s, (a i + p*c i*x)

theorem difference (s : Finset ι) (a c : ι → R) (p x y : R) :
    ∃ q : R, core s a c p x - core s a c p y = p*(x-y)*q := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0,by simp [core]⟩
  | @insert i s hi ih =>
    obtain ⟨q,hq⟩ := ih
    refine ⟨c i * core s a c p x + (a i + p*c i*y)*q,?_⟩
    have hf := sub_eq_iff_eq_add.mp hq
    rw [show core (insert i s) a c p x = (a i + p*c i*x)*core s a c p x by
      simp [core,hi]]
    rw [show core (insert i s) a c p y = (a i + p*c i*y)*core s a c p y by
      simp [core,hi]]
    rw [hf]
    ring

theorem coreUnit {s : Finset ι} {a : ι → R} (c : ι → R)
    {p : R} (hp : IsNilpotent p) (ha : ∀ i ∈ s, IsUnit (a i)) (x : R) :
    IsUnit (core s a c p x) := by
  classical
  unfold core
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [Finset.prod_insert hi,mul_assoc p]
    exact (perturb hp (ha i (mem_insert_self i s)) _).mul
      (ih (fun j hj => ha j (mem_insert_of_mem hj)))

theorem permutation [Finite R] {s : Finset ι} {a : ι → R} (c : ι → R)
    {p : R} (hp : IsNilpotent p) (ha : ∀ i ∈ s, IsUnit (a i)) :
    Function.Bijective (fun x => x * core s a c p x) := by
  suffices inj : Function.Injective (fun x => x * core s a c p x) from
    ⟨inj,Finite.surjective_of_injective inj⟩
  intro x y he
  change x * core s a c p x = y * core s a c p y at he
  obtain ⟨q,hq⟩ := difference s a c p x y
  have hu := perturb hp (coreUnit c hp ha x) (y*q)
  apply sub_eq_zero.mp
  apply hu.mul_right_cancel
  rw [zero_mul]
  calc
    _ = x*core s a c p x - y*core s a c p y := by
      rw [sub_eq_iff_eq_add.mp hq]
      ring
    _ = 0 := sub_eq_zero.mpr he

theorem lift {p : ℕ} [NeZero p] (n : ℕ) {s : Finset ι}
    {a : ι → ZMod (p^n)} (c : ι → ZMod (p^n)) (ha : ∀ i ∈ s, IsUnit (a i))
    {w : ZMod (p^n)} (hw : IsUnit w) :
    ∃! v : ZMod (p^n), IsUnit v ∧ v * core s a c p v = w := by
  have hp : IsNilpotent (p : ZMod (p^n)) := ⟨n,by rw [← Nat.cast_pow,ZMod.natCast_self]⟩
  obtain ⟨hi,hs⟩ := permutation c hp ha
  obtain ⟨v,hv⟩ := hs w
  change v * core s a c p v = w at hv
  refine ⟨v,⟨?_,hv⟩,fun _ hx => hi (hx.2.trans hv.symm)⟩
  rw [← hv] at hw
  exact isUnit_of_mul_isUnit_left hw

end Erdos.P677Local
