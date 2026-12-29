module
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum

/-! Scalar obstructions to rectangle covers in a small nontrivial edge cut. -/
@[expose] public section
namespace Erdos.P149Cut

theorem rectangle {D a b k t : ℤ} (hD : 0 ≤ D)
    (ha : a ≤ D) (hb : b ≤ D) (hs : k-t+1 ≤ a+b) :
    D*(k-t+1-D) ≤ a*b := by
  nlinarith only [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb),
    mul_le_mul_of_nonneg_left hs hD]

theorem hall {d k a b t : ℤ} (h : d = 6 ∧ k = 45 ∨ d = 7 ∧ k = 61)
    (ht : t ≤ d) (ha : a ≤ d*(d-1)) (hb : b ≤ d*(d-1)) (hs : k-t+1 ≤ a+b) :
    t*(d-1)^2 < a*b := by
  have hD : 0 ≤ d*(d-1) := by rcases h with ⟨rfl,_⟩ | ⟨rfl,_⟩ <;> norm_num
  apply lt_of_lt_of_le _ (rectangle hD ha hb hs)
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> linarith

theorem both {d k p q h : ℤ} (hk : d = 6 ∧ k = 45 ∨ d = 7 ∧ k = 61)
    (hp : p=2 ∨ p=3) (hq : q=2 ∨ q=3) (hm : h ≤ d-1) :
    (d-p-q+1)*(d-1)^2 <
    (k-d*(d-p)-(q-1)*(d-1)-h) * (k-d*(d-q)-(p-1)*(d-1)-h) := by
  rcases hk with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> rcases hp with rfl | rfl <;>
    rcases hq with rfl | rfl <;> nlinarith [sq_nonneg h]


theorem leaves {d k h : ℤ} (hk : d=6 ∧ k=45 ∧ h≤4 ∨ d=7 ∧ k=61 ∧ h≤6) :
    let a := k-d*(d-1)-h
    2*(d-1) < a ∧ (d-1)^2 < 3*a := by
  dsimp
  rcases hk with ⟨rfl,rfl,_⟩ | ⟨rfl,rfl,_⟩ <;> constructor <;> linarith

theorem one_two {d k h : ℤ} (hk : d=6 ∧ k=45 ∨ d=7 ∧ k=61) (hm : h≤d-1) :
    d-2 < k-d*(d-1)-(d-1)-h ∧ 3*(d-1) < k-d*(d-2)-h := by
  rcases hk with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> constructor <;> linarith

theorem one_three {d k h : ℤ} (hk : d=6 ∧ k=45 ∧ h≤4 ∨ d=7 ∧ k=61 ∧ h≤6) :
    0 < k-d*(d-1)-2*(d-1)-h ∧ (d-3)*(d-1) < k-d*(d-3)-h := by
  rcases hk with ⟨rfl,rfl,_⟩ | ⟨rfl,rfl,_⟩ <;> constructor <;> linarith

theorem tiny {d k t : ℤ} (hk : d=6 ∧ k=45 ∨ d=7 ∧ k=61) (ht : t≤d) :
    d*(d+1)<k ∧ d*(d-2)+2*(d-1)+t-1<k ∧ t*(d-1)+t<k := by
  rcases hk with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> refine ⟨?_,?_,?_⟩ <;> linarith


theorem star_hall {d k a b t : ℤ} (h : d = 6 ∧ k = 45 ∨ d = 7 ∧ k = 61)
    (ht : t ≤ d+1) (ha : a ≤ d*(d-1)) (hb : b ≤ d*(d-1)) (hs : k-t+1 ≤ a+b) :
    t*(d-1)^2 < a*b := by
  have hD : 0 ≤ d*(d-1) := by rcases h with ⟨rfl,_⟩ | ⟨rfl,_⟩ <;> norm_num
  apply lt_of_lt_of_le _ (rectangle hD ha hb hs)
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> linarith

def available (d k p q : ℤ) := k - d*(d-p) - (q-1)*(d-1) - d

theorem star_23 {d k : ℤ} (h : d = 6 ∧ k = 45 ∨ d = 7 ∧ k = 61) :
    0 < available d k 2 3 ∧ ((d-3)*(d-1)<available d k 3 2 ∨
      (d-1 < available d k 2 3 ∧ (d-4)*(d-1)<available d k 3 2)) := by
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> norm_num [available]

theorem star_33 {d k : ℤ} (h : d = 6 ∧ k = 45 ∨ d = 7 ∧ k = 61) :
    0 < available d k 3 3 ∧ (d-4)*(d-1)^2 < (available d k 3 3)^2 := by
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> norm_num [available]

theorem star_single {d k : ℤ} (h : d = 6 ∧ k = 45 ∨ d = 7 ∧ k = 61) :
    d-1 < available d k 1 1 ∧ 0 < available d k 1 2 ∧
    ((d+1)/2-1)*(d-2) < available d k 2 1 := by
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> norm_num [available]

theorem star_shift {d t p : ℤ} (hd : d=6 ∨ d=7) (ht : t≤d+1) (hp : 4≤p) :
    t-p+(d-p)≤d := by
  rcases hd with rfl | rfl <;> linarith


theorem star_exception {d k a b : ℤ} (h : d = 6 ∧ k = 45 ∨ d = 7 ∧ k = 61)
    (hsize : k-d ≤ a+b) (hb : b ≤ (d+1)*(d-1)) :
    4 ≤ a ∧ 4 < (d+1)-2 := by
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> constructor <;> linarith


theorem star_pair {d k : ℤ} (h : d = 6 ∧ k = 45 ∨ d = 7 ∧ k = 61) :
    d*(d-2)+((d+1)/2-1)*(d-1)+d < k ∧ d*(d+1)<k := by
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> norm_num

end Erdos.P149Cut
