import Erdos.P195Listing

/-! A three-block configuration on an arithmetic grid.
    Only positions 42..61 need come before 40 and 41 and those before 20..39.
    The twenty positions at each outer end are unrestricted.
    The natural numbers in this file index the grid, not the order of appearance.
-/
namespace Erdos.P195

abbrev Grid := Nat → Nat → Prop

def zone (i : Nat) : Nat := if i < 40 then 2 else if i < 42 then 1 else 0

structure Cuts (R : Grid) : Prop where
  total : ∀ i j, i ≠ j ∧ i < 82 ∧ j < 82 → R i j ∨ R j i
  asymm : ∀ {i j}, R i j → R j i → False
  trans : ∀ {i j k}, R i j → R j k → R i k
  part : ∀ i j, 20 ≤ i ∧ i < 62 ∧ 20 ≤ j ∧ j < 62 ∧ zone i < zone j → R i j
  avoid : ∀ i j k l, i+k = j+j ∧ j+l = k+k ∧ i ≠ j ∧ i < 82 ∧ j < 82 ∧ k < 82 ∧ l < 82 →
    R i j → R j k → R k l → False

namespace Cuts
variable {R : Grid} (s : Cuts R)
include s

theorem turn (i j : Nat) (h : i ≠ j ∧ i < 82 ∧ j < 82) (contra : R j i → False) : R i j :=
  (s.total i j h).resolve_right contra

theorem block (i j : Nat) (h : 20 ≤ i ∧ i < 62 ∧ 20 ≤ j ∧ j < 62 ∧ zone i < zone j) (bad : R j i) : False :=
  s.asymm (s.part i j h) bad

theorem cycle (i j k : Nat) (a : R i j) (b : R j k) (c : R k i) : False :=
  s.asymm (s.trans a b) c

end Cuts
end Erdos.P195
