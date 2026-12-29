module
public import Erdos.P153Runs
public import Erdos.P153Compression

@[expose] public section
/-! Read arbitrary labels on successive distinct sums, including doubles.
    Changes count one per boundary, even across a gap of many units. -/
namespace Erdos.P153
open Finset

def along (S : Finset ℕ) (g : ℕ → ℕ) (x : ℕ) := g (leftEnd S x)

def changes (S : Finset ℕ) (g : ℕ → ℕ) :=
  S.filter fun x => 0 < x ∧ g (leftEnd S (x-1)) ≠ g x

theorem leftEnd_self {S : Finset ℕ} (h : 0 ∈ S) {x : ℕ} (hx : x ∈ S) :
    leftEnd S x = x := by
  have e := leftEnd_spec h x
  exact Nat.le_antisymm e.2.1 (e.2.2 x hx (Nat.le_refl _))

theorem leftEnd_skip {S : Finset ℕ} (h : 0 ∈ S) {x : ℕ} (hx : x+1 ∉ S) :
    leftEnd S (x+1) = leftEnd S x := by
  obtain ⟨a,b,c⟩ := leftEnd_spec h (x+1)
  obtain ⟨d,e,f⟩ := leftEnd_spec h x
  have ne : leftEnd S (x+1) ≠ x+1 := fun eq => hx (eq ▸ a)
  exact Nat.le_antisymm (f _ a (by omega)) (c _ d (by omega))

theorem travel_changes {S : Finset ℕ} {M : ℕ} (h : Based S M) (g : ℕ → ℕ) :
    travel (along S g) 1 M = (changes S g).card := by
  let f := along S g
  let U := (range M).filter fun x => f x ≠ f (x+1)
  have he : travel f 1 M = U.card := by
    have eq (x : ℕ) : cost f 1 x = if f x ≠ f (x+1) then 1 else 0 := by
      unfold cost jump sep
      split <;> omega
    unfold travel U
    simp only [eq,←sum_filter,sum_const,nsmul_eq_mul,Nat.cast_id,mul_one]
  refine he.trans ?_
  refine card_bij (fun x _ => x+1) ?_ ?_ ?_
  · intro x hx
    obtain ⟨_,ne⟩ := mem_filter.mp hx
    have m : x+1 ∈ S := by
      by_contra bad
      exact ne (by unfold f along; rw [leftEnd_skip h.1 bad])
    refine mem_filter.mpr ⟨m,by omega,?_⟩
    rw [Nat.add_sub_cancel]
    unfold f along at ne
    rwa [leftEnd_self h.1 m] at ne
  · intro x _ y _ he
    omega
  · intro y hy
    obtain ⟨m,lo,ne⟩ := mem_filter.mp hy
    have hi := h.2.2 _ m
    refine ⟨y-1,mem_filter.mpr ⟨mem_range.mpr (by omega),?_⟩,by omega⟩
    unfold f along
    rwa [Nat.sub_add_cancel lo,leftEnd_self h.1 m]

open Classical in
noncomputable def readSum (A : Finset ℕ) (φ : ℕ → ℕ) (s : ℕ) :=
  if h : s ∈ sums A then
    let p := Classical.choose (mem_image.mp h)
    φ p.1 + φ p.2
  else 0

theorem read_correct {A : Finset ℕ} (ha : NatSidon A) (φ : ℕ → ℕ)
    {x y : ℕ} (hx : x ∈ A) (hy : y ∈ A) :
    readSum A φ (x+y)=φ x + φ y := by
  have m : x+y ∈ sums A := mem_image.mpr ⟨(x,y),mem_product.mpr ⟨hx,hy⟩,rfl⟩
  unfold readSum
  rw [dite_eq_left m]
  obtain ⟨hp,eq⟩ := Classical.choose_spec (mem_image.mp m)
  obtain ⟨a,b⟩ := mem_product.mp hp
  rcases ha _ a _ b x hx y hy eq with ⟨u,v⟩|⟨u,v⟩
  · dsimp only
    rw [u,v]
  · dsimp only
    rw [u,v,Nat.add_comm]

theorem read_tracks {A : Finset ℕ} (ha : NatSidon A) (hz : 0 ∈ A) (φ : ℕ → ℕ) :
    Tracks A φ (along (sums A) (readSum A φ)) 0 := by
  intro x hx y hy
  have m : x+y ∈ sums A := mem_image.mpr ⟨(x,y),mem_product.mpr ⟨hx,hy⟩,rfl⟩
  rw [along,leftEnd_self (sums_zero hz) m,read_correct ha φ hx hy]
  simp [sep]

theorem changes_cost {A : Finset ℕ} {D B K t : ℕ} {φ : ℕ → ℕ}
    (ha : NatSidon A) (hb : Based A D)
    (hi : Set.InjOn φ ↑A)
    (hv : (changes (sums A) (readSum A φ)).card ≤ B*A.card)
    (hd : 2^t*A.card ≤ D) (hk : (10*B+1)^2*K ≤ t) :
    Paid A D K := by
  apply rank_cost ha hb hi (read_tracks ha hb.1 φ) _ hd hk
  rwa [travel_changes (sums_based hb)]

end Erdos.P153
