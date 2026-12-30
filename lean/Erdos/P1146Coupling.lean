module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! Bit flips with arbitrary higher carries in the coupling for Erdős 1146. -/
@[expose] public section
namespace Erdos.P1146.Coupling
open Finset

def Hit (b x y : ℤ) : Prop := ∃ t : ℤ, x = y + b * t

theorem split_hit (b x y : ℤ) :
    Hit b x y ↔ Hit (b*2) x y ∨ Hit (b*2) x (y+b) := by
  constructor
  · rintro ⟨t, rfl⟩
    by_cases h : t % 2 = 0
    · left
      refine ⟨t/2, ?_⟩
      have h' : t = 2*(t/2) := by omega
      rw [mul_assoc b 2, ← h']
    · right
      refine ⟨t/2, ?_⟩
      have h' : t = 1 + 2*(t/2) := by omega
      calc
        _ = y + b * (1 + 2*(t/2)) := congrArg (fun u => y+b*u) h'
        _ = _ := by ring
  · rintro (⟨t, rfl⟩ | ⟨t, rfl⟩)
    · exact ⟨2*t, by ring⟩
    · exact ⟨1 + 2*t, by ring⟩

theorem exclusive (b x y : ℤ) (hb : 0 < b) (h : Hit (b*2) x y) :
    ¬ Hit (b*2) x (y+b) := by
  obtain ⟨u, hu⟩ := h
  rintro ⟨v, hv⟩
  have e : b*(2*u) = b*(1+2*v) := by linarith only [hu,hv]
  have := mul_left_cancel₀ hb.ne' e
  omega

theorem switched (b x y t : ℤ) :
    Hit (b*2) (x + b + b*2*t) (y+b) ↔ Hit (b*2) x y := by
  constructor
  · rintro ⟨u, h⟩
    exact ⟨u-t, by linarith only [h]⟩
  · rintro ⟨u, rfl⟩
    exact ⟨u+t, by ring⟩


variable {Ω : Type*} [Fintype Ω]

noncomputable def count (X : Ω → ℤ) (b y : ℤ) : ℕ := by
  classical
  exact ∑ w, if Hit b (X w) y then 1 else 0

theorem double_count (X : Ω → ℤ) (b y : ℤ) (hb : 0 < b)
    (σ : Equiv.Perm Ω) (shift : ∀ w, ∃ t, X (σ w) = X w + b + b*2*t) :
    count X b y = 2 * count X (b*2) y := by
  classical
  have pair : count X (b*2) (y+b) = count X (b*2) y := by
    unfold count
    rw [← Equiv.sum_comp σ (fun w => if Hit (b*2) (X w) (y+b) then (1:ℕ) else 0)]
    apply sum_congr rfl
    intro w _
    obtain ⟨t,ht⟩ := shift w
    simp only [ht, switched]
  rw [two_mul]
  conv_rhs => rhs; rw [← pair]
  unfold count
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro w _
  by_cases h : Hit (b*2) (X w) y
  · simp [split_hit b (X w) y, h, exclusive b (X w) y hb h]
  · simp [split_hit b (X w) y, h]

/-- For each bit, a permutation of the sample space toggling just this bit
    and possibly higher bits is enough to force exact uniformity. -/
theorem uniform (X : Ω → ℤ) (k : ℕ)
    (flips : ∀ j < k, ∃ σ : Equiv.Perm Ω,
        ∀ w, ∃ t : ℤ, X (σ w) = X w + 2^j + 2^j*2*t) (y : ℤ) :
    Fintype.card Ω = 2^k * count X (2^k) y := by
  induction k with
  | zero =>
    have h : ∀ w, Hit 1 (X w) y := fun w => ⟨X w - y, by ring⟩
    simp [count, h]
  | succ k ih =>
    obtain ⟨σ,h⟩ := flips k (Nat.lt_succ_self _)
    have h' := double_count X (2^k) y (pow_pos (by decide : (0:ℤ) < 2) k) σ h
    rw [ih (fun j hj => flips j (Nat.lt_succ_of_lt hj)), h', pow_succ, pow_succ, mul_assoc]


theorem one_step (f : ℤ → ℝ) (a : ℤ) (n : ℕ) :
    (∑ i ∈ range n, f (a + 1 + i)) - (∑ i ∈ range n, f (a + i)) = f (a + n) - f a := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, sum_range_succ, Nat.cast_succ,
      show a + 1 + n = a + (n+1) by ring]
    linarith only [ih]

/-- Displacing a uniform interval by h steps changes the unnormalised
    expectation of a [0,1]-valued test by at most h. -/
theorem translated (f : ℤ → ℝ) (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1)
    (a : ℤ) (n h : ℕ) :
    |(∑ i ∈ range n, f (a + h + i)) - (∑ i ∈ range n, f (a + i))| ≤ (h:ℝ) := by
  induction h with
  | zero => simp
  | succ h ih =>
    rw [Nat.cast_succ, Nat.cast_succ, ← add_assoc a (h:ℤ) 1]
    refine (abs_sub_le _ (∑ i ∈ range n, f (a + h + i)) _).trans ?_
    rw [one_step]
    have h1 := hf (a+h+n)
    have h0 := hf (a+h)
    have ha : |f (a+h+n)-f (a+h)| ≤ 1 := abs_le.mpr (by constructor <;> linarith)
    linarith only [ha, ih]

end Erdos.P1146.Coupling
