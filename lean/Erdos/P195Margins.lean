import Erdos.P195Triple

/-! Embedding a finite obstruction into longer three-piece grids, with
    or without additional positions not constrained by the cuts. -/
namespace Erdos.P195

def Obstruction (b a p : Nat) := ∀ t, UniqueTime (2*(b+p)+a) t →
  Triple b a (fun i => t (i+p)) → Progression (2*(b+p)+a) t

theorem two_obs : Obstruction 20 2 20 := force_central
theorem nineteen_obs : Obstruction 28 19 32 := nineteen_force

theorem Obstruction.expand {b a p n m d r c : Nat} (obs : Obstruction b a p)
    {t : Nat → Nat} (uniq : UniqueTime (2*(n+c)+m) t)
    (block : Triple n m (fun i => t (i+c)))
    (lo : b*d ≤ n) (big : (b+p)*d ≤ n+c)
    (cent : r < d) (c₁ : r+(a-1)*d < m) (c₂ : m ≤ r+a*d) :
    Progression (2*(n+c)+m) t := by
  let f (i : Nat) := n+c-(b+p)*d+r+i*d
  have bd (i : Nat) (hi : i < 2*(b+p)+a) : f i < 2*(n+c)+m := by
    have e : i ≤ b+p+((b+p)+(a-1)) := by omega
    have h := Nat.mul_le_mul_right d e
    simp only [Nat.add_mul] at h
    unfold f
    simp only [Nat.add_mul] at big ⊢
    omega
  have inj (i j : Nat) (eq : f i = f j) : i = j := by
    unfold f at eq
    have hd : 0 < d := by omega
    exact Nat.eq_of_mul_eq_mul_right hd (Nat.add_left_cancel eq)
  have grid : UniqueTime (2*(b+p)+a) (fun i => t (f i)) := by
    intro i j hi hj e
    exact inj i j (uniq _ _ (bd i hi) (bd j hj) e)
  have shift (i : Nat) : f (i+p) = n-b*d+r+i*d+c := by
    unfold f
    simp only [Nat.add_mul] at big ⊢
    omega
  have sub : Triple b a (fun i => t (f (i+p))) := by
    simp only [shift]
    exact trim_grid block lo cent c₁ c₂
  have mid (i j k : Nat) (g : i+k=j+j) : f i + f k = f j + f j := by
    have h := congrArg (· * d) g
    simp only [Nat.add_mul] at h
    unfold f
    omega
  obtain ⟨i,j,k,l,g,h,ne,hi,hj,hk,hl,u,v,w⟩ := obs _ grid sub
  exact ⟨f i,f j,f k,f l,mid _ _ _ g,mid _ _ _ h,fun e => ne (inj i j e),
    bd i hi,bd j hj,bd k hk,bd l hl,u,v,w⟩

theorem Obstruction.finite {b a p n m d r : Nat} (obs : Obstruction b a p)
    (big : (b+p)*d ≤ n)
    (cent : r < d) (c₁ : r+(a-1)*d < m) (c₂ : m ≤ r+a*d) :
    ¬ Possible n m := by
  rintro ⟨t,hu,hb,hn⟩
  have lo : b*d ≤ n := Nat.le_trans (Nat.mul_le_mul_right d (Nat.le_add_right b p)) big
  exact hn (obs.expand (c:=0) hu hb lo big cent c₁ c₂)

theorem Obstruction.listing {b a p n m d r : Nat} (obs : Obstruction b a p)
    (lo : b*d ≤ n) (cent : r < d) (c₁ : r+(a-1)*d < m) (c₂ : m ≤ r+a*d)
    (A : Listing) (x h : Int) (hne : h ≠ 0)
    (block : Triple n m (fun i => A.time (address x h i))) : A.hasAP := by
  let c := p*d
  let y := x - (c : Int)*h
  let t := fun i => A.time (address y h i)
  have uniq : UniqueTime (2*(n+c)+m) t := by
    intro i j _ _ e
    apply address_inj (x := y) hne
    exact (A.val _).symm.trans ((congrArg A.label e).trans (A.val _))
  have shift (i : Nat) : t (i+c) = A.time (address x h i) := by
    unfold t address y
    rw [Int.natCast_add,Int.add_mul]
    congr 1
    omega
  have hb : Triple n m (fun i => t (i+c)) := by simp only [shift]; exact block
  have big : (b+p)*d ≤ n+c := by rw [Nat.add_mul]; exact Nat.add_le_add_right lo _
  obtain ⟨i,j,k,l,u,v,ne,_,_,_,_,s₁,s₂,s₃⟩ := obs.expand uniq hb lo big cent c₁ c₂
  have f := address_mid y h u
  have g := address_mid y h v
  have diff : address y h i ≠ address y h j := fun e => ne (address_inj hne e)
  apply A.ap_iff.mpr
  refine ⟨address y h i,address y h j - address y h i,by omega,?_⟩
  rw [show address y h i + (address y h j - address y h i) = address y h j by omega,
      show address y h i + 2*(address y h j - address y h i) = address y h k by omega,
      show address y h i + 3*(address y h j - address y h i) = address y h l by omega]
  exact ⟨s₁,s₂,s₃⟩

end Erdos.P195

namespace Erdos.P195

theorem triple_small {n m : Nat} (hm : 2 ≤ m) (hn : 40*(m/3+1) ≤ n) :
    ¬ Possible n m :=
  two_obs.finite (r := m-2*(m/3+1)) hn (by omega) (by omega) (by omega)

theorem triple_large {n m : Nat} (hm : 181 ≤ m) (hn : 60*(m/20+1) ≤ n) :
    ¬ Possible n m :=
  nineteen_obs.finite (r := m-19*(m/20+1)) hn (by omega) (by omega) (by omega)

theorem Listing.small_middle {n m : Nat} (hm : 2 ≤ m) (hn : 20*(m/3+1) ≤ n)
    (A : Listing) (x h : Int) (hne : h ≠ 0)
    (blocks : Triple n m (fun i => A.time (address x h i))) : A.hasAP :=
  two_obs.listing (r := m-2*(m/3+1)) hn (by omega) (by omega) (by omega)
    A x h hne blocks

theorem Listing.large_middle {n m : Nat} (hm : 181 ≤ m) (hn : 28*(m/20+1) ≤ n)
    (A : Listing) (x h : Int) (hne : h ≠ 0)
    (blocks : Triple n m (fun i => A.time (address x h i))) : A.hasAP :=
  nineteen_obs.listing (r := m-19*(m/20+1)) hn (by omega) (by omega) (by omega)
    A x h hne blocks

end Erdos.P195
