module
public import Erdos.P153Packet

@[expose] public section
/-! Elementary finite construction with square-root maximum gap.
The two prime parameters can be chosen by Bertrand's postulate. -/
namespace Erdos.P153
variable {p q s m : ℕ} {x i : ℤ}

def corePar (q m : ℕ) := (List.range m).map (fun i : ℕ => parab q i)
def lastPar (q m : ℕ) := parab q ((m:ℤ)-1)

theorem core_mem : marks (corePar q m) x ↔
    ∃ i : ℤ, 0 ≤ i ∧ i < m ∧ x=parab q i := by
  constructor
  · intro hx
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
    have := List.mem_range.mp hi
    exact ⟨i,by omega,by omega,rfl⟩
  · rintro ⟨j,hj,jm,rfl⟩
    refine List.mem_map.mpr ⟨j.toNat,List.mem_range.mpr (by omega),?_⟩
    rw [Int.toNat_of_nonneg hj]

theorem parab_step (hq : 0 < (q:ℤ)) (i : ℤ) :
    parab q (i+1) - parab q i ≤ 3*(q:ℤ) := by
  have := Int.emod_nonneg (i*i) (show (q:ℤ) ≠ 0 by omega)
  have := Int.emod_lt_of_pos ((i+1)*(i+1)) hq
  unfold parab
  rw [Int.mul_add,Int.mul_one]
  omega

theorem bracket (hq : 0 < (q:ℤ)) (m : ℕ)
    (lo : 0 ≤ x) (hi : x ≤ parab q m) :
    ∃ i j : ℤ, 0 ≤ i ∧ i ≤ m ∧ 0 ≤ j ∧ j ≤ m ∧
      parab q i ≤ x ∧ x ≤ parab q j ∧ parab q j - parab q i ≤ 3*(q:ℤ) := by
  induction m with
  | zero =>
    have z : parab q 0 = 0 := by simp [parab]
    exact ⟨0,0,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩
  | succ m ih =>
    by_cases prev : x ≤ parab q m
    · obtain ⟨i,j,il,iu,jl,ju,a,b,c⟩ := ih prev
      exact ⟨i,j,il,by omega,jl,by omega,a,b,c⟩
    · have h := parab_step hq m
      rw [Int.natCast_succ] at hi
      exact ⟨m,(m:ℤ)+1,by omega,by omega,by omega,by omega,by omega,hi,h⟩

theorem core_cap (hq : 0 < (q:ℤ)) (m : ℕ) {R : ℤ}
    (rr : R ≤ 64*(q:ℤ)) : LocalCap (marks (corePar q m)) R 34 := by
  intro z
  let a := z / (2*(q:ℤ))
  have v : z%(2*(q:ℤ))+2*(q:ℤ)*a=z := Int.emod_add_mul_ediv _ _
  have l := Int.emod_nonneg z (show 2*(q:ℤ) ≠ 0 by omega)
  have u := Int.emod_lt_of_pos z (show 0 < 2*(q:ℤ) by omega)
  refine ⟨(List.range 34).map (fun i : ℕ => parab q (a+i)),by simp,?_⟩
  intro b hb low high
  obtain ⟨i,_,_,rfl⟩ := core_mem.mp hb
  unfold parab at low high
  have l₁ := Int.emod_nonneg (i*i) (show (q:ℤ) ≠ 0 by omega)
  have u₁ := Int.emod_lt_of_pos (i*i) hq
  have ai : a ≤ i := by
    by_contra bad
    have := Int.mul_le_mul_of_nonneg_left (show i+1 ≤ a by omega)
      (show 0 ≤ 2*(q:ℤ) by omega)
    rw [Int.mul_add,Int.mul_one] at this
    omega
  have ia : i < a+34 := by
    by_contra bad
    have := Int.mul_le_mul_of_nonneg_left (show a+34 ≤ i by omega)
      (show 0 ≤ 2*(q:ℤ) by omega)
    rw [Int.mul_add] at this
    omega
  exact List.mem_map.mpr ⟨(i-a).toNat,List.mem_range.mpr (by omega),by
    rw [show a+((i-a).toNat:ℤ)=i by omega]⟩


theorem core_bracket (hq : 0 < (q:ℤ)) (hm : 1 ≤ m)
    (lo : 0 ≤ x) (hi : x ≤ lastPar q m) :
    ∃ a b, marks (corePar q m) a ∧ marks (corePar q m) b ∧
         a ≤ x ∧ x ≤ b ∧ b-a ≤ 3*(q:ℤ) := by
  have h : x ≤ parab q ((m-1:ℕ):ℤ) := by
    rw [show ((m-1:ℕ):ℤ)=(m:ℤ)-1 by omega]
    exact hi
  obtain ⟨i,j,il,iu,jl,ju,a,b,c⟩ := bracket hq (m-1) lo h
  exact ⟨_,_,core_mem.mpr ⟨i,il,by omega,rfl⟩,core_mem.mpr ⟨j,jl,by omega,rfl⟩,a,b,c⟩

