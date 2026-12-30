module
public import Erdos.P64Pentagon

/-! Phase and return tables for unions of overlapping pentagons.
    Masks use bit i for a sum equal to i. -/
@[expose] public section
namespace Erdos.P64.Calendar

inductive Turn where
  | S | L | M | A | B | C
  deriving DecidableEq, BEq, Repr
open Turn

def move (x : ℕ) : Turn → ℕ
  | S => (x <<< 2) ||| (x <<< 5)
  | L => (x <<< 3) ||| (x <<< 4)
  | M => (x <<< 3) ||| (x <<< 4) ||| (x <<< 6) ||| (x <<< 7)
  | A => (x <<< 2) ||| (x <<< 5) ||| (x <<< 6)
  | B => (x <<< 3) ||| (x <<< 5) ||| (x <<< 6)
  | C => (x <<< 4) ||| (x <<< 5) ||| (x <<< 7)

def hit (x : ℕ) : Bool :=
  x &&& (2^4 + 2^8 + 2^16 + 2^32) != 0

def table : ℕ → List (List Turn)
  | 0 => [[L,M,L], [B,S,S,S], [L,S,S,S,S], [M,S,S,S,S],
          [L,M,M,S,L,L], [L,M,S,M,L,L], [L,S,M,M,L,L]]
  | 1 => [[S,C], [A,C], [M,L,L], [S,B,S,S], [S,L,S,S,S], [S,M,S,S,S]]
  | 2 => [[S,C], [A,C], [S,S,S], [S,S,B,S], [S,S,L,S,S], [S,S,M,S,S]]
  | _ => [[S,C], [A,C], [S,S,S], [S,S,S,L,S]]

/-- mode 1 means a three-step gap from the next mark to the right,
    mode 2 means four steps, mode zero leaves the gap unspecified. -/
def allowed (p mode : ℕ) : List Turn :=
  if p != 0 then [S,M,A]
  else if mode == 1 then [M,B]
  else if mode == 2 then [L]
  else [L,M,B]

def free (p mode : ℕ) : List Turn :=
  if p == 1 && mode == 2 then [S,L] else [S,L,M,A,B,C]

def scan (row : List (List Turn)) :
    ℕ → ℕ → ℕ → ℕ → List Turn → Bool
  | 0, _, _, _, _ => true
  | k+1, p, mode, x, w =>
    (allowed p mode).all fun a =>
      let y := move x a
      let u := a :: w
      (free p mode).all (fun d => hit (move y d) || row.contains (d::u).reverse) &&
      (if p == 0 then scan row k 2 1 y u && scan row k 3 2 y u
       else scan row k (p-1) mode y u)

def short (p : ℕ) : Bool := scan (table p) 7 p (if p == 3 then 2 else 0) 1 []

set_option maxHeartbeats 2000000 in
theorem short_zero : short 0 = true := by decide +kernel


set_option maxHeartbeats 2000000 in
theorem short_one : short 1 = true := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem short_two : short 2 = true := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem short_three : short 3 = true := by decide +kernel

/-- Index 0 is the pentagon, 1 the theta (x,u,v,w,z), 2 the three-port piece. -/
def turn (g i j : ℕ) : Turn :=
  if g == 0 then
    if (i+5-j)%5 == 1 || (j+5-i)%5 == 1 then S else L
  else if g == 2 || i == 0 || j == 0 then M
  else if (i-1)/2 == (j-1)/2 then A
  else if i%2 == j%2 then B else C

def ports (g : ℕ) : List ℕ := List.range (if g == 2 then 3 else 5)

def options (p : ℕ) : List (Turn × Turn × Turn) :=
  if p == 0 then [(L,L,S), (M,M,A), (M,B,M), (B,M,M), (M,M,M)]
  else [(S,S,L), (M,M,A), (M,A,M), (A,M,M), (M,M,M)]

def join (p : ℕ) (a b : List Turn) : Bool :=
  let m := a.length
  if m > b.length || (a.drop 1).take (m-2) != (b.drop 1).take (m-2) then true
  else (options p).all fun (x,y,z) =>
    if a.head? != some x || b.head? != some y then true
    else [0,1,2].all fun g =>
      (ports g).all fun i =>
        (ports g).all fun j =>
          if i == j || a.getLast? != some (turn g i j) then true
          else (ports g).all fun k =>
            i == k || j == k || b[m-1]? != some (turn g i k) ||
            hit ((z :: turn g j k :: b.drop m).foldl move 1)

