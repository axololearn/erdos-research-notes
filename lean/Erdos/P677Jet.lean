module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.GCongr
public import Mathlib.Tactic.NormNum

/-! Low-order terms of the real branch in the centered coordinates of problem 677. -/
@[expose] public section
noncomputable section
namespace Erdos.P677Jet

def M₁ (h : ℝ) := (1-h)/3
def M₂ (h : ℝ) := (1-h)*(3-7*h)/15
def M₃ (h : ℝ) := (1-h)*(3-18*h+31*h^2)/21
def M₄ (h : ℝ) := (1-h)*(5-55*h+239*h^2-381*h^3)/45

def A (h : ℝ) := M₁ h/2

def B (h b : ℝ) :=
  -(1-b)*(A h)^2/2-M₁ h*b*A h+M₂ h*(1+b)/4

def C (h b : ℝ) :=
  let a := A h
  let c := B h b
  let d := 1-b
  (-d)*a*c-d^2*a^3/3-M₁ h*b*(c+3*d*a^2/2)-M₂ h*b^2*a+M₃ h*(1+b+b^2)/6

def D (h b : ℝ) :=
  let a := A h
  let x := B h b
  let y := C h b
  let d := 1-b
  (-d)*(a*y+x^2/2)-d^2*a^2*x-d^3*a^4/4-M₁ h*b*(y+3*d*a*x+2*d^2*a^3)
    -M₂ h*b^2*(x+5*d*a^2/2)-M₃ h*b^3*a+M₄ h*(1+b+b^2+b^3)/8

def F (h b : ℝ) := (713*h-17)*(1+b^2)+(146*h+46)*b
def G (h b : ℝ) :=
  (121807*h^2-13118*h+175)*b^3+(105449*h^2-20914*h+137)*b^2+
    (91841*h^2-5794*h-1375)*b+138919*h^2-30638*h+583
def L (h : ℝ) := 128543*h^2+2510*h-13
def Q (h b : ℝ) :=
  (86848391*h^3-11423853*h^2+347781*h-2975)*b+
    57401315*h^3-20392209*h^2+1031097*h-10379

set_option maxHeartbeats 1600000

theorem third (h b : ℝ) : A h*C h b-2*(B h b)^2 =
    (h-1)^2*(4*h-1)*F h b/170100 := by
  unfold C B A F M₁ M₂ M₃
  dsimp
  ring

theorem fourth (h b : ℝ) : (A h)^2*D h b-5*(B h b)^3 =
    (h-1)^3*(4*h-1)*G h b/24494400 := by
  unfold D C B A G M₁ M₂ M₃ M₄
  dsimp
  ring

theorem combine (a b c d : ℝ) :
    a*(4*a*d-10*b*c)+10*b*(a*c-2*b^2)=4*(a^2*d-5*b^3) := by ring

theorem eliminate (h b : ℝ) : (17-713*h)^2*G h b-Q h b*F h b =
    36*(9*h-1)*L h*((63-567*h)*b-(17-713*h)) := by
  unfold G Q F L
  ring

theorem force (h b : ℝ) :
    (46+146*h)*((63-567*h)*b-(17-713*h)) =
    (63-567*h)*F h b+(17-713*h)^2+(63-567*h)*(17-713*h)*b^2 := by
  unfold F
  ring

theorem avoid (h : ℝ) (hh : 0 ≤ h) (hg : h ≤ 1/256 ∨ 1/225 ≤ h) :
    1/2 ≤ |L h| := by
  unfold L
  rcases hg with hg | hg
  · apply le_trans _ (neg_le_abs _)
    nlinarith
  · apply le_trans _ (le_abs_self _)
    nlinarith


