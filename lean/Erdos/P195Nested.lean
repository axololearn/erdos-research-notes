import Erdos.P195Cyclic

/-! Waiting times forced by linked anchor pairs in any integer listing. -/
namespace Erdos.P195.Cyclic

def left (x : Nat → Int) (i : Nat) := 3*x i-2*x (i+1)
def right (x : Nat → Int) (i : Nat) := 2*x i-x (i+1)

theorem descending (a : Listing) (avoid : ¬a.hasAP) (x : Nat → Int)
    (n : Nat) (links : ∀ i < n, x i ≠ x (i+1) ∧
      a.time (left x i) < a.time (right x i) ∧ a.time (right x i) < a.time (x i)) :
    a.time (x n) + n ≤ a.time (x 0) := by
  induction n with
  | zero => omega
  | succ n ih =>
    have prev := ih (fun i h => links i (by omega))
    obtain ⟨ne,l,r⟩ := links n (by omega)
    have eq : a.time (x n) ≠ a.time (x (n+1)) := by
      intro e
      apply ne
      rw [← a.val (x n), e, a.val]
    by_cases b : a.time (x n) < a.time (x (n+1))
    · exfalso
      apply avoid
      apply a.ap_iff.mpr
      refine ⟨left x n, x (n+1)-x n, by omega, ?_⟩
      rw [show left x n+(x (n+1)-x n)=right x n by unfold left right; omega,
          show left x n+2*(x (n+1)-x n)=x n by unfold left; omega,
          show left x n+3*(x (n+1)-x n)=x (n+1) by unfold left; omega]
      exact ⟨l,r,b⟩
    · omega

theorem breaks (a : Listing) (avoid : ¬a.hasAP) (x : Nat → Int)
    (ne : ∀ i, x i ≠ x (i+1)) :
    ∃ i ≤ a.time (x 0), a.time (right x i) ≤ a.time (left x i) ∨
      a.time (x i) ≤ a.time (right x i) := by
  apply Classical.byContradiction
  intro h
  have b := descending a avoid x (a.time (x 0)+1) (fun i hi => by
    have g : ¬(a.time (right x i) ≤ a.time (left x i) ∨
      a.time (x i) ≤ a.time (right x i)) := fun e => h ⟨i,by omega,e⟩
    exact ⟨ne i, by omega⟩)
  omega

def point : Nat → Int
  | 0 => 0
  | i+1 => 7*point i+1

theorem next_point (i : Nat) : point (i+1) = 7*point i+1 := rfl

theorem positive (i : Nat) : 0 ≤ point i := by
  induction i with
  | zero => simp [point]
  | succ i ih => rw [point]; omega

theorem increments (i : Nat) : point (i+1) - point i = 7^i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [next_point (i+1),next_point i,Int.pow_succ]
    rw [next_point i] at ih
    omega

/-- Only the ordering of the anchors at the first 2*n times is imposed.
    Their signs separate them from all the forced points. -/
theorem chain_waiting (point : Nat → Int) (zero : point 0 = 0)
    (positive : ∀ i, 0 ≤ point i) (jump : ∀ i, 2*point i < point (i+1))
    (a : Listing) (avoid : ¬a.hasAP) (n : Nat)
    (prefixOrder : ∀ i < n, a.label (2*i) = left point i ∧
      a.label (2*i+1) = right point i) : 3*n ≤ a.time 0 := by
  have future (j : Nat) : 2*n ≤ a.time (point j) := by
    by_cases b : a.time (point j) < 2*n
    · let i := a.time (point j)/2
      obtain ⟨u,v⟩ := prefixOrder i (by unfold i; omega)
      have h := positive i
      have g := positive j
      unfold left at u
      unfold right at v
      have := jump i
      have e := a.val (point j)
      rcases (show a.time (point j) = 2*i ∨ a.time (point j) = 2*i+1
        by unfold i; omega) with f|f
      · rw [f,u] at e; omega
      · rw [f,v] at e; omega
    · omega
  have h := descending a avoid point n (by
    intro i hi
    have g := positive i
    have b := future i
    obtain ⟨l,r⟩ := prefixOrder i hi
    rw [← l, ← r, a.pos, a.pos]
    have := jump i
    omega)
  have := future n
  rw [zero] at h
  omega

/-- Only the ordering of the anchors at the first 2*n times is imposed.
    Their signs separate them from all the forced points. -/
theorem waiting (a : Listing) (avoid : ¬a.hasAP) (n : Nat)
    (prefixOrder : ∀ i < n, a.label (2*i) = left point i ∧
      a.label (2*i+1) = right point i) : 3*n ≤ a.time 0 :=
  chain_waiting point rfl positive (fun i => by
    rw [next_point i]
    have := positive i
    omega) a avoid n prefixOrder

end Erdos.P195.Cyclic
