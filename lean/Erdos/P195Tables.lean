module
public import Mathlib.Data.Finset.Card

/-! The two inner digit certificates. The clauses for exceptions are checked
    only at the residue level. Their interpretation for actual labels is separate. -/
@[expose] public section
namespace Erdos.P195.Tables

def step (m : Nat) (I T : List Nat) (p : Nat → Nat → Bool)
    (s : Nat → Nat → Nat → Bool) (a h : Nat) : Bool :=
  let b := (a+h)%m
  let c := (a+2*h)%m
  let d := (a+3*h)%m
  let starts := I.contains a
  let pair := starts && I.contains b && decide (I.idxOf a < I.idxOf b)
  let triple := pair && I.contains c && decide (I.idxOf b < I.idxOf c)
  let run := (starts || decide (T.idxOf a < T.idxOf b)) &&
    decide (T.idxOf b < T.idxOf c) && decide (T.idxOf c < T.idxOf d)
  T.contains a && (h == 0 ||
    (!run && (!pair || p a b || decide (T.idxOf d < T.idxOf c)) && (!triple || s a b c)))

def Good (m : Nat) (I T : List Nat) (p : Nat → Nat → Bool)
    (s : Nat → Nat → Nat → Bool) : Prop :=
  I.Nodup ∧ T.Nodup ∧ T.length = m ∧
    (List.range m).all (fun a => (List.range m).all (step m I T p s a)) = true

def I36 : List Nat := [35,30,23,21,15,1,0]
def T36 : List Nat := [5,3,21,0,29,30,15,33,18,8,26,13,17,24,10,27,28,9,
  14,32,12,2,20,6,4,16,22,34,23,35,11,1,7,25,19,31]

set_option maxHeartbeats 8000000 in
theorem delay : Good 36 I36 T36 (fun a b => a == 15 && b == 0)
    (fun a b c => a == 30 && b == 15 && c == 0) := by
  unfold Good
  decide +kernel

def I54 : List Nat := [52,53,13,44,34,32,22,1,0]
def T54 : List Nat := [50,32,14,44,49,25,8,52,26,13,40,22,42,20,47,24,7,34,10,37,
  38,31,43,16,11,4,2,28,5,29,46,35,23,41,9,36,1,45,19,3,6,
  33,39,51,21,53,17,27,15,0,18,30,12,48]

set_option maxHeartbeats 16000000 in
theorem projections : Good 54 I54 T54
    (fun a b => (a == 34 && b == 1) || (a == 22 && b == 0))
    (fun a b c => (a == 52 && b == 53 && c == 0) ||
      (a == 13 && b == 34 && c == 1) || (a == 44 && b == 22 && c == 0)) := by
  unfold Good
  decide +kernel

theorem cone : (I54.take 5).all (fun a => (I54.take 5).all fun b =>
    decide (I54.idxOf b ≤ I54.idxOf a) || !([0,1,22].contains ((2*b+54-a)%54)) ||
    (a == 52 && b == 53) || (a == 13 && b == 34)) = true := by
  decide +kernel

end Erdos.P195.Tables
