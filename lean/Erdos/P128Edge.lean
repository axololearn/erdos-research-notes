module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring

/-! Numerical steps in the 1/94 bound, including the weighted edge selection. -/
@[expose] public section
namespace Erdos.P128.Edge

theorem larger {a p z h S : ℝ} (hp : 0 < p) (hz : 0 ≤ z)
    (he : 9*z ≤ a*p)
    (hS : a*h + (h-a)^2 - 7*z/p*(h-a) ≤ S) :
    (a-z/p)*h ≤ S := by
  have hv : 0 ≤ z*(a*p-9*z)/p^2 :=
    div_nonneg (mul_nonneg hz (sub_nonneg.mpr he)) (sq_nonneg p)
  have id : a*h + (h-a)^2 - 7*z/p*(h-a) - (a-z/p)*h =
      (h-a-3*z/p)^2 + z*(a*p-9*z)/p^2 := by
    field_simp
    ring
  linarith only [id, sq_nonneg (h-a-3*z/p), hS, hv]

theorem mix {p d y T B b f r : ℝ}
    (hb : 0 ≤ b) (lo : 0.19*p ≤ r) (hi : r ≤ 0.81*p)
    (ht : B+r*(y-d) ≤ T) (h1 : T < f) (h2 : T < f+p*y-p*d-b) :
    B+p*(0.19*max (d-y) 0)+0.19*b < f := by
  rcases le_total d y with hy | hy
  · rw [max_eq_right (sub_nonpos.mpr hy)]
    linarith only [h1,h2,ht,mul_le_mul_of_nonneg_right lo (sub_nonneg.mpr hy)]
  · rw [max_eq_left (sub_nonneg.mpr hy)]
    linarith only [hb,h2,ht,mul_le_mul_of_nonneg_right hi (sub_nonneg.mpr hy)]

theorem small {h p a u C η : ℝ} (hp : h ≤ p) (hc : 0 ≤ C)
    (hη : 0 ≤ η) (hu : u = a+η)
    (base : (max (2*p-a-2*C*(1-p)) 0)^2/4 < (a-p)^2-2*p*η) :
    2*η*h < (h-a)^2+u*h-a/2 +
      (a/2-p*a-p*η)+C*((1-h)^2-(1-p)^2) := by
  let t := max (2*p-a-2*C*(1-p)) 0
  have ht : 2*p-u-2*C*(1-p) ≤ t := by
    exact le_trans (by linarith : 2*p-u-2*C*(1-p) ≤ 2*p-a-2*C*(1-p)) (le_max_left _ _)
  change t^2/4 < _ at base
  subst u
  linarith only [base, sq_nonneg (p-h-t/2), mul_nonneg hc (sq_nonneg (p-h)),
    mul_le_mul_of_nonneg_right ht (sub_nonneg.mpr hp)]

theorem bad {h a g w y b η d : ℝ} (hh : 0 ≤ h)
    (hg : g ≤ w) (hd : b = y-h-g)
    (hw : 0.20*a+2*η ≤ 0.19*(d-w)) :
    h*(2*η-0.19*max (d-y) 0) ≤ (h-a)^2+0.19*h*b := by
  have he : 0.2*a+2*η-0.19*max (d-y) 0 ≤ 0.19*(y-g) := by
    linarith [le_max_left (d-y) (0:ℝ)]
  subst b
  linarith only [mul_le_mul_of_nonneg_left he hh, sq_nonneg (0.9*h-a)]

theorem fill {t q L g w K : ℝ}
    (ht : t ≤ q-L) (hl : q-2*K ≤ L)
    (hw : w = 2*(q-L-K)) (hg : w ≤ g) :
    t+max (t-g) 0 ≤ 2*K := by
  rw [add_max]
  exact max_le (by linarith) (by linarith)

/-- Every edge meets the bad set if no good-good edge exists. The inequality
on its degree mass is the only input from that counting step. -/
theorem edge_exists {V : Type*} (I : Finset V) (good : V → Prop) [DecidablePred good]
    (adj : V → V → Prop) (payment h : V → ℝ) {η l : ℝ}
    (hl : 0 ≤ l) (heta : l ≤ η)
    (lower : ∀ i ∈ I, (if good i then 0 else h i)*(2*η-l) ≤ payment i)
    (upper : (∑ i ∈ I, payment i) < (η-l)*(∑ i ∈ I, h i))
    (nonneg : 0 ≤ ∑ i ∈ I, h i)
    (cover : (¬ ∃ i ∈ I, ∃ j ∈ I, adj i j ∧ good i ∧ good j) →
      (∑ i ∈ I, h i) ≤ 2*∑ i ∈ I, if good i then 0 else h i) :
    ∃ i ∈ I, ∃ j ∈ I, adj i j ∧ good i ∧ good j := by
  by_contra H
  have lwr := Finset.sum_le_sum lower
  rw [← Finset.sum_mul] at lwr
  linarith only [lwr, upper, mul_nonneg hl nonneg,
    mul_le_mul_of_nonneg_right (cover H) (show 0 ≤ 2*η-l by linarith)]

/-- Independent-set estimate when the remainder is close to the Mantel bound. -/
theorem independent {r α H E : ℝ} (hh : 0 ≤ H)
    (bound : r/2 ≤ α → E ≤ α*(r-α))
    (slack : r^2/4-E ≤ H^2) :
    α ≤ r/2+H := by
  by_contra! he
  have h : r/2 ≤ α := by linarith
  have z := mul_pos (show 0 < α-r/2-H by linarith) (show 0 < α-r/2+H by linarith)
  linarith only [z, bound h, slack]

theorem remainder_small {p a h C M t η : ℝ}
    (hc : 0 ≤ C) (ht : t ≤ p-h) (hm : 2*p-a+η-2*C*(1-p) ≤ M)
    (hh : 0 ≤ M) (hs : M ≤ 2*t) :
    (a-p)^2+t*(t-M) ≤ (h-a)^2+(a+η)*h-a/2+
      (a/2-p*a-p*η)+C*((1-h)^2-(1-p)^2) := by
  linarith only [mul_nonneg hc (sq_nonneg (p-h)),
    mul_le_mul_of_nonneg_right hm (show 0 ≤ p-h by linarith),
    mul_nonneg (show 0 ≤ p-h-t by linarith) (show 0 ≤ p-h+t-M by linarith)]

end Erdos.P128.Edge
