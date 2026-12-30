module
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Tactic.Linarith
public import Mathlib.Data.Nat.Sqrt

/-! Weighted crossings for 357. Indices of terms start at zero, and P is a prefix sum. -/
@[expose] public section
namespace Erdos.P357Cross
open Finset

def gap (P : ℕ → ℕ) (i : ℕ) := P (i+1) - P i

structure Valid (n k : ℕ) (P : ℕ → ℕ) : Prop where
  zero : P 0 = 0
  mono : StrictMono P
  inc : StrictMono (gap P)
  bound : ∀ i < k, gap P i < 24*n
  inj : ∀ {i j a b : ℕ}, i ≤ j → j < k → a ≤ b → b < k →
      P (j+1)-P i = P (b+1)-P a → i = a ∧ j = b

def hits (P : ℕ → ℕ) (n j h : ℕ) :=
  (range (j+1)).filter (fun i => h ≤ P (j+1)-P i ∧ P (j+1)-P i < n)

variable {n k : ℕ} {P : ℕ → ℕ}

theorem mem_hits {i j h : ℕ} : i ∈ hits P n j h ↔
    i ≤ j ∧ h ≤ P (j+1)-P i ∧ P (j+1)-P i < n := by
  simp only [hits, mem_filter, mem_range]
  omega

theorem small (v : Valid n k P) (j : ℕ) (hj : gap P j < 8*n) (hp : 24*n ≤ P (j+1)) :
    2 ≤ (hits P (24*n) j (12*n)).card ∧ 1 ≤ (hits P (24*n) j (16*n)).card := by
  let s := (range (j+1)).filter fun i => 16*n ≤ P (j+1)-P i
  have h0 : 0 ∈ s := by
    simp only [s,mem_filter,mem_range,v.zero]
    omega
  let i := s.max' ⟨0,h0⟩
  have hit : i ∈ s := s.max'_mem _
  simp only [s,mem_filter,mem_range] at hit
  unfold gap at hj
  have hij : i < j := by
    by_contra! h
    have : i = j := by omega
    rw [this] at hit
    omega
  have cut : P (j+1)-P (i+1) < 16*n := by
    by_contra! hc
    have ent : i+1 ∈ s := by simp only [s,mem_filter,mem_range]; omega
    have : i+1 ≤ i := le_max' s _ ent
    omega
  have lo := v.inc hij
  unfold gap at lo
  have hi : P (j+1)-P i < 24*n := by omega
  have a : i ∈ hits P (24*n) j (12*n) := mem_hits.mpr (by omega)
  refine ⟨?_, card_pos.mpr ⟨i, mem_hits.mpr (by omega)⟩⟩
  obtain ⟨r, hr, neq⟩ : ∃ r, r ∈ hits P (24*n) j (12*n) ∧ i ≠ r := by
    by_cases c : 12*n ≤ P (j+1)-P (i+1)
    · exact ⟨i+1,mem_hits.mpr (by omega), by omega⟩
    have h2 : i+1 < j := by
      by_contra! h
      have : i+1 = j := by omega
      rw [this] at cut
      have : P (i+1) = P j := congrArg P (by omega)
      omega
    have h3 := v.inc (show i < i+1 by omega)
    have h4 := v.inc h2
    have h5 := v.mono.monotone (show i+1+1 ≤ j by omega)
    unfold gap at h3 h4
    have he : P (i+1)-P i < 6*n := by omega
    have ip : i ≠ 0 := by
      intro e
      rw [e,v.zero] at hi
      omega
    have prev := v.inc (show i-1 < i by omega)
    unfold gap at prev
    rw [Nat.sub_add_cancel (by omega : 1 ≤ i)] at prev
    have p0 := v.mono.monotone (show i-1 ≤ i by omega)
    exact ⟨i-1,mem_hits.mpr (by omega), by omega⟩
  exact (show 2 ≤ ({i,r} : Finset ℕ).card by simp [neq]).trans
    (card_le_card (insert_subset a (singleton_subset_iff.mpr hr)))


def mass (P : ℕ → ℕ) (m k h : ℕ) :=
  ∑ j ∈ range k, (hits P m j h).card

