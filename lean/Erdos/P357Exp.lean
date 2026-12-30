module
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Finset.Sigma
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! The finite counting argument for sparse hits on an exponential curve. -/
@[expose] public section
namespace Erdos.P357Exp
open Finset

def chunk (K p i : ℕ) : ℕ × ℕ := (i%p, i/p/K)

def same (K p : ℕ) (S : Finset ℕ) :=
  (S ×ˢ S).filter fun x => chunk K p x.1 = chunk K p x.2

theorem spread {N K p : ℕ} {S : Finset ℕ}
    (hp : 0 < p) (hS : ∀ i ∈ S, i ≤ N) :
    S.card ^ 2 ≤ p * (N/p/K + 1) * (same K p S).card := by
  let T := range p ×ˢ range (N/p/K+1)
  have hm : Set.MapsTo (chunk K p) ↑S ↑T := by
    intro i hi
    exact mem_product.mpr ⟨mem_range.mpr (Nat.mod_lt _ hp), mem_range.mpr
      (Nat.lt_succ_of_le (Nat.div_le_div_right (Nat.div_le_div_right (hS i hi))))⟩
  let g := fun x : ℕ × ℕ => chunk K p x.1
  have hg : Set.MapsTo g ↑(same K p S) ↑T :=
    fun _ h => hm (mem_product.mp (mem_filter.mp h).1).1
  let F := fun b => S.filter (fun i => chunk K p i = b)
  have he (b) : (same K p S).filter (fun x => g x = b) = F b ×ˢ F b := by
    ext ⟨i,j⟩
    simp only [same, g, F, mem_filter, mem_product]
    constructor
    · rintro ⟨⟨⟨a,c⟩,d⟩,e⟩
      exact ⟨⟨a,e⟩,c,d.symm.trans e⟩
    · rintro ⟨⟨a,e⟩,c,d⟩
      exact ⟨⟨⟨a,c⟩,e.trans d.symm⟩,e⟩
  have h := sum_mul_sq_le_sq_mul_sq T (fun _ => 1 : _ → ℕ) (fun b => (F b).card)
  rw [card_eq_sum_card_fiberwise hm, card_eq_sum_card_fiberwise hg]
  simp_rw [he, card_product]
  simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, Nat.cast_id, mul_one, T, card_product,
    card_range, sq, F] using h

theorem step {i j K p : ℕ} (hk : 0 < K)
    (lt : i < j) (he : chunk K p i = chunk K p j) :
    0 < (j/p - i/p) ∧ j/p - i/p < K ∧ j = i+(j/p-i/p)*p := by
  obtain ⟨hm,hq⟩ : i%p = j%p ∧ i/p/K = j/p/K := Prod.mk.inj he
  have x := Nat.mod_add_div i p
  have y := Nat.mod_add_div j p
  have a : i/p < j/p := by
    by_contra! h
    have := Nat.mul_le_mul_left p h
    omega
  have u := Nat.mul_div_le (i/p) K
  have v := Nat.lt_mul_div_succ (j/p) hk
  rw [hq] at u
  rw [Nat.mul_succ] at v
  refine ⟨by omega,by omega,?_⟩
  rw [Nat.mul_comm _ p, Nat.mul_sub]
  omega

abbrev Row := ℕ × ℕ × ℕ

def allPairs (P S : Finset ℕ) (K : ℕ) :=
  (P ×ˢ (S ×ˢ S)).filter fun x => chunk K x.1 x.2.1 = chunk K x.1 x.2.2

def hits (P S : Finset ℕ) (K : ℕ) :=
  (allPairs P S K).filter fun x => x.2.1 < x.2.2

theorem tally (P S : Finset ℕ) (K : ℕ) :
    ∑ p ∈ P, (same K p S).card ≤ P.card * S.card + 2 * (hits P S K).card := by
  let A := allPairs P S K
  have hs : ∑ p ∈ P, (same K p S).card = A.card := by
    simp only [same, A, allPairs, card_filter, sum_product]
  rw [hs]
  let B := A.filter (fun x => ¬x.2.1 < x.2.2)
  have u : (B.filter (fun x => x.2.1 = x.2.2)).card ≤ P.card * S.card := by
    rw [← card_product]
    apply card_le_card_of_injOn (fun x : Row => (x.1,x.2.1))
    · intro x hx
      obtain ⟨a,b⟩ := mem_product.mp (mem_filter.mp (mem_filter.mp (mem_filter.mp hx).1).1).1
      exact mem_product.mpr ⟨a,(mem_product.mp b).1⟩
    · rintro ⟨p,i,j⟩ hx ⟨q,k,l⟩ hy h
      have a : i = j := (mem_filter.mp hx).2
      have b : k = l := (mem_filter.mp hy).2
      simp only [Prod.mk.injEq] at h ⊢
      exact ⟨h.1,h.2, a.symm.trans (h.2.trans b)⟩
  have v : (B.filter (fun x => ¬x.2.1 = x.2.2)).card ≤ (hits P S K).card := by
    apply card_le_card_of_injOn (fun x : Row => (x.1,x.2.2,x.2.1))
    · rintro ⟨p,i,j⟩ hx
      simp only [hits,B,A,allPairs,mem_coe,mem_filter,mem_product] at hx ⊢
      exact ⟨⟨⟨hx.1.1.1.1,hx.1.1.1.2.2,hx.1.1.1.2.1⟩,hx.1.1.2.symm⟩,by omega⟩
    · rintro ⟨p,i,j⟩ hx ⟨q,k,l⟩ hy h
      simp only [Prod.mk.injEq] at h ⊢
      exact ⟨h.1,h.2.2,h.2.1⟩
  have ha : (hits P S K).card + B.card = A.card :=
    card_filter_add_card_filter_not _
  have hb := card_filter_add_card_filter_not (s := B) (fun x => x.2.1 = x.2.2)
  omega

