module
public import Erdos.P749Hardy
public import Mathlib.Data.Int.Interval

/-! Simultaneous projection bound. A thick sequence is given through arbitrarily large witnesses. -/
@[expose] public section
noncomputable section
namespace Erdos.P749
open Finset Erdos.P749Hardy

def residue (q : ℕ) (x : ℤ) : ℕ := (x % (q:ℤ)).toNat

def box (N : ℕ) : Finset ℤ := (Icc (-(N:ℤ)) N).erase 0

theorem volume (N : ℕ) : (box N).card = 2*N := by
  unfold box
  rw [card_erase_of_mem (mem_Icc.mpr (by omega)), Int.card_Icc]
  omega

theorem size {N q i : ℕ} (hi : i+1 ≤ q) :
    (((box N ∩ (box (N/q)).image (fun z => (q:ℤ)*z)).card : ℝ) * (i+1)) ≤
    2 * (N:ℝ) := by
  have hc : (box N ∩ (box (N/q)).image (fun z => (q:ℤ)*z)).card ≤ (box (N/q)).card :=
    (card_le_card inter_subset_right).trans card_image_le
  rw [volume] at hc
  have hh := (Nat.mul_le_mul hc hi).trans_eq (Nat.mul_assoc 2 (N/q) q)
  rw [Nat.mul_comm (N/q) q] at hh
  exact_mod_cast hh.trans (Nat.mul_le_mul_left 2 (Nat.mul_div_le N q))

theorem within {N q : ℕ} (hp : 0 < q) {x y : ℤ} (hx : 0 ≤ x ∧ x ≤ N)
    (hy : 0 ≤ y ∧ y ≤ N) (he : residue q x = residue q y) (hn : x ≠ y) :
    x-y ∈ box N ∩ (box (N/q)).image (fun z => (q:ℤ)*z) := by
  have hp' : (0:ℤ)<q := by omega
  have h : x % (q:ℤ) = y % (q:ℤ) := by
    unfold residue at he
    have u := Int.emod_nonneg x hp'.ne'
    have v := Int.emod_nonneg y hp'.ne'
    omega
  let z := x/q-y/q
  have hz : (q:ℤ)*z = x-y := by
    unfold z
    rw [mul_sub]
    linarith [Int.emod_add_mul_ediv x q,Int.emod_add_mul_ediv y q]
  refine mem_inter.mpr ⟨mem_erase.mpr ⟨by omega,mem_Icc.mpr (by omega)⟩,
    mem_image.mpr ⟨z,?_,hz⟩⟩
  have ht : (N:ℤ)< (q:ℤ) * ((N/q:ℕ)+1) := by exact_mod_cast Nat.lt_mul_div_succ N hp
  refine mem_erase.mpr ⟨?_,mem_Icc.mpr ⟨?_,?_⟩⟩
  · intro ho
    rw [ho,mul_zero] at hz
    omega
  · by_contra! lt
    have hd := mul_le_mul_of_nonneg_left (show ((N/q:ℕ):ℤ)+1 ≤ -z by omega) hp'.le
    rw [mul_neg] at hd
    omega
  · by_contra! lt
    have hd := mul_le_mul_of_nonneg_left (show ((N/q:ℕ):ℤ)+1 ≤ z by omega) hp'.le
    omega

theorem occupation {N g n : ℕ} {B : Finset ℤ} (h : bounded B g)
    (hB : ∀ x ∈ B, 0 ≤ x ∧ x ≤ N)
    (q : ℕ → ℕ) (Y : ℕ → Finset ℕ)
    (hq : ∀ i ∈ range n, i+1 ≤ q i)
    (hy : ∀ i ∈ range n, 0 < (Y i).card)
    (hm : ∀ i ∈ range n, ∀ x ∈ B, residue (q i) x ∈ Y i) :
    ∑ i ∈ range n, (max 0 ((B.card:ℝ)^2 / (Y i).card - B.card))^2 ≤
    8 * N * ((g:ℝ)-1)* (B.card:ℝ)^2 := by
  let U := fun i => box N ∩ (box (N/q i)).image (fun z => (q i:ℤ)*z)
  have h0 : 0 ∉ box N := notMem_erase _ _
  have hd : ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x-y ∈ box N := by
    intro x hx y hy ne
    have := hB x hx
    have := hB y hy
    exact mem_erase.mpr ⟨by omega,mem_Icc.mpr (by omega)⟩
  have e := covers (n := n) h h0 hd 0 (Or.inl rfl) (2 * N) (by positivity)
    U Y (fun i => residue (q i)) (fun _ _ => inter_subset_left)
    (fun i hi => size (hq i hi)) hy (fun i hi x hx => hm i hi x hx)
    (fun i hi _ hx _ hy => within (by have := hq i hi; omega) (hB _ hx) (hB _ hy))
  simp only [zero_mul,zero_div,sub_zero,add_zero] at e
  exact e.trans_eq (by ring)

