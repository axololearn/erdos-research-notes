import Erdos.P195Centers

/-! A 139-point grid. Only positions 32..106 must satisfy the order of
    the three blocks, of sizes 28, 19, 28. -/
namespace Erdos.P195

def windowZone (i : Nat) : Nat := if i < 60 then 2 else if i < 79 then 1 else 0

structure Window (R : Grid) : Prop where
  total : ∀ i j, i ≠ j ∧ i < 139 ∧ j < 139 → R i j ∨ R j i
  asymm : ∀ {i j}, R i j → R j i → False
  trans : ∀ {i j k}, R i j → R j k → R i k
  part : ∀ i j, 32 ≤ i ∧ i < 107 ∧ 32 ≤ j ∧ j < 107 ∧ windowZone i < windowZone j → R i j
  avoid : ∀ i j k l, i+k = j+j ∧ j+l = k+k ∧ i ≠ j ∧ i < 139 ∧ j < 139 ∧ k < 139 ∧ l < 139 →
    R i j → R j k → R k l → False

namespace Window
variable {R : Grid} (s : Window R)
include s

theorem turn (i j : Nat) (h : i ≠ j ∧ i < 139 ∧ j < 139) (contra : R j i → False) : R i j :=
  (s.total i j h).resolve_right contra

theorem block (i j : Nat) (h : 32 ≤ i ∧ i < 107 ∧ 32 ≤ j ∧ j < 107 ∧ windowZone i < windowZone j) (bad : R j i) : False :=
  s.asymm (s.part i j h) bad

theorem cycle (i j k : Nat) (a : R i j) (b : R j k) (c : R k i) : False :=
  s.asymm (s.trans a b) c

end Window
end Erdos.P195
