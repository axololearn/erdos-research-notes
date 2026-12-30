module
public import Erdos.P195Relay
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! Second reflection, reconstruction of the two free parameters and uniform lag. -/
@[expose] public section
namespace Erdos.P195.Mirror
open Projection

def point (e s h k i : Int) := e-2*s*(i*h+k)
def output (e s h k i j : Int) := e+2*s*((j-2*i)*h-k)

theorem alternating {T : Int → Nat} (hi : Function.Injective T) (ha : Free T)
    (x z : Int) (inv : T (-(2*z+x)) < T (-z)) (ne : x ≠ -z) :
    T x < T (-z) ∨ T (2*x+z) < T x := by
  have ht : T x ≠ T (-z) := fun eq => ne (hi eq)
  rcases lt_or_gt_of_ne ht with h|h
  · exact Or.inl h
  · have b := fourth hi ha _ _ _ inv h (by omega)
    rw [show 2*x- -z=2*x+z by omega] at b
    exact Or.inr b

theorem second (e s h k i j : Int) :
    2*point e s h k i - point e s h k j = output e s h k i j := by
  unfold output point
  ring

theorem recover {e s h k h' k' i j : Int} (hs : 0 < s) (hij : i < j)
    (old : point e s h k i = point e s h' k' i)
    (new : output e s h k i j = output e s h' k' i j) :
    h=h' ∧ k=k' := by
  unfold output at new
  unfold point at old
  have ht : 2*s ≠ 0 := by omega
  have h₁ := mul_left_cancel₀ ht (show 2*s*(i*h+k) = 2*s*(i*h'+k') by omega)
  have h₂ := mul_left_cancel₀ ht (show 2*s*((j-2*i)*h-k) = 2*s*((j-2*i)*h'-k') by omega)
  have hh := mul_left_cancel₀ (show j-i ≠ 0 by omega)
      (show (j-i)*h = (j-i)*h' by linarith)
  exact ⟨hh,by rw [hh] at h₁; omega⟩

theorem ratio {e s h k i j : Int} (he : 0 ≤ e) (hs : 0 < s)
    (hh : 0 < h) (hk : 5*k ≤ h) (hi : 0 ≤ i) (hj : 7*i < 2*j) :
    25*output e s h k i j > 27*(-point e s h k i) := by
  unfold output point
  have h₁ : 54*i+21 ≤ 50*(j-2*i) := by omega
  have h₂ : 0 < 50*((j-2*i)*h-k)-54*(i*h+k) := by
    nlinarith only [hk,hh,mul_nonneg hi hh.le,mul_le_mul_of_nonneg_right h₁ hh.le]
  linarith only [he,mul_pos hs h₂]

theorem strict_three_halves {e s h k i j : Int} (he : 0 ≤ e) (hs : 0 < s)
    (hh : 0 < h) (hk : 6*k ≤ h) (hj : 7*i < 2*j) :
    2*output e s h k i j > 3*(-point e s h k i) := by
  unfold output point
  have h₂ : 0 < 2*((j-2*i)*h-k)-3*(i*h+k) := by
    nlinarith only [hk,hh,mul_le_mul_of_nonneg_right
      (show 7*i+1 ≤ 2*j by omega) hh.le]
  linarith only [he,mul_pos hs h₂]

end Erdos.P195.Mirror
