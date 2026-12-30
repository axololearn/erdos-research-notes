module
public import Mathlib.Data.Nat.Basic

/-! Finite size implications of the intersection bounds, without their enumeration. -/
@[expose] public section
namespace Erdos.P963

def bound (n : ℕ) : ℕ :=
  if n = 8 then 9 else if n = 9 then 5 else if n = 10 then 1 else 0

theorem big {d e u w : ℕ} (hd : d ≤ 12) (he : e ≤ d)
    (hx : 17 ≤ d + e) (large : 8 ≤ e) (hu : u ≤ bound d) (hw : w ≤ bound e) :
    d + e + u + w ≤ 31 := by
  unfold bound at hu hw
  split_ifs at hu hw <;> omega

theorem small {d e u w : ℕ} (hd : d ≤ 12) (he : e ≤ 7)
    (hx : 17 ≤ d + e) (hu : u ≤ bound d) (total : 33 ≤ d + e + u + w) :
    14 ≤ w ∧ (e ≤ 6 → 15 ≤ w) ∧ 5 ≤ e := by
  unfold bound at hu
  split_ifs at hu <;> omega

theorem threshold {p n odd even : ℕ} (absolute : n ≤ 2 * p + 1)
    (parts : p = odd + even) (hodd : odd ≤ 32) (heven : even ≤ 31) :
    n < 128 := by omega

end Erdos.P963
