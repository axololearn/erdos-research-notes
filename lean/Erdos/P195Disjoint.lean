import Erdos.P195Margins

/-! Different phases of the 19-centre certificate force vertex-disjoint
    reversed comparisons between the prescribed blocks. -/
namespace Erdos.P195

def InversionAt (n m : Nat) (t : Nat → Nat) (d r : Nat) : Prop :=
  ∃ i j : Nat, (i + 28*d - n)%d = r ∧ (j + 28*d - n)%d = r ∧ t j < t i ∧
    ((n+m ≤ i ∧ i < 2*n+m ∧ n ≤ j ∧ j < n+m) ∨
     (n ≤ i ∧ i < n+m ∧ j < n))

theorem Listing.phase (A : Listing) (avoid : ¬ A.hasAP)
    (x h : Int) (hne : h ≠ 0) {n m d r : Nat}
    (len : 28*d ≤ n) (rr : r < d) (lo : r+18*d < m) (hi : m ≤ r+19*d) :
    InversionAt n m (fun i => A.time (address x h i)) d r := by
  let s := n-28*d+r
  let f (i : Nat) := s+i*d
  have residue (i : Nat) : (f i + 28*d - n)%d = r := by
    have e : f i + 28*d - n = r+i*d := by unfold f s; omega
    rw [e,Nat.add_mul_mod_self_right,Nat.mod_eq_of_lt rr]
  have left (i : Nat) (u : i < 28) : f i < n := by
    have := Nat.mul_le_mul_right d (show i ≤ 27 by omega)
    unfold f s
    omega
  have mid (i : Nat) (u : 28 ≤ i) (v : i < 47) : n ≤ f i ∧ f i < n+m := by
    have := Nat.mul_le_mul_right d u
    have := Nat.mul_le_mul_right d (show i ≤ 46 by omega)
    unfold f s
    omega
  have right (i : Nat) (u : 47 ≤ i) (v : i < 75) : n+m ≤ f i ∧ f i < 2*n+m := by
    have := Nat.mul_le_mul_right d u
    have := Nat.mul_le_mul_right d (show i ≤ 74 by omega)
    unfold f s
    omega
  have step : (d : Int)*h ≠ 0 := by
    intro e
    have := (Int.mul_eq_zero.mp e).resolve_right hne
    omega
  have loc (i : Nat) : address (address x h s) ((d : Int)*h) i = address x h (f i) := by
    unfold address f
    simp only [Int.natCast_add,Int.natCast_mul,Int.add_mul,Int.mul_assoc]
    omega
  have cmp (i j : Nat) (e : i ≠ j) :
      A.time (address x h i) ≠ A.time (address x h j) := by
    intro eq
    exact e (address_inj hne ((A.val _).symm.trans ((congrArg A.label eq).trans (A.val _))))
  apply Classical.byContradiction
  intro no
  apply avoid
  apply nineteen_obs.listing (d := 1) (r := 0) (n := 28) (m := 19)
    (by decide) (by decide) (by decide) (by decide) A (address x h s) _ step
  simp only [loc]
  constructor
  · intro i j a b c e
    have qi := right i a b
    have qj := mid j c e
    have ne := cmp (f i) (f j) (by omega)
    by_cases u : A.time (address x h (f i)) < A.time (address x h (f j))
    · exact u
    exact False.elim (no ⟨f i,f j,residue i,residue j,Nat.lt_of_le_of_ne (Nat.le_of_not_gt u) (Ne.symm ne),Or.inl ⟨qi.1,qi.2,qj⟩⟩)
  · intro i j a b c
    have qi := mid i a b
    have qj := left j c
    have ne := cmp (f i) (f j) (by omega)
    by_cases u : A.time (address x h (f i)) < A.time (address x h (f j))
    · exact u
    exact False.elim (no ⟨f i,f j,residue i,residue j,Nat.lt_of_le_of_ne (Nat.le_of_not_gt u) (Ne.symm ne),Or.inr ⟨qi.1,qi.2,qj⟩⟩)

theorem Listing.disjoint (A : Listing) (avoid : ¬ A.hasAP)
    (x h : Int) (hne : h ≠ 0) {n d : Nat} (len : 28*d ≤ n) :
    ∀ r < d, InversionAt n (19*d) (fun i => A.time (address x h i)) d r :=
  fun _ hr => A.phase avoid x h hne len hr (by omega) (by omega)

end Erdos.P195
