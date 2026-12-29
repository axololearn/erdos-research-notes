module
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset

@[expose] public section
namespace Erdos.P835.Pfaffian

def bin (n j : ℕ) : ℕ := if j ≤ n then
    Nat.factorial n / (Nat.factorial j * Nat.factorial (n-j)) else 0

theorem bin_eq (n j : ℕ) : bin n j = n.choose j := by
  unfold bin
  split
  · exact (Nat.choose_eq_factorial_div_factorial ‹_›).symm
  · exact (Nat.choose_eq_zero_of_lt (Nat.lt_of_not_ge ‹_›)).symm

def tri (n : ℕ) := (n+1)*n/2
theorem tri_eq (n : ℕ) : tri n = (n+1).choose 2 := by
  rw [Nat.choose_two_right,Nat.add_sub_cancel]
  rfl

def count (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => count f n + f n

theorem count_eq (f : ℕ → ℕ) (n : ℕ) : count f n = ∑ j ∈ Finset.range n, f j := by
  induction n with
  | zero => simp [count]
  | succ n ih => rw [count,Finset.sum_range_succ,ih]

def R (k : ℕ) := count (fun j =>
  count (fun d => bin j d * (k-1-d) * tri (bin (2*k-2-j) (k-1-d))) k) (2*k-2)

theorem R_eq (k : ℕ) :
    R k = ∑ j ∈ Finset.range (2*k-2), ∑ d ∈ Finset.range k,
        j.choose d * (k-1-d) * ((2*k-2-j).choose (k-1-d) + 1).choose 2 := by
  simp only [R,count_eq,bin_eq,tri_eq]

def exponent (k : ℕ) := (R k + bin (2*k) k / (2*(k+1)) * bin (k+1) 4) % 2

set_option maxRecDepth 5000 in
set_option maxHeartbeats 1500000 in
theorem sixteen : exponent 16 = 0 := by decide +kernel

set_option maxRecDepth 5000 in
set_option maxHeartbeats 1500000 in
theorem eighteen : exponent 18 = 1 := by decide +kernel


def pairs (n : ℕ) := n*(n-1)/2

theorem pairs_eq (n : ℕ) : pairs n = n.choose 2 := (Nat.choose_two_right n).symm

def colors (k : ℕ) :=
  let p := k+1
  let q := bin (2*k) k / (2*p)
  p*pairs q*pairs k + pairs p*pairs q + q^2*(2*bin p 3+bin p 4)

theorem colors_eq (k : ℕ) :
    colors k =
      let p := k+1
      let q := (2*k).choose k / (2*p)
      p*q.choose 2*k.choose 2 + p.choose 2*q.choose 2 + q^2*(2*p.choose 3+p.choose 4) := by
  simp only [colors,pairs_eq,bin_eq]

theorem recover {a b f s : ℕ} (h : (a+f)%2 = (f+b+s)%2) :
    s%2 = (a+b)%2 := by omega

set_option maxRecDepth 5000 in
set_option maxHeartbeats 1500000 in
theorem signs16 (f s : ℕ) (h : (R 16+f)%2 = (f+colors 16+s)%2) : s%2 = 0 := by
  exact (recover h).trans (by decide +kernel)

set_option maxRecDepth 5000 in
set_option maxHeartbeats 1500000 in
theorem signs18 (f s : ℕ) (h : (R 18+f)%2 = (f+colors 18+s)%2) : s%2 = 1 := by
  exact (recover h).trans (by decide +kernel)

end Erdos.P835.Pfaffian