theorem cap (v : Valid n k P) (m h : ℕ) : mass P m k h ≤ m-h := by
  let I := (range k).sigma (fun j => hits P m j h)
  have info {p : Σ _ : ℕ, ℕ} (hp : p ∈ I) : p.1 < k ∧ p.2 ≤ p.1 ∧
      h ≤ P (p.1+1)-P p.2 ∧ P (p.1+1)-P p.2 < m := by
    simpa only [I,mem_sigma,mem_range,mem_hits] using hp
  have hinj : Set.InjOn (fun p : Σ _ : ℕ, ℕ => P (p.1+1)-P p.2) ↑I := by
    rintro ⟨j,i⟩ hi ⟨b,a⟩ ha eq
    obtain ⟨e,f⟩ := v.inj (info hi).2.1 (info hi).1 (info ha).2.1 (info ha).1 eq
    simp_all only
  have le : I.card ≤ (Ico h (m)).card :=
    card_le_card_of_injOn _ (fun _ hx => mem_Ico.mpr (info hx).2.2) hinj
  simpa only [mass,I,card_sigma,Nat.card_Ico] using le


def band (P : ℕ → ℕ) (j a b : ℕ) : ℕ := if a ≤ gap P j ∧ gap P j < b then 1 else 0

def first (P : ℕ → ℕ) (n j : ℕ) : ℕ :=
  if 8*n ≤ gap P j ∧ (j = 0 ∨ gap P (j-1) < 8*n) then 1 else 0

theorem triangle (v : Valid n k P) (j : ℕ) : j*(j+1) ≤ 2 * P j := by
  induction j with
  | zero => simp
  | succ j ih =>
    have h0 : 0 < gap P 0 := Nat.sub_pos_of_lt (v.mono (by decide : 0 < 0+1))
    have lo : j + gap P 0 ≤ gap P j := by
      clear ih
      induction j with
      | zero => simp
      | succ i hi =>
        have a := v.inc (show i < i+1 by omega)
        omega
    unfold gap at lo h0
    have t : P j + (j+1) ≤ P (j+1) := by omega
    nlinarith

theorem early (v : Valid n k P) {j : ℕ} (h : Nat.sqrt (48*n) ≤ j) :
    24*n ≤ P (j+1) := by
  have b : 48*n < (j+1)*(j+1) := by
    rw [← Nat.sqrt_lt]
    omega
  nlinarith [triangle v (j+1)]

theorem pair {j : ℕ} (v : Valid n k P) (a : 8*n ≤ gap P j)
    (hf : first P n j = 0) : ∃ i, i < j ∧ 16*n ≤ P (j+1)-P i ∧
      P (j+1)-P i ≤ 2*gap P j := by
  unfold first at hf
  split at hf
  · contradiction
  next z =>
    have hj : 1 ≤ j := by omega
    have b : 8*n ≤ gap P (j-1) := by omega
    have c := v.inc (show j-1 < j by omega)
    unfold gap at b c a ⊢
    rw [Nat.sub_add_cancel hj] at b c
    exact ⟨j-1,by omega⟩


theorem unit {j i l r : ℕ} (h : i ≤ j) (lo : l ≤ P (j+1)-P i) (hi : P (j+1)-P i < r) :
    1 ≤ (hits P r j l).card :=
  card_pos.mpr ⟨i, mem_hits.mpr ⟨h,lo,hi⟩⟩

