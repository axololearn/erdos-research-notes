import Erdos.P195Forty

/-! Two adjacent middle labels between equal blocks in reverse spatial order. -/
namespace Erdos.P195

/-- The left block is last, the two central labels are next to each
    other in the restricted order, and the right block is first. -/
def ThreeBlocks (n : Nat) (t : Nat → Nat) : Prop :=
  (∀ i j, n+2 ≤ i → i < 2*n+2 → n ≤ j → j < n+2 → t i < t j) ∧
  (∀ i j, n ≤ i → i < n+2 → j < n → t i < t j)

def Progression (n : Nat) (t : Nat → Nat) : Prop :=
  ∃ i j k l, i+k = j+j ∧ j+l = k+k ∧ i ≠ j ∧ i < n ∧ j < n ∧ k < n ∧ l < n ∧
    t i < t j ∧ t j < t k ∧ t k < t l

def UniqueTime (n : Nat) (t : Nat → Nat) : Prop :=
  ∀ i j, i < n → j < n → t i = t j → i = j

theorem force_central (t : Nat → Nat) (uniq : UniqueTime 82 t)
    (blocks : ThreeBlocks 20 (fun i => t (i+20))) : Progression 82 t := by
  apply Classical.byContradiction
  intro bad
  apply Cuts.impossible (R := fun i j => t i < t j)
  constructor
  · rintro i j ⟨h,hi,hj⟩
    have : t i ≠ t j := fun he => h (uniq i j hi hj he)
    omega
  · exact fun a b => Nat.lt_asymm a b
  · exact fun a b => Nat.lt_trans a b
  · rintro i j ⟨loi,hi,loj,hj,h⟩
    have up {x y : Nat} (h₁ : 42 ≤ x) (h₂ : x < 62) (h₃ : 40 ≤ y) (h₄ : y < 42) :
        t x < t y := by
      have g := blocks.1 (x-20) (y-20) (by omega) (by omega) (by omega) (by omega)
      dsimp only at g
      rwa [Nat.sub_add_cancel (by omega : 20 ≤ x), Nat.sub_add_cancel (by omega : 20 ≤ y)] at g
    have dn {x y : Nat} (h₁ : 40 ≤ x) (h₂ : x < 42) (h₃ : 20 ≤ y) (h₄ : y < 40) :
        t x < t y := by
      have g := blocks.2 (x-20) (y-20) (by omega) (by omega) (by omega)
      dsimp only at g
      rwa [Nat.sub_add_cancel (by omega : 20 ≤ x), Nat.sub_add_cancel (by omega : 20 ≤ y)] at g
    unfold zone at h
    by_cases hsmall : i < 42
    · exact dn (by repeat' first | split at h | omega) hsmall loj
        (by repeat' first | split at h | omega)
    by_cases jt : j < 40
    · exact Nat.lt_trans (up (x:=i) (y:=40) (by omega) hi (by decide) (by decide))
        (dn (by decide) (by decide) loj jt)
    · have : j < 42 := by repeat' first | split at h | omega
      exact up (by omega) hi (by omega) this
  · rintro i j k l ⟨h,g,ne,hi,hj,hk,hl⟩ a b c
    exact bad ⟨i,j,k,l,h,g,ne,hi,hj,hk,hl,a,b,c⟩

theorem force_four (t : Nat → Nat) (uniq : UniqueTime 82 t)
    (blocks : ThreeBlocks 40 t) : Progression 82 t := by
  apply force_central t uniq
  constructor
  · intro i j _ _ _ _
    exact blocks.1 (i+20) (j+20) (by omega) (by omega) (by omega) (by omega)
  · intro i j _ _ _
    exact blocks.2 (i+20) (j+20) (by omega) (by omega) (by omega)

def address (x h : Int) (i : Nat) := x + (i : Int) * h

theorem address_inj {x h : Int} (hne : h ≠ 0) {i j : Nat}
    (e : address x h i = address x h j) : i = j := by
  unfold address at e
  have eq : ((i : Int)-j)*h = 0 := by rw [Int.sub_mul]; omega
  have := (Int.mul_eq_zero.mp eq).resolve_right hne
  omega

theorem address_mid {i j k : Nat} (x h : Int) (e : i+k = j+j) :
    address x h i + address x h k = address x h j + address x h j := by
  have g : (i : Int)+k = (j : Int)+j := by omega
  have f := congrArg (· * h) g
  simp only [Int.add_mul] at f
  unfold address
  omega

theorem Listing.on_grid (a : Listing) (x h : Int) (hne : h ≠ 0)
    (forced : UniqueTime 82 (fun i => a.time (address x h i)) →
      Progression 82 (fun i => a.time (address x h i))) : a.hasAP := by
  have uniq : UniqueTime 82 (fun i => a.time (address x h i)) := by
    intro i j _ _ e
    apply address_inj (x := x) hne
    exact (a.val _).symm.trans ((congrArg a.label e).trans (a.val _))
  obtain ⟨i,j,k,l,p,q,ne,_,_,_,_,u,v,w⟩ := forced uniq
  have f := address_mid x h p
  have g := address_mid x h q
  have d : address x h i ≠ address x h j := fun e => ne (address_inj hne e)
  apply a.ap_iff.mpr
  refine ⟨address x h i,address x h j - address x h i,by omega,?_⟩
  rw [show address x h i + (address x h j - address x h i) = address x h j by omega,
      show address x h i + 2*(address x h j - address x h i) = address x h k by omega,
      show address x h i + 3*(address x h j - address x h i) = address x h l by omega]
  exact ⟨u,v,w⟩

theorem Listing.centers (a : Listing) (x h : Int) (hne : h ≠ 0)
    (blocks : ThreeBlocks 40 (fun i => a.time (address x h i))) : a.hasAP :=
  a.on_grid x h hne (fun uniq => force_four _ uniq blocks)

/-- In a listing of all integers, each 42-point grid has twenty more
    points available on both sides, with no constraints on their times. -/
theorem Listing.central (a : Listing) (x h : Int) (hne : h ≠ 0)
    (blocks : ThreeBlocks 20 (fun i => a.time (address x h i))) : a.hasAP := by
  apply a.on_grid (x-20*h) h hne
  intro uniq
  apply force_central _ uniq
  have shift : ∀ i, address (x-20*h) h (i+20) = address x h i := by
    intro i
    unfold address
    rw [Int.natCast_add, Int.add_mul]
    omega
  simp only [shift]
  exact blocks

end Erdos.P195
