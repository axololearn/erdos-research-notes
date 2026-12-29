module
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Nat.Prime.Basic

@[expose] public section
namespace Erdos.P835.Shears

abbrev Coeff (R : Type*) := ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → R

variable {R : Type*} [CommRing R]

/-- In matrix i, the variables in the positions 10, 00, 11, 01 have
exponents (a,x,y,u) for i=0, (b,z,t,v) for i=1. -/
def row (F : Coeff R) (a b x z y t u v : ℕ) :=
  (if x = 0 then 0 else (↑(a+1 : ℕ) : R) * F (a+1) b (x-1) z y t u v) +
  (if z = 0 then 0 else (↑(b+1 : ℕ) : R) * F a (b+1) x (z-1) y t u v) +
  (if u = 0 then 0 else (↑(y+1 : ℕ) : R) * F a b x z (y+1) t (u-1) v) +
  (if v = 0 then 0 else (↑(t+1 : ℕ) : R) * F a b x z y (t+1) u (v-1))

def col (F : Coeff R) (a b x z y t u v : ℕ) :=
  (if y = 0 then 0 else (↑(a+1 : ℕ) : R) * F (a+1) b x z (y-1) t u v) +
  (if t = 0 then 0 else (↑(b+1 : ℕ) : R) * F a (b+1) x z y (t-1) u v) +
  (if u = 0 then 0 else (↑(x+1 : ℕ) : R) * F a b (x+1) z y t (u-1) v) +
  (if v = 0 then 0 else (↑(z+1 : ℕ) : R) * F a b x (z+1) y t u (v-1))

def rowTop (F : Coeff R) (a b x z y t u v : ℕ) :=
  (if x = 0 then 0 else (↑(a+1 : ℕ) : R) * F (a+1) b (x-1) z y t u v) +
  (if z = 0 then 0 else (↑(b+1 : ℕ) : R) * F a (b+1) x (z-1) y t u v)

def colTop (F : Coeff R) (a b x z y t u v : ℕ) :=
  (if y = 0 then 0 else (↑(a+1 : ℕ) : R) * F (a+1) b x z (y-1) t u v) +
  (if t = 0 then 0 else (↑(b+1 : ℕ) : R) * F a (b+1) x z y (t-1) u v)

/-- Eliminate a pair of coefficients by induction on the exponent z.
No assumption on the characteristic is used here. -/
theorem eliminate (F : Coeff R) (a b u v : ℕ)
    (hr : ∀ x z y t, rowTop F a b x z y t u v = 0)
    (hc : ∀ x z y t, colTop F a b x z y t u v = 0)
    (x z y t : ℕ) :
    (↑(a+1 : ℕ) : R) * F (a+1) b x z y t u v = 0 ∧
    (↑(b+1 : ℕ) : R) * F a (b+1) x z y t u v = 0 := by
  have main (X Z Y T : ℕ) : (↑(a+1 : ℕ) : R) * F (a+1) b X Z Y T u v = 0 := by
    induction Z generalizing X Y T with
    | zero => simpa [rowTop] using hr (X+1) 0 Y T
    | succ Z ih =>
      have h := hc (X+1) Z Y (T+1)
      simp only [colTop,ih,ite_self,Nat.succ_ne_zero,↓reduceIte,Nat.add_sub_cancel,
        zero_add] at h
      simpa only [rowTop,Nat.succ_ne_zero,↓reduceIte,Nat.add_sub_cancel,h,add_zero]
        using hr (X+1) (Z+1) Y T
  refine ⟨main x z y t, ?_⟩
  simpa only [rowTop,main,ite_self,Nat.succ_ne_zero,↓reduceIte,Nat.add_sub_cancel,zero_add]
    using hr x (z+1) y t

theorem unique (F : Coeff R) (k : ℕ)
    (cancel : ∀ n : ℕ, 0 < n → n ≤ k → ∀ g : R, (↑n : R) * g = 0 → g = 0)
    (hd : ∀ x z y t u v, F 0 0 x z y t u v = 0)
    (hb : ∀ a b, k < a+b → ∀ x z y t u v, F a b x z y t u v = 0)
    (hr : ∀ a b x z y t u v, row F a b x z y t u v = 0)
    (hc : ∀ a b x z y t u v, col F a b x z y t u v = 0) :
    ∀ a b x z y t u v, F a b x z y t u v = 0 := by
  have step (a b : ℕ) (ih : ∀ x z y t u v, F a b x z y t u v = 0)
      (x z y t u v : ℕ) :
      F (a+1) b x z y t u v = 0 ∧ F a (b+1) x z y t u v = 0 := by
    by_cases h : k ≤ a+b
    · exact ⟨hb _ _ (by omega) _ _ _ _ _ _, hb _ _ (by omega) _ _ _ _ _ _⟩
    have hrow (X Z Y T : ℕ) : rowTop F a b X Z Y T u v = 0 := by
      simpa only [rowTop,row,ih,mul_zero,ite_self,add_zero] using hr a b X Z Y T u v
    have hcol (X Z Y T : ℕ) : colTop F a b X Z Y T u v = 0 := by
      simpa only [colTop,col,ih,mul_zero,ite_self,add_zero] using hc a b X Z Y T u v
    have H := eliminate F a b u v hrow hcol x z y t
    exact ⟨cancel (a+1) (by omega) (by omega) _ H.1,
           cancel (b+1) (by omega) (by omega) _ H.2⟩
  intro a
  induction a with
  | zero =>
    intro b
    induction b with
    | zero => exact hd
    | succ b ih =>
      intro x z y t u v
      exact (step 0 b ih x z y t u v).2
  | succ a ih =>
    intro b x z y t u v
    exact (step a b (ih b) x z y t u v).1

theorem cancel_powers {p : ℕ} (hp : p.Prime) (r : ℕ) (n : ℕ)
    (hn : 0 < n) (hn' : n ≤ p-1) (g : ZMod (p^r))
    (h : (↑n : ZMod (p^r)) * g = 0) : g = 0 := by
  have ppos := hp.pos
  have hn0 : ¬ p ∣ n := fun hpn => by
    have := Nat.le_of_dvd hn hpn
    omega
  have unit := (ZMod.isUnit_iff_coprime n (p^r)).mpr
    (((hp.coprime_iff_not_dvd).mpr hn0).symm.pow_right r)
  exact unit.mul_left_cancel (by simpa using h : (↑n : ZMod (p^r))*g = ↑n*0)

/-- Two infinitesimal shear identities modulo an arbitrary prime power
and vanishing diagonal imply coefficientwise vanishing. -/
theorem mod_unique {p : ℕ} (hp : p.Prime) (r : ℕ) (F : Coeff (ZMod (p^r)))
    (hd : ∀ x z y t, F 0 0 x z y t 0 0 = 0)
    (hshape : ∀ a b x z y t u v, F a b x z y t u v ≠ 0 →
       a+b=u+v ∧ a+b < p)
    (hr : ∀ a b x z y t u v, row F a b x z y t u v = 0)
    (hc : ∀ a b x z y t u v, col F a b x z y t u v = 0) :
    ∀ a b x z y t u v, F a b x z y t u v = 0 := by
  apply unique F (p-1) (cancel_powers hp r) _ _ hr hc
  · intro x z y t u v
    by_contra h
    have := hshape _ _ _ _ _ _ _ _ h
    have hu : u=0 := by omega
    have hv : v=0 := by omega
    rw [hu,hv] at h
    exact h (hd x z y t)
  intro a b hab x z y t u v
  by_contra h
  have := hshape _ _ _ _ _ _ _ _ h
  omega

end Erdos.P835.Shears
