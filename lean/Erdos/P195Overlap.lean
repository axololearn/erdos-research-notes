module
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Finite-window calculations for the overlap argument. -/
@[expose] public section
namespace Erdos.P195.Overlap

def simultaneous (T : Int → Nat) (x z : Int) : Prop :=
  T (2*x+z) < T x ∧ T (-(2*z+x)) < T (-z)

/-- After moving first and last terms to opposite translates, the order
    of the new triple forces a simultaneous inversion. -/
theorem constant_step {T : Int → Nat} {u v w D : Int} {H : Nat}
    (hp : u+w=2*v)
    (hu : T (u+D) ≤ T u + H) (hw : T w ≤ T (w-D) + H)
    (h₁ : T u + H < T v) (h₂ : T v + H < T w)
    (hd : T (2*(w-D)-v) ≠ T (w-D))
    (hfree : ¬(T (u+D)<T v ∧ T v<T (w-D) ∧ T (w-D)<T (2*(w-D)-v))) :
    simultaneous T v (D-w) := by
  unfold simultaneous
  rw [show 2*v+(D-w)=u+D by omega, show -(2*(D-w)+v)=2*(w-D)-v by omega,
      show -(D-w)=w-D by omega]
  omega

/-- For the variable step 2x. The first margin is absolute because the
    direction of the comparison comes from the missing four-term chain. -/
theorem centered {T : Int → Nat} {p u v w : Int} {H : Nat}
    (hp : p+v=2*u) (hq : u+w=2*v)
    (hu : T (3*u) ≤ T u + H) (hv : T (-3*v) ≤ T v + H)
    (hw : T w ≤ T (-w) + H)
    (h₁ : T p + H < T u ∨ T u + H < T p)
    (h₂ : T u < T v) (h₃ : T v + 2*H < T w)
    (hfree : ¬(T p<T u ∧ T u<T v ∧ T v<T w)) :
    simultaneous T p w := by
  unfold simultaneous
  rw [show 2*p+w=3*u by omega, show -(2*w+p)= -3*v by omega]
  omega

theorem recover {p u v w u' v' : Int}
    (hp : p+v=2*u) (hq : u+w=2*v)
    (hp' : p+v'=2*u') (hq' : u'+w=2*v') :
    u=u' ∧ v=v' := by omega

theorem classes {x y : Int} (h : x % 4 = 1 ∧ y % 4 = 3 ∨ x % 4 = 3 ∧ y % 4 = 1) :
    3*x % 4 = y % 4 ∧ 3*y % 4 = x % 4 := by omega

theorem close {T : Int → Nat} {x y : Int} {H : Nat}
    (hx : T (3*x) ≤ T x + H) (hy : T y ≤ T (3*y)+H)
    (h : T (3*y)<T (3*x)) : T y < T x + 2*H := by omega

/-- Downward and upward triangular crossings for compressed triples. -/
theorem cross_left {a b c d h : Nat} (hc : a ≤ b+h)
    (hd : b+h<c) (he : c<d) : a<c ∧ c<d := by omega

theorem cross_right {a b c d h : Nat} (hc : c ≤ d+h)
    (hd : b+h<c) (he : a<b) : a<b ∧ b<d := by omega

/-- Integer interpolation of the classes in d consecutive windows. -/
def slot (p q d l : Int) := p + l*(q-p)/d

theorem slope {p q d l : Int} (hd : 0<d) :
    let Δ := slot p q d (l+1)-slot p q d l
    q-p-d < d*Δ ∧ d*Δ < q-p+d := by
  have err (a : Int) : 0 ≤ a - d*(a/d) ∧ a - d*(a/d) < d := by
    rw [← Int.emod_def]
    exact ⟨Int.emod_nonneg a (ne_of_gt hd),Int.emod_lt_of_pos a hd⟩
  dsimp [slot]
  constructor <;> nlinarith only [err ((l+1)*(q-p)),err (l*(q-p))]

theorem strict {p q d l : Int} (hd : 0<d) (h : d ≤ q-p) :
    slot p q d l < slot p q d (l+1) := by
  have hs := (slope (p:=p) (q:=q) (l:=l) hd).1
  by_contra hn
  have ht : slot p q d (l+1)-slot p q d l ≤ 0 := by omega
  have := mul_nonpos_of_nonneg_of_nonpos hd.le ht
  omega

theorem slot_recover {p q p' q' d l : Int} (hg : q-p = q'-p')
    (h : slot p q d l = slot p' q' d l) : p=p' ∧ q=q' := by
  unfold slot at h
  rw [hg] at h
  omega

end Erdos.P195.Overlap
