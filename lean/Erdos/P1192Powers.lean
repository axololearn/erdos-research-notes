module
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Ring

/-! Recovery of three squared weights from the unordered branch labels. -/
@[expose] public section
namespace Erdos.P1192.Powers

variable {K : Type*} [Field K]

def pair (a b : K) : K × K := (a^2+b^2, a^2*b^2)

def labels (a b c : K) : Multiset (K × K) :=
  {pair a (b+c), pair a (b-c), pair b (c+a), pair b (c-a),
    pair c (a+b), pair c (a-b)}

def S (m : Multiset (K × K)) : K := (m.map Prod.fst).sum
def T (m : Multiset (K × K)) : K := (m.map Prod.snd).sum
def U (m : Multiset (K × K)) : K := (m.map fun x => x.1^3-3*x.1*x.2).sum

theorem first (a b c : K) :
    S (labels a b c) = 6*(a^2+b^2+c^2) := by
  simp [S, labels, pair]
  ring

theorem second (a b c : K) :
    T (labels a b c) = 4*(a^2*b^2+a^2*c^2+b^2*c^2) := by
  simp [T, labels, pair]
  ring

set_option maxHeartbeats 800000 in
theorem sixth (a b c : K) :
    U (labels a b c) =
      30*(a^2+b^2+c^2)*(a^4+b^4+c^4)-24*(a^6+b^6+c^6) := by
  simp [U, labels, pair]
  ring

def characteristic (m : Multiset (K × K)) (z : K) :=
  2592*z^3-432*S m*z^2+648*T m*z-(S m)^3-18*S m*T m+36*U m

theorem recover (a b c z : K) :
    characteristic (labels a b c) z = 2592*((z-a^2)*(z-b^2)*(z-c^2)) := by
  unfold characteristic
  rw [first, second, sixth]
  ring

theorem support [DecidableEq K] (h : (2592 : K) ≠ 0)
    {a b c u v w : K} (e : labels a b c = labels u v w) :
    ({a^2,b^2,c^2} : Finset K) = {u^2,v^2,w^2} := by
  ext x
  have h1 := recover a b c x
  rw [e, recover] at h1
  have h2 := mul_left_cancel₀ h h1
  have hh : (x-a^2)*(x-b^2)*(x-c^2) = 0 ↔ (x-u^2)*(x-v^2)*(x-w^2) = 0 := by
    rw [h2]
  simpa only [Finset.mem_insert, Finset.mem_singleton, mul_eq_zero,
    sub_eq_zero, or_assoc] using hh

end Erdos.P1192.Powers

namespace Erdos.P1192.Powers

variable {K : Type*} [Field K]

theorem repeated (a c : K) :
    (a+c)^2+(a-c)^2-2*a^2 = 2*c^2 := by ring

theorem cubic (x y : K) :
    (x+y)^3-(x^3+y^3) = 3*(x+y)*(x*y) := by ring

def numerator (w u c z : K) := 9*w*c*z^5-w^6+5*w^3*u+5*u^2

theorem quintic (x y c z : K) :
    numerator (x+y) (x^3+y^3) c z =
      9*(x+y)*(x^5+y^5+c*z^5) := by
  unfold numerator
  ring

theorem degree_terms (s u c z : K) :
    numerator (s-c*z) (u-c*z^3) c z =
     -c^2*(c^2-1)*(c^2-4)*z^6 + 3*s*c*(2*c^2-3)*(c^2-1)*z^5
      + 15*s^2*c^2*(1-c^2)*z^4
      + (20*s^3*c^3 - 5*u*c^3-5*s^3*c-10*u*c)*z^3
      + (15*s*c^2*u-15*s^4*c^2)*z^2
      + (6*s^5*c-15*s^2*c*u)*z - s^6+5*s^3*u+5*u^2 := by
  unfold numerator
  ring

theorem leading_five (s c : K) (hc : c^2 = 4) :
    3*s*c*(2*c^2-3)*(c^2-1) = 45*s*c := by rw [hc]; ring

