module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Scalar parts of the turn and bridge argument. -/
@[expose] public section
namespace Erdos.P64.Turns

theorem between {I U P : ℕ} (lo : P < I) (hi : U < 2*P) :
    U+3 ≤ 2*I := by omega

theorem incidences {s t u : ℝ} (hs : -1 ≤ s ∧ s ≤ 2)
    (ht : -1 ≤ t ∧ t ≤ 2) (hu : -1 ≤ u ∧ u ≤ 2) :
    let a := (s+t-u)/2
    let b := (s+u-t)/2
    let c := (t+u-s)/2
    a+b=s ∧ a+c=t ∧ b+c=u ∧ -5/2 ≤ a ∧ a ≤ 5/2 := by
  dsimp
  rcases hs with ⟨hs,hs'⟩
  rcases ht with ⟨ht,ht'⟩
  rcases hu with ⟨hu,hu'⟩
  constructor
  · ring
  constructor
  · ring
  constructor
  · ring
  constructor <;> linarith

theorem long_cycle {L D size weight : ℝ}
    (hs : L ≤ size) (windows : L*weight ≤ 5*D*size) :
    L*(weight+3) ≤ (5*D+3)*size := by linarith

theorem bridge_budget {n d z h c b p w δ ε : ℝ}
    (balance : d + 3*z = h + 2*(b+z-c))
    (lower : p - 3*d - 3*z ≤ 4*w)
    (upper : 4*w ≤ -6*b + ε*n/2)
    (loss : h ≤ δ + ε*n/6) :
    p+6*c ≤ 3*δ + ε*n := by linarith

theorem packing {n m a h p q c ε : ℝ} (hc : 0 ≤ c) (he : 0 ≤ ε)
    (hm : m ≤ n) (residual : p-q+6*c ≤ 3*h+ε*m) (edges : h ≤ a) :
    p-ε*n ≤ q+3*a := by
  linarith [mul_le_mul_of_nonneg_left hm he]

theorem pieces {cover mass order bad n ε : ℝ}
    (contribution : 21*mass ≤ 29*cover)
    (packing_bound : order/7-3*bad-ε*n ≤ mass) :
    3*(order-21*bad-7*ε*n) ≤ 29*cover := by linarith

end Erdos.P64.Turns
