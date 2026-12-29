import Erdos.P195Centers

/-! Reversing the bits of a bounded natural number gives a permutation
    of the dyadic interval with no ordered three-term progression. -/
namespace Erdos.P195

def digit : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, i => digit n (i/2) + if i%2 = 0 then 0 else 2^n

theorem digit_lt (n i : Nat) : digit n i < 2^n := by
  induction n generalizing i with
  | zero => simp [digit]
  | succ n ih =>
    have := ih (i/2)
    rw [digit,Nat.pow_succ]
    split <;> omega

theorem digit_unique (n : Nat) : UniqueTime (2^n) (digit n) := by
  induction n with
  | zero =>
    intro i j hi hj _
    simp at hi hj
    omega
  | succ n ih =>
    intro i j hi hj he
    rw [Nat.pow_succ] at hi hj
    rw [digit,digit] at he
    have u := digit_lt n (i/2)
    have v := digit_lt n (j/2)
    have a : digit n (i/2) = digit n (j/2) := by
      split at he <;> split at he <;> omega
    have b := ih (i/2) (j/2) (by omega) (by omega) a
    split at he <;> split at he <;> omega

theorem digit_peak (n : Nat) {i j k : Nat} (hi : i < 2^n)
    (hj : j < 2^n) (hk : k < 2^n) (ne : i ≠ j) (g : i+k = j+j) :
    (digit n i < digit n j ∧ digit n k < digit n j) ∨
    (digit n j < digit n i ∧ digit n j < digit n k) := by
  induction n generalizing i j k with
  | zero =>
    simp at hi hj
    omega
  | succ n ih =>
    rw [Nat.pow_succ] at hi hj hk
    rw [digit,digit,digit]
    by_cases e : i%2 = j%2
    · have f : k%2 = j%2 := by omega
      have h := ih (i := i/2) (j := j/2) (k := k/2) (by omega) (by omega)
        (by omega) (by omega) (by omega)
      rw [e,f]
      omega
    · have u := digit_lt n (i/2)
      have v := digit_lt n (j/2)
      have w := digit_lt n (k/2)
      by_cases b : j%2 = 0
      · rw [ite_eq_right (show i%2 ≠ 0 by omega), ite_eq_left b, ite_eq_right (show k%2 ≠ 0 by omega)]
        omega
      · rw [ite_eq_left (show i%2 = 0 by omega), ite_eq_right b, ite_eq_left (show k%2 = 0 by omega)]
        omega

end Erdos.P195
