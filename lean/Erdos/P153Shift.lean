module
public import Erdos.P153Problem

@[expose] public section
/-! Arbitrary translates and the mean square gap. -/
namespace Erdos.P153
open Finset

def slots (A H : Finset ℕ) := A ×ˢ H
def place (t : ℕ × ℕ) : ℕ := t.1 + t.2
def fibre (A H : Finset ℕ) (x : ℕ) :=
  (slots A H).filter fun t => place t = x
def overlap (A H : Finset ℕ) :=
  (slots A H ×ˢ slots A H).filter fun z => place z.1 = place z.2

def closeShifts (H : Finset ℕ) (D : ℕ) :=
  (H ×ˢ H).filter fun z => z.1 ≤ z.2+D ∧ z.2 ≤ z.1+D

theorem overlap_close {A : Finset ℕ} (ha : NatSidon A) (H : Finset ℕ)
    {D : ℕ} (hb : ∀ a ∈ A, a ≤ D) :
    (overlap A H).card ≤ A.card*H.card + (closeShifts H D).card := by
  let T := overlap A H
  let P := fun z : (ℕ × ℕ) × (ℕ × ℕ) => z.1 = z.2
  have hd : (T.filter P).card ≤ (slots A H).card := by
    refine card_le_card_of_injOn Prod.fst ?_ ?_
    · intro z hz
      exact (mem_product.mp (mem_filter.mp (mem_filter.mp hz).1).1).1
    · rintro ⟨a,b⟩ h₁ ⟨c,d⟩ h₂ eq
      have e₁ : a=b := (mem_filter.mp h₁).2
      have e₂ : c=d := (mem_filter.mp h₂).2
      change a=c at eq
      rw [eq,← e₁,eq,e₂]
  have ho : (T.filter fun z => ¬ P z).card ≤ (closeShifts H D).card := by
    refine card_le_card_of_injOn (fun z => (z.1.2, z.2.2)) ?_ ?_
    · intro z hz
      have m := mem_product.mp (mem_filter.mp (mem_filter.mp hz).1).1
      have he := (mem_filter.mp (mem_filter.mp hz).1).2
      have h₁ := hb _ (mem_product.mp m.1).1
      have h₂ := hb _ (mem_product.mp m.2).1
      unfold place at he
      refine mem_filter.mpr ⟨mem_product.mpr ⟨(mem_product.mp m.1).2,
          (mem_product.mp m.2).2⟩, ?_⟩
      change z.1.2 ≤ z.2.2+D ∧ z.2.2 ≤ z.1.2+D
      omega
    · rintro ⟨⟨a,i⟩,⟨b,j⟩⟩ h₁ ⟨⟨c,k⟩,⟨d,l⟩⟩ h₂ eq
      have h' {a b i j : ℕ} (hz : ((a,i),(b,j)) ∈ T.filter (fun z => ¬ P z)) :
          a ∈ A ∧ b ∈ A ∧ a + i = b + j ∧ ¬(a=b ∧ i=j) := by
        obtain ⟨ht,hn⟩ := mem_filter.mp hz
        obtain ⟨ht',eq'⟩ := mem_filter.mp ht
        obtain ⟨ha',hb'⟩ := mem_product.mp ht'
        exact ⟨(mem_product.mp ha').1,(mem_product.mp hb').1,eq',
          fun k => hn (Prod.ext k.1 k.2)⟩
      have r := h' h₁
      have s := h' h₂
      change (i,j)=(k,l) at eq
      obtain ⟨rfl,rfl⟩ := Prod.mk.inj eq
      have eq' := ha a r.1 d s.2.1 b r.2.1 c s.1 (by omega)
      rcases eq' with ⟨u,_⟩ | ⟨u,v⟩
      · exact False.elim (r.2.2.2 ⟨u,by omega⟩)
      · rw [u,v]
  rw [slots,card_product] at hd
  have sum := card_filter_add_card_filter_not (s:=T) P
  exact sum ▸ Nat.add_le_add hd ho