theorem error (x y : ℝ) (hx : 0 ≤ x) (hy : 1 ≤ y) :
    x^4 * (1/y)^2 ≤ (max 0 (x^2/y-x))^2 + 2*x^3 := by
  let u := x^2/y
  have hu : x^4 * (1/y)^2 = u^2 := by
    unfold u
    have hh : 0 < y := by linarith
    field_simp
  have h1 : u ≤ x^2 := div_le_self (sq_nonneg _) hy
  rw [hu]
  change u^2 ≤ (max 0 (u-x))^2 + 2*x^3
  rcases le_total 0 (u-x) with h | h
  · rw [max_eq_right h]
    nlinarith [mul_le_mul_of_nonneg_left h1 hx]
  rw [max_eq_left h]
  have h2 : 0 ≤ u := div_nonneg (sq_nonneg _) (by linarith)
  nlinarith [mul_le_mul_of_nonneg_left h1 hx,
    mul_le_mul_of_nonneg_right (show u ≤ x by linarith) h2, pow_nonneg hx 3]

/-- Arbitrarily large finite portions of the sequence with root-scale cardinality.
For a positive limsup of M_N²/N one can use any strictly smaller positive L. -/
def Thick (A : Set ℤ) (g : ℕ) (L : ℝ) : Prop :=
  ∀ H : ℝ, ∃ N : ℕ, ∃ B : Finset ℤ, H < B.card ∧
    (∀ x ∈ B, x ∈ A ∧ 0 ≤ x ∧ x ≤ N) ∧ bounded B g ∧ L*N ≤ (B.card:ℝ)^2

/-- A bound independent of the number of moduli. No divisibility chain is needed. -/
theorem simultaneous {A : Set ℤ} {g n : ℕ} {L : ℝ}
    (hg : 1 ≤ g) (hL : 0 < L) (th : Thick A g L)
    (q : ℕ → ℕ) (Y : ℕ → Finset ℕ)
    (hq : ∀ i ∈ range n, i+1 ≤ q i)
    (hy : ∀ i ∈ range n, 0 < (Y i).card)
    (hm : ∀ i ∈ range n, ∀ x ∈ A, residue (q i) x ∈ Y i) :
    L * ∑ i ∈ range n, (1/((Y i).card:ℝ))^2 ≤ 8 * ((g:ℝ)-1) := by
  let S := ∑ i ∈ range n, (1/((Y i).card:ℝ))^2
  let u := L*S-8*((g:ℝ)-1)
  by_contra! h
  have hu : 0 < u := sub_pos.mpr h
  obtain ⟨N,B,hbig,hB,hc,hN⟩ := th (L * (n:ℝ) * 2 / u)
  let M := (B.card:ℝ)
  have hM : 0 < M := lt_of_le_of_lt (by positivity) hbig
  have hG : (0:ℝ) ≤ g-1 := by
    have : (1:ℝ) ≤ g := by exact_mod_cast hg
    linarith
  have hp := occupation hc (fun x hx => (hB x hx).2) q Y hq hy
    (fun i hi x hx => hm i hi x (hB x hx).1)
  have he : M^4 * S ≤ 8*N*((g:ℝ)-1)*M^2 + n*(2*M^3) := by
    have H := sum_le_sum (s := range n) (fun i hi =>
      error M ((Y i).card : ℝ) hM.le (by exact_mod_cast hy i hi))
    rw [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,← mul_sum] at H
    exact H.trans (add_le_add_left hp _)
  have hs : L * (M^4*S) ≤ 8*((g:ℝ)-1)*M^4 + L*(n*(2*M^3)) := by
    refine (mul_le_mul_of_nonneg_left he hL.le).trans ?_
    rw [mul_add]
    apply add_le_add_left
    calc
      _ = (L*N) * (8*((g:ℝ)-1)*M^2) := by ring
      _ ≤ M^2 * (8*((g:ℝ)-1)*M^2) := mul_le_mul_of_nonneg_right hN (by positivity)
      _ = _ := by ring
  have hb : L * (n:ℝ) * 2 < M * u := (div_lt_iff₀ hu).mp hbig
  have ht := mul_lt_mul_of_pos_right hb (pow_pos hM 3)
  unfold u at ht
  linarith

end Erdos.P749
