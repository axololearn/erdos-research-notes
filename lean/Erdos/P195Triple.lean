import Erdos.P195Nineteen
import Erdos.P195Bands

/-! A middle interval of variable length. -/
namespace Erdos.P195

/-- Read [n+m,2n+m) first, then [n,n+m), then [0,n). -/
def Triple (n m : Nat) (t : Nat → Nat) : Prop :=
  (∀ i j, n+m ≤ i → i < 2*n+m → n ≤ j → j < n+m → t i < t j) ∧
  (∀ i j, n ≤ i → i < n+m → j < n → t i < t j)

def Possible (n m : Nat) := ∃ t, UniqueTime (2*n+m) t ∧ Triple n m t ∧
    ¬Progression (2*n+m) t

theorem triple_equal (m : Nat) (hm : 0 < m) : Possible m m := by
  let f (i : Nat) := 2*(3*m-1-i)
  let n := 6*m
  have hn : 6*m ≤ 2^n := Nat.le_of_lt Nat.lt_two_pow_self
  have low (x : Nat) (_ : x < 3*m) : f x < 6*m := by unfold f; omega
  refine ⟨fun i => Bands.pos n m (f i),?_,⟨?_,?_⟩,?_⟩
  · intro i j hi hj e
    have := Bands.unique hn (f i) (f j) (low i (by omega)) (low j (by omega)) e
    unfold f at this
    omega
  · intro i j a b c d
    exact Bands.three hm (low i (by omega)) (low j (by omega))
      (Or.inl (by unfold f; omega))
  · intro i j a b c
    exact Bands.three hm (low i (by omega)) (low j (by omega))
      (Or.inr (by unfold f; omega))
  · rintro ⟨i,j,k,l,g,p,ne,hi,hj,hk,hl,u,v,w⟩
    exact Bands.free hm hn ⟨f i,f j,f k,f l,by unfold f; omega,by unfold f; omega,
      by unfold f; omega,low i (by omega),low j (by omega),low k (by omega),
      low l (by omega),u,v,w⟩

theorem nineteen_force (t : Nat → Nat) (uniq : UniqueTime 139 t)
    (blocks : Triple 28 19 (fun i => t (i+32))) : Progression 139 t := by
  apply Classical.byContradiction
  intro bad
  apply Window.impossible (R := fun i j => t i < t j)
  constructor
  · rintro i j ⟨ne,hi,hj⟩
    have : t i ≠ t j := fun he => ne (uniq i j hi hj he)
    omega
  · exact fun a b => Nat.lt_asymm a b
  · exact fun a b => Nat.lt_trans a b
  · rintro i j ⟨loi,hi,loj,hj,h⟩
    have up {x y : Nat} (h₁ : 79 ≤ x) (h₂ : x < 107) (h₃ : 60 ≤ y) (h₄ : y < 79) :
        t x < t y := by
      have g := blocks.1 (x-32) (y-32) (by omega) (by omega) (by omega) (by omega)
      dsimp only at g
      rwa [Nat.sub_add_cancel (by omega : 32 ≤ x), Nat.sub_add_cancel (by omega : 32 ≤ y)] at g
    have dn {x y : Nat} (h₁ : 60 ≤ x) (h₂ : x < 79) (h₃ : 32 ≤ y) (h₄ : y < 60) :
        t x < t y := by
      have g := blocks.2 (x-32) (y-32) (by omega) (by omega) (by omega)
      dsimp only at g
      rwa [Nat.sub_add_cancel (by omega : 32 ≤ x), Nat.sub_add_cancel (by omega : 32 ≤ y)] at g
    unfold windowZone at h
    by_cases hsmall : i < 79
    · exact dn (by repeat' first | split at h | omega) hsmall loj
        (by repeat' first | split at h | omega)
    by_cases jt : j < 60
    · exact Nat.lt_trans (up (x:=i) (y:=60) (by omega) hi (by decide) (by decide))
        (dn (by decide) (by decide) loj jt)
    · have : j < 79 := by repeat' first | split at h | omega
      exact up (by omega) hi (by omega) this
  · rintro i j k l ⟨h,g,ne,hi,hj,hk,hl⟩ a b c
    exact bad ⟨i,j,k,l,h,g,ne,hi,hj,hk,hl,a,b,c⟩

/-- Pull back a grid containing some unconstrained positions at each end. -/
theorem trim_grid {n m b a d r : Nat} {t : Nat → Nat}
    (block : Triple n m t)
    (lo : b*d ≤ n) (cent : r < d) (c₁ : r + (a-1)*d < m)
    (c₂ : m ≤ r+a*d) :
    Triple b a (fun i => t (n-b*d+r+i*d)) := by
  have top : n ≤ n-b*d+r+b*d := by omega
  have next : n+m ≤ n-b*d+r+(b+a)*d := by rw [Nat.add_mul]; omega
  have last (i : Nat) (hi : i < b+a) : n-b*d+r+i*d < n+m := by
    have e : i ≤ b+(a-1) := by omega
    have h := Nat.mul_le_mul_right d e
    rw [Nat.add_mul] at h
    omega
  have bound (i : Nat) (hi : i < 2*b+a) : n-b*d+r+i*d < 2*n+m := by
    have e : i ≤ b+(b+(a-1)) := by omega
    have h := Nat.mul_le_mul_right d e
    rw [Nat.add_mul,Nat.add_mul] at h
    omega
  have mid (i : Nat) (hi : b ≤ i) : n ≤ n-b*d+r+i*d := by
    have := Nat.mul_le_mul_right d hi
    omega
  constructor
  · intro i j hi hi' hj hj'
    have := Nat.mul_le_mul_right d hi
    exact block.1 _ _ (by omega) (bound i hi') (mid j hj) (last j hj')
  · intro i j hi hi' hj
    have h := Nat.mul_le_mul_right d (show j+1 ≤ b by omega)
    rw [Nat.add_mul,Nat.one_mul] at h
    exact block.2 _ _ (mid i hi) (last i hi') (by omega)

end Erdos.P195
