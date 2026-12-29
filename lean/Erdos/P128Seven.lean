module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith

/-! Linear programming bounds for seven equal classes. D is seven times the degree density. -/
@[expose] public section
namespace Erdos.P128.Seven

noncomputable def degree (A B C E : ℝ) := E+2*(C+B+A)
noncomputable def spec (A B C E : ℝ) := 2*E+3.24697*C+1.55495*B+0.19806*A
noncomputable def base (A B C E : ℝ) := 12*E+20*C+12*B+4*A
noncomputable def cost (A B C E : ℝ) :=
  if 2*B < 1/2 ∧ A+C < 1/2 ∧ A+E < 1/2 then base A B C E + E else base A B C E

variable {A B C E : ℝ}

theorem upper
    (hs : spec A B C E ≤ 0.98)
    (hf : base A B C E < 7.84) : cost A B C E < 7.84 := by
  unfold cost
  split
  · rename_i h
    have u := h.1
    have v := h.2.1
    have w := h.2.2
    unfold spec at hs
    unfold base
    linarith only [hs,u,v,w]
  · exact hf

theorem equitable (hc : 0 ≤ C)
    (hs : spec A B C E ≤ 0.98) (hd : degree A B C E ≤ 7*0.2176)
    (zero : 1/2 < B → E = 0 ∧ A = 0) : cost A B C E < 7.84 := by
  apply upper hs
  unfold degree at hd
  unfold spec at hs
  unfold base
  by_cases h : 1/2 < B
  · linarith only [hs,hc,(zero h).1,(zero h).2]
  · linarith only [hs,hd,h,hc]

theorem forcing (hc : 0 ≤ C) (he : 0 ≤ E)
    (hs : spec A B C E ≤ 0.98) (hd : degree A B C E ≤ 7*0.2323)
    (hf : 7.84 ≤ base A B C E) : 2/7 < B ∧ 50/49 < A+2*B := by
  unfold degree at hd
  unfold spec at hs
  unfold base at hf
  constructor <;> linarith

theorem quotient (hp : 0 ≤ B) (hb : B ≤ 3/7) (he : 0 ≤ E)
    (hs : spec A B C E ≤ 0.98) (hf : 7.84 ≤ base A B C E) :
    3/14 < A ∧ 4/7 < A+B ∧ (A ≤ 2/7 → 0 < C) := by
  unfold spec at hs
  unfold base at hf
  refine ⟨?_, ?_, ?_⟩
  · linarith
  · linarith
  · intro h
    linarith

end Erdos.P128.Seven