theorem separate (h b : ℝ) (hh : 0 ≤ h) (hu : h ≤ 1/49)
    (hg : h ≤ 1/256 ∨ 1/225 ≤ h) (hq : |Q h b| ≤ 100000) :
    1/10000000 ≤ |F h b| ∨ 1/100000 ≤ |G h b| := by
  by_contra! bad
  obtain ⟨hf,hg'⟩ := bad
  have hl := avoid h hh hg
  have hu' : 2 ≤ 17-713*h := by linarith
  have hv : 0 ≤ 63-567*h := by linarith
  have ht : |63-567*h| ≤ 63 := abs_le.mpr (by constructor <;> linarith)
  have hf' : |(63-567*h)*F h b| ≤ 63*(1/10000000) := by
    rw [abs_mul]
    exact mul_le_mul ht hf.le (abs_nonneg _) (by norm_num)
  have hb : 0 ≤ (63-567*h)*(17-713*h)*b^2 :=
    mul_nonneg (mul_nonneg hv (by linarith)) (sq_nonneg _)
  have h0 : 7/100 ≤ (63-567*h)*b-(17-713*h) := by
    by_contra! lo
    have h1 := mul_le_mul_of_nonneg_left lo.le (show 0 ≤ 46+146*h by linarith)
    rw [force] at h1
    have h2 := (abs_le.mp hf').1
    nlinarith only [hu,hu',h1,h2,hb,sq_nonneg ((17-713*h)-2)]
  have he := congrArg abs (eliminate h b)
  have hx : |(17-713*h)^2*G h b-Q h b*F h b| < 1/10 := by
    apply lt_of_le_of_lt (abs_sub _ _)
    rw [abs_mul, abs_mul, abs_pow]
    have h1 : |17-713*h| ≤ 17 := abs_le.mpr (by constructor <;> linarith)
    have h2 := mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) h1 2) hg'.le (abs_nonneg _)
      (by norm_num)
    have h3 := mul_le_mul hq hf.le (abs_nonneg _) (by norm_num)
    linarith only [h2,h3]
  rw [he,abs_mul,abs_mul,abs_mul] at hx
  have h1 : 4/5 ≤ |9*h-1| := le_trans (by linarith) (neg_le_abs _)
  have h2 := h0.trans (le_abs_self _)
  have hp : (36:ℝ)*(4/5)*(1/2)*(7/100) ≤
      |(36:ℝ)| * |9*h-1| * |L h| * |(63-567*h)*b-(17-713*h)| := by
    gcongr
    exact le_abs_self _
  linarith only [hx,hp]


theorem control (h b : ℝ) (h0 : 0 ≤ h) (h1 : h ≤ 1/49)
    (b0 : 0 ≤ b) (b1 : b ≤ 1) : |Q h b| ≤ 100000 := by
  have lh : h ≤ 1/40 := by linarith
  have h2 : h^2 ≤ (1/40:ℝ)^2 := by gcongr
  have h3 : h^3 ≤ (1/40:ℝ)^3 := by gcongr
  have b2 : b*h^2 ≤ (1/40:ℝ)^2 := by
    simpa using (mul_le_mul b1 h2 (sq_nonneg _) zero_le_one)
  have b3 : b*h^3 ≤ (1/40:ℝ)^3 := by
    simpa using (mul_le_mul b1 h3 (show 0 ≤ h^3 by positivity) zero_le_one)
  have bh : b*h ≤ 1/40 := by simpa using mul_le_mul b1 lh h0 zero_le_one
  have n3 : 0 ≤ h^3 := by positivity
  have nb : 0 ≤ b*h := by positivity
  have nb2 : 0 ≤ b*h^2 := by positivity
  have nb3 : 0 ≤ b*h^3 := by positivity
  unfold Q
  rw [abs_le]
  constructor <;> linarith [sq_nonneg h]

theorem exclusion (h b : ℝ) (h0 : 0 ≤ h) (h1 : h ≤ 1/49)
    (hg : h ≤ 1/256 ∨ 1/225 ≤ h) (b0 : 0 ≤ b) (b1 : b ≤ 1) :
    1/2^47 ≤ |A h*C h b-2*(B h b)^2| ∨
    1/2^42 ≤ |(A h)^2*D h b-5*(B h b)^3| := by
  have H : 9/10 ≤ |h-1| := le_trans (by linarith) (neg_le_abs _)
  have I : 9/10 ≤ |4*h-1| := le_trans (by linarith) (neg_le_abs _)
  rcases separate h b h0 h1 hg (control h b h0 h1 b0 b1) with hf | hg'
  · left
    rw [third,abs_div,abs_mul,abs_mul,abs_pow,abs_of_pos (by norm_num : (0:ℝ)<170100)]
    apply le_trans (b := (9/10:ℝ)^2*(9/10)*(1/10000000)/170100) (by norm_num)
    gcongr
  · right
    rw [fourth,abs_div,abs_mul,abs_mul,abs_pow,abs_of_pos (by norm_num : (0:ℝ)<24494400)]
    apply le_trans (b := (9/10:ℝ)^3*(9/10)*(1/100000)/24494400) (by norm_num)
    gcongr

end Erdos.P677Jet
