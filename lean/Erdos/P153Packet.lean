module
public import Erdos.P153Mesh
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Tactic.Ring

@[expose] public section
/-! The two small, interleaved packets are translates of the even
and odd rows of a single parabola. -/
namespace Erdos.P153
variable {p : ℕ} {i j k l m r x : ℤ}

def parab (p : ℕ) (i : ℤ) := 2*(p:ℤ)*i + i*i%(p:ℤ)

theorem int_factor {a b : ℤ} (hp : Nat.Prime p) (h : (p:ℤ) ∣ a*b) :
    (p:ℤ) ∣ a ∨ (p:ℤ) ∣ b := by
  rw [Int.natCast_dvd,Int.natAbs_mul] at h
  rw [Int.natCast_dvd, Int.natCast_dvd]
  exact hp.dvd_or_dvd h

theorem int_factor_lt {a : ℤ} (h : (p:ℤ) ∣ a) (l : -(p:ℤ) < a) (u : a < p) :
    a = 0 := by
  by_contra bad
  have := Nat.le_of_dvd (Int.natAbs_pos.mpr bad) (Int.natCast_dvd.mp h)
  omega

theorem parab_lt (hp : 0 < (p:ℤ)) (h : i < j) : parab p i < parab p j := by
  exact tag_order (P:=2*(p:ℤ)) (by omega) h
    (show i*i%(p:ℤ) < 2*(p:ℤ) by have := Int.emod_lt_of_pos (i*i) hp; omega)
    (Int.emod_nonneg _ (by omega))

theorem parab_pair (hp : Nat.Prime p) (odd : 2 < (p:ℤ))
    (hi : 0 ≤ i ∧ i < p) (_hj : 0 ≤ j ∧ j < p)
    (hk : 0 ≤ k ∧ k < p) (hl : 0 ≤ l ∧ l < p)
    (eq : parab p i + parab p j = parab p k + parab p l) :
    (i=k ∧ j=l) ∨ (i=l ∧ j=k) := by
  have pos : 0 < (p:ℤ) := by omega
  have small (x y : ℤ) : 0 ≤ x%(p:ℤ)+y%(p:ℤ) ∧ x%(p:ℤ)+y%(p:ℤ) < 2*(p:ℤ) := by
    have := Int.emod_nonneg x (show (p:ℤ) ≠ 0 by omega)
    have := Int.emod_nonneg y (show (p:ℤ) ≠ 0 by omega)
    have := Int.emod_lt_of_pos x pos
    have := Int.emod_lt_of_pos y pos
    omega
  obtain ⟨s,t⟩ := noCarry (P:=2*(p:ℤ)) (a:=i+j) (b:=k+l)
    (by omega) (small (i*i) (j*j)) (small (k*k) (l*l)) (by
      unfold parab at eq
      rw [Int.mul_add,Int.mul_add (2*(p:ℤ)) k]
      omega)
  have div : (p:ℤ) ∣ i*i+j*j-(k*k+l*l) := by
    refine ⟨(i*i/(p:ℤ)+j*j/(p:ℤ))-(k*k/(p:ℤ)+l*l/(p:ℤ)),?_⟩
    rw [Int.mul_sub,Int.mul_add,Int.mul_add]
    have := Int.emod_add_mul_ediv (i*i) (p:ℤ)
    have := Int.emod_add_mul_ediv (j*j) (p:ℤ)
    have := Int.emod_add_mul_ediv (k*k) (p:ℤ)
    have := Int.emod_add_mul_ediv (l*l) (p:ℤ)
    omega
  have fac : i*i+j*j-(k*k+l*l) = 2*((i-k)*(i-l)) := by
    rw [show j=k+l-i by omega]
    ring
  rw [fac] at div
  rcases int_factor hp div with a|a
  · have := int_factor_lt a (by omega) odd
    omega
  rcases int_factor hp a with b|b
  · have := int_factor_lt b (by omega) (by omega)
    omega
  · have := int_factor_lt b (by omega) (by omega)
    omega


def packetMark (p : ℕ) (r i : ℤ) := parab p (2*i+r) - parab p r

def packet (p : ℕ) (m r x : ℤ) := ∃ i, (0 ≤ i ∧ i < m) ∧ x = packetMark p r i