theorem at_end (v : Valid n k P) {j : ℕ} (hj : j < k) :
    3 ≤ (hits P (24*n) j (12*n)).card + (hits P (24*n) j (16*n)).card +
        (hits P (18*n) j (16*n)).card + 2*band P j (12*n) (16*n) +
        band P j (9*n) (12*n) + band P j (18*n) (24*n) +
        3*first P n j + (if j < Nat.sqrt (48*n) then 3 else 0) := by
  by_cases smallj : j < Nat.sqrt (48*n)
  · rw [ite_eq_left smallj]
    omega
  by_cases hf : first P n j = 0
  · by_cases a : gap P j < 8*n
    · have := small v j a (early v (by omega))
      omega
    have r := v.bound j hj
    by_cases b : gap P j < 12*n
    · obtain ⟨i,hi,lo,up⟩ := pair v (by omega : 8*n ≤ gap P j) hf
      have c1 := unit hi.le (by omega : 12*n ≤ P (j+1)-P i) (by omega : P (j+1)-P i < 24*n)
      have c2 := unit hi.le lo (by omega : P (j+1)-P i < 24*n)
      by_cases h9 : 9*n ≤ gap P j
      · rw [show band P j (9*n) (12*n) = 1 from ite_eq_left ⟨h9,b⟩]
        omega
      · have c3 := unit hi.le lo (by omega : P (j+1)-P i < 18*n)
        omega
    have c1 := unit (le_refl j) (le_of_not_gt b) r
    by_cases h16 : gap P j < 16*n
    · rw [show band P j (12*n) (16*n) = 1 from ite_eq_left ⟨le_of_not_gt b,h16⟩]
      omega
    have c2 := unit (le_refl j) (le_of_not_gt h16) r
    by_cases h18 : gap P j < 18*n
    · have c3 := unit (le_refl j) (le_of_not_gt h16) h18
      omega
    rw [show band P j (18*n) (24*n) = 1 from ite_eq_left ⟨le_of_not_gt h18,r⟩]
    omega
  · omega


theorem single (v : Valid n k P) : ∑ j ∈ range k, first P n j ≤ 1 := by
  let T := (range k).filter fun j => 8*n ≤ gap P j ∧ (j = 0 ∨ gap P (j-1) < 8*n)
  have uni {i j : ℕ} (hi : i ∈ T) (hj : j ∈ T) : j ≤ i := by
    have a := (mem_filter.mp hi).2.1
    have b := (mem_filter.mp hj).2.2
    by_contra! h
    have h1 := v.inc.monotone (by omega : i ≤ j-1)
    omega
  unfold first
  rw [← sum_filter, sum_const, nsmul_eq_mul, Nat.cast_id, mul_one]
  exact card_le_one.mpr (fun _ hi _ hj => le_antisymm (uni hj hi) (uni hi hj))

def tally (P : ℕ → ℕ) (k a b : ℕ) := ∑ j ∈ range k, band P j a b

theorem accounting (v : Valid n k P) :
    3*k ≤ 22*n + 2*tally P k (12*n) (16*n) + tally P k (9*n) (12*n) +
        tally P k (18*n) (24*n) + 3 + 3 * Nat.sqrt (48*n) := by
  have le := sum_le_sum (s := range k) (fun i h => at_end v (mem_range.mp h))
  simp only [sum_add_distrib, ← mul_sum, sum_const, nsmul_eq_mul, Nat.cast_id, card_range] at le
  have er : (∑ j ∈ range k, if j < Nat.sqrt (48*n) then 3 else 0) ≤ 3*Nat.sqrt (48*n) := by
    rw [← sum_filter, sum_const, nsmul_eq_mul, Nat.cast_id, mul_comm]
    exact Nat.mul_le_mul_left 3 ((card_le_card (show
      (range k).filter (fun i => i < Nat.sqrt (48*n)) ⊆ range (Nat.sqrt (48*n)) from
        fun _ h => mem_range.mpr (mem_filter.mp h).2)).trans_eq (card_range _))
  have a := cap v (24*n) (12*n)
  have b := cap v (24*n) (16*n)
  have c := cap v (18*n) (16*n)
  have d := single v
  unfold mass at a b c
  unfold tally
  omega


def credit (P : ℕ → ℕ) (k u w : ℕ) :=
  2*tally P k (4*u) (4*(u+w)) + tally P k (3*u) (3*(u+w)) +
      tally P k (6*u) (6*(u+w))

theorem tally_split (P : ℕ → ℕ) (k : ℕ) {a b c : ℕ} (hab : a ≤ b) (hbc : b ≤ c) :
    tally P k a c = tally P k a b + tally P k b c := by
  unfold tally
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro j _
  unfold band
  split_ifs <;> omega

theorem tally_width (v : Valid n k P) (a c : ℕ) : tally P k a c ≤ c-a := by
  unfold tally band
  rw [← sum_filter, sum_const, nsmul_eq_mul, Nat.cast_id, mul_one, ← Nat.card_Ico]
  apply card_le_card_of_injOn (gap P)
  · exact fun i h => mem_Ico.mpr (mem_filter.mp h).2
  · exact v.inc.injective.injOn

