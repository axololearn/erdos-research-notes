import Erdos.P195Nested

/-! The nine-class certificate allows two exceptions with concrete,
    already occupied labels. It also gives an exact lower bound on the
    number of labels preceding zero in the nested example. -/
namespace Erdos.P195.Cyclic.Nine

def A : List Nat := [0,1,3,2]
def B : List Nat := [3,2,7,0,5,6,8,1,4]

def step (a q : Nat) : Bool :=
  let b := (a+q)%9
  let c := (a+2*q)%9
  let d := (a+3*q)%9
  let anchor := A.contains a
  let pair := anchor && A.contains b && decide (A.idxOf a < A.idxOf b)
  let three := pair && A.contains c && decide (A.idxOf b < A.idxOf c)
  let run := (anchor || decide (B.idxOf a < B.idxOf b)) &&
    decide (B.idxOf b < B.idxOf c) && decide (B.idxOf c < B.idxOf d)
  B.contains a && (q == 0 ||
    ((!three || (a == 0 && b == 1 && c == 2 && d == 3)) &&
     (!pair || decide (B.idxOf d < B.idxOf c) || (a == 1 && b == 2 && c == 3)) &&
     !run))

theorem table : A.Nodup ∧ B.Nodup ∧ B.length = 9 ∧
    (List.range 9).all (fun a => (List.range 9).all (step a)) = true := by
  decide +kernel

def point : Nat → Int
  | 0 => 0
  | i+1 => 9*point i+1

theorem next_point (i : Nat) : point (i+1) = 9*point i+1 := rfl

theorem positive (i : Nat) : 0 ≤ point i := by
  induction i with
  | zero => simp [point]
  | succ i ih => rw [point]; omega

theorem increments (i : Nat) : point (i+1)-point i = 9^i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [next_point (i+1),next_point i,Int.pow_succ]
    rw [next_point i] at ih
    omega

theorem waiting (a : Listing) (avoid : ¬a.hasAP) (n : Nat)
    (prefixOrder : ∀ i < n, a.label (2*i) = left point i ∧
      a.label (2*i+1) = right point i) : 3*n ≤ a.time 0 :=
  chain_waiting point rfl positive (fun i => by
    rw [next_point i]
    have := positive i
    omega) a avoid n prefixOrder

end Erdos.P195.Cyclic.Nine

namespace Erdos.P195.Cyclic.Nine

/-- Simultaneous bounds at all positions of the forced chain. -/
theorem all_wait (a : Listing) (avoid : ¬a.hasAP) (n : Nat)
    (pre : ∀ i < n, a.label (2*i) = left point i ∧ a.label (2*i+1) = right point i)
    (j : Nat) (hj : j ≤ n) : 3*n ≤ a.time (point j) + j := by
  have future (k : Nat) : 2*n ≤ a.time (point k) := by
    apply Nat.le_of_not_lt
    intro h
    let i := a.time (point k) / 2
    obtain ⟨l,r⟩ := pre i (by unfold i; omega)
    have f := a.val (point k)
    have g := positive k
    have e := positive i
    unfold left at l
    unfold right at r
    rw [next_point i] at l r
    rcases (show a.time (point k) = 2*i ∨ a.time (point k) = 2*i+1
      by unfold i; omega) with b|b
    · rw [b,l] at f; omega
    · rw [b,r] at f; omega
  have g := descending a avoid (fun i => point (j+i)) (n-j) (by
    intro i hi
    obtain ⟨l,r⟩ := pre (j+i) (by omega)
    have u := positive (j+i)
    have v := future (j+i)
    unfold left at l
    unfold right at r
    unfold left right
    dsimp only
    rw [← Nat.add_assoc j i 1,← l,← r,a.pos,a.pos,next_point (j+i)]
    omega)
  rw [Nat.add_sub_of_le hj,Nat.add_zero] at g
  have := future n
  omega

end Erdos.P195.Cyclic.Nine
