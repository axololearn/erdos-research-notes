import Erdos.P195Clock

/-! Reachable intervals under the short and long branches of the
    two-anchor rotation. All formulas are in unscaled integer labels. -/
namespace Erdos.P195.Paths

def expand (x y : Int) : Prop := y = 2*x ∨ y = 2*x-1
def contract (x y : Int) : Prop := 3*y = 2*x ∨ 3*y = 2*x+1

def small (x y : Int) : Prop := ∃ a, expand x a ∧ contract a y
def large (x y : Int) : Prop := ∃ a b, contract b y ∧
  ((expand x a ∧ contract a b) ∨ (contract x a ∧ expand a b))

def lo (j : Int) := 8*(j/9) +
  (if j%9 = 0 then 0 else if j%9 = 1 then 1 else if j%9 ≤ 3 then 2
   else if j%9 ≤ 5 then 4 else if j%9 = 6 then 5 else if j%9 = 7 then 6 else 7)
def hi (j : Int) := 8*(j/9) +
  (if j%9 ≤ 5 then j%9 else if j%9 = 6 then 5 else 7)

theorem short_iff (x y : Int) : small x y ↔ 4*x/3 ≤ y ∧ y ≤ (4*x+1)/3 := by
  constructor
  · rintro ⟨a,h,k⟩
    unfold expand at h
    unfold contract at k
    omega
  · intro h
    by_cases b : 3*y ≥ 4*x
    · exact ⟨2*x,by unfold expand contract; omega⟩
    · exact ⟨2*x-1,by unfold expand contract; omega⟩

private theorem paths (x y : Int) : large x y ↔
    ((8*x - 9*y = 0 ∨ 8*x - 9*y = -3 ∨ 8*x - 9*y = -2 ∨ 8*x - 9*y = -5 ∨
      8*x - 9*y = 4 ∨ 8*x - 9*y = 1 ∨ 8*x - 9*y = 2 ∨ 8*x - 9*y = -1) ∨
     (8*x - 9*y = 0 ∨ 8*x - 9*y = -3 ∨ 8*x - 9*y = 6 ∨ 8*x - 9*y = 3 ∨
      8*x - 9*y = -4 ∨ 8*x - 9*y = -7 ∨ 8*x - 9*y = 2 ∨ 8*x - 9*y = -1)) := by
  constructor
  · rintro ⟨a,b,c,d⟩
    unfold expand contract at d
    unfold contract at c
    omega
  · rintro (h|h)
    · by_cases f : 8*x - 9*y ≤ 0 ∧ 8*x - 9*y ≠ -1
      · exact ⟨2*x,(4*x+1)/3,by unfold expand contract; omega⟩
      · exact ⟨2*x-1,(4*x-1)/3,by unfold expand contract; omega⟩
    · by_cases f : 8*x - 9*y ≤ 0 ∧ 8*x - 9*y ≠ -1
      · exact ⟨(2*x+1)/3,2*((2*x+1)/3),by unfold expand contract; omega⟩
      · exact ⟨(2*x+1)/3,2*((2*x+1)/3)-1,by unfold expand contract; omega⟩

theorem long_iff (x y : Int) : large x y ↔ lo x ≤ y ∧ y ≤ hi x := by
  rw [paths]
  have h : x%9=0 ∨ x%9=1 ∨ x%9=2 ∨ x%9=3 ∨ x%9=4 ∨ x%9=5 ∨
      x%9=6 ∨ x%9=7 ∨ x%9=8 := by omega
  rcases h with h|h|h|h|h|h|h|h|h <;>
    simp (disch := omega) only [lo,hi,ite_eq_left,ite_eq_right] <;> omega

end Erdos.P195.Paths

namespace Erdos.P195.Paths

structure Intervals (r : Int → Int → Prop) (L H : Int → Int) : Prop where
  exactRange : ∀ x y, r x y ↔ (L x ≤ y ∧ y ≤ H x)
  connected : ∀ j, L j ≤ H j ∧ L j ≤ L (j+1) ∧ H j ≤ H (j+1) ∧ L (j+1) ≤ H j + 1

theorem small_intervals : Intervals small (fun i => 4*i/3) (fun i => (4*i+1)/3) :=
  ⟨short_iff,fun _ => by omega⟩

theorem large_intervals : Intervals large lo hi := by
  refine ⟨long_iff,?_⟩
  intro x
  have h : x%9=0 ∨ x%9=1 ∨ x%9=2 ∨ x%9=3 ∨ x%9=4 ∨ x%9=5 ∨
      x%9=6 ∨ x%9=7 ∨ x%9=8 := by omega
  rcases h with h|h|h|h|h|h|h|h|h <;>
    simp (disch := omega) only [lo,hi,ite_eq_left,ite_eq_right] <;> omega

def drift (P Q : Int) (f : Int → Int) (j : Int) := Q * f j - P*j

/-- Sum of drift numerators over the three residues. Divide by 3² for the mean. -/
theorem short_drift :
    let a := drift 4 3 (fun j => 4*j/3)
    let b := drift 4 3 (fun j => (4*j+1)/3)
    a 0 + a 1 + a 2 = -3 ∧ b 0 + b 1 + b 2 = 0 := by
  decide +kernel

/-- Sum of drift numerators over the nine residues. Divide by 9² for the mean. -/
theorem long_drift :
    let a := drift 8 9 lo
    let b := drift 8 9 hi
    a 0 + a 1 + a 2 + a 3 + a 4 + a 5 + a 6 + a 7 + a 8 = -9 ∧
    b 0 + b 1 + b 2 + b 3 + b 4 + b 5 + b 6 + b 7 + b 8 = 18 := by
  decide +kernel

end Erdos.P195.Paths
