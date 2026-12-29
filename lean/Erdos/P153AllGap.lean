module
public import Erdos.P153RootGap
public import Mathlib.Data.Nat.Sqrt
public import Mathlib.NumberTheory.Bertrand

@[expose] public section
namespace Erdos.P153

theorem gap_parameters (n : ℕ) (hn : 400 ≤ n) :
    let s := Nat.sqrt n + 1
    let m := n - 2*s
    4 ≤ s ∧ 100 ≤ m ∧ n = m + 2*s ∧ (m:ℤ) ≤ (s:ℤ)*s ∧ (s:ℤ)*s ≤ 2*(m:ℤ) := by
  let r := Nat.sqrt n
  have lo : r*r ≤ n := Nat.sqrt_le n
  have hi : n < (r+1)*(r+1) := Nat.lt_succ_sqrt n
  have big : 20 ≤ r := by
    by_contra bad
    have := Nat.mul_le_mul (show r+1 ≤ 20 by omega) (show r+1 ≤ 20 by omega)
    omega
  rw [Nat.mul_add,Nat.add_mul,Nat.one_mul,Nat.mul_one] at hi
  have u := Nat.mul_le_mul_left r big
  change 4 ≤ r+1 ∧ 100 ≤ n-2*(r+1) ∧ n=n-2*(r+1)+2*(r+1) ∧
    ((n-2*(r+1):ℕ):ℤ) ≤ ((r+1:ℕ):ℤ)*((r+1:ℕ):ℤ) ∧
    ((r+1:ℕ):ℤ)*((r+1:ℕ):ℤ) ≤ 2*((n-2*(r+1):ℕ):ℤ)
  rw [←Int.natCast_mul,Nat.mul_add (r+1) r,Nat.add_mul r 1,Nat.one_mul,Nat.mul_one]
  omega


/-- For every cardinal at least 400, a Sidon set whose pair sums
(including the doubles) have no gap exceeding 79000 times floor √n. -/
theorem root_gap_all (n : ℕ) (hn : 400 ≤ n) :
    ∃ A : List ℤ, A.Nodup ∧ A.length = n ∧ Sidon (marks A) ∧
       MaxGap (sumAt (marks A)) (79000*(Nat.sqrt n:ℤ)) := by
  let s := Nat.sqrt n + 1
  let m := n - 2*s
  obtain ⟨sm,mm,sz,ms,sn⟩ := gap_parameters n hn
  obtain ⟨p,hp,ps,sp⟩ := Nat.exists_prime_lt_and_le_two_mul (2*s) (by unfold s; omega)
  obtain ⟨q,hq,mq,qm⟩ := Nat.exists_prime_lt_and_le_two_mul m
    (by change 100 ≤ m at mm; omega)
  obtain ⟨A,nd,len,sid,gap⟩ := square_root_gap hp hq sm mm
    (le_of_lt ps) (by change p ≤ 4*s; omega) (le_of_lt mq) qm ms sn
  have big : 20 ≤ Nat.sqrt n := by
    by_contra bad
    have := Nat.mul_le_mul (show Nat.sqrt n+1 ≤ 20 by omega)
      (show Nat.sqrt n+1 ≤ 20 by omega)
    have : n < (Nat.sqrt n+1)*(Nat.sqrt n+1) := Nat.lt_succ_sqrt n
    omega
  refine ⟨A,nd,len.trans sz.symm,sid,?_⟩
  intro x y hx hy xy no
  have := gap x y hx hy xy no
  unfold s at *
  omega

end Erdos.P153