variable {N H K W : ℕ} {P S Z : Finset ℕ}

def label (n : ℕ → ℕ) (x : Row) : ℕ × ℕ :=
  (x.2.2/x.1 - x.2.1/x.1, x.2.1 + (x.2.2-x.2.1)/2 + n x.1)

def diff (X : ℕ → ℤ) (x : Row) : ℤ := X x.2.2 - X x.2.1

structure Data (P S Z : Finset ℕ) (H K W : ℕ) (X : ℕ → ℤ) (n : ℕ → ℕ)
    (D : ℕ × ℕ → Finset ℤ) : Prop where
  positive : 0 < K
  rangeP : ∀ p ∈ P, 0 < p ∧ p ≤ 2*H
  unique : ∀ i ∈ S, ∀ j ∈ S, i < j → j-i ≤ 2*H*K →
    ∀ u ∈ S, ∀ v ∈ S, u < v → v-u ≤ 2*H*K →
    X j - X i = X v - X u → i = u ∧ j = v
  size : ∀ z, (D z).card ≤ W
  band : ∀ p ∈ P, ∀ i ∈ S, ∀ j ∈ S, ∀ s, 0 < s → s ≤ K → j = i+s*p →
    (i+s*p/2+n p) ∈ Z ∧ X j-X i ∈ D (s,i+s*p/2+n p)

variable {X : ℕ → ℤ} {n : ℕ → ℕ} {D : ℕ × ℕ → Finset ℤ}

theorem code (v : Data P S Z H K W X n D) {x : Row} (h : x ∈ hits P S K) :
    label n x ∈ range K ×ˢ Z ∧ diff X x ∈ D (label n x) ∧
    x.2.1 ∈ S ∧ x.2.2 ∈ S ∧ x.2.1 < x.2.2 ∧ x.2.2-x.2.1 ≤ 2*H*K ∧
    0 < (label n x).1 ∧ x.2.2 = x.2.1 + (label n x).1*x.1 := by
  obtain ⟨p,i,j⟩ := x
  simp only [hits,allPairs,mem_filter,mem_product] at h
  obtain ⟨⟨⟨hp,hi,hj⟩,he⟩,lt⟩ := h
  obtain ⟨pos,sm,eq⟩ := step v.positive lt he
  obtain ⟨hz,hd⟩ := v.band p hp i hi j hj _ pos sm.le eq
  have hx : j-i = (j/p-i/p)*p := by omega
  simp only [label,diff,hx]
  have hb := Nat.mul_le_mul sm.le (v.rangeP p hp).2
  rw [Nat.mul_comm K] at hb
  exact ⟨mem_product.mpr ⟨mem_range.mpr sm,hz⟩,hd,hi,hj,lt,hb,pos,eq⟩

theorem bound (v : Data P S Z H K W X n D) :
    (hits P S K).card ≤ W * (K * Z.card) := by
  let B := hits P S K
  have hi : B.image (label n) ⊆ range K ×ˢ Z := by
    intro y h
    obtain ⟨x,hx,rfl⟩ := mem_image.mp h
    exact (code v hx).1
  have hc := card_le_card hi
  rw [card_product,card_range] at hc
  refine le_trans ?_ (Nat.mul_le_mul_left W hc)
  apply card_le_mul_card_image
  intro z hz
  refine le_trans ?_ (v.size z)
  apply card_le_card_of_injOn (diff X)
  · intro x hx
    obtain ⟨h,e⟩ := mem_filter.mp hx
    rw [← e]
    exact (code v h).2.1
  · intro x hx y hy eq
    obtain ⟨h1,e1⟩ := mem_filter.mp hx
    obtain ⟨h2,e2⟩ := mem_filter.mp hy
    obtain ⟨_,_,hi,hj,a,b,c,d⟩ := code v h1
    obtain ⟨_,_,hu,hv,f,g,_,k⟩ := code v h2
    obtain ⟨r,s⟩ := v.unique _ hi _ hj a b _ hu _ hv f g eq
    rw [← r,← s,← (e1.trans e2.symm)] at k
    exact Prod.ext (Nat.eq_of_mul_eq_mul_left c (Nat.add_left_cancel (d.symm.trans k)))
      (Prod.ext r s)

theorem sparse (v : Data P S Z H K W X n D) (hS : ∀ i ∈ S, i ≤ N) :
    P.card * S.card^2 * K ≤ (N+2*H*K)*(P.card*S.card + 2*(W*(K*Z.card))) := by
  have ha (p) (hp : p ∈ P) : S.card^2*K ≤ (N+2*H*K) * (same K p S).card := by
    have h := Nat.mul_le_mul_right K (spread (K := K) (v.rangeP p hp).1 hS)
    rw [Nat.mul_right_comm _ (same K p S).card] at h
    refine h.trans (Nat.mul_le_mul_right _ ?_)
    rw [Nat.mul_add,Nat.add_mul,Nat.mul_one]
    apply Nat.add_le_add _ (Nat.mul_le_mul_right _ (v.rangeP p hp).2)
    rw [Nat.mul_assoc, Nat.mul_comm (N/p/K)]
    exact (Nat.mul_le_mul_left _ (Nat.mul_div_le _ _)).trans (Nat.mul_div_le _ _)
  have hc := sum_le_sum ha
  rw [sum_const, ← mul_sum, nsmul_eq_mul, Nat.cast_id,← Nat.mul_assoc] at hc
  exact hc.trans (Nat.mul_le_mul_left _ ((tally P S K).trans
    (Nat.add_le_add_left (Nat.mul_le_mul_left _ (bound v)) _)))

end Erdos.P357Exp