theorem core_simple (hq : Nat.Prime q) (hm : 100 ≤ m) (size : m ≤ q) :
    (corePar q m).Nodup ∧ Sidon (marks (corePar q m)) ∧
    Within (marks (corePar q m)) (lastPar q m) := by
  have pos : 0 < (q:ℤ) := by omega
  refine ⟨nodup_image List.nodup_range ?_,?_,?_⟩
  · intro i _ j _ eq
    change parab q i = parab q j at eq
    rcases Nat.lt_trichotomy i j with ij|ij|ij
    · have := parab_lt (i:=i) (j:=j) pos (by omega)
      omega
    · exact ij
    · have := parab_lt (i:=j) (j:=i) pos (by omega)
      omega
  · intro x y u v hx hy hu hv e
    obtain ⟨i,il,iu,rfl⟩ := core_mem.mp hx
    obtain ⟨j,jl,ju,rfl⟩ := core_mem.mp hy
    obtain ⟨k,kl,ku,rfl⟩ := core_mem.mp hu
    obtain ⟨l,ll,lu,rfl⟩ := core_mem.mp hv
    rcases parab_pair hq (by omega) (by omega) (by omega) (by omega) (by omega) e with
      ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact Or.inl ⟨rfl,rfl⟩
    · exact Or.inr ⟨rfl,rfl⟩
  · intro x hx
    obtain ⟨i,il,iu,rfl⟩ := core_mem.mp hx
    constructor
    · by_cases z : i=0
      · simp [z,parab]
      have := parab_lt (i:=0) (j:=i) pos (by omega)
      rw [show parab q 0=0 by simp [parab]] at this
      omega
    · unfold lastPar
      by_cases z : i=(m:ℤ)-1
      · rw [z]
      · exact le_of_lt (parab_lt pos (by omega))

/-- Take m=n-2s with s=ceil(sqrt n), then choose primes by Bertrand.
    No external Sidon family is assumed. -/
theorem square_root_gap (hp : Nat.Prime p) (hq : Nat.Prime q)
    (sm : 4 ≤ s) (mm : 100 ≤ m) (ps : 2*s ≤ p) (sp : p ≤ 4*s)
    (mq : m ≤ q) (qm : q ≤ 2*m)
    (ms : (m:ℤ) ≤ (s:ℤ)*s) (sn : (s:ℤ)*s ≤ 2*(m:ℤ)) :
    ∃ A : List ℤ, A.Nodup ∧ A.length = m+2*s ∧ Sidon (marks A) ∧
       MaxGap (sumAt (marks A)) (75000*(s:ℤ)) := by
  have pos : 0 < (q:ℤ) := by omega
  have low := Int.mul_le_mul_of_nonneg_right (show 2*(s:ℤ) ≤ p by omega)
    (show 0 ≤ (s:ℤ)-1 by omega)
  rw [Int.mul_sub,Int.mul_sub,Int.mul_one,Int.mul_one,Int.mul_assoc] at low
  have high := Int.mul_le_mul_of_nonneg_right (show (p:ℤ) ≤ 4*(s:ℤ) by omega)
    (show 0 ≤ (s:ℤ) by omega)
  rw [Int.mul_assoc] at high
  have md := Int.mul_le_mul_of_nonneg_left (show (99:ℤ) ≤ (m:ℤ)-1 by omega)
    (show 0 ≤ 2*(q:ℤ) by omega)
  have s4 := Int.mul_le_mul_of_nonneg_left (show (4:ℤ) ≤ s by omega)
    (show 0 ≤ (s:ℤ) by omega)
  have U : 3*(q:ℤ) ≤ 4*(p:ℤ)*(s-1) := by
    rw [Int.mul_assoc,Int.mul_sub (p:ℤ),Int.mul_one]
    omega
  have V : 2*(4*(p:ℤ)*s) ≤ 64*(q:ℤ) := by rw [Int.mul_assoc 4]; omega
  have W : 4*(4*(p:ℤ)*s) < lastPar q m := by
    unfold lastPar parab
    have := Int.emod_nonneg (((m:ℤ)-1)*((m:ℤ)-1)) (show (q:ℤ) ≠ 0 by omega)
    rw [Int.mul_assoc 4 (p:ℤ)]
    omega
  obtain ⟨hn,sh,wh⟩ := core_simple hq mm mq
  have left : BelowMesh (marks (corePar q m)) (lastPar q m) (4*(p:ℤ)*(s-1)) := by
    intro z zl zu
    obtain ⟨a,b,ha,_,l,u,d⟩ := core_bracket pos (by omega) zl zu
    exact ⟨a,ha,l,by omega⟩
  have right : BelowMesh (Reflected (marks (corePar q m)) (lastPar q m))
      (lastPar q m) (4*(p:ℤ)*(s-1)) := by
    intro z zl zu
    obtain ⟨a,b,_,hb,l,u,d⟩ := core_bracket pos (show 1 ≤ m by omega)
      (show 0 ≤ lastPar q m-z by omega) (by omega)
    refine ⟨lastPar q m-b,?_,by omega,by omega⟩
    unfold Reflected
    rw [show lastPar q m-(lastPar q m-b)=b by omega]
    exact hb
  obtain ⟨A,nd,len,sid,gap⟩ := packet_extension (s:=s) hp (by omega) (by omega)
    W hn sh wh (core_cap pos m V) left right
  simp only [corePar,List.length_map,List.length_range] at len
  refine ⟨A,nd,len,sid,?_⟩
  intro x y hx hy xy no
  have := gap x y hx hy xy no
  norm_num at this
  omega

end Erdos.P153
