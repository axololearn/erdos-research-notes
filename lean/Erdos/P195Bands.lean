import Erdos.P195Binary

/-! Six equal blocks. Reverse the two blocks in each pair, and use opposite
    binary orders in adjacent blocks. -/
namespace Erdos.P195.Bands

def swap (i : Nat) := if i%2 = 0 then i+1 else i-1

def allow (i j : Nat) (p : Bool) : Bool :=
  decide (swap i < swap j ∨ (i = j ∧ (i%2 = 0 ↔ p = true)))

def chain (i j k l : Nat) (p : Bool) : Bool :=
  allow i j p && allow j k (!p) && allow k l p

def fits (i j k l : Nat) : Bool :=
  decide (i ≤ j ∧ j ≤ k ∧ k ≤ l ∧
    (i = j ∨ j = k ∨ k = l → j ≤ i+1 ∧ k ≤ j+1 ∧ l ≤ k+1))

def test (i j k l : Nat) : Bool :=
  !(fits i j k l) || !(chain i j k l true || chain i j k l false ||
      chain l k j i true || chain l k j i false)

set_option maxHeartbeats 2000000 in
private theorem table :
    (List.range 6).all (fun i => (List.range 6).all (fun j =>
      (List.range 6).all (fun k => (List.range 6).all (test i j k)))) = true := by
  decide +kernel

theorem ban {i j k l : Nat} (hi : i < 6) (hj : j < 6) (hk : k < 6) (hl : l < 6)
    (f : fits i j k l = true ∨ fits l k j i = true) (p : Bool) :
    chain i j k l p = false := by
  have tt (a b c d : Nat) (ha : a < 6) (hb : b < 6) (hc : c < 6) (hd : d < 6) :
      test a b c d = true := by
    have ta := List.all_eq_true.mp table a (List.mem_range.mpr ha)
    have tb := List.all_eq_true.mp ta b (List.mem_range.mpr hb)
    have tc := List.all_eq_true.mp tb c (List.mem_range.mpr hc)
    exact List.all_eq_true.mp tc d (List.mem_range.mpr hd)
  rcases f with f|f
  · have e := tt _ _ _ _ hi hj hk hl
    simp [test,f] at e
    cases p <;> simp_all
  · have e := tt _ _ _ _ hl hk hj hi
    simp [test,f] at e
    cases p <;> simp_all

theorem fit {i j k l h : Nat} (hh : 0 < h) (u : i < j)
    (g : i+k = j+j) (f : j+l = k+k) : fits (i/h) (j/h) (k/h) (l/h) = true := by
  unfold fits
  apply decide_eq_true
  have kj : j < k := by omega
  have lk : k < l := by omega
  refine ⟨Nat.div_le_div_right (by omega),Nat.div_le_div_right (by omega),
    Nat.div_le_div_right (by omega),?_⟩
  have bound (x y : Nat) (e : x/h = y/h) : y < x+h := by
    have a := Nat.div_add_mod x h
    have b := Nat.div_add_mod y h
    rw [e] at a
    have := Nat.mod_lt y hh
    omega
  have small (x y : Nat) (e : y < x+h) : y/h ≤ x/h+1 := by
    apply (Nat.div_le_iff_le_mul hh).2
    rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm (x/h)]
    have := Nat.mod_lt x hh
    have := Nat.div_add_mod x h
    omega
  intro e
  have dist : j < i+h := by
    rcases e with e|e|e
    · exact bound _ _ e
    · have := bound _ _ e
      omega
    · have := bound _ _ e
      omega
  exact ⟨small _ _ dist,small _ _ (by omega),small _ _ (by omega)⟩

def offset (n b x : Nat) := if b%2 = 0 then digit n x else 2^n-1-digit n x
def pos (n h x : Nat) := 2^n * swap (x/h) + offset n (x/h) x

theorem offset_lt (n b x : Nat) : offset n b x < 2^n := by
  have := digit_lt n x
  unfold offset
  split <;> omega

theorem ahead {n h x y : Nat} (e : swap (x/h) < swap (y/h)) :
    pos n h x < pos n h y := by
  have g := Nat.mul_le_mul_left (2^n) (show swap (x/h)+1 ≤ swap (y/h) from e)
  rw [Nat.mul_add, Nat.mul_one] at g
  have := offset_lt n (x/h) x
  unfold pos
  omega

theorem swap_inj {a b : Nat} (e : swap a = swap b) : a = b := by
  unfold swap at e
  split at e <;> split at e <;> omega

