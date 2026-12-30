module
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Tactic.Ring

@[expose] public section

namespace Erdos.P84
open Finset

def placements (q : ℕ) : Finset (Finset ℕ) :=
  ((range q).powerset).filter fun S => 0 ∈ S ∧ ∀ a ∈ S, a + 1 ∉ S


def lastTwo (q : ℕ) (S : Finset ℕ) : ℕ :=
  if q ∈ S then 1 else if q+1 ∈ S then 2 else 0

theorem placements_step (q : ℕ) (hq : 0 < q) :
    (placements (q+2)).card ≤ (placements q).card * 3 := by
  rw [← card_range 3, ← card_product]
  apply card_le_card_of_injOn (fun S => (S ∩ range q,lastTwo q S))
  · intro S h
    obtain ⟨_,hs,hn⟩ := mem_filter.mp h
    apply mem_product.mpr
    refine ⟨mem_filter.mpr ⟨mem_powerset.mpr inter_subset_right,mem_inter.mpr ⟨hs,mem_range.mpr hq⟩,?_⟩,?_⟩
    · exact fun a ha hb => hn a (mem_inter.mp ha).1 (mem_inter.mp hb).1
    · apply mem_range.mpr
      simp only [lastTwo]
      split <;> first | omega | split <;> omega
  intro S hS T hT he
  obtain ⟨h1,h2⟩ := Prod.mk.injEq .. |>.mp he
  obtain ⟨hs,_,hs'⟩ := mem_filter.mp hS
  obtain ⟨ht,_,ht'⟩ := mem_filter.mp hT
  have hits (U : Finset ℕ) : q ∈ U ↔ lastTwo q U = 1 := by
    by_cases h : q ∈ U
    · simp [lastTwo,h]
    simp only [lastTwo,h,ite_false]
    split <;> decide
  have hq0 : q ∈ S ↔ q ∈ T := by rw [hits S,hits T,h2]
  have hq1 : q+1 ∈ S ↔ q+1 ∈ T := by
    by_cases h : q ∈ S
    · simp [hs' q h,ht' q (hq0.mp h)]
    have hn : q ∉ T := fun hh => h (hq0.mpr hh)
    have hits' (U : Finset ℕ) (hU : q ∉ U) : q+1 ∈ U ↔ lastTwo q U = 2 := by
      by_cases h' : q+1 ∈ U <;> simp [lastTwo,hU,h']
    rw [hits' S h,hits' T hn,h2]
  ext i
  by_cases h : i < q
  · have hi := congrArg (fun A => i ∈ A) h1
    simpa only [mem_inter,mem_range,h,and_true,eq_iff_iff] using hi
  by_cases h' : i < q+2
  · rcases (show i=q ∨ i=q+1 by omega) with rfl | rfl
    · exact hq0
    · exact hq1
  exact iff_of_false (fun hi => h' (mem_range.mp (mem_powerset.mp hs hi)))
    (fun hi => h' (mem_range.mp (mem_powerset.mp ht hi)))

theorem placements_square (q : ℕ) : (placements q).card ^ 2 ≤ 3^q := by
  cases q with
  | zero => decide +kernel
  | succ q =>
    induction q using Nat.twoStepInduction with
    | zero => decide +kernel
    | one => decide +kernel
    | more q ih _ =>
      calc
        _ ≤ ((placements (q+1)).card * 3)^2 :=
          Nat.pow_le_pow_left (placements_step (q+1) (by omega)) _
        _ = (placements (q+1)).card ^ 2 * 3^2 := by ring
        _ ≤ 3^(q+1) * 3^2 := Nat.mul_le_mul_right _ ih
        _ = _ := by ring


def choices : List ℕ → ℕ
  | [] => 1
  | q :: qs => (placements q).card * choices qs

theorem choices_bound (qs : List ℕ) : choices qs ^ 2 ≤ 3 ^ qs.sum := by
  induction qs with
  | nil => simp [choices]
  | cons q qs ih =>
    simp only [choices,List.sum_cons,Nat.pow_add,Nat.mul_pow]
    exact Nat.mul_le_mul (placements_square q) ih

theorem choices_saving (qs : List ℕ) : choices qs ^ 10 ≤ 2 ^ (8 * qs.sum) := by
  calc
    _ = (choices qs ^ 2)^5 := by rw [← Nat.pow_mul]
    _ ≤ (3 ^ qs.sum)^5 := Nat.pow_le_pow_left (choices_bound qs) _
    _ = (3 ^ 5)^qs.sum := by rw [← Nat.pow_mul,← Nat.pow_mul,Nat.mul_comm]
    _ ≤ (2 ^ 8)^qs.sum := Nat.pow_le_pow_left (by decide) _
    _ = _ := (Nat.pow_mul _ _ _).symm

/-- The two encodings, once the common exterior record and the main container
    have been fixed, force the total secondary cost to be small. -/
theorem concentration (qs : List ℕ) (R r m n f a e t u : ℕ)
    (hrec : 2^r ≤ R) (hr : n ≤ 2*r + u) (hsize : m + qs.sum ≤ n+t)
    (hfa : a ≤ f + e) (hfm : f ≤ m)
    (hbits : R ≤ 2^(m-f)) (hpos : R ≤ 2^a * choices qs) :
    qs.sum ≤ 5*(u+e+t) := by
  have h1 := (Nat.pow_le_pow_iff_right (a := 2) (by decide)).mp (hrec.trans hbits)
  have h2 : 2^(r*10) ≤ 2^(a*10 + 8*qs.sum) := calc
    _ = (2^r)^10 := Nat.pow_mul _ _ _
    _ ≤ (2^a * choices qs)^10 := Nat.pow_le_pow_left (hrec.trans hpos) _
    _ = (2^a)^10 * choices qs ^ 10 := Nat.mul_pow _ _ _
    _ ≤ (2^a)^10 * 2^(8*qs.sum) := Nat.mul_le_mul_left _ (choices_saving qs)
    _ = _ := by rw [← Nat.pow_mul,← Nat.pow_add]
  have h3 := (Nat.pow_le_pow_iff_right (a := 2) (by decide)).mp h2
  omega

end Erdos.P84
