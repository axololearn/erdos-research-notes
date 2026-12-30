module
public import Std

/-! The balanced eight-vertex core with two pending stars. -/
@[expose] public section
namespace Erdos.P778.TwoStars

/-- P₁, P₂, Q₁, Q₂ in that order, each with its principal first. -/
abbrev V := Fin 8

def side (i : V) : Bool := decide (i.val < 4)

def group (i : V) : Nat := i.val / 2

def edge (i j : V) : Bool :=
  if side i == side j then
    if group i != group j && i.val % 2 == 1 && j.val % 2 == 1 then !(side i)
    else side i
  else decide (group i % 2 = group j % 2)

def isPair (i j : V) (c : Bool) : Bool :=
  (group i == group j) && (i != j) && (side i == c)

def mono (c : Bool) (i j k : V) : Bool :=
  (edge i j == c) && (edge i k == c) && (edge j k == c)

set_option maxHeartbeats 2000000

theorem symmetric : ∀ i j : V, edge i j = edge j i := by decide +kernel

theorem balanced :
    (((List.finRange 8).flatMap fun i =>
      (List.finRange 8).filter fun j => (i < j) && edge i j).length = 14) := by
  decide +kernel

theorem intercept : ∀ i j k : V, i < j → j < k → ∀ c : Bool, mono c i j k = true →
    isPair i j c = true ∨ isPair j k c = true := by decide +kernel

theorem noFour : ∀ i j k l : V, i < j → j < k → k < l → ∀ c : Bool,
    mono c i j k = true → mono c i j l = true → edge k l ≠ c := by decide +kernel

theorem transversal : ∀ i : V, ∃ j : V,
    side j = side i ∧ group i ≠ group j ∧ edge i j = side i := by decide +kernel

theorem extend : ∀ i j : V, isPair i j (side i) = true → ∃ t : Fin 4,
    ∀ l : V, group l = t.val → side l ≠ side i ∧ mono (side i) i j l = true := by
  decide +kernel

end Erdos.P778.TwoStars
