module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Positivity

/-! Local inequalities for the two successive layers in odd girth at least seven. -/
@[expose] public section
namespace Erdos.P128.Double

/-- Complementary interpolation at order c. -/
theorem interpolate {s f f' C : ℝ} (hs : 0 ≤ s) (hs' : s ≤ 1)
    (hf : f ≤ C) (hle : f ≤ f') :
    (1-s)*f - s*(1-s)*f' ≤ (1-s)^2*C := by
  have h : 0 ≤ 1-s := by linarith
  linarith only [mul_le_mul_of_nonneg_left hf (sq_nonneg (1-s)),
    mul_le_mul_of_nonneg_left hle (mul_nonneg hs h)]

theorem discriminant {k : ℝ} (hk : 0 < k) (he : (k+4)^2 = 32*k) (p : ℝ) :
    k*p*(1-2*p) ≤ 4*(1-p) := by
  apply le_of_mul_le_mul_left _ (show 0 < 8*k by positivity)
  linarith only [sq_nonneg (4*k*p-(k+4)), he]

theorem larger {a p z h S : ℝ} (hp : 0 < p) (hz : 0 ≤ z)
    (he : 4*z ≤ a*p)
    (hS : a*h + (h-a)^2 - 5*z/p*(h-a) ≤ S) :
    (a-z/p)*h ≤ S := by
  have hv : 0 ≤ z*(a*p-4*z)/p^2 :=
    div_nonneg (mul_nonneg hz (sub_nonneg.mpr he)) (sq_nonneg p)
  have id : a*h + (h-a)^2 - 5*z/p*(h-a) - (a-z/p)*h =
      (h-a-2*z/p)^2 + z*(a*p-4*z)/p^2 := by
    field_simp
    ring
  linarith only [id, sq_nonneg (h-a-2*z/p), hS, hv]

/-- Equation (5) after removing r from R. -/
theorem remove {r l B E T : ℝ} (hr : 0 < r) (hrl : r < l) (hB : 0 < B)
    (h : B < (1-r/l)*(T-r*E/l)) :
    B+r*(B+E)/l < T := by
  have hl : 0 < l := hr.trans hrl
  have hp : 0 < 1-r/l := sub_pos.mpr ((div_lt_one hl).mpr hrl)
  have id : (1-r/l)*(B+r*(B+E)/l-r*E/l) = B-(r/l)^2*B := by ring
  by_contra! hh
  linarith only [id, h, mul_nonneg (sq_nonneg (r/l)) hB.le,
    mul_le_mul_of_nonneg_left hh hp.le]

theorem slope {U l E B u : ℝ}
    (hU : 0 < U) (hl : 0 < l) (hE : 0 ≤ E) (hB : 0 < B) (hu : 0 < u)
    (h : B*l^2 ≤ E*U^2 ∨ (l ≤ U ∧ u*(l-U)+B ≤ E)) :
    B/max (U/2) (U-B/u) ≤ (B+E)/l := by
  let M := max (U/2) (U-B/u)
  have h1 : U/2 ≤ M := le_max_left _ _
  have h2 : U-B/u ≤ M := le_max_right _ _
  have hm : 0 < M := by linarith
  apply (div_le_div_iff₀ hm hl).mpr
  have base : (B+E)*(U/2) ≤ (B+E)*M :=
    mul_le_mul_of_nonneg_left h1 (by positivity)
  rcases h with h | ⟨hx,he⟩
  · apply le_trans _ base
    apply le_of_mul_le_mul_left _ hU
    linarith only [h,mul_nonneg hB.le (sq_nonneg (l-U))]
  by_cases hc : l ≤ M
  · linarith only [mul_le_mul_of_nonneg_left hc hB.le, mul_nonneg hE hm.le]
  by_cases hv : u*U ≤ 2*B
  · apply le_trans _ base
    linarith only [mul_le_mul_of_nonneg_left he hU.le,
      mul_nonneg (sub_nonneg.mpr hv) (sub_nonneg.mpr hx)]
  have huM : u*(U-M) ≤ B := by
    rw [mul_comm, ← le_div_iff₀ hu]
    linarith only [h2]
  have hlM : M < l := lt_of_not_ge hc
  have hM : B ≤ M*u := by linarith
  have heM : (l-M)*u ≤ E := by linarith only [huM,he]
  linarith only [mul_le_mul_of_nonneg_left hM (sub_nonneg.mpr hlM.le),
    mul_le_mul_of_nonneg_left heM hm.le]

/-- From the alternatives verified by the external computation to the cost bound.
    Here W = k p u and V = k B. -/
theorem certificate {U r F V W p : ℝ} (hU : 0 < U)
    (hV : 0 < V) (hW : 0 < W) (hr : 0 ≤ r)
    (h : 0 ≤ F ∨ (0 ≤ F*U+2*r*V ∧
      (0 ≤ 2*p*V-W*U ∨ 0 ≤ F*(W*U-p*V)+r*V*W))) :
    0 ≤ F + r*V/max (U/2) (U-p*V/W) := by
  have hm : 0 < max (U/2) (U-p*V/W) :=
    lt_of_lt_of_le (by positivity) (le_max_left _ _)
  rcases h with h | ⟨h,h'⟩
  · exact add_nonneg h (div_nonneg (mul_nonneg hr hV.le) hm.le)
  by_cases he : U-p*V/W ≤ U/2
  · rw [max_eq_left he]
    field_simp
    linarith
  · rw [max_eq_right (le_of_not_ge he)]
    have ha : p*V/W < U/2 := by linarith
    rw [div_lt_iff₀ hW] at ha
    rcases h' with h'|h'
    · linarith
    have hd : 0 < U - p*V/W := by linarith

    have hi : -F ≤ r*V/(U-p*V/W) := by
      rw [le_div_iff₀ hd]
      field_simp
      linarith only [h']
    linarith only [hi]

/-- Numeric envelope for the small-neighborhood branch in the stability step. -/
theorem low {a p h e s q S t : ℝ} (hp' : p ≤ 0.295)
    (ha : 0.403 ≤ a) (ha' : a ≤ 0.426)
    (hh : h < p) (hh' : 0 ≤ h) (he : a = 2*e) (hs : s = 1-2*p)
    (hq : q = 1-p)
    (hS : S < e-(s*e-t)*(1-h)^2/q^2) :
    S-a*h < 0.42*(a-h)^2 + max t 0/q^2 := by
  have hq0 : 0 < q := by linarith
  have hs0 : 0 ≤ s := by linarith
  have he0 : 0 ≤ e := by linarith
  have tang : e-a*h-(s*e)*(1-h)^2/q^2 ≤ (a*p/q)*(p-h) := by
    have hsq := mul_nonneg (mul_nonneg hs0 he0) (sq_nonneg (p-h))
    subst s q a
    field_simp
    linarith only [hsq]
  have slack : t*(1-h)^2/q^2 ≤ max t 0/q^2 := by
    apply div_le_div_of_nonneg_right _ (sq_nonneg _)
    have hh2 : (1-h)^2 ≤ 1 := by nlinarith
    have a1 := mul_le_mul_of_nonneg_right (le_max_left t (0:ℝ)) (sq_nonneg (1-h))
    have a2 := mul_le_mul_of_nonneg_left hh2 (le_max_right t (0:ℝ))
    rw [mul_one] at a2
    exact a1.trans a2
  have small : a*p/q ≤ 0.18 := by
    rw [div_le_iff₀ hq0]
    nlinarith [mul_nonneg (sub_nonneg.mpr ha') (show 0 ≤ p by linarith)]
  have hsq : 4*(a-p)*(p-h) ≤ (a-h)^2 := by nlinarith [sq_nonneg (a+h-2*p)]
  have use : 0.108 ≤ a-p := by linarith
  rw [sub_mul, sub_div] at hS
  linarith only [hS,tang,slack,mul_le_mul_of_nonneg_right small (sub_nonneg.mpr hh.le),
    hsq, mul_le_mul_of_nonneg_right use (sub_nonneg.mpr hh.le), hh]


/-- Arithmetic of the last part, with normalized masses. -/
theorem final_step {q y side loss deg : ℝ}
    (hq : 0.705 < q) (hq' : q < 0.709) (hy : 0.693 < y) (hy' : y < 0.722)
    (hs : 0.480 < side) (hs' : side < 0.520)
    (hl : loss ≤ 0.01) (hd : deg ≤ 0.442) :
    0 < q-side ∧ q-side < y-deg-loss ∧
      (q-side)*(y/2) < (q+y)^2/23.315 := by
  refine ⟨by linarith, by linarith, ?_⟩
  have plus : 1.398 < q+y := by linarith
  have prod : (q-side)*y < 0.229*0.722 := by
    nlinarith [mul_nonneg (show 0 ≤ 0.229-(q-side) by linarith) (show 0 ≤ y by linarith)]
  rw [lt_div_iff₀ (by positivity)]
  nlinarith [sq_nonneg (q+y-1.398)]

end Erdos.P128.Double
