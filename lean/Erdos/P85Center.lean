module
public import Mathlib.Tactic.Linarith
public import Mathlib.Data.Int.Basic

/-! Index-two count and saturation at small odd square orders. -/
@[expose] public section
namespace Erdos.P85Center

theorem lower {q x m : ℤ} (lo : 31 ≤ q) (div : 4 ∣ m) (size : 4*m-1 ≤ q)
    (near : (2*x-q)^2 ≤ 2*q-3) : 7*m-8 ≤ 4*x := by
  by_contra! bad
  have h : 7*m-12 ≥ 4*x := by omega
  have hquad : (q-2*x)^2 ≤ 2*q-3 := by nlinarith
  have hs : 0 ≤ q-2*x := by omega
  have h1 : q+41 ≤ 8*(q-2*x) := by omega
  have h2 : (q+41)^2 ≤ 64*(q-2*x)^2 := by
    nlinarith [mul_nonneg (show 0 ≤ 8*(q-2*x)-(q+41) by omega)
      (show 0 ≤ 8*(q-2*x)+(q+41) by omega)]
  nlinarith [sq_nonneg (q-23)]

theorem strict {q x m : ℤ} (lo : 32 ≤ m) (size : 4*m-1 ≤ q)
    (near : (2*x-q)^2 ≤ 2*q-3) : 7*m-8 < 4*x := by
  by_contra! bad
  have h1 : q+9 ≤ 8*(q-2*x) := by omega
  have h2 : (q+9)^2 ≤ 64*(q-2*x)^2 := by
    nlinarith [mul_nonneg (show 0 ≤ 8*(q-2*x)-(q+9) by omega)
      (show 0 ≤ 8*(q-2*x)+(q+9) by omega)]
  nlinarith [mul_nonneg (show 0 ≤ q-127 by omega) (show 0 ≤ q by omega)]

theorem forces_elem {x m d : ℤ} (lower : 7*m-8 ≤ 4*x)
    (capacity : x ≤ m+d-2) : 3*m ≤ 4*d := by omega

theorem last {x q : ℤ} (lo : 15 ≤ q)
    (near : (2*x-q)^2 ≤ 2*q-3) (cap : x ≤ 6) :
    5 ≤ x ∧ 9 ≤ q-x := by
  refine ⟨?_, by omega⟩
  by_contra! h
  nlinarith [mul_nonneg (show 0 ≤ 8-2*x by omega)
    (show 0 ≤ 2*q-8-2*x by omega), mul_nonneg (show 0 ≤ q-15 by omega)
    (show 0 ≤ q-3 by omega)]

end Erdos.P85Center