theorem fibre_overlap (A H B : Finset ℕ) :
    (∑ x ∈ B, (fibre A H x).card^2) ≤ (overlap A H).card := by
  let F := fun x => fibre A H x ×ˢ fibre A H x
  have disj : (↑(B) : Set ℕ).PairwiseDisjoint F := by
    intro x _ y _ ne
    refine disjoint_left.mpr fun z hx hy => ?_
    have ex := (mem_filter.mp (mem_product.mp hx).1).2
    have ey := (mem_filter.mp (mem_product.mp hy).1).2
    exact ne (ex.symm.trans ey)
  have sub : (B).biUnion F ⊆ overlap A H := by
    intro z hz
    obtain ⟨x,_,hx⟩ := mem_biUnion.mp hz
    obtain ⟨a,e⟩ := mem_filter.mp (mem_product.mp hx).1
    obtain ⟨b,f⟩ := mem_filter.mp (mem_product.mp hx).2
    exact mem_filter.mpr ⟨mem_product.mpr ⟨a,b⟩,e.trans f.symm⟩
  have h₁ := card_le_card sub
  rw [card_biUnion disj] at h₁
  simpa only [F,card_product,sq] using h₁

private theorem weighted_square (f : ℕ → ℕ) {B L : Finset ℕ} (m : ℕ) (hl : L ⊆ B) :
    2*m * (∑ x ∈ B, f x) + 2*m * (∑ x ∈ L, f x) ≤
      (∑ x ∈ B, f x ^ 2) + B.card*m^2 + L.card*(3*m^2) := by
  let g := fun x => if x ∈ L then f x else 0
  let w := fun x : ℕ => if x ∈ L then 3*m^2 else 0
  have h : (∑ x ∈ B, (2*m * f x + 2*m * g x)) ≤
      (∑ x ∈ B, (f x ^ 2 + m^2 + w x)) := by
    refine sum_le_sum fun x _ => ?_
    by_cases hx : x ∈ L
    · simp only [g,w,hx,ite_true]
      calc
        _ = 2 * ((2*m) * f x) := by ring
        _ ≤ (2*m)^2 + f x ^ 2 := two_prod _ _
        _ = _ := by ring
    · simp only [g,w,hx,ite_false,mul_zero,add_zero]
      rw [mul_assoc, Nat.add_comm]
      exact two_prod _ _
  have he : (B).filter (fun x => x ∈ L) = L := by
    rw [filter_mem_eq_inter, inter_eq_right.mpr hl]
  simp only [sum_add_distrib,← mul_sum,g,w,← sum_filter,he,
    sum_const,nsmul_eq_mul,Nat.cast_id] at h
  simpa only [Nat.mul_left_comm L.card 3] using h

def CoversShifts (A H B : Finset ℕ) :=
  ∀ a ∈ A, ∀ h ∈ H, a+h ∈ B

theorem support_sum {A H B : Finset ℕ} (hc : CoversShifts A H B) :
    (∑ x ∈ B, (fibre A H x).card) = A.card*H.card := by
  unfold fibre
  rw [sum_card_fiberwise_eq_card_filter]
  have eq : ((slots A H).filter fun t => place t ∈ B) = slots A H := by
    apply filter_true_of_mem
    intro t ht
    exact hc _ (mem_product.mp ht).1 _ (mem_product.mp ht).2
  rw [eq,slots,card_product]

theorem support_cauchy {A H B : Finset ℕ} {D : ℕ} (ha : NatSidon A)
    (hb : Based A D) (hc : CoversShifts A H B) :
    (A.card*H.card)^2 ≤ B.card*(A.card*H.card + (closeShifts H D).card) := by
  have h := cauchy_nat B (fun x => (fibre A H x).card)
  rw [support_sum hc] at h
  exact le_trans h (Nat.mul_le_mul_left _ (le_trans (fibre_overlap A H B)
    (overlap_close ha H hb.2.2)))

