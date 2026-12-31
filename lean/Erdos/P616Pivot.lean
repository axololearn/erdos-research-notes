module
public import Mathlib.Data.Nat.Basic

/-! The losses in two changes of support and in the common neighbour argument. -/
@[expose] public section
namespace Erdos.P616.Pivot

theorem changes (s c t z p a b d e f : ℕ)
    (hs : 17*c+2 ≤ 2*s)
    (ha : a ≤ c) (hb : b ≤ c) (hd : d ≤ c) (he : e ≤ c) (hf : f ≤ c)
    (bottom : t+s+e ≤ p+b+c+a+z)
    (top : min p t + z ≤ t+2*c+d+e+f) : z ≤ 5*c := by
  omega

theorem overlap (a h hv b e ev u v : ℕ) (delta : ℤ)
    (hi : hv + 2*e ≤ h + 2*ev)
    (hu : a+1+b+ev ≤ u)
    (hw : (a:ℤ)+1+ev ≤ (v:ℤ)+delta)
    (dis : u+v ≤ hv) :
    2*(a:ℤ)+2+b+2*e ≤ delta+h := by
  omega

theorem exceptional (a h b j e g d v : ℕ) (delta : ℤ)
    (split : b = j+e) (one : b ≤ 1) (hd : 1 ≤ d)
    (size : a+1+b ≤ h)
    (ceil : v = 0 ∨ 3*v+d+a ≤ h+2)
    (neigh : 2*(a:ℤ)+2+b+2*e ≤ delta+h)
    (four : (j:ℤ)+2*h+delta+g ≤ v+2+3*(a:ℤ)+3*b) :
    g = 0 ∧ d = 1 ∧ j = 1 ∧ h = a+2 := by
  omega

end Erdos.P616.Pivot