theorem packet_sidon (hp : Nat.Prime p) (odd : 2 < (p:ℤ))
    (size : 2*m ≤ (p:ℤ)) (hr : 0 ≤ r ∧ r ≤ 1) : Sidon (packet p m r) := by
  rintro _ _ _ _ ⟨i,hi,rfl⟩ ⟨j,hj,rfl⟩ ⟨k,hk,rfl⟩ ⟨l,hl,rfl⟩ eq
  unfold packetMark at eq
  have h := parab_pair (i:=2*i+r) (j:=2*j+r) (k:=2*k+r) (l:=2*l+r)
    hp odd (by omega) (by omega) (by omega) (by omega) (by omega)
  rcases h with ⟨e,f⟩|⟨e,f⟩
  · left
    rw [show i=k by omega,show j=l by omega]
    exact ⟨rfl,rfl⟩
  · right
    rw [show i=l by omega,show j=k by omega]
    exact ⟨rfl,rfl⟩

theorem packets_apart (hp : Nat.Prime p) (odd : 2 < (p:ℤ))
    (size : 2*m ≤ (p:ℤ)) : Apart (packet p m 0) (packet p m 1) := by
  rintro _ _ _ _ ⟨i,hi,rfl⟩ ⟨j,hj,rfl⟩ ⟨k,hk,rfl⟩ ⟨l,hl,rfl⟩ eq
  unfold packetMark at eq
  have h := parab_pair (i:=2*i+0) (j:=2*l+1) (k:=2*j+0) (l:=2*k+1)
    hp odd (by omega) (by omega) (by omega) (by omega) (by omega)
  rw [show i=j by omega]

theorem packet_spread (hp : 0 < (p:ℤ)) (r i : ℤ) :
    4*(p:ℤ)*i-(p:ℤ) < packetMark p r i ∧ packetMark p r i < 4*(p:ℤ)*i+p := by
  have eq : 2*(p:ℤ)*(2*i+r) = 4*(p:ℤ)*i+2*(p:ℤ)*r := by ring
  have both (z : ℤ) := And.intro (Int.emod_nonneg (z*z) (show (p:ℤ) ≠ 0 by omega))
    (Int.emod_lt_of_pos (z*z) hp)
  have := both r
  have := both (2*i+r)
  unfold packetMark parab
  omega

theorem packet_within (hp : 0 < (p:ℤ)) (m r : ℤ) :
    Within (packet p m r) (4*(p:ℤ)*m) := by
  rintro _ ⟨i,hi,rfl⟩
  constructor
  · by_cases h : i=0
    · simp [packetMark,h]
    · have := parab_lt (i:=r) (j:=2*i+r) hp (by omega)
      unfold packetMark
      omega
  · have h := Int.mul_le_mul_of_nonneg_left (show i+1 ≤ m by omega)
      (show 0 ≤ 4*(p:ℤ) by omega)
    rw [Int.mul_add,Int.mul_one] at h
    have := packet_spread hp r i
    omega

theorem packet_mesh (hp : 0 < (p:ℤ)) (hm : 1 < m) (r : ℤ) :
    BelowMesh (packet p m r) (4*(p:ℤ)*(m-1)) (9*(p:ℤ)) := by
  intro z zl zu
  let q := z / (4*(p:ℤ))
  have lt := Int.emod_lt_of_pos z (show 0 < 4*(p:ℤ) by omega)
  have eq : z%(4*(p:ℤ))+4*(p:ℤ)*q=z := Int.emod_add_mul_ediv _ _
  have nz := Int.emod_nonneg z (show 4*(p:ℤ) ≠ 0 by omega)
  by_cases small : q ≤ 1
  · have h := Int.mul_le_mul_of_nonneg_left small (show 0 ≤ 4*(p:ℤ) by omega)
    rw [Int.mul_one] at h
    exact ⟨0,⟨0,⟨by omega,by omega⟩,by simp [packetMark]⟩,zl,by omega⟩
  · have top : q < m := by
      by_contra bad
      have h := Int.mul_le_mul_of_nonneg_left (show m ≤ q by omega)
        (show 0 ≤ 4*(p:ℤ) by omega)
      rw [Int.mul_sub,Int.mul_one] at zu
      omega
    have s := packet_spread hp r (q-1)
    rw [Int.mul_sub,Int.mul_one] at s
    exact ⟨_,⟨q-1,⟨by omega,by omega⟩,rfl⟩,by omega,by omega⟩


