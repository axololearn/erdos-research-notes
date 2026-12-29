module
public import Erdos.P64Packing

/-! A dyadic hitting set from a two-step decrease on a tower of twos. -/
@[expose] public section
namespace Erdos.P64
open Finset

def Dyadic (p : ℕ) : Prop := ∃ k : ℕ, 2 ≤ k ∧ p = 2^k

def Tower : ℕ → ℕ
  | 0 => 1
  | k+1 => 2^(Tower k)

def Hit (f : ℕ → ℕ) (p : ℕ) (T : Finset ℕ) : Prop :=
  (∀ x ∈ T, Dyadic x ∧ x ≤ p) ∧
  ∀ i u : ℕ, 4 ≤ i → 2*i ≤ u → i ≤ p →
    (∀ q, Dyadic q → u < q → q ≤ p → i ≤ f q) →
    ∃ x ∈ T, i ≤ x ∧ x ≤ u

theorem hit_tail (f : ℕ → ℕ) {p : ℕ} (hp : Dyadic p) :
    ∃ T, Hit f p T ∧ #T ≤ p+1 := by
  classical
  refine ⟨(range (p+1)).filter Dyadic, ⟨?_,?_⟩, ?_⟩
  · intro x hx
    obtain ⟨a,b⟩ := mem_filter.mp hx
    exact ⟨b, Nat.le_of_lt_succ (mem_range.mp a)⟩
  · intro i u hi hu ip _
    have aux : ∀ k : ℕ, i ≤ 2^k → ∃ x, Dyadic x ∧ i ≤ x ∧ x ≤ u ∧ x ≤ 2^k := by
      intro k
      induction k with
      | zero => simp; omega
      | succ k ih =>
        intro h
        by_cases le : i ≤ 2^k
        · obtain ⟨x,d,h1,h2,h3⟩ := ih le
          exact ⟨x,d,h1,h2,h3.trans (Nat.pow_le_pow_right (by decide) (by omega))⟩
        have ke : 2 ≤ k+1 := by
          by_contra bad
          have : k = 0 := by omega
          subst k
          simp at h
          omega
        exact ⟨2^(k+1),⟨_,ke,rfl⟩,h,by rw [Nat.pow_succ]; omega,le_rfl⟩
    obtain ⟨k,_,rfl⟩ := hp
    obtain ⟨x,d,h1,h2,h3⟩ := aux k ip
    exact ⟨x,mem_filter.mpr ⟨mem_range.mpr (by omega),d⟩,h1,h2⟩
  · simpa using card_filter_le (range (p+1)) Dyadic

theorem hit_step {f : ℕ → ℕ} {p : ℕ} {T : Finset ℕ}
    (hp : Dyadic p) (lt : f p < p) (h : Hit f (f p) T) : Hit f p (insert p T) := by
  constructor
  · intro x hx
    rcases mem_insert.mp hx with rfl | e
    · exact ⟨hp,le_rfl⟩
    exact ⟨(h.1 x e).1, (h.1 x e).2.trans lt.le⟩
  intro i u hi hu ip step
  by_cases pu : p ≤ u
  · exact ⟨p,mem_insert_self _ _,ip,pu⟩
  obtain ⟨x,hx,a,b⟩ := h.2 i u hi hu (step p hp (by omega) le_rfl)
    (fun q d hq qp => step q d hq (qp.trans lt.le))
  exact ⟨x,mem_insert_of_mem hx,a,b⟩

