module
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.Algebra.MvPolynomial.SchwartzZippel
public import Mathlib.Algebra.Field.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! A quantitative gap in the image of multivariate maps over a finite field.
The proof uses a dual minimum-support bound for moment cancellation. -/
@[expose] public section
namespace Erdos.P1192.Image
open Finset

private theorem adjust {q k s t c : ℕ} (hq : 2 ≤ q) (ht : 1 ≤ t) (htq : t ≤ q)
    (hs : s < q-1) (hc : k*(q-1)+s ≤ c) :
    ∃ k' s' : ℕ, s' < q-1 ∧ k'*(q-1)+s' ≤ c-(t-1) ∧
      (s+1)*q^k ≤ t*((s'+1)*q^k') := by
  by_cases h : t-1 ≤ s
  · refine ⟨k,s-(t-1),by omega,by omega,?_⟩
    rw [← mul_assoc]
    apply Nat.mul_le_mul_right
    have e : s-(t-1)+(t-1)=s := by omega
    nlinarith [Nat.mul_le_mul_right (s-(t-1)) ht,
      Nat.sub_add_cancel ht]
  cases k with
  | zero =>
    refine ⟨0,0,by omega,by simp,?_⟩
    simp
    omega
  | succ k =>
    rw [Nat.succ_mul] at hc
    refine ⟨k,q+s-t,by omega,by omega,?_⟩
    rw [pow_succ', ← mul_assoc, ← mul_assoc]
    apply Nat.mul_le_mul_right
    have e : q+s-t+t=q+s := by omega
    nlinarith [Nat.sub_add_cancel htq, Nat.mul_le_mul_right (q-t) (show s+1 ≤ t by omega)]

open MvPolynomial
variable {K : Type*} [Field K] [Fintype K] [DecidableEq K]
variable {d c k s : ℕ}

def orth (w : (Fin d → K) → K) (c : ℕ) : Prop :=
  ∀ P : MvPolynomial (Fin d) K, P.totalDegree < c → ∑ x, w x * eval x P = 0

def mass (w : (Fin d → K) → K) := (univ.filter fun x => w x ≠ 0).card

def part (w : (Fin (d+1) → K) → K) (b : K) : (Fin d → K) → K :=
  fun x => w (Fin.cons b x)

def active (w : (Fin (d+1) → K) → K) :=
  univ.filter fun b => ∃ x, part w b x ≠ 0

omit [Field K] [DecidableEq K] in
private theorem split_sum {M : Type*} [AddCommMonoid M] (f : (Fin (d+1) → K) → M) :
    ∑ x, f x = ∑ b : K, ∑ x : Fin d → K, f (Fin.cons b x) := by
  rw [← Equiv.sum_comp (Fin.consEquiv (fun _ : Fin (d+1) => K)) f, Fintype.sum_prod_type]
  rfl

private theorem sliced {w : (Fin (d+1) → K) → K} (hw : orth w c)
    {a : K} (ha : a ∈ active w) : orth (part w a) (c - ((active w).card - 1)) := by
  intro P hP
  let U := (active w).erase a
  let H : MvPolynomial (Fin (d+1)) K := ∏ b ∈ U, (X 0 + C (-b))
  have hH : H.totalDegree ≤ (active w).card-1 := by
    calc
      _ ≤ ∑ b ∈ U, (X (0 : Fin (d+1)) + C (-b)).totalDegree :=
        totalDegree_finsetProd U _
      _ ≤ ∑ _ ∈ U, 1 := by
        apply sum_le_sum
        intro b _
        exact (totalDegree_add _ _).trans (by rw [totalDegree_X,totalDegree_C]; decide)
      _ = _ := by simp [U,card_erase_of_mem ha]
  have test : (H * rename Fin.succ P).totalDegree < c := by
    apply lt_of_le_of_lt (totalDegree_mul _ _)
    have := totalDegree_rename_le (@Fin.succ d) P
    omega
  have h := hw _ test
  rw [split_sum] at h
  let g (b : K) := ∏ z ∈ U, (b-z)
  have hv (b : K) (x : Fin d → K) :
      eval (Fin.cons b x) (H * rename Fin.succ P) = g b * eval x P := by
    rw [map_mul,eval_rename]
    have eq : (Fin.cons b x) ∘ Fin.succ = x := by ext; simp
    rw [eq]
    simp [H,g,sub_eq_add_neg]
  have h0 : g a ≠ 0 := by
    exact prod_ne_zero_iff.mpr (fun b hb => sub_ne_zero.mpr (mem_erase.mp hb).1.symm)
  rw [sum_eq_single a] at h
  · apply (mul_eq_zero.mp (show g a * (∑ x, part w a x * eval x P) = 0 from ?_)).resolve_left h0
    rw [Finset.mul_sum,← h]
    apply sum_congr rfl
    intro x hx
    rw [hv]
    unfold part
    ring
  · intro b _ hba
    apply sum_eq_zero
    intro x _
    rw [hv]
    by_cases hb : b ∈ active w
    · have hg : g b = 0 := prod_eq_zero (mem_erase.mpr ⟨hba,hb⟩) (sub_self b)
      simp [hg]
    · have : w (Fin.cons b x) = 0 :=
        by_contra fun hbx => hb (mem_filter.mpr ⟨mem_univ _,x,hbx⟩)
      simp [this]
  · simp

theorem support_lower {w : (Fin d → K) → K} (hw : orth w c)
    (hne : ∃ x, w x ≠ 0) (hs : s < Fintype.card K - 1)
    (hc : k*(Fintype.card K - 1)+s ≤ c) :
    (s+1)*Fintype.card K^k ≤ mass w := by
  have hq : 2 ≤ Fintype.card K := Fintype.one_lt_card
  induction d generalizing c k s with
  | zero =>
    obtain ⟨x,hx⟩ := hne
    have hz : c = 0 := by
      by_contra hn
      have h := hw 1 (by simp; omega)
      rw [Fintype.sum_unique] at h
      rw [Subsingleton.elim x default] at hx
      simp [hx] at h
    have hk : k = 0 := by
      by_contra hn
      have hpos := Nat.mul_pos (Nat.pos_of_ne_zero hn)
        (show 0 < Fintype.card K - 1 by omega)
      omega
    have hs' : s = 0 := by omega
    simp only [hk,hs',pow_zero,mul_one,zero_add]
    exact card_pos.mpr ⟨x,mem_filter.mpr ⟨mem_univ _,hx⟩⟩
  | succ d ih =>
    have ht : 1 ≤ (active w).card := by
      obtain ⟨x,hx⟩ := hne
      apply card_pos.mpr
      refine ⟨x 0,mem_filter.mpr ⟨mem_univ _,Fin.tail x,?_⟩⟩
      simpa [part] using hx
    obtain ⟨k',s',hs',hc',hh⟩ := adjust hq ht (card_le_univ _) hs hc
    calc
      _ ≤ _ := hh
      _ = ∑ _ ∈ active w, (s'+1)*Fintype.card K^k' := by simp
      _ ≤ ∑ b ∈ active w, mass (part w b) := by
        apply sum_le_sum
        intro b hb
        exact ih (sliced hw hb) (mem_filter.mp hb).2 hs' hc'
      _ ≤ ∑ b : K, mass (part w b) := sum_le_sum_of_subset (subset_univ _)
      _ = mass w := by
        simp only [mass,card_filter]
        rw [split_sum]
        rfl

def applyMap (F : Fin d → MvPolynomial (Fin d) K) (x : Fin d → K) : Fin d → K :=
  fun i => eval x (F i)

omit [DecidableEq K] [Fintype K] in
private theorem pull {b : ℕ} (F : Fin d → MvPolynomial (Fin d) K)
    (hb : ∀ i, (F i).totalDegree ≤ b) (P : MvPolynomial (Fin d) K) :
    ∃ Q : MvPolynomial (Fin d) K, Q.totalDegree ≤ P.totalDegree*b ∧
      ∀ x, eval x Q = eval (applyMap F x) P := by
  let f (v : Fin d →₀ ℕ) : MvPolynomial (Fin d) K :=
    C (P.coeff v) * ∏ i, (F i)^(v i)
  refine ⟨∑ v ∈ P.support, f v, ?_, ?_⟩
  · apply totalDegree_finsetSum_le
    intro v hv
    unfold f
    apply le_trans (totalDegree_mul _ _)
    rw [totalDegree_C,zero_add]
    calc
      _ ≤ ∑ i, ((F i)^(v i)).totalDegree := totalDegree_finsetProd _ _
      _ ≤ ∑ i, v i*b := by
        apply sum_le_sum
        intro i _
        exact (totalDegree_pow _ _).trans (Nat.mul_le_mul_left _ (hb i))
      _ ≤ _ := by
        rw [← Finset.sum_mul]
        apply Nat.mul_le_mul_right
        have hg := le_totalDegree hv
        rw [Finsupp.sum_fintype _ _ (by simp)] at hg
        exact hg
  · intro x
    rw [eval_sum]
    conv_rhs => rw [P.as_sum,eval_sum]
    apply sum_congr rfl
    intro v hv
    simp only [f,map_mul,eval_C,eval_prod,eval_pow,eval_monomial,applyMap]
    rw [Finsupp.prod_fintype _ _ (by simp)]

omit [DecidableEq K] in
private theorem eval_zero (P : MvPolynomial (Fin d) K)
    (hP : P.totalDegree < d*(Fintype.card K - 1)) : ∑ x, eval x P = 0 := by
  rw [P.as_sum]
  simp only [eval_sum]
  rw [sum_comm]
  apply sum_eq_zero
  intro v hv
  have h : ∑ i, v i < d*(Fintype.card K-1) := by
    have h' := lt_of_le_of_lt (le_totalDegree hv) hP
    rw [Finsupp.sum_fintype _ _ (by simp)] at h'
    exact h'
  obtain ⟨j,hj⟩ : ∃ j, v j < Fintype.card K - 1 := by
    by_contra! hge
    have h' : ∑ _ : Fin d, (Fintype.card K - 1) ≤ ∑ i, v i :=
      sum_le_sum fun i _ => hge i
    simp at h'
    omega
  simp only [eval_monomial]
  have hprod (x : Fin d → K) :
      v.prod (fun i e => x i ^ e) = ∏ i, x i ^ v i :=
    Finsupp.prod_fintype _ _ (by simp)
  simp_rw [hprod]
  rw [← Finset.mul_sum, ← Fintype.prod_sum (fun (i : Fin d) (x : K) => x ^ v i)]
  rw [prod_eq_zero (mem_univ j) (FiniteField.sum_pow_lt_card_sub_one K _ hj),mul_zero]

def count (f : (Fin d → K) → (Fin d → K)) (y : Fin d → K) :=
  (univ.filter fun x => f x = y).card

def defect (f : (Fin d → K) → (Fin d → K)) (y : Fin d → K) : K :=
  (count f y : K) - 1

def missing (f : (Fin d → K) → (Fin d → K)) : ℕ :=
  (univ.filter fun y => count f y = 0).card

theorem defect_mass (f : (Fin d → K) → (Fin d → K)) :
    mass (defect f) ≤ 2*missing f := by
  have hpoint (y : Fin d → K) :
      (if defect f y ≠ 0 then 1 else 0) + 1 ≤
        count f y + 2*(if count f y = 0 then 1 else 0) := by
    by_cases hy : count f y = 1
    · simp [defect,hy]
    · split_ifs <;> omega
  have ht : ∑ y, count f y = Fintype.card (Fin d → K) := by
    unfold count
    rw [sum_card_fiberwise_eq_card_filter]
    simp
  unfold mass missing
  rw [card_filter,card_filter]
  have h := sum_le_sum (s := univ) fun y _ => hpoint y
  rw [sum_add_distrib,sum_add_distrib,ht,← Finset.mul_sum,sum_const,card_univ,
    smul_eq_mul,mul_one] at h
  omega

private theorem defect_orth {b : ℕ} (F : Fin d → MvPolynomial (Fin d) K)
    (hb : ∀ i, (F i).totalDegree ≤ b) (hp : 1 ≤ b)
    (hc : (c-1)*b < d*(Fintype.card K-1)) :
    orth (defect (applyMap F)) c := by
  intro P hP
  obtain ⟨Q,hQ,hval⟩ := pull F hb P
  have ht : P.totalDegree * b < d*(Fintype.card K-1) :=
    lt_of_le_of_lt (Nat.mul_le_mul_right _ (show P.totalDegree ≤ c-1 by omega)) hc
  have hu : P.totalDegree < d*(Fintype.card K-1) :=
    lt_of_le_of_lt (Nat.le_mul_of_pos_right _ hp) ht
  simp only [defect,sub_mul,one_mul,sum_sub_distrib,eval_zero P hu,sub_zero]
  let f := applyMap F
  calc
    _ = ∑ y, ∑ x ∈ univ.filter (fun x => f x = y), eval (f x) P := by
        apply sum_congr rfl
        intro y _
        rw [show (count f y : K)*eval y P =
            ∑ _ ∈ univ.filter (fun x => f x = y), eval y P by simp [count]]
        apply sum_congr rfl
        intro x hx
        rw [(mem_filter.mp hx).2]
    _ = ∑ x, eval (f x) P := sum_fiberwise _ _ _
    _ = ∑ x, eval x Q := sum_congr rfl fun x _ => (hval x).symm
    _ = 0 := eval_zero Q (lt_of_le_of_lt hQ ht)

/-- A polynomial self-map of a finite vector space with a missing value
misses at least half the dual minimum-distance bound. -/
theorem image_gap {b : ℕ} (F : Fin d → MvPolynomial (Fin d) K)
    (hb : ∀ i, (F i).totalDegree ≤ b) (hp : 1 ≤ b)
    (hne : ¬ Function.Surjective (applyMap F))
    (hs : s < Fintype.card K - 1)
    (hc : (k*(Fintype.card K - 1)+s-1)*b < d*(Fintype.card K-1)) :
    (s+1)*Fintype.card K^k ≤ 2 * missing (applyMap F) := by
  have hzero : ∃ y, defect (applyMap F) y ≠ 0 := by
    unfold Function.Surjective at hne
    push Not at hne
    obtain ⟨y, hy⟩ := hne
    exact ⟨y,by simp [defect,count,hy]⟩
  exact (support_lower (defect_orth F hb hp hc) hzero hs le_rfl).trans (defect_mass _)


private theorem scale_aux {q m b d j : ℕ} (hq : 2 ≤ q) (hb : 1 ≤ b)
    (hd : j*b < d) (gap : ∀ k s, s < q-1 →
      (k*(q-1)+s-1)*b < d*(q-1) → (s+1)*q^k ≤ 2*m) :
    q^(j+1) ≤ 2*b*m := by
  let u := (q-2)/b
  have h1 : u*b ≤ q-2 := Nat.div_mul_le_self _ _
  have h2 : q-2 < (u+1)*b := Nat.lt_mul_div_succ _ hb |>.trans_eq (Nat.mul_comm _ _)
  have h3 : u ≤ q-2 :=
    (Nat.le_mul_of_pos_right _ hb).trans h1
  have hg : (j*(q-1)+u)*b < d*(q-1) := by
    calc
      _ = j*b*(q-1)+u*b := by ring
      _ < (j*b+1)*(q-1) := by rw [Nat.add_mul,one_mul]; omega
      _ ≤ _ := Nat.mul_le_mul_right _ hd
  have h4 : (u+1+1)*q^j ≤ 2*m := by
    by_cases he : u+1 < q-1
    · apply gap j (u+1) he
      rw [← Nat.add_assoc,Nat.add_sub_cancel]
      exact hg
    · have hv := gap (j+1) 0 (by omega) (by
        rw [Nat.add_mul, one_mul]
        rw [show j*(q-1)+(q-1)+0-1=j*(q-1)+u by omega]
        exact hg)
      rw [show u+1+1=q by omega,← pow_succ']
      simpa using hv
  rw [pow_succ']
  calc
    _ ≤ ((u+1+1)*b)*q^j := Nat.mul_le_mul_right _ (by
      rw [Nat.add_mul,one_mul]
      omega)
    _ = b*((u+1+1)*q^j) := by ring
    _ ≤ b*(2*m) := Nat.mul_le_mul_left _ h4
    _ = _ := by ring

theorem image_gap_power {b : ℕ} (F : Fin d → MvPolynomial (Fin d) K)
    (hb : ∀ i, (F i).totalDegree ≤ b) (hp : 1 ≤ b) (hd : 1 ≤ d)
    (hne : ¬ Function.Surjective (applyMap F)) :
    Fintype.card K ^ ((d-1)/b + 1) ≤ 2*b * missing (applyMap F) := by
  apply scale_aux (q := Fintype.card K) (d := d) Fintype.one_lt_card hp
  · exact lt_of_le_of_lt (Nat.div_mul_le_self _ _) (by omega)
  · exact fun _ _ hs hc => image_gap F hb hp hne hs hc

end Erdos.P1192.Image
