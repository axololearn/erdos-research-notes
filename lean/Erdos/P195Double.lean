import Erdos.P195Clock

namespace Erdos.P195

def EarlyPair (T : Int → Nat) (N : Int) : Prop :=
  ∀ e y, Bit e → N ≤ y → y ≤ 4*N → T e < T y

def TurnsBack (T : Int → Nat) (N : Int) : Prop :=
  ∃ e y, Bit e ∧ N ≤ y ∧ y ≤ 4*N ∧ T (2*y-e) < T y

theorem turn_back {T : Int → Nat} {N : Int} (hn : 2 ≤ N)
    (inj : ∀ i j, 0 ≤ i → i ≤ 8*N → 0 ≤ j → j ≤ 8*N → T i = T j → i = j)
    (early : EarlyPair T N)
    (avoid : ∀ e y, Bit e → N ≤ y → y ≤ 4*N → 3*y-2*e ≤ 8*N →
      ¬ (T e < T y ∧ T y < T (2*y-e) ∧ T (2*y-e) < T (3*y-2*e))) :
    TurnsBack T N := by
  apply Classical.byContradiction
  intro h
  have up : ∀ y e, N ≤ y → y ≤ 4*N → Bit e → T y < T (2*y-e) := by
    intro y e l u b
    have h₁ : ¬ T (2*y-e) < T y := fun k => h ⟨e,y,b,l,u,k⟩
    unfold Bit at b
    have h₂ := inj y (2*y-e) (by omega) (by omega) (by omega) (by omega)
    omega
  have p : Peaks T N := by
    refine ⟨up,?_⟩
    intro y e l u b g
    have h₁ : ¬ T (2*y-e) < T (3*y-2*e) :=
      fun k => avoid e y b l u g ⟨early e y b l u, up y e l u b,k⟩
    unfold Bit at b
    have h₂ := inj (2*y-e) (3*y-2*e) (by omega) (by omega) (by omega) g
    omega
  exact p.impossible hn

def Listing.axis (a : Listing) (x h i : Int) : Nat := a.time (x+i*h)

theorem Listing.pair_turn (a : Listing) (avoid : ¬a.hasAP) (x h N : Int)
    (hne : h ≠ 0) (hn : 2 ≤ N) (early : EarlyPair (a.axis x h) N) :
    TurnsBack (a.axis x h) N := by
  apply turn_back hn _ early
  · intro e y b l _ _ hp
    unfold Bit at b
    have d : (y-e)*h ≠ 0 := fun eq =>
      (show y-e ≠ 0 by omega) ((Int.mul_eq_zero.mp eq).resolve_right hne)
    apply avoid
    apply a.ap_iff.mpr
    refine ⟨x+e*h,(y-e)*h,d,?_⟩
    unfold axis at hp
    unfold before
    simp only [Int.sub_mul, Int.mul_assoc] at hp ⊢
    rw [show x+e*h+(y*h-e*h)=x+y*h by omega,
        show x+e*h+2*(y*h-e*h)=x+(2*(y*h)-e*h) by omega,
        show x+e*h+3*(y*h-e*h)=x+(3*(y*h)-2*(e*h)) by omega]
    exact hp
  · intro i j _ _ _ _ ht
    have e : x+i*h = x+j*h := (a.val _).symm.trans ((congrArg a.label ht).trans (a.val _))
    have eq : (i-j)*h = 0 := by rw [Int.sub_mul]; omega
    have := (Int.mul_eq_zero.mp eq).resolve_right hne
    omega

theorem Listing.eventual_pair_turn (a : Listing) (avoid : ¬a.hasAP) (x h : Int)
    (hne : h ≠ 0) : ∃ K : Int, ∀ N ≥ K, TurnsBack (a.axis x h) N := by
  let n := max (a.time x) (a.time (x+h)) + 1
  obtain ⟨M,lo,up⟩ := a.bounded n
  refine ⟨max 2 (M+2+max x (-x)),fun N hN => a.pair_turn avoid x h N hne (by omega) ?_⟩
  intro e y b l _
  have late : n ≤ a.time (x+y*h) := by
    apply Nat.le_of_not_lt
    intro hy
    have l₁ := lo _ hy
    have u₁ := up _ hy
    by_cases pos : 0 < h
    · have bound := Int.mul_le_mul_of_nonneg_left (show 1 ≤ h by omega) (show 0 ≤ y by omega)
      rw [Int.mul_one] at bound
      omega
    · have bound := Int.mul_le_mul_of_nonneg_left (show h ≤ -1 by omega) (show 0 ≤ y by omega)
      rw [Int.mul_neg,Int.mul_one] at bound
      omega
  unfold axis
  unfold Bit at b
  unfold n at late
  rcases (show e=0 ∨ e=1 by omega) with rfl|rfl <;> simp <;> omega

end Erdos.P195
