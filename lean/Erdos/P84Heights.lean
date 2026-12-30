module
public import Erdos.P84Blocks

@[expose] public section
namespace Erdos.P84

/-- The two outside transitions are absorbed in u and v. -/
def weighted (u v : Bool → ℤ) (h : ℤ) (x y : Bool) : ℤ :=
  u x + v y + h * toll x y

theorem mixed_height (u v : Bool → ℤ) (h : ℤ) :
    weighted u v h false false + weighted u v h true true -
    weighted u v h false true - weighted u v h true false = -2*h := by
  simp [weighted,toll]
  ring

/-- Length of the internal cycle with rungs i and j. -/
def inside (h d : ℕ → ℤ) (i j : ℕ) : ℤ := h i + h j + d j - d i

theorem parity_all (h d : ℕ → ℤ) (n : ℕ)
    (hedges : ∀ a < n, 2 ∣ inside h d a (a+1))
    (i j : ℕ) (hij : i ≤ j) (hjn : j ≤ n) :
    2 ∣ inside h d i j := by
  induction j with
  | zero =>
    have : i = 0 := by omega
    subst i
    unfold inside
    omega
  | succ j ih =>
    by_cases he : i = j+1
    · subst i
      unfold inside
      omega
    have h1 := ih (by omega) (by omega)
    have h2 := hedges j (by omega)
    unfold inside at *
    omega

theorem parity_change (a b h k : ℤ) (x y : Bool) :
    (2 ∣ (a + h*toll x false + k*toll false y) -
         (b + h*toll x true + k*toll true y)) ↔ 2 ∣ a+b+h+k := by
  cases x <;> cases y <;> simp [toll] <;> omega

end Erdos.P84
