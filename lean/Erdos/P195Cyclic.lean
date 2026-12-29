import Erdos.P195Listing

/-! Cyclic local orders and forced continuations of finite prefixes. -/
namespace Erdos.P195.Cyclic

def check (m : Nat) (A B : List Int) (i h : Nat) : Bool :=
  let a : Int := i
  let q : Int := h
  let b := (a+q)%m
  let c := (a+2*q)%m
  let d := (a+3*q)%m
  let anchor := A.contains a
  let pair := anchor && A.contains b && decide (A.idxOf a < A.idxOf b)
  let three := pair && A.contains c && decide (A.idxOf b < A.idxOf c)
  let run := (anchor || decide (B.idxOf a < B.idxOf b)) &&
    decide (B.idxOf b < B.idxOf c) && decide (B.idxOf c < B.idxOf d)
  B.contains a && (q == 0 || (!three && (!pair || decide (B.idxOf d < B.idxOf c)) && !run))

def test (m : Nat) (A B : List Int) := (List.range m).all fun a =>
    (List.range m).all (check m A B a)

def Good (m : Nat) (A B : List Int) : Prop :=
  A.Nodup ∧ B.Nodup ∧ B.length = m ∧
  ∀ i h : Nat, i < m → h < m → check m A B i h = true

theorem lift {m : Nat} {A B : List Int} (a : A.Nodup) (b : B.Nodup)
    (l : B.length = m) (h : test m A B = true) : Good m A B := by
  refine ⟨a,b,l,fun i q hi hq => ?_⟩
  exact List.all_eq_true.mp (List.all_eq_true.mp h i (List.mem_range.mpr hi)) q
    (List.mem_range.mpr hq)

set_option maxHeartbeats 2000000 in
theorem gray : Good 13 [2,3,0,1] [6,3,1,7,2,5,4,10,12,0,9,11,8] := by
  apply lift <;> decide +kernel

set_option maxHeartbeats 2000000 in
theorem nested : Good 7 [0,1,3] [3,2,6,4,0,5,1] := by
  apply lift <;> decide +kernel

/-- S marks the support of the prefix, P its internal comparisons, T the tail. -/
def combine (S : Sites) (P T : Before) : Before := fun x y =>
  (S x ∧ (¬S y ∨ P x y)) ∨ (¬S x ∧ ¬S y ∧ T x y)

structure Compatible (S : Sites) (P T : Before) : Prop where
  no3 : ∀ a q, q ≠ 0 → S a → S (a+q) → S (a+2*q) →
    P a (a+q) → P (a+q) (a+2*q) → False
  tail : ¬ Fours T
  single : ∀ a q, q ≠ 0 → S a → T (a+q) (a+2*q) → T (a+2*q) (a+3*q) → False
  pairs : ∀ a b, S a → S b → P a b → T (3*b-2*a) (2*b-a)
  asymm : ∀ x y, T x y → T y x → False

theorem Compatible.free {S : Sites} {P T : Before} (ok : Compatible S P T) :
    ¬ Fours (combine S P T) := by
  rintro ⟨a,q,ne,u,v,w⟩
  unfold combine at u v w
  by_cases h : S a
  · by_cases j : S (a+q)
    · have f : P a (a+q) := by simp [h,j] at u; exact u
      by_cases k : S (a+2*q)
      · exact ok.no3 a q ne h j k f (by simpa [j,k] using v)
      · have rev := ok.pairs a (a+q) h j f
        rw [show 3*(a+q)-2*a=a+3*q by omega,show 2*(a+q)-a=a+2*q by omega] at rev
        exact ok.asymm _ _ rev (by simp [k] at w; exact w.2)
    · simp [j] at v
      have g := v.1
      simp [g] at w
      exact ok.single _ _ ne h v.2 w.2
  · simp [h] at u
    have j := u.1
    simp [j] at v
    have k := v.1
    simp [k] at w
    exact ok.tail ⟨a,q,ne,u.2,v.2,w.2⟩

theorem force_pair {S : Sites} {R : Before} (init : Initial S R) (avoid : ¬ Fours R)
    (total : ∀ x y, x ≠ y → R x y ∨ R y x)
    (x y : Int) (ne : x ≠ y) (miss : ¬S x)
    (pre : R (3*x-2*y) (2*x-y)) (endp : S (2*x-y)) : R y x := by
  apply (total x y ne).resolve_left
  intro cmp
  apply avoid
  refine ⟨3*x-2*y,y-x,by omega,?_⟩
  rw [show 3*x-2*y+(y-x) = 2*x-y by omega,
      show 3*x-2*y+2*(y-x) = x by omega,
      show 3*x-2*y+3*(y-x) = y by omega]
  exact ⟨pre,init _ _ endp miss,cmp⟩

theorem force_chain {S : Sites} {R : Before} (init : Initial S R) (avoid : ¬ Fours R)
    (total : ∀ x y, x ≠ y → R x y ∨ R y x) (z : Nat → Int) (n : Nat)
    (links : ∀ i < n, z i ≠ z (i+1) ∧ ¬S (z i) ∧
        R (3*z i-2*z (i+1)) (2*z i-z (i+1)) ∧ S (2*z i-z (i+1))) :
    ∀ i < n, R (z (i+1)) (z i) := by
  intro i hi
  obtain ⟨a,b,c,d⟩ := links i hi
  exact force_pair init avoid total _ _ a b c d

end Erdos.P195.Cyclic