theorem agree {n h x y : Nat} (u : pos n h x < pos n h y) (p : Bool)
    (b : p = true ↔ digit n x < digit n y) : allow (x/h) (y/h) p = true := by
  unfold allow
  apply decide_eq_true
  by_cases a : swap (x/h) < swap (y/h)
  · exact Or.inl a
  have e : swap (x/h) = swap (y/h) := by
    by_cases g : swap (y/h) < swap (x/h)
    · have := ahead (n := n) g
      omega
    · omega
  have f := swap_inj e
  refine Or.inr ⟨f,?_⟩
  unfold pos offset at u
  rw [f] at u ⊢
  have hx := digit_lt n x
  have hy := digit_lt n y
  rw [b]
  split at u <;> omega

theorem unique {h n : Nat} (b : 6*h ≤ 2^n) : UniqueTime (6*h) (pos n h) := by
  intro x y hx hy e
  have g : swap (x/h) = swap (y/h) := by
    by_cases a : swap (x/h) < swap (y/h)
    · have := ahead (n := n) a
      omega
    by_cases a' : swap (y/h) < swap (x/h)
    · have := ahead (n := n) a'
      omega
    omega
  apply digit_unique n x y (by omega) (by omega)
  unfold pos offset at e
  rw [swap_inj g] at e
  have hx' := digit_lt n x
  have hy' := digit_lt n y
  split at e <;> omega

end Erdos.P195.Bands

namespace Erdos.P195.Bands

theorem free {h n : Nat} (hh : 0 < h) (b : 6*h ≤ 2^n) :
    ¬Progression (6*h) (pos n h) := by
  rintro ⟨i,j,k,l,g,f,ne,hi,hj,hk,hl,u,v,w⟩
  have fit' : fits (i/h) (j/h) (k/h) (l/h) = true ∨
      fits (l/h) (k/h) (j/h) (i/h) = true := by
    by_cases e : i < j
    · exact Or.inl (fit hh e g f)
    · exact Or.inr (fit hh (by omega) (by omega) (by omega))
  have low (x : Nat) (hx : x < 6*h) : x/h < 6 := (Nat.div_lt_iff_lt_mul hh).mpr hx
  have z := ban (low i hi) (low j hj) (low k hk) (low l hl) fit'
  have p := digit_peak n (by omega : i < 2^n) (by omega : j < 2^n)
    (by omega : k < 2^n) ne g
  have q := digit_peak n (by omega : j < 2^n) (by omega : k < 2^n)
    (by omega : l < 2^n) (by omega) f
  by_cases e : digit n i < digit n j
  · have zz := z true
    have a := agree u true (by simp [e])
    have c := agree v false (by simp; omega)
    have d := agree w true (by simp; omega)
    simp [chain,a,c,d] at zz
  · have zz := z false
    have a := agree u false (by simp [e])
    have c := agree v true (by simp; omega)
    have d := agree w false (by simp; omega)
    simp [chain,a,c,d] at zz

theorem band_bounds {h : Nat} (hh : 0 < h) {i k : Nat}
    (a : (2*k)*h ≤ i) (b : i < (2*k+2)*h) :
    2*k ≤ swap (i/h) ∧ swap (i/h) < 2*k+2 := by
  have lo := (Nat.le_div_iff_mul_le hh).mpr a
  have hi := (Nat.div_lt_iff_lt_mul hh).mpr b
  unfold swap
  split <;> omega

theorem three {n h : Nat} (hh : 0 < h) {i j : Nat}
    (hi : i < 6*h) (hj : j < 6*h) (e : (i < 2*h ∧ 2*h ≤ j) ∨ (i < 4*h ∧ 4*h ≤ j)) :
    pos n h i < pos n h j := by
  have shape (x : Nat) (hx : x < 6*h) :
      (x < 2*h ∧ swap (x/h) < 2) ∨
      (2*h ≤ x ∧ x < 4*h ∧ 2 ≤ swap (x/h) ∧ swap (x/h) < 4) ∨
      (4*h ≤ x ∧ 4 ≤ swap (x/h)) := by
    by_cases a : x < 2*h
    · exact Or.inl ⟨a,(band_bounds (i := x) (k := 0) hh (by simp) a).2⟩
    by_cases b : x < 4*h
    · exact Or.inr (Or.inl ⟨by omega,b,band_bounds (i := x) (k := 1) hh (by omega) b⟩)
    exact Or.inr (Or.inr ⟨by omega,(band_bounds (i := x) (k := 2) hh (by omega) hx).1⟩)
  apply ahead
  have := shape i hi
  have := shape j hj
  omega

end Erdos.P195.Bands