theorem local_support {A H B : Finset ℕ} {D L s u : ℕ} (ha : NatSidon A)
    (hb : Based A D) (hc : CoversShifts A H B)
    (hh : ∀ h ∈ H, s ≤ h ∧ h < s+u)
    (hvol : B.card ≤ A.card^2 + 2*u)
    (hsize : A.card^3 ≤ H.card*u) (hp : 0 < H.card) (hl : u ≤ L) :
    A.card*(low A L).card ≤ 5*L := by
  let J := B ∩ strip s (s+L+u)
  have hJ : J.card ≤ 2*L := by
    have h := card_le_card (show J ⊆ strip s (s+L+u) from inter_subset_right)
    rw [card_strip] at h
    omega
  have hj : CoversShifts (low A L) H J := by
    intro a h h' h₁
    have hm := mem_filter.mp h
    have he := hh h' h₁
    exact mem_inter.mpr ⟨hc a hm.1 h' h₁, mem_strip.mpr (by omega)⟩
  have hm : (∑ x ∈ J, (fibre (low A L) H x).card) ≤ ∑ x ∈ J, (fibre A H x).card := by
    refine sum_le_sum fun x _ => card_le_card (filter_subset_filter _ ?_)
    intro t ht
    have m := mem_product.mp ht
    exact mem_product.mpr ⟨(mem_filter.mp m.1).1,m.2⟩
  rw [support_sum hj] at hm
  have e := weighted_square (fun x => A.card * (fibre A H x).card) H.card
    (show J ⊆ B from inter_subset_left)
  simp only [← mul_sum,mul_pow,support_sum hc] at e
  have el : (∑ x ∈ B, (fibre A H x).card^2) ≤ A.card*H.card + H.card^2 := by
    apply le_trans (fibre_overlap A H B)
    apply le_trans (overlap_close ha H hb.2.2)
    refine Nat.add_le_add_left ?_ _
    rw [sq, ← card_product]
    exact card_le_card (filter_subset _ _)
  have e' : 2*H.card*(A.card*(A.card*H.card)) +
      2*H.card*(A.card*((low A L).card*H.card)) ≤
      A.card^2*(A.card*H.card+H.card^2) + (A.card^2+2*L)*H.card^2 +
      2*L*(3*H.card^2) := by
    apply le_trans _ (le_trans e _)
    · exact Nat.add_le_add_left (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hm)) _
    · exact Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_left _ el)
        (Nat.mul_le_mul_right _ (le_trans hvol (by omega)))) (Nat.mul_le_mul_right _ hJ)
  have e'' : 2*(A.card*H.card)^2 + 2*(H.card^2*(A.card*(low A L).card)) ≤
      2*(A.card*H.card)^2 + H.card*A.card^3 + 8*(H.card^2*L) := by
    calc
      _ = _ := ?_
      _ ≤ _ := e'
      _ = _ := by ring
    ring
  have he : H.card*A.card^3 ≤ H.card^2*L := by
    rw [sq,mul_assoc]
    exact Nat.mul_le_mul_left _ (le_trans hsize (Nat.mul_le_mul_left _ hl))
  apply Nat.le_of_mul_le_mul_left _ (show 0 < H.card^2 from Nat.pow_pos hp)
  rw [Nat.mul_left_comm (H.card^2) 5]
  omega
theorem shifts_cost {A H B : Finset ℕ} {D K t s u : ℕ} (ha : NatSidon A)
    (hb : Based A D) (hc : CoversShifts A H B)
    (hh : ∀ h ∈ H, s ≤ h ∧ h < s+u)
    (hvol : B.card ≤ A.card^2 + 2*u)
    (hsize : A.card^3 ≤ H.card*u) (hp : 0 < H.card) (hu : 0 < u)
    (hd : 2^t * u ≤ 2*D) (hk : 100*K ≤ t) :
    Paid A D K := by
  apply paid_of_bands hb hu (by decide : 0 < 10) hk hd
  intro i _
  let L := 2^i*u
  have he : u ≤ L := Nat.le_mul_of_pos_left _ (Nat.pow_pos (by decide))
  have h := local_support ha hb hc hh hvol hsize hp (show u ≤ 2*L by omega)
  rw [show 5*(2*L)=10*L by ring] at h
  exact h

private theorem count_wide {H : Finset ℕ} {u k : ℕ}
    (h : ∀ s : ℕ, (H ∩ strip s (s+u)).card ≤ k) (s q : ℕ) :
    (H ∩ strip s (s+q*u)).card ≤ q*k := by
  induction q with
  | zero =>
    have eq : strip s (s+0*u) = ∅ := by
      ext x
      simp only [mem_strip,notMem_empty,iff_false]
      omega
    rw [eq,inter_empty,card_empty]
    omega
  | succ q ih =>
    have he : H ∩ strip s (s+(q+1)*u) ⊆
        (H ∩ strip s (s+q*u)) ∪ (H ∩ strip (s+q*u) (s+q*u+u)) := by
      intro x hx
      simp only [mem_inter,mem_strip,mem_union,Nat.succ_mul] at hx ⊢
      by_cases e : x < s+q*u
      · exact Or.inl ⟨hx.1,hx.2.1,e⟩
      · exact Or.inr ⟨hx.1,by omega⟩
    rw [Nat.succ_mul q k]
    exact le_trans (card_le_card he)
      (le_trans (card_union_le _ _) (Nat.add_le_add ih (h _)))