theorem packet_inj (hp : 0 < (p:ℤ)) (eq : packetMark p r i = packetMark p r j) :
    i=j := by
  unfold packetMark at eq
  rcases Int.lt_trichotomy i j with ij|ij|ij
  · have := parab_lt (i:=2*i+r) (j:=2*j+r) hp (by omega)
    omega
  · exact ij
  · have := parab_lt (i:=2*j+r) (j:=2*i+r) hp (by omega)
    omega

def twinList (p s : ℕ) (W : ℤ) :=
  (List.range s).map (fun i : ℕ => packetMark p 0 i) ++
    (List.range s).map (fun i : ℕ => W - packetMark p 1 i)

theorem twin_spec {s : ℕ} {W : ℤ} (x : ℤ) :
    x ∈ twinList p s W ↔ Tips (packet p s 0) (packet p s 1) W x := by
  unfold twinList Tips
  rw [List.mem_append]
  constructor
  · rintro (a|a)
    · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp a
      have := List.mem_range.mp hi
      exact Or.inl ⟨i,⟨by omega,by omega⟩,rfl⟩
    · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp a
      have := List.mem_range.mp hi
      exact Or.inr ⟨i,⟨by omega,by omega⟩,by omega⟩
  · rintro (⟨i,hi,e⟩|⟨i,hi,e⟩)
    · left
      refine List.mem_map.mpr ⟨i.toNat,List.mem_range.mpr (by omega),?_⟩
      rw [Int.toNat_of_nonneg hi.1]
      exact e.symm
    · right
      refine List.mem_map.mpr ⟨i.toNat,List.mem_range.mpr (by omega),?_⟩
      rw [Int.toNat_of_nonneg hi.1]
      omega

theorem twin_distinct {s : ℕ} {W : ℤ}
    (hp : 0 < (p:ℤ)) (hw : 4*(4*(p:ℤ)*s) < W) : (twinList p s W).Nodup := by
  refine List.nodup_append.mpr ⟨nodup_image List.nodup_range ?_,
    nodup_image List.nodup_range ?_,?_⟩
  · intro i _ j _ eq
    have := packet_inj (r:=0) (i:=i) (j:=j) hp eq
    omega
  · intro i _ j _ eq
    have := packet_inj (r:=1) (i:=i) (j:=j) hp (by omega)
    omega
  · intro x hx y hy eq
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hy
    have im := List.mem_range.mp hi
    have jm := List.mem_range.mp hj
    have iw := packet_within hp s 0 _ ⟨i,⟨by omega,by omega⟩,rfl⟩
    have jw := packet_within hp s 1 _ ⟨j,⟨by omega,by omega⟩,rfl⟩
    have pos := Int.mul_nonneg (show 0 ≤ 4*(p:ℤ) by omega) (show 0 ≤ (s:ℤ) by omega)
    omega

theorem packet_extension {h : List ℤ} {s d : ℕ} {W : ℤ}
    (hp : Nat.Prime p) (hs : 2 ≤ s) (size : 2*(s:ℤ) ≤ p)
    (hw : 4*(4*(p:ℤ)*s) < W)
    (hn : h.Nodup) (sh : Sidon (marks h)) (wh : Within (marks h) W)
    (cap : LocalCap (marks h) (2*(4*(p:ℤ)*s)) d)
    (left : BelowMesh (marks h) W (4*(p:ℤ)*(s-1)))
    (right : BelowMesh (Reflected (marks h) W) W (4*(p:ℤ)*(s-1))) :
    ∃ A : List ℤ, A.Nodup ∧ A.length = h.length + 2*s ∧ Sidon (marks A) ∧
       MaxGap (sumAt (marks A)) (10*(((3*d : Nat) : ℤ)+1)*(18*(p:ℤ)+2)) := by
  have pos : 0 < (p:ℤ) := by omega
  have odd : 2 < (p:ℤ) := by omega
  obtain ⟨A,nd,len,sid,gap⟩ := interlaced hn (twin_distinct pos hw) sh
    (packet_sidon (r:=0) hp odd size (by omega))
    (packet_sidon (r:=1) hp odd size (by omega))
    (packets_apart hp odd size) wh (packet_within pos s 0) (packet_within pos s 1)
    hw twin_spec cap left right (packet_mesh pos (by omega) 0)
    (packet_mesh pos (by omega) 1) (by omega)
  simp only [twinList,List.length_append,List.length_map,List.length_range] at len
  rw [show 18*(p:ℤ)+2=2*(9*(p:ℤ))+2 by omega]
  exact ⟨A,nd,by omega,sid,gap⟩

end Erdos.P153
