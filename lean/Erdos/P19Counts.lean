module
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.LinearCombination

/-! The arithmetic core of the two occupied rectangles for EFL.  All
capacities are integers, so that odd h and the boundary case survive. -/
@[expose] public section
namespace Erdos.P19Counts

/-- Initial colouring, including the contribution of earlier blocks at
the current anchor. -/
theorem precolour (h k u A F G : ℤ) (large : 3*h ≤ 2*k+1)
    (size : 2 ≤ u)
    (same : 0 ≤ G) (row : u*G ≤ h+1-u)
    (weight : F+(u-1)*A ≤ u*(h+1-u)) (free : F ≤ h) :
    A+F+G < k+h := by
  have ha : A+F ≤ 2*h-u := by
    have scaled : (u-1)*(A+F) ≤ (u-1)*(2*h-u) := by
      nlinarith [mul_nonneg (sub_nonneg.mpr size) (sub_nonneg.mpr free)]
    exact le_of_mul_le_mul_left scaled (by omega)
  have hg : 2*G ≤ h-1 := by nlinarith
  omega

/-- The fixed interior cells are paid for by the losses on the moving
ones. The two terms cannot be estimated separately. -/
theorem fixed_credit (a s t f g : ℤ) (hf : f ≤ s-a) (hg : g ≤ t-a) :
    2*a ≤ (t-f)+(s-g) := by omega

/-- Eliminate the charge for fixed cells. -/
theorem charge (L a B E : ℤ) (hl : 0 < L) (ha : L ≤ a) (hb : 0 ≤ B)
    (mass : 2*a*B ≤ L*E) : 2*B ≤ E := by
  apply le_of_mul_le_mul_left _ hl
  nlinarith

/-- The two inequalities used after summation over the exterior columns. -/
theorem combine (s t r B E z L h : ℤ) (paid : 2*B ≤ E)
    (inside : s*t-B + E ≤ z*L)
    (both : s*t-B + (s+t)*r + E ≤ z*L+2*r*(h-z)) :
    s*t+B ≤ z*L ∧ s*t+B+(s+t)*r ≤ z*L+2*r*(h-z) := by
  constructor <;> linarith

/-- The final numerical step leaves exactly the two extremal shapes. -/
theorem tight (h k K s t r B z : ℤ)
    (hh : 0 < h) (hk : 2 ≤ k) (hK : k ≤ K)
    (large : 3*h ≤ 2*k+1)
    (hs : k-h+1 ≤ s) (sh : s ≤ h)
    (ht : k-h+1 ≤ t) (th : t ≤ h)
    (hr : 0 ≤ r) (defr : s+t+r = K+1)
    (hb : 0 ≤ B) (hz : z ≤ h)
    (inside : s*t+B ≤ z*(2*h-k))
    (both : s*t+B+(s+t)*r ≤ z*(2*h-k)+2*r*(h-z)) :
    let a := k-h+1
    h = 2*a-1 ∧ 2 ≤ a ∧ K=k ∧ r=0 ∧ B=0 ∧ z=h ∧
      ((s=h ∧ t=a) ∨ (t=h ∧ s=a)) := by
  let a := k-h+1
  let L := 2*h-k
  change s*t+B ≤ z*L at inside
  change s*t+B+(s+t)*r ≤ z*L+2*r*(h-z) at both
  change a ≤ s at hs
  change a ≤ t at ht
  have La : L ≤ a := by unfold a L; omega
  have pos : 0 < L := by unfold a at hs; unfold L; omega
  have ap : 0 < a := lt_of_lt_of_le pos La
  have big : h < 2*a := by unfold a; omega
  have za : a ≤ z := by
    apply le_of_mul_le_mul_right _ pos
    have bound := mul_le_mul hs ht ap.le (ap.le.trans hs)
    nlinarith
  have low : 2*r ≤ L := by
    by_contra! hi
    have zprod := mul_nonneg (sub_nonneg.mpr za) (sub_pos.mpr hi).le
    have stprod := mul_le_mul hs ht ap.le (ap.le.trans hs)
    have hp := mul_pos (show 0 < r by omega) (show 0 < s+t-2*(h-a) by omega)
    nlinarith
  have upper : s*t+B+(s+t)*r ≤ h*L := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hz) (sub_nonneg.mpr low)]
  have eq : s*t+B+(s+t)*r = h*a + B + t*r + s*(K-k) + (s-a)*(h-s) := by
    have ka : k = a+h-1 := by unfold a; omega
    linear_combination -s * ka + s * defr
  have margin := mul_nonneg (sub_nonneg.mpr hs) (sub_nonneg.mpr sh)
  have spos : 0 < s := ap.trans_le hs
  have tpos : 0 < t := ap.trans_le ht
  have rt := mul_nonneg tpos.le hr
  have ks := mul_nonneg spos.le (sub_nonneg.mpr hK)
  have al := mul_le_mul_of_nonneg_left La hh.le
  have zero : t*r = 0 ∧ s*(K-k) = 0 ∧ (s-a)*(h-s) = 0 ∧ B=0 ∧ h*L=h*a := by
    constructor
    · linarith
    constructor
    · linarith
    constructor
    · linarith
    constructor <;> linarith
  obtain ⟨rt0,ks0,shape,B0,La0⟩ := zero
  have r0 := (mul_eq_zero.mp rt0).resolve_left tpos.ne'
  have K0 := (mul_eq_zero.mp ks0).resolve_left spos.ne'
  have La' := mul_left_cancel₀ hh.ne' La0
  have h0 : h = 2*a-1 := by unfold L a at La'; unfold a; omega
  have z0 : z=h := by
    have : h ≤ z := by
      apply le_of_mul_le_mul_right _ pos
      linarith [show (s+t)*r = 0 by rw [r0, mul_zero]]
    omega
  change h = 2*a-1 ∧ 2 ≤ a ∧ K=k ∧ r=0 ∧ B=0 ∧ z=h ∧
      ((s=h ∧ t=a) ∨ (t=h ∧ s=a))
  have ka : k = a+h-1 := by unfold a; omega
  rcases mul_eq_zero.mp shape with hsa | hsh <;> omega

end Erdos.P19Counts
