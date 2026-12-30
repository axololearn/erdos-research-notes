module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith

/-! Increment comparisons in the strictly Kalmanson two-orbit relaxation. -/
@[expose] public section
namespace Erdos.P982Intervals

def delta (h : ℕ → ℝ) (i : ℕ) := h (i+1)-h i

theorem blocks (h : ℕ → ℝ) (hd : Monotone (delta h)) (a c k : ℕ) (hac : a ≤ c) :
    h (a+k)-h a ≤ h (c+k)-h c := by
  induction k with
  | zero => simp
  | succ k ih =>
    have he := hd (Nat.add_le_add_right hac k)
    dsimp [delta] at he
    rw [← Nat.add_assoc,← Nat.add_assoc]
    linarith

theorem shifted {a b c d : ℕ} {h : ℕ → ℝ} (hi : StrictMono h)
    (hd : Monotone (delta h)) (hab : a<b) (hac : a<c)
    (hcd : c<d) (hl : b-a ≤ d-c) :
    delta h (d-1) - delta h a ≤ (h d-h c)-(h b-h a) := by
  have hb := blocks h hd (a+1) c (b-a-1) hac
  rw [show a+1+(b-a-1)=b by omega] at hb
  have hu := hi.monotone (show c+(b-a-1) ≤ d-1 by omega)
  unfold delta
  rw [Nat.sub_add_cancel (by omega : 1 ≤ d)]
  linarith

theorem shorten {a b c d : ℕ} {h : ℕ → ℝ} (hi : StrictMono h)
    (hd : Monotone (delta h)) (hab : a<b) (hac : a<c)
    (hcd : c<d)
    (hp : (h d-h c)-(h b-h a) < delta h (d-1) - delta h a) :
    d-c < b-a := by
  by_contra! he
  exact (not_lt_of_ge (shifted hi hd hab hac hcd he)) hp

theorem slots (a b : ℕ → ℕ) (m l : ℕ)
    (hu : ∀ i ≤ l, a i < b i ∧ b i < m)
    (hb : ∀ i < l, b i < b (i+1))
    (ht : ∀ i < l, b (i+1)-a (i+1)+2 ≤ b i-a i) :
    3*(l+1) ≤ m+1 := by
  have hf (j : ℕ) (hj : j ≤ l) :
      b 0 + j ≤ b j ∧ (b j-a j)+2*j ≤ b 0-a 0 := by
    induction j with
    | zero => simp
    | succ j ih =>
      have := ih (by omega)
      have := hb j hj
      have := ht j hj
      omega
  have := hf l le_rfl
  have := hu l le_rfl
  omega

theorem rows {m p q r : ℕ} (hr : p+q≤r) :
    m-r/2 ≤ max (m-p) (m-q) := by omega

end Erdos.P982Intervals