theorem at_infinity (b c t v : K) :
    let Q := b*t^2+c*v^2
    b*((1+t)^3-1)+c*((1+v)^3-1) =
      3*(b*t+c*v)+3*Q+b*t^3+c*v^3 ∧
    b*((1+t)^5-1)+c*((1+v)^5-1) =
      5*(b*t+c*v)+10*Q + b*t^3*(10+5*t+t^2) + c*v^3*(10+5*v+v^2) := by
  dsimp
  constructor <;> ring

end Erdos.P1192.Powers

namespace Erdos.P1192.Powers

variable {K : Type*} [Field K]

theorem discriminant (w P U : K) (he : w^3-U = 3*w*P) :
    3*w*(w^2-4*P) = 4*U-w^3 := by
  calc
    _ = 3*w^3-4*(3*w*P) := by ring
    _ = _ := by rw [← he]; ring

theorem branch (s u z : K) :
    4*(u-2*z^3)-(s-2*z)^3 = 4*u-s^3+6*s^2*z-12*s*z^2 := by ring

theorem double_pair (a b v : K) :
    numerator (2*b) (2*b^3) 2 a - 9*(2*b)*v =
      9*(2*b)*(2*a^5+2*b^5-v) := by unfold numerator; ring

theorem localU (s c w e U : K) (hc : c ≠ 0) (he : U = e + (s^3-(s-w)^3)/c^2) :
    c^2*U = c^2*e + w*(3*s^2-3*s*w+w^2) := by
  rw [he,mul_add,mul_div_cancel₀ _ (pow_ne_zero 2 hc)]
  ring

theorem localF (w c z v h e : K) :
    numerator w (e+w*h) c z - 9*w*v =
     5*e^2+w*(9*(c*z^5-v)-w^5+5*w^2*(e+w*h)+10*e*h+5*w*h^2) := by
  unfold numerator
  ring

end Erdos.P1192.Powers

namespace Erdos.P1192.Powers

variable {K : Type*} [Field K]

private theorem swapped {a b x y : K} (hab : a^2 ≠ b^2)
    (e : pair a x = pair b y) : x^2 = b^2 := by
  have h := congrArg Prod.fst e
  have h' := congrArg Prod.snd e
  change a^2+x^2 = b^2+y^2 at h
  change a^2*x^2 = b^2*y^2 at h'
  apply sub_eq_zero.mp
  apply (mul_eq_zero.mp (show (a^2-b^2)*(x^2-b^2) = 0 from ?_)).resolve_left
  · exact sub_ne_zero.mpr hab
  · calc
      _ = (a^2*x^2-b^2*y^2) - b^2*((a^2+x^2)-(b^2+y^2)) := by ring
      _ = 0 := by rw [h,h']; ring

private theorem twice {b c : K} (hc : c ≠ 0) (he : (b+c)^2 = b^2) :
    c^2 = 4*b^2 := by
  have hm : 2*b+c = 0 := by
    apply (mul_eq_zero.mp (show c*(2*b+c)=0 from ?_)).resolve_left hc
    calc
      _ = (b+c)^2-b^2 := by ring
      _ = 0 := by rw [he,sub_self]
  rw [show c = -(2*b) from eq_neg_of_add_eq_zero_left ((add_comm _ _).trans hm)]
  ring

theorem distinct_centers {a b c e : K} (h4 : (4 : K) ≠ 0)
    (hab : a^2 ≠ b^2) (hc : c ≠ 0) (he : e ≠ 0) (hce : c^2=e^2) :
    pair a (b+c) ≠ pair b (a+e) := by
  intro h
  have hb := twice hc (swapped hab h)
  have ha := twice he (swapped hab.symm h.symm)
  exact hab (mul_left_cancel₀ h4 (ha.symm.trans (hce.symm.trans hb)))

theorem distinct_signs {a b c : K} (h4 : (4 : K) ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) :
    pair a (b+c) ≠ pair a (b-c) := by
  intro h
  have hh := congrArg Prod.fst h
  change a^2+(b+c)^2 = a^2+(b-c)^2 at hh
  apply mul_ne_zero (mul_ne_zero h4 hb) hc
  calc
    _ = (a^2+(b+c)^2)-(a^2+(b-c)^2) := by ring
    _ = 0 := sub_eq_zero.mpr hh

end Erdos.P1192.Powers
