module
public import Erdos.P153Shift

@[expose] public section
/-! Divergence near the minimum possible diameter. The argument uses
sliding translates by the first h integers. The extra weight on the left
part of the support detects an excess of marks in a short interval. -/
namespace Erdos.P153
open Finset

theorem diameter_lower {A : Finset ℕ} {D : ℕ} (ha : NatSidon A) (hb : Based A D)
    (hn : 2 ≤ A.card) : A.card^2 ≤ 4*D := by
  have hs : sums A ⊆ range (2*D+1) :=
    fun s h => mem_range.mpr (Nat.lt_succ_of_le ((sums_based hb).2.2 s h))
  have hh := card_le_card hs
  rw [card_range] at hh
  have he := sums_card ha
  rw [Nat.mul_add, Nat.mul_one, ← sq] at he
  omega

theorem short_cost {A : Finset ℕ} {D K t m : ℕ} (ha : NatSidon A) (hb : Based A D)
    (hn : 2 ≤ A.card) (hm : 0 < m) (h₁ : A.card ≤ m^2)
    (h₂ : 2 * 2^t * m ≤ A.card) (hd : D ≤ A.card^2 + A.card*m) (hk : 100*K ≤ t) :
    Paid A D K := by
  have hw : 2^t * (A.card*m) ≤ 2*D := by
    have he := le_trans (Nat.mul_le_mul_left A.card h₂) (show A.card*A.card ≤ 4*D by
      rw [←sq]; exact diameter_lower ha hb hn)
    rw [show A.card*(2*2^t*m) = 2*(2^t*(A.card*m)) by ring] at he
    omega
  have hl : 0 < A.card*m := Nat.mul_pos (by omega) hm
  apply shifts_cost (B:=range (D+A.card*m)) (H:=range (A.card*m)) (s:=0) ha hb
    _ _ _ _ _ hl hw hk
  · intro a h i hi
    have := hb.2.2 _ h
    rw [mem_range] at hi ⊢
    omega
  · intro h hh
    rw [mem_range] at hh
    omega
  · rw [card_range]
    omega
  · rw [card_range]
    calc
      _ = A.card^2 * A.card := by ring
      _ ≤ A.card^2 * m^2 := Nat.mul_le_mul_left _ h₁
      _ = _ := by ring
  · rw [card_range]
    exact hl

