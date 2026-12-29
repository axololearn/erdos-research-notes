module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section
namespace Erdos.P835.Orient
open Finset

variable {α : Type*} [DecidableEq α]

/-- The three points singled out need not be included in the exterior set W.
The functions f and g encode the values on T+i and S, respectively. -/
theorem swap (W : Finset α) (r : ℕ) (f g : Finset α → ℤ) :
    (∑ T ∈ powersetCard r W, f T * ∑ x ∈ W \ T, g (insert x T)) =
    ∑ S ∈ powersetCard (r+1) W, g S * ∑ x ∈ S, f (S.erase x) := by
  simp only [mul_sum]
  rw [sum_sigma',sum_sigma']
  refine sum_bij' (fun b _ => ⟨insert b.2 b.1,b.2⟩)
    (fun b _ => ⟨b.1.erase b.2,b.2⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨T,x⟩ h
    obtain ⟨hT,hx⟩ := mem_sigma.mp h
    obtain ⟨hsub,hcard⟩ := mem_powersetCard.mp hT
    obtain ⟨hxW,hxT⟩ := mem_sdiff.mp hx
    change T ⊆ W at hsub
    change x ∈ W at hxW
    change x ∉ T at hxT
    apply mem_sigma.mpr
    exact ⟨mem_powersetCard.mpr ⟨insert_subset hxW hsub,
      (card_insert_of_notMem hxT).trans (congrArg (· + 1) hcard)⟩,mem_insert_self _ _⟩
  · rintro ⟨S,x⟩ h
    obtain ⟨hS,hx⟩ := mem_sigma.mp h
    obtain ⟨hsub,hcard⟩ := mem_powersetCard.mp hS
    change x ∈ S at hx
    apply mem_sigma.mpr
    refine ⟨mem_powersetCard.mpr ⟨(erase_subset x S).trans hsub,?_⟩,
      mem_sdiff.mpr ⟨hsub hx,notMem_erase _ _⟩⟩
    change (S.erase x).card = r
    rw [card_erase_of_mem hx,hcard,Nat.add_sub_cancel]
  · rintro ⟨T,x⟩ h
    have h' : x ∉ T := (mem_sdiff.mp (mem_sigma.mp h).2).2
    simp only [erase_insert h']
  · rintro ⟨S,x⟩ h
    have h' : x ∈ S := (mem_sigma.mp h).2
    simp only [insert_erase h']
  · rintro ⟨T,x⟩ h
    have h' : x ∉ T := (mem_sdiff.mp (mem_sigma.mp h).2).2
    simp only [erase_insert h',mul_comm]

def Down (W : Finset α) (r : ℕ) (f g : Finset α → ℤ) : Prop :=
  ∀ S ∈ powersetCard (r+1) W, (∑ x ∈ S, f (S.erase x)) = 1-g S

def Up (W : Finset α) (r : ℕ) (f j l g : Finset α → ℤ) : Prop :=
  ∀ T ∈ powersetCard r W, f T+j T+l T+(∑ x ∈ W \ T, g (insert x T))=1

def level (W : Finset α) (r : ℕ) (f : Finset α → ℤ) :=
  ∑ T ∈ powersetCard r W, f T

variable {W : Finset α} {r : ℕ}
  {f j l g d e h q : Finset α → ℤ}

theorem Down.id (a : Down W r f g) :
    ((W.card:ℤ)-r) * level W r f =
      ((powersetCard (r+1) W).card:ℤ) - level W (r+1) g := by
  have t := swap W r f (fun _ => 1)
  calc
    _ = ∑ T ∈ powersetCard r W, f T * ∑ _x ∈ W \ T, (1:ℤ) := by
      unfold level
      rw [mul_sum]
      apply sum_congr rfl
      intro T ht
      obtain ⟨hs,hc⟩ := mem_powersetCard.mp ht
      rw [sum_const,nsmul_eq_mul,mul_one,card_sdiff_of_subset hs,
        Nat.cast_sub (card_le_card hs),hc,mul_comm]
    _ = _ := by
      rw [t,show ((powersetCard (r+1) W).card:ℤ) =
        ∑ _x ∈ powersetCard (r+1) W, (1:ℤ) by simp]
      unfold level
      rw [← sum_sub_distrib]
      exact sum_congr rfl (fun S hs => by rw [one_mul,a S hs])

theorem Up.id (u : Up W r f j l g) :
    level W r f + level W r j + level W r l +
      ((r:ℤ)+1) * level W (r+1) g = ((powersetCard r W).card:ℤ) := by
  have t := swap W r (fun _ => 1) g
  have a : ((r:ℤ)+1) * level W (r+1) g =
      ∑ T ∈ powersetCard r W, (∑ x ∈ W \ T, g (insert x T)) := by
    simp only [one_mul] at t
    rw [t,level,mul_sum]
    apply sum_congr rfl
    intro S hs
    simp only [sum_const,nsmul_eq_mul,one_mul,(mem_powersetCard.mp hs).2,
      Nat.cast_add,Nat.cast_one,mul_comm]
  rw [a]
  unfold level
  rw [← sum_add_distrib,← sum_add_distrib,← sum_add_distrib]
  exact (sum_congr rfl u).trans (by simp)

structure Triple (W : Finset α) (r : ℕ) (f j l g : Finset α → ℤ) : Prop where
  top : Up W r f j l g
  left : Down W r f g
  mid : Down W r j g
  right : Down W r l g

theorem Triple.equation (a : Triple W r f j l g) :
    (((W.card:ℤ)-r)*((r:ℤ)+1)-3) * level W (r+1) g =
      ((W.card:ℤ)-r) * (powersetCard r W).card -
        3*((powersetCard (r+1) W).card:ℤ) := by
  have e1 := congrArg (fun m => ((W.card:ℤ)-r)*m) a.top.id
  simp only [mul_add] at e1
  linarith only [e1,a.left.id,a.mid.id,a.right.id]

theorem Triple.uniform (a : Triple W r f j l g) (b : Triple W r d e h q)
    (hw : W.card=2*r-1) (hr : 3 ≤ r) :
    level W r f = level W r d ∧ level W (r+1) g = level W (r+1) q := by
  have h1 : 2 ≤ (W.card:ℤ)-r := by omega
  have h2 : 4 ≤ ((r:ℤ)+1) := by omega
  have h3 : 0 < ((W.card:ℤ)-r)*((r:ℤ)+1)-3 := by nlinarith
  have eq := mul_left_cancel₀ h3.ne' (a.equation.trans b.equation.symm)
  exact ⟨mul_left_cancel₀ (by omega : (W.card:ℤ)-r ≠ 0)
    (by rw [a.left.id,b.left.id,eq]),eq⟩

def N (W : Finset α) (r : ℕ) (f d : Finset α → ℤ) :=
  ∑ T ∈ powersetCard r W, f T * d T

theorem left_totals (u : Up W r d e h q) (a : Down W r f g) :
    N W r f d + N W r f e + N W r f h + (level W (r+1) q - N W (r+1) q g) =
      level W r f := by
  have t : level W (r+1) q - N W (r+1) q g =
      ∑ T ∈ powersetCard r W, f T * ∑ x ∈ W \ T, q (insert x T) := by
    rw [swap,level,N,← sum_sub_distrib]
    exact sum_congr rfl (fun S hs => by rw [a S hs]; ring)
  rw [t]
  unfold N level
  rw [← sum_add_distrib,← sum_add_distrib,← sum_add_distrib]
  apply sum_congr rfl
  intro T ht
  simp only [← mul_add,u T ht,mul_one]

omit [DecidableEq α] in
theorem N_comm (W : Finset α) (r : ℕ) (f d : Finset α → ℤ) :
    N W r f d = N W r d f := by
  unfold N
  exact sum_congr rfl (fun _ _ => mul_comm _ _)

def c (W : Finset α) (r : ℕ) (f j d e : Finset α → ℤ) :=
  N W r f e - N W r j d

/-- Exchanging the last two distinguished points changes the sign.
Here f,j,l are A on the three extensions, d,e,h are D on them,
and g,q are the two indicators away from these three points. -/
theorem alternate (a : Triple W r f j l g) (b : Triple W r d e h q)
    (hw : W.card=2*r-1) (hr : 3 ≤ r) :
    c W r f j d e + c W r f l d h = 0 := by
  obtain ⟨a1,a2⟩ := a.uniform b hw hr
  have t := left_totals b.top a.left
  have s := left_totals a.top b.left
  rw [N_comm W r d f,N_comm W r d j,N_comm W r d l,N_comm W (r+1) g q,← a1,a2] at s
  unfold c
  omega

theorem cycle_mod (K L m nij nji njl nlj nli nil I J Hij : ℤ)
    (at_i : nij-nji + (nil-nli) = 0)
    (at_j : nji-nij + (njl-nlj) = 0)
    (transposition : nij+nji=K-L+2*Hij)
    (forward : I=m+2*(nij+njl+nli))
    (backward : J=m+2*(nji+nlj+nil)) :
    I-J=6*(nij-nji) ∧ 12 ∣ I-J-6*(K-L) := by
  constructor
  · omega
  exact ⟨Hij-nji, by omega⟩

end Erdos.P835.Orient