private theorem close_bound {H : Finset ℕ} {u k q D : ℕ} (hd : 2*D < q*u)
    (h : ∀ s : ℕ, (H ∩ strip s (s+u)).card ≤ k) :
    (closeShifts H D).card ≤ H.card*(q*k) := by
  have he : (∑ i ∈ H, ((closeShifts H D).filter fun z => z.1 = i).card) =
      (closeShifts H D).card := by
    rw [sum_card_fiberwise_eq_card_filter]
    congr 1
    exact filter_true_of_mem fun z hz => (mem_product.mp (mem_filter.mp hz).1).1
  rw [← he]
  simp only [← Nat.nsmul_eq_mul]
  apply sum_le_card_nsmul
  intro i _
  apply le_trans _ (count_wide h (i-D) q)
  refine card_le_card_of_injOn Prod.snd ?_ ?_
  · rintro ⟨j,l⟩ hz
    obtain ⟨hm, eq⟩ := mem_filter.mp hz
    obtain ⟨hh,hh'⟩ := mem_filter.mp hm
    refine mem_inter.mpr ⟨(mem_product.mp hh).2,mem_strip.mpr ?_⟩
    change j ≤ l+D ∧ l ≤ j+D at hh'
    change j = i at eq
    change i-D ≤ l ∧ l < i-D+q*u
    omega
  · intro z hz w hw eq
    exact Prod.ext ((mem_filter.mp hz).2.trans (mem_filter.mp hw).2.symm) eq

theorem concentrated {A H B : Finset ℕ} {D u k q : ℕ} (ha : NatSidon A)
    (hb : Based A D) (hc : CoversShifts A H B)
    (hv : B.card ≤ 2*A.card^2) (hd : 2*D < q*u) (hh : 2*(A.card + q*k) < H.card) :
    ∃ s : ℕ, k < (H ∩ strip s (s+u)).card := by
  by_contra hn
  have h : ∀ s : ℕ, (H ∩ strip s (s+u)).card ≤ k :=
    fun s => Nat.le_of_not_gt fun h' => hn ⟨s,h'⟩
  have he := le_trans (support_cauchy ha hb hc)
    (Nat.mul_le_mul hv (Nat.add_le_add_left (close_bound hd h) _))
  have he' : A.card^2*H.card*H.card ≤ A.card^2*H.card*(2*(A.card + q*k)) := by
    calc
      _ = (A.card*H.card)^2 := by ring
      _ ≤ _ := he
      _ = _ := by ring
  have hp : 0 < A.card := card_pos.mpr ⟨0,hb.1⟩
  exact Nat.not_lt_of_ge (Nat.le_of_mul_le_mul_left he'
    (Nat.mul_pos (Nat.pow_pos hp) (by omega))) hh

theorem large_diameter {A : Finset ℕ} {D K : ℕ} (hb : Based A D)
    (hd : (K+1)*A.card^2 ≤ D) : Paid A D K := by
  let S := sums A
  have hp : 0 < S.card := card_pos.mpr ⟨0,sums_zero hb.1⟩
  have he := band_cauchy (sums_zero hb.1) 0 (2*D)
  rw [Nat.sub_zero] at he
  have hs : S.card ≤ A.card^2 := sums_card_le_sq _
  have h₁ : K*S.card ≤ 2*D := le_trans (Nat.mul_le_mul (Nat.le_succ K) hs) (by omega : (K+1)*A.card^2 ≤ 2*D)
  have h₂ : S.card ≤ 2*D := le_trans hs (le_trans (Nat.le_mul_of_pos_left _
    (Nat.succ_pos K)) (by omega : (K+1)*A.card^2 ≤ 2*D))
  apply Nat.le_of_mul_le_mul_left _ hp
  rw [show S.card * (K*(sums A).card) = S.card*(K*S.card) by rfl]
  apply le_trans (Nat.mul_le_mul h₂ h₁)
  rw [← sq]
  exact le_trans he (Nat.mul_le_mul_right _ (card_le_card (filter_subset _ _)))

end Erdos.P153
