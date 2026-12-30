module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Int.Basic
public import Mathlib.Tactic.Linarith

/-! Binary reserve and simultaneous correction for reciprocal sums. -/
@[expose] public section
namespace Erdos.P317Grid

/-- At most d copies of each binary digit. -/
theorem binary (r d n : ℕ) (pos : 0 < d) (cap : n + d ≤ d * 2^r) :
    ∃ c : ℕ → ℕ, (∀ i, c i ≤ d) ∧
      ∑ i ∈ Finset.range r, c i * 2^i = n := by
  induction r generalizing n with
  | zero =>
    simp only [pow_zero, mul_one] at cap
    have hz : n = 0 := by omega
    exact ⟨fun _ => 0, fun _ => Nat.zero_le _, by simp [hz]⟩
  | succ r ih =>
    let c := min d (n / 2^r)
    have hc : c ≤ d := min_le_left _ _
    have pw : 0 < 2^r := Nat.pow_pos (by decide)
    have low : c * 2^r ≤ n :=
      Nat.mul_le_of_le_div _ _ _ (min_le_right _ _)
    have high : n - c * 2^r + d ≤ d * 2^r := by
      rw [pow_succ] at cap
      by_cases h : d ≤ n / 2^r
      · rw [show c = d from min_eq_left h] at low ⊢
        rw [← mul_assoc] at cap
        omega
      rw [show c = n / 2^r from min_eq_right (le_of_not_ge h)]
      have hn := Nat.mod_lt n pw
      have he := Nat.div_add_mod n (2^r)
      rw [mul_comm] at he
      have aux : 2^r + d ≤ d * 2^r + 1 := by nlinarith
      omega
    obtain ⟨b,hb,he⟩ := ih _ high
    refine ⟨fun i => if i = r then c else b i, fun i => ?_, ?_⟩
    · dsimp only
      split <;> [exact hc; exact hb i]
    simp only [Finset.sum_range_succ, ↓reduceIte]
    have hs : (∑ i ∈ Finset.range r, (if i = r then c else b i) * 2^i) =
        n - c * 2^r := by
      refine Eq.trans (Finset.sum_congr rfl ?_) he
      intro i hi
      simp [(Finset.mem_range.mp hi).ne]
    rw [hs, Nat.sub_add_cancel low]

/-- Each correction is invisible in all the other coordinates. -/
theorem simultaneous (s : Finset ℕ) (q w : ℕ → ℤ) (z : ℤ)
    (loc : ∀ i ∈ s, q i ∣ z - w i)
    (away : ∀ i ∈ s, ∀ j ∈ s, j ≠ i → q i ∣ w j) :
    ∀ i ∈ s, q i ∣ z - ∑ j ∈ s, w j := by
  intro i hi
  rw [← Finset.add_sum_erase _ w hi, ← sub_sub]
  refine dvd_sub (loc i hi) (Finset.dvd_sum ?_)
  intro j hj
  have h := Finset.mem_erase.mp hj
  exact away i hi j h.2 h.1

end Erdos.P317Grid