/-- For p at most the k-th tower, at most B+1+2k candidates suffice. -/
theorem short_list (f : ℕ → ℕ) (B : ℕ) (base : 1 ≤ B)
    (step : ∀ p, Dyadic p → B < p → Dyadic (f p) ∧ f p < p)
    (twice : ∀ p, Dyadic p → B < p → B < f p → f (f p) ≤ p.log2)
    (k p : ℕ) (hp : Dyadic p) (cap : p ≤ Tower k) :
    ∃ T, Hit f p T ∧ #T ≤ B + 1 + 2*k := by
  induction k generalizing p with
  | zero =>
    simp [Tower] at cap
    obtain ⟨T,h,e⟩ := hit_tail f hp
    exact ⟨T,h,by omega⟩
  | succ k ih =>
    by_cases pb : p ≤ B
    · obtain ⟨T,h,e⟩ := hit_tail f hp
      exact ⟨T,h,by omega⟩
    obtain ⟨dy,lt⟩ := step p hp (by omega)
    by_cases fb : f p ≤ B
    · obtain ⟨T,h,e⟩ := hit_tail f dy
      exact ⟨_,hit_step hp lt h,by have := card_insert_le p T; omega⟩
    obtain ⟨dy',lt'⟩ := step (f p) dy (by omega)
    have log : p.log2 < Tower k + 1 := by
      apply (Nat.log2_lt (by omega : p ≠ 0)).mpr
      exact lt_of_le_of_lt cap (Nat.pow_lt_pow_right (by decide) (Nat.lt_succ_self _))
    have lim := twice p hp (by omega) (by omega)
    obtain ⟨T,h,e⟩ := ih _ dy' (by omega)
    refine ⟨_,hit_step hp lt (hit_step dy lt' h),?_⟩
    have := card_insert_le (f p) T
    have := card_insert_le p (insert (f p) T)
    omega

/-- The interval can depend on the set removed. In graph applications
the members C are either edge sets or vertex sets of simple cycles. -/
theorem uniform_packing {V : Type*} [DecidableEq V] (U : Finset V)
    (ok : Finset V → Prop) (m : ℕ) (f : ℕ → ℕ) (B : ℕ) (base : 1 ≤ B)
    (step : ∀ p, Dyadic p → B < p → Dyadic (f p) ∧ f p < p)
    (twice : ∀ p, Dyadic p → B < p → B < f p → f (f p) ≤ p.log2)
    (k p : ℕ) (hp : Dyadic p) (cap : p ≤ Tower k)
    (interval : ∀ R ⊆ U, #R ≤ m →
      ∃ i u : ℕ, 4 ≤ i ∧ 2*i ≤ u ∧ i ≤ p ∧
        (∀ q, Dyadic q → u < q → q ≤ p → i ≤ f q) ∧
        ∀ x : ℕ, i ≤ x → x ≤ u → Dyadic x →
          ∃ C ⊆ U, ok C ∧ #C = x ∧ Disjoint C R) :
    ∃ x, Dyadic x ∧ x ≤ p ∧ ∃ A : Finset (Finset V), A ⊆ U.powerset ∧
      Pack A (fun C => ok C ∧ #C = x) ∧ m < (B+1+2*k) * #(A.biUnion id) := by
  obtain ⟨T,h,ct⟩ := short_list f B base step twice k p hp cap
  have avoid : ∀ R ⊆ U, #R ≤ m →
      ∃ C ⊆ U, C.Nonempty ∧ (ok C ∧ #C ∈ T) ∧ Disjoint C R := by
    intro R sub sm
    obtain ⟨i,u,hi,hu,ip,trans,ex⟩ := interval R sub sm
    obtain ⟨x,hx,ix,xu⟩ := h.2 _ _ hi hu ip trans
    obtain ⟨C,cu,good,cx,dis⟩ := ex x ix xu (h.1 _ hx).1
    exact ⟨C,cu,card_pos.mp (by omega),⟨good,cx.symm ▸ hx⟩,dis⟩
  obtain ⟨x,hx,A,au,good,big⟩ := same_size (ok := ok) (lengths := T) avoid
  exact ⟨x,(h.1 _ hx).1,(h.1 _ hx).2,A,au,good,
    big.trans_le (Nat.mul_le_mul_right _ ct)⟩

end Erdos.P64
