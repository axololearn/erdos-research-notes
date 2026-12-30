module
public import Erdos.P64Pentagon

/-! Hexagonal turns. A zero-length turn has cost one, counting the
    outgoing connection. No graph-level hypotheses are encoded here. -/

@[expose] public section
namespace Erdos.P64.Hexagons

theorem next_even {a : ℕ} (ha : 4 ≤ a) (he : a % 2 = 0) :
    ∃ k : ℕ, 2 ≤ k ∧ a ≤ 2^k ∧ 2^k + 4 ≤ 2*a := by
  by_cases h : a = 4
  · subst a
    exact ⟨2,by decide,by decide,by decide⟩
  obtain ⟨k,hk,lo,hi⟩ := Pentagon.upper (a/2) (by omega)
  refine ⟨k+1,by omega,?_⟩
  rw [Nat.pow_succ]
  omega

theorem between {a b z : ℕ} (hb : 1 ≤ b) (hz : z ≤ 2*a+b) :
    ∃ i j : ℕ, i ≤ a ∧ j ≤ b ∧ 2*i+j = z := by
  by_cases h : 2*a ≤ z
  · exact ⟨a,z-2*a,by omega,by omega,by omega⟩
  exact ⟨z/2,z%2,by omega,by omega,by omega⟩

theorem long {a b c d : ℕ} (hb : 1 ≤ b)
    (he : (b+d)%2 = 0) (lo : 4 ≤ 2*a+3*b+4*c+d)
    (room : b+4*c+d ≤ 2*a+4) :
    ∃ k i j : ℕ, 2 ≤ k ∧ i ≤ a ∧ j ≤ b ∧
      2*a+3*b+4*c+d+4*i+2*j = 2^k := by
  obtain ⟨k,hk,h₁,h₂⟩ := next_even lo (by omega)
  have even : 2^k % 2 = 0 := by
    obtain ⟨l,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k ≠ 0 by omega)
    rw [Nat.pow_succ]
    omega
  obtain ⟨i,j,hi,hj,h⟩ := between (a:=a) (z:=(2^k-(2*a+3*b+4*c+d))/2) hb (by omega)
  exact ⟨k,i,j,hk,hi,hj,by omega⟩

theorem room_long {n b : ℕ} (hn : 24 ≤ n) (hb : 2*b ≤ n+2) :
    b+13 ≤ 2*(n-b)+4 := by omega

def hit (lo hi b : ℕ) : Bool :=
  [4,8,16,32,64,128,256].any fun q =>
    decide (lo ≤ q ∧ q ≤ hi) && (b != 0 || (q-lo)%4 == 0)

def good (n b : ℕ) (xs : List ℕ) : Bool :=
  let B := b + xs.count 2
  let d := xs.count 0
  let a := n-b+xs.count 1
  let c := xs.count 3
  decide (n + xs.length < 5) || ((B+d)%2 != 0) ||
    hit (2*a+3*B+4*c+d) (6*a+5*B+4*c+d) B

def check (extra : List ℕ) (free : ℕ) (permitted : List ℕ) : Bool :=
  (List.range 24).all fun n =>
    permitted.contains (n+1) || (List.range (n+1)).all fun b =>
    decide (b < n/4 ∨ n+2 < 2*b) || (List.range 4).all fun i =>
    if free == 1 then good n b (i :: extra) else
    (List.range 4).all fun j => decide (j < i) || good n b (i :: j :: extra)

set_option maxHeartbeats 4000000 in
theorem single : check [] 1 [] = true := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem twin : check [2] 2 [4,10] = true := by decide +kernel

set_option maxHeartbeats 8000000 in
theorem mixed : [1,3].all (fun d => check [d] 2 [3,4,5,10]) = true := by decide +kernel

set_option maxHeartbeats 12000000 in
theorem consecutive :
    [1,3].all (fun d => [1,2].all (fun e =>
      check [d,e] 2 [2,3,4,9,21])) = true := by decide +kernel

def incompatible (allowed : List ℕ) : Bool :=
  [4,10].all fun x => [4,10].all fun y =>
  allowed.all fun r =>
  [ (r : ℤ), -(r : ℤ) ].all fun s =>
    !([s, s+y, s-x, s+y-x].all (fun t => allowed.contains t.natAbs))

theorem incompatible_pairs :
    incompatible [3,4,5,10] = true ∧ incompatible [2,3,4,9,21] = true := by
  decide +kernel

end Erdos.P64.Hexagons
