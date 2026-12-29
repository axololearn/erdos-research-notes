import Erdos.P195Listing

/-! The two anchors 0,1 force an inversion at an exact double.
    Neither an asymptotic hypothesis nor the order inside the interval
    is assumed. -/
namespace Erdos.P195

/-- If there is no inversion and no aligned quadruple, both the first
    and the third arguments of each peak precede the middle one. -/
structure Peaks (T : Int → Nat) (N : Int) : Prop where
  up : ∀ y e, N ≤ y → y ≤ 4*N → Bit e → T y < T (2*y-e)
  down : ∀ y e, N ≤ y → y ≤ 4*N → Bit e → 3*y-2*e ≤ 8*N →
    T (3*y-2*e) < T (2*y-e)

namespace Peaks
variable {T : Int → Nat} {N x : Int}

theorem contract (p : Peaks T N) (hn : 2 ≤ N) (l : 3*N ≤ x) (h : x ≤ 8*N)
    (e : Int) (b : Bit e) (r : x%3=e) :
    T x < T ((2*x+e)/3) := by
  have a := b
  unfold Bit at a
  have c := p.down ((x+2*e)/3) e (by omega) (by omega) b (by omega)
  rw [show 3*((x+2*e)/3)-2*e=x by omega,
      show 2*((x+2*e)/3)-e=(2*x+e)/3 by omega] at c
  exact c

theorem low_step (p : Peaks T N) (hn : 2 ≤ N) (l : 2*N ≤ x) (h : x < 3*N) :
    ∃ z, 2*N ≤ z ∧ z ≤ 4*N ∧ T x < T z := by
  obtain ⟨e,b⟩ : ∃ e, Bit e ∧ Bit ((2*x-e)%3) := by
    by_cases a : (2*x)%3 ≤ 1
    · exact ⟨0,by unfold Bit; omega⟩
    · exact ⟨1,by unfold Bit; omega⟩
  have step := p.up x e (by omega) (by omega) b.1
  have be := b.1
  have bg := b.2
  unfold Bit at be bg
  have c := p.contract hn (x := 2*x-e) (by omega) (by omega) _ b.2 rfl
  exact ⟨_,by omega,by omega,Nat.lt_trans step c⟩

theorem upper_special (p : Peaks T N) (hn : 2 ≤ N) (l : 3*N ≤ x) (h : x ≤ 4*N)
    (r : x%3=2) : ∃ z, 2*N ≤ z ∧ z ≤ 4*N ∧ T x < T z := by
  obtain ⟨e,be,bg⟩ : ∃ e, Bit e ∧ Bit (((4*x+1)/3-e)%3) := by
    by_cases a : ((4*x+1)/3)%3 ≤ 1
    · exact ⟨0,by unfold Bit; omega⟩
    · exact ⟨1,by unfold Bit; omega⟩
  have t := p.up x e (by omega) h be
  have e' := be
  have g' := bg
  unfold Bit at e' g'
  have u := p.contract hn (x := 2*x-e) (by omega) (by omega) (1-e) be.other (by omega)
  rw [show (2*(2*x-e)+(1-e))/3 = (4*x+1)/3-e by omega] at u
  have v := p.contract hn (x := (4*x+1)/3-e) (by omega) (by omega) _ bg rfl
  exact ⟨_, by omega,by omega,Nat.lt_trans (Nat.lt_trans t u) v⟩

theorem return_step (p : Peaks T N) (hn : 2 ≤ N) (l : 2*N ≤ x) (h : x ≤ 4*N) :
    ∃ z, 2*N ≤ z ∧ z ≤ 4*N ∧ T x < T z := by
  by_cases a : x < 3*N
  · exact p.low_step hn l a
  by_cases b : x%3 = 2
  · exact p.upper_special hn (by omega) h b
  have c := p.contract hn (x := x) (by omega) (by omega) _ (by unfold Bit; omega) rfl
  exact ⟨_,by omega,by omega,c⟩

theorem impossible (p : Peaks T N) (hn : 2 ≤ N) : False := by
  have maxT : ∀ n : Nat, ∃ x, 2*N ≤ x ∧ x ≤ 2*N+n ∧
      ∀ z, 2*N ≤ z → z ≤ 2*N+n → T z ≤ T x := by
    intro n
    induction n with
    | zero =>
      exact ⟨2*N,by omega,by omega,fun z l h => by rw [show z=2*N by omega]; omega⟩
    | succ n ih =>
      obtain ⟨x,l,h,m⟩ := ih
      let y := 2*N+(n: Int)+1
      by_cases a : T y ≤ T x
      · refine ⟨x,l,by omega,fun z lz hz => ?_⟩
        by_cases b : z ≤ 2*N+n
        · exact m z lz b
        · rwa [show z=y by omega]
      · refine ⟨y,by omega,by omega,fun z lz hz => ?_⟩
        by_cases b : z ≤ 2*N+n
        · have := m z lz b
          omega
        · rw [show z=y by omega]; omega
  obtain ⟨x,l,h,m⟩ := maxT (2*N).toNat
  obtain ⟨z,lz,hz,a⟩ := p.return_step hn l (by omega)
  have := m z lz (by omega)
  omega

end Peaks
end Erdos.P195
