module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! The updates of centers and the final integral comparison for #839. -/
@[expose] public section
namespace Erdos.P839.Centers

theorem update (m d α z v sign : ℝ) :
    m * (z + sign * (v * d^2) + α) - α + sign * (d - 1) / 2 =
    m * (z + α) - α + sign * (d * (1 + 2 * m * d * v) - 1) / 2 := by
  ring

theorem aim (m d α z : ℝ) :
    m * d * (z + α) - α = d * (m * (z + α) - α) + (d-1)*α := by
  ring

noncomputable def model (s c x : ℝ) := s*x*(x+1)/2 + c*x

theorem interval (s c x k : ℝ) :
    model s c (x+(k-1)/2) - model s c (x-(k-1)/2-1) = k*(s*x+c) := by
  unfold model
  ring

theorem unwrap {B e f g h m : ℝ}
    (hB : 0 ≤ B)
    (block : -B ≤ e-f ∧ e-f ≤ B)
    (single : -B ≤ g-h ∧ g-h ≤ B)
    (period : m = 0 ∨ m ≤ -(4*B+2) ∨ 4*B+2 ≤ m)
    (small : -1/4 < e-f-(g-h)-m ∧ e-f-(g-h)-m < 1/4) :
    -1/4 < e-f-(g-h) ∧ e-f-(g-h) < 1/4 := by
  rcases period with h | h | h <;> constructor <;> linarith

theorem exactSum {s c x k α E F : ℝ} {sum term : ℕ}
    (hs : (sum : ℝ) = model s c (x+(k-1)/2) - model s c (x-(k-1)/2-1) + E)
    (ht : (term : ℝ) = s * (k*x+(k-1)*α) + c + F)
    (approx : -1/4 < (k-1)*(s*α-c) ∧ (k-1)*(s*α-c) < 1/4)
    (change : -1/4 < E-F ∧ E-F < 1/4) :
    sum = term := by
  rw [interval] at hs
  by_contra bad
  rcases Nat.lt_or_gt_of_ne bad with h|h
  · have h' : (sum : ℝ)+1 ≤ term := by exact_mod_cast Nat.succ_le_of_lt h
    linarith
  · have h' : (term : ℝ)+1 ≤ sum := by exact_mod_cast Nat.succ_le_of_lt h
    linarith

end Erdos.P839.Centers