theorem credit_split (P : ℕ → ℕ) (k u j w : ℕ) :
    credit P k u (j+w) = credit P k u j + credit P k (u+j) w := by
  unfold credit
  rw [← Nat.add_assoc, tally_split P k (show 4*u ≤ 4*(u+j) by omega)
    (show 4*(u+j) ≤ 4*(u+j+w) by omega), tally_split P k (show 3*u ≤ 3*(u+j) by omega)
    (show 3*(u+j) ≤ 3*(u+j+w) by omega), tally_split P k (show 6*u ≤ 6*(u+j) by omega)
    (show 6*(u+j) ≤ 6*(u+j+w) by omega)]
  omega

theorem greedy (v : Valid n k P) (a b d w u : ℕ)
    (ok : ∀ i, u ≤ i → i+d ≤ u+w → ∃ j, 0 < j ∧ j ≤ d ∧
      a * credit P k i j ≤ b*j) :
    a * credit P k u w ≤ b*w + a*(17*d) := by
  induction w using Nat.strong_induction_on generalizing u with
  | ind w ih =>
    by_cases h : d ≤ w
    · obtain ⟨j,lo,hi,hs⟩ := ok u (le_refl _) (by omega)
      have rem := ih (w-j) (by omega) (u+j) (fun i h1 h2 => ok i (by omega) (by omega))
      have sum : credit P k u w = credit P k u j + credit P k (u+j) (w-j) := by
        simpa only [Nat.add_sub_of_le (show j ≤ w by omega)] using credit_split P k u j (w-j)
      rw [sum, Nat.mul_add]
      have e : b*j + b*(w-j) = b*w := by rw [← Nat.mul_add,Nat.add_sub_of_le (by omega)]
      omega
    · have bound : credit P k u w ≤ 17*d := by
        unfold credit
        have f := tally_width v (4*u) (4*(u+w))
        have g := tally_width v (3*u) (3*(u+w))
        have r := tally_width v (6*u) (6*(u+w))
        omega
      exact (Nat.mul_le_mul_left a bound).trans (Nat.le_add_left _ _)


theorem from_prefix (v : Valid n k P) (a b d : ℕ)
    (ok : ∀ i, 3*n ≤ i → i+d ≤ 4*n → ∃ j, 0 < j ∧ j ≤ d ∧
      a * credit P k i j ≤ b*j) :
    a * (3*k) ≤ (22*a+b)*n + a*(17*d+3+3*Nat.sqrt (48*n)) := by
  have g := greedy v a b d n (3*n) (fun i hi hu => ok i hi (by omega))
  have e : credit P k (3*n) n = 2*tally P k (12*n) (16*n) +
      tally P k (9*n) (12*n) + tally P k (18*n) (24*n) := by
    unfold credit
    congr 1
    · congr 1
      · congr 2 <;> omega
      · congr 1 <;> omega
    · congr 1 <;> omega
  have h := accounting v
  have h1 : 3*k ≤ 22*n + credit P k (3*n) n + (3+3*Nat.sqrt (48*n)) := by omega
  nlinarith only [Nat.mul_le_mul_left a h1,g]

theorem twenty_six (v : Valid n k P)
    (ok : ∀ i, 3*n ≤ i → i+26 ≤ 4*n → ∃ j, 0 < j ∧ j ≤ 26 ∧
      6 * credit P k i j ≤ 73*j) :
    18*k ≤ 205*n + 2670 + 18*Nat.sqrt (48*n) := by
  have := from_prefix v 6 73 26 ok
  omega

theorem forty_two (v : Valid n k P)
    (ok : ∀ i, 3*n ≤ i → i+42 ≤ 4*n → ∃ j, 0 < j ∧ j ≤ 42 ∧
      10 * credit P k i j ≤ 121*j) :
    30*k ≤ 341*n + 7170 + 30*Nat.sqrt (48*n) := by
  have := from_prefix v 10 121 42 ok
  omega

end Erdos.P357Cross