private theorem scale_choice {n D d : ℕ} (hd : 0 < d) (hn : 2*d*d ≤ n)
    (hb : 2*d * (D-n^2) ≤ n^2) :
    2 ≤ n ∧ 0 < n/d ∧ n ≤ (n/d)^2 ∧ d*(n/d) ≤ n ∧ D ≤ n^2+n*(n/d) := by
  let m := n/d
  have hm : 2*d ≤ m := (Nat.le_div_iff_mul_le hd).mpr hn
  have hu : n < d*(m+1) := Nat.lt_mul_div_succ n hd
  have hl : d*m ≤ n := Nat.mul_div_le n d
  have ho : 2 ≤ n := le_trans (by omega : 2 ≤ m) (le_trans (Nat.le_mul_of_pos_left m hd) hl)
  refine ⟨ho, by change 0 < m; omega, ?_, hl, ?_⟩
  · have h := Nat.mul_le_mul_left d (show m+1 ≤ 2*m by omega)
    have h' := Nat.mul_le_mul_right m hm
    rw [show d*(2*m) = 2*d*m by ring] at h
    rw [sq]
    exact le_trans (Nat.le_of_lt hu) (le_trans h h')
  · have h : n ≤ 2*d*m := by
      rw [show 2*d*m=d*(2*m) by ring]
      exact le_trans (Nat.le_of_lt hu) (Nat.mul_le_mul_left d (by omega))
    have hs : D-n^2 ≤ n*m := by
      apply Nat.le_of_mul_le_mul_left _ (show 0 < 2*d by omega)
      apply le_trans hb
      rw [sq,show 2*d*(n*m)= n*(2*d*m) by ring]
      exact Nat.mul_le_mul_left _ h
    change D ≤ n^2+n*m
    omega

/-- If the positive relative excess of the diameter over n² tends to zero,
the mean square gap tends to infinity. All thresholds are explicit. -/
theorem near_minimum {A : Finset ℕ} {D K : ℕ} (ha : NatSidon A) (hb : Based A D)
    (hn : 2*(2*2^(100*K))*(2*2^(100*K)) ≤ A.card)
    (hd : 2*(2*2^(100*K)) * (D-A.card^2) ≤ A.card^2) :
    Paid A D K := by
  obtain ⟨h₀,hm,h₁,h₂,h₃⟩ := scale_choice
    (Nat.mul_pos (by decide) (Nat.pow_pos (by decide))) hn hd
  exact short_cost ha hb h₀ hm h₁ h₂ h₃ (Nat.le_refl _)


def factor153 (K : ℕ) := 2*2^(100*K)

/-- No assumption about the distribution or diameter of the shifts H.
The set B can be any cover of A+H. -/
theorem translated_cost {A H B : Finset ℕ} {D K d : ℕ}
    (ha : NatSidon A) (hb : Based A D) (hc : CoversShifts A H B)
    (e : d = factor153 K)
    (hn : 2*d*d ≤ A.card)
    (hh : 2*(A.card + (4*(K+1)*d)*(2*d*A.card)) < H.card)
    (hv : 2*d * (B.card-A.card^2) ≤ A.card^2) :
    Paid A D K := by
  by_cases hd : (K+1)*A.card^2 ≤ D
  · exact large_diameter hb hd
  have hdp : 0 < d := by
    rw [e,factor153]
    exact Nat.mul_pos (by decide) (Nat.pow_pos (by decide))
  obtain ⟨h₀,hm,_,h₂,h₃⟩ := scale_choice hdp hn hv
  let m := A.card/d
  let u := A.card*m
  have hu : 0 < u := Nat.mul_pos (by omega) hm
  have upper : d*u ≤ A.card^2 := by
    rw [show d*u=A.card*(d*m) by unfold u; ring,sq]
    exact Nat.mul_le_mul_left _ h₂
  have lower : A.card^2 ≤ 2*d*u := by
    have hl : A.card ≤ 2*d*m := by
      have hv' := Nat.lt_mul_div_succ A.card hdp
      rw [show 2*d*m = d*(2*m) by ring]
      exact le_trans (Nat.le_of_lt hv') (Nat.mul_le_mul_left _ (by unfold m; omega))
    rw [show 2*d*u=A.card*(2*d*m) by unfold u; ring,sq]
    exact Nat.mul_le_mul_left _ hl
  have hw : 2^(100*K)*u ≤ 2*D := by
    have h := le_trans upper (diameter_lower ha hb h₀)
    rw [e,factor153,mul_assoc] at h
    omega
  have hvol : B.card ≤ A.card^2 + u := h₃
  have hvol' : B.card ≤ 2*A.card^2 := by
    have := le_trans (Nat.le_mul_of_pos_left u hdp) upper
    omega
  have hlong : 2*D < 4*(K+1)*d*u := by
    have h := Nat.mul_le_mul_left (2*(K+1)) lower
    rw [show 2*(K+1)*(2*d*u)=4*(K+1)*d*u by ring,
      show 2*(K+1)*A.card^2=2*((K+1)*A.card^2) by ring] at h
    omega
  obtain ⟨s,hs⟩ := concentrated ha hb hc hvol' hlong hh
  let H' := H ∩ strip s (s+u)
  have hc' : CoversShifts A H' B := fun a h b k => hc _ h _ (mem_inter.mp k).1
  have hsize : A.card^3 ≤ H'.card*u := by
    calc
      _ = A.card*A.card^2 := by ring
      _ ≤ A.card*(2*d*u) := Nat.mul_le_mul_left _ lower
      _ = 2*d*A.card*u := by ring
      _ ≤ H'.card*u := Nat.mul_le_mul_right _ (Nat.le_of_lt hs)
  exact shifts_cost ha hb hc' (s:=s) (fun _ h => mem_strip.mp (mem_inter.mp h).2)
    (by omega) hsize (Nat.lt_of_le_of_lt (Nat.zero_le _) hs) hu hw (Nat.le_refl _)

end Erdos.P153
