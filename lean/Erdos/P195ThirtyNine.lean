import Erdos.P195Centers

/-! Witness to the exact threshold. The two arrays are inverse on 0..79. -/
namespace Erdos.P195
namespace SmallWitness

def word (i : Nat) : Nat :=
  ([
    42, 44, 49, 59, 41, 43, 47, 54, 55, 71, 48, 57, 45, 58, 51, 63, 46, 53, 79, 78,
    56, 50, 76, 52, 77, 67, 70, 73, 72, 75, 74, 65, 64, 68, 69, 60, 66, 62, 61, 39,
    40, 18, 14, 11, 15, 6, 9, 5, 8, 24, 12, 27, 7, 2, 3, 23, 21, 13, 10, 4,
    25, 1, 32, 0, 20, 26, 33, 17, 36, 30, 22, 16, 31, 35, 38, 28, 19, 29, 34, 37
  ] : List Nat)[i]?.getD 0

def rank (i : Nat) : Nat :=
  ([
    63, 61, 53, 54, 59, 47, 45, 52, 48, 46, 58, 43, 50, 57, 42, 44, 71, 67, 41, 76,
    64, 56, 70, 55, 49, 60, 65, 51, 75, 77, 69, 72, 62, 66, 78, 73, 68, 79, 74, 39,
    40, 4, 0, 5, 1, 12, 16, 6, 10, 2, 21, 14, 23, 17, 7, 8, 20, 11, 13, 3,
    35, 38, 37, 15, 32, 31, 36, 25, 33, 34, 26, 9, 28, 27, 30, 29, 22, 24, 19, 18
  ] : List Nat)[i]?.getD 0

def testBounds (i : Nat) : Bool :=
  decide (word (rank i) = i ∧ rank i < 80 ∧
   (i < 39 → 41 ≤ rank i) ∧ (39 ≤ i → i < 41 → 39 ≤ rank i ∧ rank i < 41) ∧
   (41 ≤ i → rank i < 39))

set_option maxRecDepth 4000 in
theorem bounds : (List.range 80).all testBounds = true := by decide +kernel

theorem info (i : Nat) (hi : i < 80) :
    word (rank i) = i ∧ rank i < 80 ∧
    (i < 39 → 41 ≤ rank i) ∧ (39 ≤ i → i < 41 → 39 ≤ rank i ∧ rank i < 41) ∧
    (41 ≤ i → rank i < 39) := by
  have b := List.all_eq_true.mp bounds i (List.mem_range.mpr hi)
  exact of_decide_eq_true b

def testStep (i d : Nat) : Bool :=
  decide (i+3*d < 80 →
    ¬ (rank i < rank (i+d) ∧ rank (i+d) < rank (i+2*d) ∧ rank (i+2*d) < rank (i+3*d)) ∧
    ¬ (rank (i+3*d) < rank (i+2*d) ∧ rank (i+2*d) < rank (i+d) ∧ rank (i+d) < rank i))

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 8000 in
theorem check : (List.range 80).all (fun i => (List.range 27).all (testStep i)) = true := by
  decide +kernel

theorem no_step (i d : Nat) (h : i+3*d < 80) :
    ¬ (rank i < rank (i+d) ∧ rank (i+d) < rank (i+2*d) ∧ rank (i+2*d) < rank (i+3*d)) ∧
    ¬ (rank (i+3*d) < rank (i+2*d) ∧ rank (i+2*d) < rank (i+d) ∧ rank (i+d) < rank i) := by
  have b := List.all_eq_true.mp check i (List.mem_range.mpr (by omega))
  have c := List.all_eq_true.mp b d (List.mem_range.mpr (by omega))
  unfold testStep at c
  exact of_decide_eq_true c h

theorem no_four : ¬ Progression 80 rank := by
  rintro ⟨i,j,k,l,g,p,ne,hi,hj,hk,hl,u,v,w⟩
  by_cases h : i < j
  · have a := (no_step i (j-i) (by omega)).1
    rw [show i+(j-i)=j by omega, show i+2*(j-i)=k by omega, show i+3*(j-i)=l by omega] at a
    exact a ⟨u,v,w⟩
  · have a := (no_step l (k-l) (by omega)).2
    rw [show l+(k-l)=k by omega, show l+2*(k-l)=j by omega, show l+3*(k-l)=i by omega] at a
    exact a ⟨u,v,w⟩

theorem witness : UniqueTime 80 rank ∧ ThreeBlocks 39 rank ∧ ¬ Progression 80 rank := by
  refine ⟨?_,⟨?_,?_⟩,no_four⟩
  · intro i j hi hj e
    exact (info i hi).1.symm.trans ((congrArg word e).trans (info j hj).1)
  · intro i j a b c d
    have h := (info i b).2.2.2.2 a
    have g := (info j (by omega)).2.2.2.1 c d
    omega
  · intro i j a b c
    have h := (info i (by omega)).2.2.2.1 a b
    have g := (info j (by omega)).2.2.1 c
    omega

end SmallWitness
end Erdos.P195
