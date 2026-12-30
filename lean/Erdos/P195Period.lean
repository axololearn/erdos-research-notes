module
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Cyclic representative changes used in the complete-period obstruction. -/
@[expose] public section
namespace Erdos.P195.Period

def liftable (D a b c : Int) : Prop :=
  a+c=2*b ∧ ((0<a ∧ 0<b ∧ c<0) ∨ (a<0 ∧ b<0 ∧ 0<c)) ∧
    -3*D ≤ 2*c-b ∧ 2*c-b ≤ 3*D

theorem carries {u v w D : Int} (hu : 0<u ∧ u<D) (hv : 0<v ∧ v<D)
    (hw : 0<w ∧ w<D) (h : D ∣ u+w-2*v) :
    liftable D (u+D) v (w-D) ∨ liftable D u v (w-D) ∨
      liftable D (u-D) (v-D) w := by
  obtain ⟨j,hj⟩ := h
  have hd : 0<D := by omega
  have hl : -2 < j := by
    by_contra hn
    have := mul_le_mul_of_nonneg_left (show j≤ -2 by omega) hd.le
    omega
  have hr : j < 2 := by
    by_contra hn
    have := mul_le_mul_of_nonneg_left (show 2≤j by omega) hd.le
    omega
  have hcase : j=0 ∨ j=1 ∨ j= -1 := by omega
  unfold liftable
  rcases hcase with rfl|rfl|rfl <;> norm_num at hj <;> omega

theorem copies {q m r j : Int} (hq : 0<q) (hm : 0<m) (hr : 0≤r ∧ r<q)
    (hj : -3*m ≤ j ∧ j ≤ 3*m) :
    -4*(q*m) ≤ r+q*j ∧ r+q*j ≤ 4*(q*m) ∧
    (0<j → 0<r+q*j) ∧ (j<0 → r+q*j<0) := by
  have lo := mul_le_mul_of_nonneg_left hj.1 hq.le
  have hi := mul_le_mul_of_nonneg_left hj.2 hq.le
  have one := mul_le_mul_of_nonneg_left (show (1:Int) ≤ m by omega) hq.le
  refine ⟨by nlinarith,by nlinarith,?_,?_⟩
  · intro h
    exact add_pos_of_nonneg_of_pos hr.1 (mul_pos hq h)
  · intro h
    have := mul_le_mul_of_nonneg_left (show j≤ -1 by omega) hq.le
    nlinarith

theorem odd_wrap {m i j : Int} (h : m%2=1) (hi : i%2=0) (hj : j%2=1) :
    (i+m)%2=1 ∧ (j+m)%2=0 := by omega

theorem one_class {m q r j k : Int} :
    r+q*(j+k*m)=(r+q*j)+k*(q*m) := by ring

end Erdos.P195.Period