def pairs (p : ℕ) : Bool :=
  (table p).all fun a => (table p).all fun b => join p a b

set_option maxHeartbeats 2000000 in
theorem double_returns : [0,1,2,3].all pairs = true := by decide +kernel

theorem listed_bad : [0,1,2,3].all (fun p =>
    (table p).all (fun a => !(hit (a.foldl move 1)))) = true := by decide +kernel


def costs : Turn → List ℕ
  | S => [2,5]
  | L => [3,4]
  | M => [3,4,6,7]
  | A => [2,5,6]
  | B => [3,5,6]
  | C => [4,5,7]

theorem step {x n : ℕ} {t : Turn} (h : (move x t).testBit n = true) :
    ∃ i ∈ costs t, i ≤ n ∧ x.testBit (n-i) = true := by
  cases t <;> simp only [move, Nat.testBit_or, Nat.testBit_shiftLeft,
    Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h <;>
    simp [costs] <;> tauto

theorem trace {n x : ℕ} {w : List Turn} (h : (w.foldl move x).testBit n = true) :
    ∃ a : List ℕ, List.Forall₂ (fun t i => i ∈ costs t) w a ∧
       ∃ j, x.testBit j = true ∧ j + a.sum = n := by
  induction w generalizing x with
  | nil => exact ⟨[],.nil,n,h,by simp⟩
  | cons t w ih =>
    obtain ⟨a,ha,j,hj,hjn⟩ := ih (x := move x t) h
    obtain ⟨i,hi,le,hx⟩ := step hj
    exact ⟨i::a,.cons hi ha,j-i,hx,by rw [List.sum_cons]; omega⟩

theorem extract {w : List Turn} (h : hit (w.foldl move 1) = true) :
    ∃ (k : ℕ) (a : List ℕ), 2 ≤ k ∧ List.Forall₂ (fun t i => i ∈ costs t) w a ∧
      a.sum = 2^k := by
  have bit : ∃ n, ((w.foldl move 1) &&& (2^4 + 2^8 + 2^16 + 2^32)).testBit n = true := by
    by_contra bad
    apply (bne_iff_ne.mp h)
    apply Nat.eq_of_testBit_eq
    intro i
    have hi : ((w.foldl move 1) &&& (2^4 + 2^8 + 2^16 + 2^32)).testBit i ≠ true :=
      fun t => bad ⟨i,t⟩
    simpa using hi
  obtain ⟨n,hn⟩ := bit
  rw [Nat.testBit_and,Bool.and_eq_true] at hn
  obtain ⟨a,ha,j,hj,e⟩ := trace hn.1
  have hz : j=0 := by
    rw [show 1=(2:ℕ)^0 by decide,Nat.testBit_two_pow] at hj
    exact (of_decide_eq_true hj).symm
  rw [hz,Nat.zero_add] at e
  have hp := hn.2
  rw [show (2:ℕ)^4 + 2^8 + 2^16 + 2^32 = 2^4 ||| 2^8 ||| 2^16 ||| 2^32 by decide] at hp
  simp only [Nat.testBit_or,Nat.testBit_two_pow, Bool.or_eq_true,decide_eq_true_eq] at hp
  rcases hp with ((u|u)|u)|u
  · exact ⟨2,a,by decide,ha,e.trans u.symm⟩
  · exact ⟨3,a,by decide,ha,e.trans u.symm⟩
  · exact ⟨4,a,by decide,ha,e.trans u.symm⟩
  · exact ⟨5,a,by decide,ha,e.trans u.symm⟩


def low : Turn → ℕ
  | S | A => 2
  | C => 4
  | _ => 3

def high : Turn → ℕ
  | S => 5
  | L => 4
  | M | C => 7
  | A | B => 6

theorem spread (c : Turn) : 2*low c ≤ high c + 2 := by cases c <;> decide

theorem free_interval {a b y : ℕ} (c : Turn)
    (width : a+2 ≤ b) (lo : a+low c ≤ y) (hi : y ≤ b+high c) :
    ∃ z ∈ costs c, a+z ≤ y ∧ y ≤ b+z := by
  cases c <;> simp [low,high,costs] at * <;> omega

/-- In b turns of type B take j increments of two and k of three. -/
theorem b_sum {b x : ℕ} (lo : 2 ≤ x) (hi : x ≤ 3*b) :
    ∃ j k : ℕ, j+k ≤ b ∧ 2*j+3*k=x := by
  let j := 3*((x+2)/3)-x
  refine ⟨j, (x+2)/3-j, ?_, ?_⟩ <;> unfold j <;> omega

theorem mixed {t b x : ℕ} (lo : (if t=0 then 2 else 0) ≤ x) (hi : x ≤ t+3*b) :
    ∃ i j k : ℕ, i ≤ t ∧ j+k ≤ b ∧ i+2*j+3*k=x := by
  by_cases h : x ≤ t
  · exact ⟨x,0,0,h,by omega,by omega⟩
  have hx : 2 ≤ x := by split at lo <;> omega
  have hb : 2 ≤ 3*b := by omega
  obtain ⟨j,k,q,e⟩ := b_sum (b:=b) (x:=min x (3*b)) (by omega) (by omega)
  exact ⟨x-3*b,j,k,by omega,q,by omega⟩

theorem interval {s t b x : ℕ} (qty : 2 ≤ t+b)
    (lo : (if t=0 then 2 else 0) ≤ x) (hi : x ≤ 3*s+t+3*b) :
    ∃ i j k l : ℕ, i ≤ s ∧ j ≤ t ∧ k+l ≤ b ∧ 3*i+j+2*k+3*l=x := by
  let d := if t=0 then 2 else 0
  let i := min s ((x-d)/3)
  have hlo : (if t=0 then 2 else 0) ≤ x-3*i := by
    unfold i d
    split_ifs at * <;> omega
  have hhi : x-3*i ≤ t+3*b := by
    unfold i d
    split_ifs at * <;> omega
  obtain ⟨j,k,l,v,w,e⟩ := mixed hlo hhi
  exact ⟨i,j,k,l,min_le_left _ _,v,w,by unfold i; omega⟩

/-- p counts S and A (use only S costs for A), l counts L, u counts M, b counts B.
    Each M supplies both a unit and a three-step switch. The free turn is c. -/
theorem long_returns {m q r p l u b : ℕ} (c : Turn)
    (hm : 9 ≤ m) (hq : 2 ≤ q) (gaps : 3*q ≤ m+1) (gain : 4*q ≤ m+2+r)
    (total : p+l+u+b+1=m) (marked : q=l+r) (theta : b ≤ r ∧ r ≤ u+b) :
    ∃ e i j k h z : ℕ, 2 ≤ e ∧ i ≤ p+u ∧ j ≤ l+u ∧ k+h ≤ b ∧ z ∈ costs c ∧
      2*p+3*(l+u+b) + 3*i+j+2*k+3*h+z = 2^e := by
  let base := 2*p+3*(l+u+b)
  let d := if l+u=0 then 2 else 0
  let a := base+d
  let w := 3*(p+u)+(l+u)+3*b
  have len : a+2 ≤ base+w := by unfold a d w; split <;> omega
  have bound : 2*(a+low c) ≤ base+w+high c+2 := by
    have := spread c
    unfold a d w base
    split <;> omega
  obtain ⟨e,he,lo,hi⟩ := Pentagon.upper (a+low c) (by unfold a base; omega)
  obtain ⟨z,hz,hl,hu⟩ := free_interval c len lo (by omega)
  have s₀ : d ≤ 2^e - (base+z) := by unfold a at hl; omega
  have s₁ : 2^e - (base+z) ≤ w := by omega
  obtain ⟨i,j,k,h,fi,fj,fk,eq⟩ := interval (s:=p+u) (t:=l+u) (b:=b) (by omega) s₀ s₁
  exact ⟨e,i,j,k,h,z,he,fi,fj,fk,hz,by unfold a base at *; omega⟩

end Erdos.P64.Calendar
